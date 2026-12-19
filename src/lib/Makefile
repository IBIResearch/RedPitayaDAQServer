all: rp-daq-lib.c rp-daq-lib.h calib_eeprom.c calib_eeprom.h
	mkdir -p ../../build/lib/
	gcc -lm -c -O3 -Wall -fpic -ftree-vectorize rp-daq-lib.c -o ../../build/lib/rp-daq-lib.o
	gcc -std=gnu99 -c -O3 -Wall -fpic calib_eeprom.c -o ../../build/lib/calib_eeprom.o
	gcc -lm -O3 -shared -o ../../build/lib/librp-daq.so ../../build/lib/rp-daq-lib.o ../../build/lib/calib_eeprom.o -lm
	export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:./
