#include "calib_eeprom.h"

#include <math.h>
#include <string.h>

// Gains of the version 1 record: value / (2^32 / 100) volts.
#define OLD_GAIN_ONE (4294967296.0 / 100.0)
#define MAGIC_HV_OFFSET 0xAABBCCDDu // HV offsets present
#define MAGIC_FILTER 0xDDCCBBAAu    // HV offsets and filter sets present
#define GAIN_MIN 0.1 // limits of the official software
#define GAIN_MAX 1.9
#define V1_WORDS 29

static const calib_filter_t FILTER_PASS = {0, 0, 0, 0xFFFFFF};
static const calib_filter_t FILTER_LV = {0x7D93, 0x437C7, 0x2666, 0xD9999A};
static const calib_filter_t FILTER_HV = {0x4205, 0x2F38B, 0x2666, 0xD9999A};
static const calib_filter_t FILTER_HV_OLD = {0x4C5F, 0x2F38B, 0x2666, 0xD9999A}; // before OS 1.04

static uint16_t rd16(const uint8_t *p) {
	return (uint16_t)(p[0] | p[1] << 8);
}

static uint32_t rd32(const uint8_t *p) {
	return p[0] | (uint32_t)p[1] << 8 | (uint32_t)p[2] << 16 | (uint32_t)p[3] << 24;
}

static float rdFloat(const uint8_t *p) {
	uint32_t bits = rd32(p);
	float value;
	memcpy(&value, &bits, sizeof(value));
	return value;
}

static double rdDouble(const uint8_t *p) {
	uint64_t bits = rd32(p) | (uint64_t)rd32(p + 4) << 32;
	double value;
	memcpy(&value, &bits, sizeof(value));
	return value;
}

static uint8_t *wr32(uint8_t *p, uint32_t value) {
	for (int i = 0; i < 4; i++)
		*p++ = (value >> (8 * i)) & 0xFF;
	return p;
}

static uint8_t *wrDouble(uint8_t *p, double value) {
	uint64_t bits;
	memcpy(&bits, &value, sizeof(bits));
	return wr32(wr32(p, (uint32_t)bits), (uint32_t)(bits >> 32));
}

static uint32_t crc32(const uint8_t *p, size_t size) {
	uint32_t crc = 0xFFFFFFFFu;
	while (size--) {
		crc ^= *p++;
		for (int i = 0; i < 8; i++)
			crc = (crc >> 1) ^ (crc & 1 ? 0xEDB88320u : 0);
	}
	return ~crc;
}

bool calib_recordGet(const calib_record_t *rec, uint16_t id, int32_t *value) {
	for (int i = 0; i < rec->count; i++) {
		if (rec->item[i].id == id) {
			*value = rec->item[i].value;
			return true;
		}
	}
	return false;
}

static int put(calib_record_t *rec, uint16_t id, int32_t value, FILE *log) {
	int i = 0;
	while (i < rec->count && rec->item[i].id != id)
		i++;
	if (i == CALIB_MAX_ITEMS) {
		fprintf(log, "more than %d calibration items\n", CALIB_MAX_ITEMS);
		return -1;
	}
	if (i == rec->count)
		rec->count++;
	rec->item[i].id = id;
	rec->item[i].value = value;
	return 0;
}

static int putGain(calib_record_t *rec, uint16_t id, double gain, FILE *log) {
	if (!(gain >= GAIN_MIN && gain <= GAIN_MAX)) {
		fprintf(log, "gain %g of item %u outside %g to %g\n", gain, id, GAIN_MIN, GAIN_MAX);
		return -1;
	}
	return put(rec, id, (int32_t)lround(gain * CALIB_GAIN_ONE), log);
}

// The registers are signed, only positive coefficients are meaningful; pp >= 2^16 is unstable.
bool calib_validFilter(const calib_filter_t *f) {
	return f->aa < 1u << 17 && f->bb < 1u << 24 && f->pp < 1u << 16 && f->kk < 1u << 24 &&
	       (f->aa == 0) == (f->bb == 0) && f->kk != 0;
}

