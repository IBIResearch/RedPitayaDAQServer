/*
 * Show the calibration the DAQ server uses for an EEPROM and write it as DAQ record version 4.
 *
 *   gcc -std=gnu99 -O2 -Wall -I../lib rp_calib.c ../lib/calib_eeprom.c -lm -o rp_calib
 *   rp_calib <eeprom> [<output>]
 *
 * <eeprom> is the device file /sys/bus/i2c/devices/0-0050/eeprom or a binary copy of it,
 * <output> a new file for the record. The program never writes to the EEPROM.
 */
#include "calib_eeprom.h"

int main(int argc, char **argv) {
	static const char *sources[] = {"ideal values", "official record", "DAQ record version 3", "DAQ record version 4"};
	uint8_t eeprom[CALIB_EEPROM_SIZE], out[CALIB_DAQ4_SIZE];
	calib_daq_t calib;
	bool damaged;

	if (argc < 2 || argc > 3) {
		fprintf(stderr, "usage: %s <eeprom> [<output>]\n", argv[0]);
		return 2;
	}
	if (calib_read(argv[1], eeprom, stderr))
		return 1;
	calib_source_t source = calib_load(eeprom, &calib, &damaged, stderr);
	printf("source: %s\n", sources[source]);
	for (int ch = 0; ch < 2; ch++) {
		for (int hv = 0; hv < 2; hv++)
			printf("ADC CH%d %s: scale %.9e V, offset %+.6f V%s%s\n", ch + 1, hv ? "HV" : "LV",
				calib.adc[ch][hv].scale, calib.adc[ch][hv].offset,
				calib.own & (CALIB_OWN_ADC_SCALE(ch, hv) | CALIB_OWN_ADC_OFFSET(ch, hv)) ? ", own" : "",
				calib.hv[ch] == hv ? ", in use" : "");
		printf("DAC CH%d: scale %.6f, offset %+.6f V, limits %g V to %g V%s\n", ch + 1, calib.dac[ch].scale,
			calib.dac[ch].offset, calib.dac[ch].lower, calib.dac[ch].upper,
			calib.own & (CALIB_OWN_DAC_SCALE(ch) | CALIB_OWN_DAC_OFFSET(ch)) ? ", own" : "");
	}
	if (damaged || source == CALIB_SOURCE_IDEAL) {
		fprintf(stderr, "%s\n", damaged ? "DAQ record version 4 is damaged" : "no usable calibration record");
		return 1;
	}
	if (argc == 3) {
		calib_daq4Serialize(&calib, out);
		FILE *f = fopen(argv[2], "wbx");
		if (!f || fwrite(out, 1, sizeof(out), f) != sizeof(out) || fclose(f)) {
			fprintf(stderr, "%s: record not written\n", argv[2]);
			return 1;
		}
	}
	return 0;
}
