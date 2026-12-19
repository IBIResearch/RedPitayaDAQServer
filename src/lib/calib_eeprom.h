#ifndef CALIB_EEPROM_H
#define CALIB_EEPROM_H

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

/*
 * Calibration in the EEPROM of the Red Pitaya 125-14 (8 KiB, little endian).
 *
 *   0x0000  official user area, from 0x0008 overwritten by the DAQ record of this software
 *   0x1800  U-Boot environment with the board model (hw_rev)
 *   0x1C00  official factory area
 *
 * This software writes only the DAQ record (version 4), never the factory area.
 */
#define CALIB_EEPROM_SIZE 8192
#define CALIB_USER_OFFSET 0x0000
#define CALIB_DAQ_OFFSET 0x0008
#define CALIB_ENV_OFFSET 0x1800
#define CALIB_FACTORY_OFFSET 0x1C00
#define CALIB_DAQ4_SIZE 216

typedef struct {
	uint32_t aa, bb, pp, kk;
} calib_filter_t;

// Where the values in use come from
typedef enum {
	CALIB_SOURCE_IDEAL,   // no usable record
	CALIB_SOURCE_FACTORY, // official record
	CALIB_SOURCE_DAQ3,    // DAQ record version 3, missing values from the official record
	CALIB_SOURCE_DAQ4,
} calib_source_t;

// Bits of calib_daq_t.own: value stored by the user, not taken from the factory
#define CALIB_OWN_ADC_SCALE(ch, hv) (1u << (4 * (ch) + 2 * (hv)))
#define CALIB_OWN_ADC_OFFSET(ch, hv) (2u << (4 * (ch) + 2 * (hv)))
#define CALIB_OWN_DAC_SCALE(ch) (1u << (8 + 2 * (ch)))
#define CALIB_OWN_DAC_OFFSET(ch) (2u << (8 + 2 * (ch)))
#define CALIB_OWN_DAC_LOWER(ch) (1u << (12 + 2 * (ch)))
#define CALIB_OWN_DAC_UPPER(ch) (2u << (12 + 2 * (ch)))

// Calibration of the DAQ server, content of the DAQ record version 4.
typedef struct {
	uint32_t own;
	bool hv[2]; // input range of the channel, set by the jumper on the board
	// V = sample * scale + offset for 16-bit samples with the input filter bypassed, [ch][hv].
	// With the filter on, scale has to be divided by the gain of the loaded filter at DC.
	struct {
		double scale, offset;
		calib_filter_t filter; // correction of the analog input stage
	} adc[2][2];
	// DAC value = (V + offset) * scale * 32767, lower and upper limit in V
	struct {
		double scale, offset, lower, upper;
	} dac[2];
} calib_daq_t;

// Functions returning int give 0 on success and -1 on failure, with the reason on log.

// Coefficients in the range of the FPGA registers
bool calib_validFilter(const calib_filter_t *filter);

// Gain of the input filter at DC
double calib_filterGain(const calib_filter_t *filter);

// Calibration from the content of the whole EEPROM: the DAQ record version 4 or, without
// one, the conversion of the other records. Always gives usable values; damaged is set if
// there is a DAQ record that is not valid.
calib_source_t calib_load(const uint8_t eeprom[CALIB_EEPROM_SIZE], calib_daq_t *calib, bool *damaged, FILE *log);

// Full scale of the fast DAC in V into high impedance, from the board model in the EEPROM:
// 1 (Gen 1) or 2 (Gen 2)
int calib_dacFullScale(const uint8_t eeprom[CALIB_EEPROM_SIZE], double *fullScale, FILE *log);

// Calibration from the official factory area only
int calib_loadFactory(const uint8_t eeprom[CALIB_EEPROM_SIZE], calib_daq_t *calib, FILE *log);

void calib_daq4Serialize(const calib_daq_t *calib, uint8_t out[CALIB_DAQ4_SIZE]);
int calib_daq4Parse(const uint8_t in[CALIB_DAQ4_SIZE], calib_daq_t *calib, FILE *log);

// path: device file of the EEPROM. calib_write stores a version 4 record and reads it back.
int calib_read(const char *path, uint8_t eeprom[CALIB_EEPROM_SIZE], FILE *log);
int calib_write(const char *path, const calib_daq_t *calib, FILE *log);

/*
 * Official records. Every version is held in memory as a list of (id, value) items, the
 * layout of the universal record (version 5 and 6). Its gains are value / CALIB_GAIN_ONE,
 * its offsets are 14-bit ADC or DAC counts:
 *
 *   version 5: ADC voltage = (filter(counts) - offset) * gain * range / 2^13
 *   version 6: ADC voltage = filter((counts - offset) * gain) * range / 2^13
 *   DAC counts = voltage * gain / full scale * 2^13 + offset
 *
 * The ADC gain holds together with the filter coefficients of the same record. In version 6
 * the official FPGA image applies gain and offset in front of the filter, so the filter
 * also scales the offset.
 */
#define CALIB_AREA_SIZE 1024
#define CALIB_MAX_ITEMS 128
#define CALIB_GAIN_ONE (268435456.0 / 100.0)

// Item ids for channel ch = 0, 1. Offsets have the id of the gain plus 1, the coefficients
// of a filter set are in the order AA, BB, PP, KK.
#define CALIB_ID_DAC_GAIN(ch) (1 + 2 * (ch))
#define CALIB_ID_ADC_GAIN(ch, hv) (((hv) ? 17 : 9) + 2 * (ch))
#define CALIB_ID_FILTER(ch, hv) (((hv) ? 49 : 33) + 4 * (ch))

typedef struct {
	uint8_t version; // dataStructureId
	uint16_t count;
	struct {
		uint16_t id;
		int32_t value;
	} item[CALIB_MAX_ITEMS];
} calib_record_t;

bool calib_recordGet(const calib_record_t *rec, uint16_t id, int32_t *value);

// Read an official record of a 125-14 (version 1, 5 or 6) from an EEPROM area.
int calib_recordParse(const uint8_t *area, size_t size, calib_record_t *rec, FILE *log);

#endif /* CALIB_EEPROM_H */