static bool validValues(const calib_daq_t *calib) {
	for (int ch = 0; ch < 2; ch++) {
		for (int hv = 0; hv < 2; hv++) {
			if (!isfinite(calib->adc[ch][hv].scale) || calib->adc[ch][hv].scale <= 0 ||
			    !isfinite(calib->adc[ch][hv].offset) || !calib_validFilter(&calib->adc[ch][hv].filter))
				return false;
		}
		if (!isfinite(calib->dac[ch].scale) || calib->dac[ch].scale <= 0 || !isfinite(calib->dac[ch].offset) ||
		    !isfinite(calib->dac[ch].lower) || !isfinite(calib->dac[ch].upper))
			return false;
	}
	return true;
}

static int putFilter(calib_record_t *rec, uint16_t id, const calib_filter_t *f, FILE *log) {
	if (!calib_validFilter(f)) {
		fprintf(log, "invalid filter coefficients %#x %#x %#x %#x at item %u\n", f->aa, f->bb, f->pp, f->kk, id);
		return -1;
	}
	return put(rec, id, f->aa, log) || put(rec, id + 1, f->bb, log) ||
	       put(rec, id + 2, f->pp, log) || put(rec, id + 3, f->kk, log) ? -1 : 0;
}

static int getFilter(const calib_record_t *rec, uint16_t id, calib_filter_t *f) {
	int32_t v[4];
	for (int i = 0; i < 4; i++) {
		if (!calib_recordGet(rec, id + i, &v[i]))
			return -1;
	}
	*f = (calib_filter_t){v[0], v[1], v[2], v[3]};
	return 0;
}

double calib_filterGain(const calib_filter_t *f) {
	double gain = f->kk / 16777216.0 / (1.0 - f->pp / 65536.0);
	// aa = bb = 0: zero and pole cancel
	return f->aa == 0 ? gain : gain * (f->bb / 268435456.0) / (f->aa / 33554432.0);
}

// Version 1 (125-14). w: words behind the header.
static int parseV1(const uint32_t *w, calib_record_t *rec, FILE *log) {
	uint32_t magic = w[10];
	const uint32_t *hvOffset = (magic == MAGIC_HV_OFFSET || magic == MAGIC_FILTER) ? &w[11] : &w[4];
	for (int ch = 0; ch < 2; ch++) {
		// The DAC gain is measured / commanded voltage; the universal record holds its
		// inverse, the factor for the commanded voltage.
		if (putGain(rec, CALIB_ID_DAC_GAIN(ch), OLD_GAIN_ONE / w[6 + ch], log) ||
		    put(rec, CALIB_ID_DAC_GAIN(ch) + 1, (int32_t)w[8 + ch], log))
			return -1;
		for (int hv = 0; hv < 2; hv++) {
			double gain = hv ? w[ch] / OLD_GAIN_ONE : w[2 + ch] / OLD_GAIN_ONE / 20.0;
			if (putGain(rec, CALIB_ID_ADC_GAIN(ch, hv), gain, log) ||
			    put(rec, CALIB_ID_ADC_GAIN(ch, hv) + 1, (int32_t)(hv ? hvOffset[ch] : w[4 + ch]), log))
				return -1;
			// The gains belong to the stored filter set, also if the magic does not announce
			// it. Records without filter sets do not tell how they were measured. Compared with
			// other boards and with a DC calibration, their LV gains fit no filter and their HV
			// gains the HV default of that time.
			const uint32_t *f = &w[13 + 8 * hv + 4 * ch];
			bool blank = (f[0] & f[1] & f[2] & f[3]) == 0xFFFFFFFFu;
			calib_filter_t filter = {f[0], f[1], f[2], f[3]};
			if (blank && hv)
				fprintf(log, "note: CH%d: filter of the HV gain not recorded, assuming the old default; check the HV scale\n", ch + 1);
			if (putFilter(rec, CALIB_ID_FILTER(ch, hv), !blank ? &filter : hv ? &FILTER_HV_OLD : &FILTER_PASS, log))
				return -1;
		}
	}
	return 0;
}

static int parseUniversal(const uint8_t *area, size_t size, calib_record_t *rec, FILE *log) {
	uint16_t count = rd16(area + 2);
	if (count == 0 || count > CALIB_MAX_ITEMS || 8 + 6 * (size_t)count > size) {
		fprintf(log, "universal record with %u items\n", count);
		return -1;
	}
	for (int i = 0; i < count; i++) {
		const uint8_t *p = area + 8 + 6 * i;
		int32_t known;
		if (calib_recordGet(rec, rd16(p), &known)) {
			fprintf(log, "item %u appears twice\n", rd16(p));
			return -1;
		}
		if (put(rec, rd16(p), (int32_t)rd32(p + 2), log))
			return -1;
	}
	return 0;
}

int calib_recordParse(const uint8_t *area, size_t size, calib_record_t *rec, FILE *log) {
	uint32_t w[V1_WORDS];

	if (size < 8) {
		fprintf(log, "record too short\n");
		return -1;
	}
	memset(rec, 0, sizeof(*rec));
	rec->version = area[0];
	if (rec->version == 5 || rec->version == 6)
		return parseUniversal(area, size, rec, log);
	if (rec->version != 1) {
		fprintf(log, "no calibration record of a 125-14 (id %u)\n", rec->version);
		return -1;
	}
	if (size < 8 + 4 * V1_WORDS) {
		fprintf(log, "record too short\n");
		return -1;
	}
	for (int i = 0; i < V1_WORDS; i++)
		w[i] = rd32(area + 8 + 4 * i);
	return parseV1(w, rec, log);
}

// Board model (hw_rev) from the U-Boot environment
static int boardModel(const uint8_t eeprom[CALIB_EEPROM_SIZE], char *model, size_t size, FILE *log) {
	const char *p = (const char *)eeprom + CALIB_ENV_OFFSET + 4; // behind the checksum
	const char *end = (const char *)eeprom + CALIB_FACTORY_OFFSET;
	while (p < end && *p) {
		size_t length = strnlen(p, end - p);
		if (p + length == end)
			break;
		if (strncmp(p, "hw_rev=", 7) == 0 && length > 7 && length - 7 < size) {
			strcpy(model, p + 7);
			return 0;
		}
		p += length + 1;
	}
	fprintf(log, "no board model (hw_rev) in the EEPROM\n");
	return -1;
}

int calib_dacFullScale(const uint8_t eeprom[CALIB_EEPROM_SIZE], double *fullScale, FILE *log) {
	char model[64];
	static const struct {
		const char *model;
		double fullScale;
	} models[] = {
		{"STEM_14_B_v1.0", 1}, {"STEM_125-14_v1.0", 1},
		{"STEM_125-14_v1.1", 1}, {"STEM_125-14_LN_v1.1", 1}, {"STEM_125-14_LN_BO_v1.1", 1},
		{"STEM_125-14_LN_CE1_v1.1", 1}, {"STEM_125-14_LN_CE2_v1.1", 1},
		{"STEM_125-14_Z7020_v1.0", 1}, {"STEM_125-14_Z7020_LN_v1.1", 1},
		{"STEM_125-14_v2.0", 2}, {"STEM_125-14_BO_v2.0", 2}, {"STEM_125-14_Pro_v2.0", 2},
		{"STEM_125-14_Pro_BO_v2.0", 2}, {"STEM_125-14_Z7020_Pro_v1.0", 2},
		{"STEM_125-14_Z7020_Pro_v2.0", 2}, {"STEM_125-14_Z7020_Pro_BO_v2.0", 2},
		{"STEM_125-14_Ind_v2.0", 2}, {"STEM_125-14_Z7020_LL_v1.1", 2},
		{"STEM_125-14_Z7020_LL_v1.2", 2}, {"STEM_125-14_TI_v1.3", 2},
	};
	if (boardModel(eeprom, model, sizeof(model), log))
		return -1;
	for (size_t i = 0; i < sizeof(models) / sizeof(models[0]); i++) {
		if (strcmp(model, models[i].model) == 0) {
			*fullScale = models[i].fullScale;
			return 0;
		}
	}
	fprintf(log, "DAC full scale of the board model %s is not known\n", model);
	return -1;
}

// Values of an official record in the units of the DAQ server
static int convertRecord(const uint8_t *eeprom, const calib_record_t *rec, calib_daq_t *calib, FILE *log) {
	double fullScale;
	if (calib_dacFullScale(eeprom, &fullScale, log))
		return -1;
	for (int ch = 0; ch < 2; ch++) {
		int32_t gain, counts;
		for (int hv = 0; hv < 2; hv++) {
			calib_filter_t filter;
			uint16_t id = CALIB_ID_ADC_GAIN(ch, hv);
			if (!calib_recordGet(rec, id, &gain) || !calib_recordGet(rec, id + 1, &counts) ||
			    getFilter(rec, CALIB_ID_FILTER(ch, hv), &filter)) {
				fprintf(log, "no complete ADC calibration for CH%d %s\n", ch + 1, hv ? "HV" : "LV");
				return -1;
			}
			double g = gain / CALIB_GAIN_ONE * (hv ? 20.0 : 1.0);
			double h = calib_filterGain(&filter);
			calib->adc[ch][hv].scale = g * h / 32768.0;
			calib->adc[ch][hv].offset = -counts * g / 8192.0 * (rec->version == 6 ? h : 1.0);
			// A version 1 record without filter sets is read as measured without filter. The
			// scale covers that; the correction of the input stage is the default set.
			if (rec->version == 1 && filter.aa == 0)
				filter = FILTER_LV;
			calib->adc[ch][hv].filter = filter;
		}
		if (!calib_recordGet(rec, CALIB_ID_DAC_GAIN(ch), &gain) ||
		    !calib_recordGet(rec, CALIB_ID_DAC_GAIN(ch) + 1, &counts)) {
			fprintf(log, "no DAC calibration for CH%d\n", ch + 1);
			return -1;
		}
		calib->dac[ch].scale = gain / CALIB_GAIN_ONE / fullScale;
		calib->dac[ch].offset = counts / 8192.0 / calib->dac[ch].scale;
	}
	if (!validValues(calib)) {
		fprintf(log, "official calibration with invalid values\n");
		return -1;
	}
	return 0;
}

static void setIdeal(const uint8_t *eeprom, calib_daq_t *calib, FILE *log) {
	double fullScale;
	// Without board model the larger full scale: half the voltage on Gen 1 instead of
	// twice the voltage on Gen 2
	if (calib_dacFullScale(eeprom, &fullScale, log))
		fullScale = 2.0;
	memset(calib, 0, sizeof(*calib));
	for (int ch = 0; ch < 2; ch++) {
		calib->adc[ch][0].scale = 1.0 / 32768.0;
		calib->adc[ch][1].scale = 20.0 / 32768.0;
		calib->adc[ch][0].filter = FILTER_LV;
		calib->adc[ch][1].filter = FILTER_HV;
		calib->dac[ch].scale = 1.0 / fullScale;
		calib->dac[ch].lower = -1.0;
		calib->dac[ch].upper = 1.0;
	}
}

static bool hasDaqRecord(const uint8_t *eeprom) {
	return memcmp(eeprom + CALIB_DAQ_OFFSET, "DAQ", 4) == 0;
}

// Values of a DAQ record version 3 (32-bit floating point) on top of calib
static int applyDaq3(const uint8_t *p, calib_daq_t *calib, FILE *log) {
	uint16_t flags = rd16(p + 8);
	calib_daq_t next = *calib;
	double v[12];

	for (int i = 0; i < 12; i++)
		v[i] = rdFloat(p + 12 + 4 * i);
	for (int ch = 0; ch < 2; ch++) {
		int adc = 2 * ch, dac = 4 + 2 * ch, limit = 8 + 2 * ch;
		// Version 3 does not name the input range. The scales of the two ranges differ by a
		// factor of 20, more than any gain error.
		int hv = (flags & (1 << adc)) && v[adc] * 32768.0 > 4.0;
		next.hv[ch] = hv;
		if (flags & (1 << adc)) {
			next.adc[ch][hv].scale = v[adc];
			next.own |= CALIB_OWN_ADC_SCALE(ch, hv);
		}
		if (flags & (1 << (adc + 1))) {
			next.adc[ch][hv].offset = v[adc + 1];
			next.own |= CALIB_OWN_ADC_OFFSET(ch, hv);
		}
		if (flags & (1 << dac)) {
			next.dac[ch].scale = v[dac];
			next.own |= CALIB_OWN_DAC_SCALE(ch);
		}
		if (flags & (1 << (dac + 1))) {
			next.dac[ch].offset = v[dac + 1];
			next.own |= CALIB_OWN_DAC_OFFSET(ch);
		}
		if (flags & (1 << limit)) {
			next.dac[ch].lower = v[limit];
			next.own |= CALIB_OWN_DAC_LOWER(ch);
		}
		if (flags & (1 << (limit + 1))) {
			next.dac[ch].upper = v[limit + 1];
			next.own |= CALIB_OWN_DAC_UPPER(ch);
		}
	}
	if (!validValues(&next)) {
		fprintf(log, "DAQ record version 3 with invalid values is not used\n");
		return -1;
	}
	*calib = next;
	return 0;
}

int calib_loadFactory(const uint8_t eeprom[CALIB_EEPROM_SIZE], calib_daq_t *calib, FILE *log) {
	calib_record_t rec;
	setIdeal(eeprom, calib, log);
	if (calib_recordParse(eeprom + CALIB_FACTORY_OFFSET, CALIB_AREA_SIZE, &rec, log) ||
	    convertRecord(eeprom, &rec, calib, log)) {
		fprintf(log, "factory calibration not usable\n");
		setIdeal(eeprom, calib, log);
		return -1;
	}
	return 0;
}

// Universal record in the user area: a calibration made with the official software
static int loadUser(const uint8_t *eeprom, calib_daq_t *calib, FILE *log) {
	const uint8_t *user = eeprom + CALIB_USER_OFFSET, *factory = eeprom + CALIB_FACTORY_OFFSET;
	calib_record_t rec, old;
	if (hasDaqRecord(eeprom))
		return -1;
	if (user[0] == 1 && factory[0] == 1 && memcmp(user + 8, factory + 8, 4 * 10) != 0)
		// Software until 2023.1 divides by this DAC gain, later software multiplies by it.
		fprintf(log, "version 1 calibration in the user area not used, its DAC gain is ambiguous\n");
	if ((user[0] != 5 && user[0] != 6) || calib_recordParse(user, CALIB_AREA_SIZE, &rec, log))
		return -1;
	// The official conversion ("calib -dn") copies the DAC gain of a version 1 record without
	// inverting it. A gain equal to the old one comes from there, not from a measurement.
	bool oldFactory = factory[0] == 1 && calib_recordParse(factory, CALIB_AREA_SIZE, &old, log) == 0;
	for (int ch = 0; ch < 2 && oldFactory; ch++) {
		int32_t value, inverted;
		if (!calib_recordGet(&rec, CALIB_ID_DAC_GAIN(ch), &value) ||
		    !calib_recordGet(&old, CALIB_ID_DAC_GAIN(ch), &inverted))
			continue;
		if (fabs(value / CALIB_GAIN_ONE - CALIB_GAIN_ONE / inverted) < 1e-5 &&
		    put(&rec, CALIB_ID_DAC_GAIN(ch), inverted, log))
			return -1;
	}
	setIdeal(eeprom, calib, log);
	return convertRecord(eeprom, &rec, calib, log);
}

calib_source_t calib_load(const uint8_t eeprom[CALIB_EEPROM_SIZE], calib_daq_t *calib, bool *damaged, FILE *log) {
	const uint8_t *daq = eeprom + CALIB_DAQ_OFFSET;
	uint32_t version = hasDaqRecord(eeprom) ? rd32(daq + 4) : 0;
	*damaged = false;
	if (version == 4 && calib_daq4Parse(daq, calib, log) == 0)
		return CALIB_SOURCE_DAQ4;
	calib_source_t source = CALIB_SOURCE_FACTORY;
	if (loadUser(eeprom, calib, log) && calib_loadFactory(eeprom, calib, log))
		source = CALIB_SOURCE_IDEAL;
	if (version == 3 && applyDaq3(daq, calib, log) == 0)
		return CALIB_SOURCE_DAQ3;
	if (version == 1 || version == 2)
		fprintf(log, "DAQ record version %u belongs to an older signal path and is not used\n", version);
	else if (hasDaqRecord(eeprom))
		*damaged = true;
	return source;
}

// Version 4: "DAQ\0", version, own flags and range bits; per channel the LV and HV scale and
// offset (64-bit floating point) with AA, BB, PP, KK, then DAC scale, offset, lower and upper
// limit; a reserved word and the CRC-32 of everything before it.
void calib_daq4Serialize(const calib_daq_t *calib, uint8_t out[CALIB_DAQ4_SIZE]) {
	uint8_t *p = out;
	memcpy(p, "DAQ", 4);
	p = wr32(p + 4, 4);
	p = wr32(p, calib->own);
	p = wr32(p, (uint32_t)calib->hv[0] | (uint32_t)calib->hv[1] << 1);
	for (int ch = 0; ch < 2; ch++) {
		for (int hv = 0; hv < 2; hv++) {
			const calib_filter_t *f = &calib->adc[ch][hv].filter;
			p = wrDouble(p, calib->adc[ch][hv].scale);
			p = wrDouble(p, calib->adc[ch][hv].offset);
			p = wr32(wr32(wr32(wr32(p, f->aa), f->bb), f->pp), f->kk);
		}
		p = wrDouble(p, calib->dac[ch].scale);
		p = wrDouble(p, calib->dac[ch].offset);
		p = wrDouble(p, calib->dac[ch].lower);
		p = wrDouble(p, calib->dac[ch].upper);
	}
	p = wr32(p, 0);
	wr32(p, crc32(out, p - out));
}

int calib_daq4Parse(const uint8_t in[CALIB_DAQ4_SIZE], calib_daq_t *calib, FILE *log) {
	const uint8_t *p = in + 16;
	calib_daq_t next;
	if (memcmp(in, "DAQ", 4) != 0 || rd32(in + 4) != 4 ||
	    rd32(in + CALIB_DAQ4_SIZE - 4) != crc32(in, CALIB_DAQ4_SIZE - 4)) {
		fprintf(log, "DAQ calibration record is damaged or has an unknown version\n");
		return -1;
	}
	next.own = rd32(in + 8);
	next.hv[0] = rd32(in + 12) & 1;
	next.hv[1] = (rd32(in + 12) >> 1) & 1;
	for (int ch = 0; ch < 2; ch++) {
		for (int hv = 0; hv < 2; hv++, p += 32) {
			next.adc[ch][hv].scale = rdDouble(p);
			next.adc[ch][hv].offset = rdDouble(p + 8);
			next.adc[ch][hv].filter = (calib_filter_t){rd32(p + 16), rd32(p + 20), rd32(p + 24), rd32(p + 28)};
		}
		next.dac[ch].scale = rdDouble(p);
		next.dac[ch].offset = rdDouble(p + 8);
		next.dac[ch].lower = rdDouble(p + 16);
		next.dac[ch].upper = rdDouble(p + 24);
		p += 32;
	}
	if (!validValues(&next)) {
		fprintf(log, "DAQ calibration record with invalid values\n");
		return -1;
	}
	*calib = next;
	return 0;
}

int calib_read(const char *path, uint8_t eeprom[CALIB_EEPROM_SIZE], FILE *log) {
	FILE *f = fopen(path, "rb");
	size_t size = f ? fread(eeprom, 1, CALIB_EEPROM_SIZE, f) : 0;
	if (f)
		fclose(f);
	if (size != CALIB_EEPROM_SIZE) {
		fprintf(log, "cannot read the EEPROM %s\n", path);
		return -1;
	}
	return 0;
}

int calib_write(const char *path, const calib_daq_t *calib, FILE *log) {
	uint8_t out[CALIB_DAQ4_SIZE], eeprom[CALIB_EEPROM_SIZE];
	if (!validValues(calib)) {
		fprintf(log, "calibration with invalid values not stored\n");
		return -1;
	}
	calib_daq4Serialize(calib, out);
	FILE *f = fopen(path, "r+b");
	bool ok = f && fseek(f, CALIB_DAQ_OFFSET, SEEK_SET) == 0 && fwrite(out, 1, sizeof(out), f) == sizeof(out);
	if (f)
		ok = fclose(f) == 0 && ok;
	if (!ok || calib_read(path, eeprom, log) || memcmp(eeprom + CALIB_DAQ_OFFSET, out, sizeof(out)) != 0) {
		fprintf(log, "calibration not stored in the EEPROM %s\n", path);
		return -1;
	}
	return 0;
}
