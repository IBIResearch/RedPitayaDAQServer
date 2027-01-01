#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include <stdbool.h>
#include <unistd.h>
#include <signal.h>
#include <fcntl.h>
#include <math.h>
#include <sys/mman.h>
#include <sys/types.h>
#include <sys/ioctl.h>
#include <sys/wait.h>
#include <sys/socket.h> /* for socket(), connect(), send(), and recv() */
#include <arpa/inet.h>  /* for sockaddr_in and inet_addr() */
#include <time.h>
#include <limits.h>
#include "rp-daq-lib.h"

#ifndef MAX
#define MAX(a, b) ((a) > (b) ? (a) : (b))
#endif

bool verbose = false;

int mmapfd;
volatile uint32_t *slcr, *axi_hp0;
void *pdm_sts, *reset_sts, *cfg, *ram, *dio_sts;
uint32_t *counter_trigger_cfg;
uint32_t *counter_trigger_sts;
uint16_t *pdm_cfg;
uint64_t *adc_sts, *dac_cfg;
uint32_t *awg_0_cfg, *awg_1_cfg;
uint32_t *version_sts;
volatile uint32_t *ctrl_cfg;
volatile uint32_t *clk_guard;
static bool clockGuardPresent = false;
static volatile uint32_t *amplitudeWord(int channel, int component);
static float awgWaveform[2][AWG_BUFF_SIZE];
static int awgSignalType[2];
static int writeAWG(const float *values, int channel);
static int setAWGSignalType(int signal_type, int channel);
static uint32_t cachedImageVersion = 0;
volatile int32_t *xadc;

// static const uint32_t ANALOG_OUT_MASK            = 0xFF;
// static const uint32_t ANALOG_OUT_BITS            = 16;
// static const uint32_t ANALOG_IN_MASK             = 0xFFF;

static const float    ANALOG_IN_MAX_VAL          = 7.0;
static const float    ANALOG_IN_MIN_VAL          = 0.0;
static const uint32_t ANALOG_IN_MAX_VAL_INTEGER  = 0xFFF;
// static const float    ANALOG_OUT_MAX_VAL         = 1.8;
// static const float    ANALOG_OUT_MIN_VAL         = 0.0;
// static const uint32_t ANALOG_OUT_MAX_VAL_INTEGER = 156;

// Cached parameter values.
static calib_daq_t calib;
static calib_source_t calibSource;
static bool calibDamaged;
static double dacFullScale = 0; // V into high impedance, 0 if the board model is not known
static int outputLoad[2] = {LOAD_HIGH_Z, LOAD_HIGH_Z};
static void loadInputFilter(int channel);
static uint32_t getLeadInCycles();
static bool leadIn = false;
static uint32_t leadInValue = 0;

double getCalibDACOffset(int channel) {
	if (channel == 0 || channel == 1)
		return calib.dac[channel].offset;
	else
		return 0;
}

double getCalibDACScale(int channel, bool isPDM) {
	if (isPDM || channel >= 2) 
		return 1.0;
	else if (channel >= 0)
		return calib.dac[channel].scale;
	else
		return 0.0;
}

// DAC full scale fraction per volt at the load. A 50 Ohm load halves the voltage of the
// output of a Gen 2 board. Calibration and limits stay in volts into high impedance.
double getDACScale(int channel) {
	double factor = (channel == 0 || channel == 1) && outputLoad[channel] == LOAD_50_OHM ? 2.0 : 1.0;
	return factor * getCalibDACScale(channel, false);
}

int getOutputLoad(int channel) {
	return channel == 0 || channel == 1 ? outputLoad[channel] : INVALID_CHANNEL;
}

int setOutputLoad(int channel, int load) {
	if (channel < 0 || channel > 1)
		return INVALID_CHANNEL;
	if (load == LOAD_50_OHM && dacFullScale != 2.0)
		return LOAD_NOT_SUPPORTED; // only the outputs of Gen 2 boards are specified for both loads
	if (load == outputLoad[channel])
		return 0;
	// The registers hold values for the old load
	calib_apply();
	outputLoad[channel] = load;
	return 0;
}

// For a new client. Does not touch the registers, so an output that is still on continues.
void resetOutputLoad() {
	outputLoad[0] = outputLoad[1] = LOAD_HIGH_Z;
}

// Init stuff

uint32_t getFPGAId() {
	// Refer to "Register PSS_IDCODE Details" on page 1607 in https://www.xilinx.com/support/documentation/user_guides/ug585-Zynq-7000-TRM.pdf
	uint32_t id = (slcr[332] >> 12) & 0x1f;
	return id;
}

bool isZynq7010() {
	return (getFPGAId() == 0x02);
}

bool isZynq7015() {
	return (getFPGAId() == 0x1b);
}

bool isZynq7020() {
	return (getFPGAId() == 0x07);
}

bool isZynq7030() {
	return (getFPGAId() == 0x0c);
}

bool isZynq7045() {
	return (getFPGAId() == 0x11);
}


// Bits 15:0 of the version register hold the image version, bit 24 marks an image
// with the clock guard. Without PL clock the guard answers every read with
// CLOCK_GUARD_POISON; the last version read with clock is returned then. Without clock since
// the start of the server it is not known, but only images from 12 on have the guard.
uint32_t getFPGAImageVersion() {
	uint32_t raw = *version_sts;
	if (raw == CLOCK_GUARD_POISON)
		return MAX(cachedImageVersion, FIRST_IMAGE_WITH_CLOCK_GUARD);
	cachedImageVersion = raw & 0xFFFF;
	return cachedImageVersion;
}

bool hasClockGuard() {
	return clockGuardPresent;
}

// Clock guard register window at 0x4000A000, readable without PL clock:
// word 0 status, word 1 counters, word 2 control (write bit 4 clears the sticky
// status bits and counters).
uint32_t getClockStatus() {
	return clockGuardPresent ? clk_guard[0] : 0;
}

uint32_t getClockCounters() {
	return clockGuardPresent ? clk_guard[1] : 0;
}

// PL clock locked and running, PL side of the AXI bus out of reset. Images
// without the clock guard cannot tell; they are assumed to have the clock.
bool isPLClockOK() {
	if (!clockGuardPresent)
		return true;
	return (clk_guard[0] & CLOCK_STATUS_LINK_OK) != 0;
}

bool waitForPLClock(int timeoutMs) {
	for (int i = 0; i < timeoutMs; i++) {
		if (isPLClockOK())
			return true;
		usleep(1000);
	}
	return isPLClockOK();
}

// Sticky: the PL registers were reset after a loss of the PL clock since the
// last clearClockStatus(), so the configuration is lost.
bool isPLConfigLost() {
	if (!clockGuardPresent)
		return false;
	return (clk_guard[0] & CLOCK_STATUS_CONFIG_LOST) != 0;
}

void clearClockStatus() {
	if (clockGuardPresent)
		clk_guard[2] = clk_guard[2] | CLOCK_CTRL_CLEAR;
}

// Resets both MMCMs (control bit 0) and waits up to 200 ms for the PL clock.
int resetPLClock() {
	if (!clockGuardPresent)
		return INVALID_MODE;
	uint32_t ctrl = clk_guard[2];
	clk_guard[2] = ctrl | 0x1;
	usleep(100);
	clk_guard[2] = ctrl & ~0x1u;
	return waitForPLClock(200) ? 0 : PL_CLOCK_MISSING;
}

// Enables the FPGA clock FCLK<n> through the devcfg driver and, with rate > 0, sets its
// frequency in Hz. Linux stops unused FPGA clocks unless the devicetree has fclk-enable set.
static int enableFCLK(int n, long rate) {
	char path[64];
	snprintf(path, sizeof(path), "/sys/class/fclk/fclk%d/enable", n);
	FILE *f = fopen(path, "w");
	if (f == NULL) {
		FILE *e = fopen("/sys/bus/platform/devices/f8007000.devcfg/fclk_export", "w");
		if (e != NULL) {
			fprintf(e, "fclk%d", n);
			fclose(e);
		}
		f = fopen(path, "w");
	}
	if (f == NULL) {
		printf("Could not enable FCLK%d (%s)\n", n, path);
		return -1;
	}
	if (rate > 0) {
		char ratePath[64];
		snprintf(ratePath, sizeof(ratePath), "/sys/class/fclk/fclk%d/set_rate", n);
		long actual = 0;
		FILE *r = fopen(ratePath, "w");
		if (r != NULL) {
			fprintf(r, "%ld", rate);
			fclose(r);
			r = fopen(ratePath, "r");
		}
		if (r != NULL) {
			if (fscanf(r, "%ld", &actual) != 1)
				actual = 0;
			fclose(r);
		}
		// The driver takes the next frequency it can reach without an error
		if (labs(actual - rate) > rate / 10000) {
			printf("Could not set FCLK%d to %ld Hz (is %ld Hz)\n", n, rate, actual);
			fclose(f);
			return -1;
		}
	}
	int written = fprintf(f, "1");
	if (fclose(f) != 0 || written != 1) {
		printf("Could not enable FCLK%d\n", n);
		return -1;
	}
	return 0;
}

// FCLK0 clocks the clock guard and GP0/GP1; without it every PL access hangs, so it is
// enabled before the image is loaded.
int enableFCLK0() {
	return enableFCLK(0, 0);
}

// Role of the board: PRIMARY runs on its own ADC clock, SECONDARY on the SATA clock and
// takes the trigger from SATA, STANDALONE is a board modified as a secondary that runs
// without SATA clock on FCLK1.
int getBoardRole() {
	uint32_t status = getClockStatus();
	if (!clockGuardPresent || (status & CLOCK_STATUS_OWN_CLOCK))
		return ROLE_PRIMARY;
	return (status & CLOCK_STATUS_STANDALONE) ? ROLE_STANDALONE : ROLE_SECONDARY;
}

// Returns ROLE_UNCHANGED if the board has the role and its clock already. Otherwise the
// clock source is switched with both MMCMs in reset, which resets all PL registers; 0 means
// that the new clock runs and initDefaults() is needed. Without clock the board keeps the
// new role, and the clock supervisor goes on trying to lock.
int setBoardRole(int role) {
	if (!clockGuardPresent)
		return INVALID_IMAGE;
	if (role != ROLE_PRIMARY && role != ROLE_SECONDARY && role != ROLE_STANDALONE)
		return INVALID_VALUE;
	if (role != ROLE_SECONDARY && (clk_guard[0] & CLOCK_STATUS_DIO0_N))
		return ROLE_FORCED_BY_PIN;

	uint32_t ctrl = (clk_guard[2] & CLOCK_CTRL_AUTO_RELOCK) | ((uint32_t) role << CLOCK_CTRL_ROLE_SHIFT);
	if (getBoardRole() == role && isPLClockOK()) {
		// Keeps the role also when it came from DIO0_N
		clk_guard[2] = ctrl;
		return ROLE_UNCHANGED;
	}
	if (role == ROLE_STANDALONE && enableFCLK(1, BASE_FREQUENCY) != 0)
		return NO_CLOCK;

	clk_guard[2] = ctrl | CLOCK_CTRL_RELATCH;
	usleep(200);
	clk_guard[2] = ctrl;
	// Images without the role bits drop them
	if (clk_guard[2] != ctrl)
		return INVALID_IMAGE;
	usleep(1000);
	if (getBoardRole() != role)
		return INVALID_MODE;
	return waitForPLClock(200) ? 0 : NO_CLOCK;
}

uint32_t getServerVersion() {
	return 12;
}


// Whether the FPGA is configured. Writing a damaged bitfile to /dev/xdevcfg reports no error,
// and every PL access hangs the board then.
static bool isPLConfigured() {
	FILE *fp = fopen("/sys/bus/platform/devices/f8007000.devcfg/prog_done", "r");
	if (!fp)
		return false;
	int done = fgetc(fp);
	fclose(fp);
	return done == '1';
}

// Returns 0 when the image is in the FPGA, -1 when that failed.
int loadBitstream() {
	if(!access("/tmp/bitstreamLoaded", F_OK )){
		printf("Bitfile already loaded\n");
	} else {
		printf("Load Bitfile\n");
		int catResult = 0;

		if(isZynq7020()) {
			printf("loading bitstream /root/apps/RedPitayaDAQServer/bitfiles/daq_xc7z020clg400-1.bit\n");
			catResult = system("cat /root/apps/RedPitayaDAQServer/bitfiles/daq_xc7z020clg400-1.bit > /dev/xdevcfg");
		}
		else {
			printf("loading bitstream /root/apps/RedPitayaDAQServer/bitfiles/daq_xc7z010clg400-1.bit\n");
			catResult = system("cat /root/apps/RedPitayaDAQServer/bitfiles/daq_xc7z010clg400-1.bit > /dev/xdevcfg");
		}
		

		// system() returns the exit status of the shell
		if(catResult == -1 || !WIFEXITED(catResult) || WEXITSTATUS(catResult) != 0) {
			printf("Error while writing the image to the FPGA (status %d).\n", catResult);
			return -1;
		}
		if (!isPLConfigured()) {
			printf("The FPGA is not configured after loading the image, the bitfile is damaged.\n");
			return -1;
		}
		printf("Bitstream loaded\n");

		FILE* fp = fopen("/tmp/bitstreamLoaded", "a");
		int writeResult = fprintf(fp, "loaded \n");

		if(writeResult <= -1) {
			printf("Error while writing to the status file.\n");
		}

		fclose(fp);
	}
	return 0;
}

int init() {
	// Open memory
	if((mmapfd = open("/dev/mem", O_RDWR|O_SYNC)) < 0) {
		perror("open");
		return 1;
	}

	// Map memory; the image is loaded before any PL register is mapped. The clock
	// guard and GP0/GP1 run on FCLK0, so no PL access is made without it.
	slcr = mmap(NULL, sysconf(_SC_PAGESIZE), PROT_READ|PROT_WRITE, MAP_SHARED, mmapfd, 0xF8000000);
	if(enableFCLK0() != 0 || loadBitstream() != 0) {
		munmap((void *) slcr, sysconf(_SC_PAGESIZE));
		close(mmapfd);
		return 1;
	}
	axi_hp0 = mmap(NULL, sysconf(_SC_PAGESIZE), PROT_READ|PROT_WRITE, MAP_SHARED, mmapfd, 0xF8008000);
	dac_cfg = mmap(NULL, sysconf(_SC_PAGESIZE), PROT_READ|PROT_WRITE, MAP_SHARED, mmapfd, 0x40000000);
	adc_sts = mmap(NULL, sysconf(_SC_PAGESIZE), PROT_READ|PROT_WRITE, MAP_SHARED, mmapfd, 0x40001000);
	pdm_cfg = mmap(NULL, 8*sizeof(uint16_t)*PDM_BUFF_SIZE, PROT_READ|PROT_WRITE, MAP_SHARED, mmapfd, 0x80000000);
	pdm_sts = mmap(NULL, sysconf(_SC_PAGESIZE), PROT_READ|PROT_WRITE, MAP_SHARED, mmapfd, 0x40003000);
	reset_sts = mmap(NULL, sysconf(_SC_PAGESIZE), PROT_READ|PROT_WRITE, MAP_SHARED, mmapfd, 0x40005000);
	dio_sts = mmap(NULL, sysconf(_SC_PAGESIZE), PROT_READ|PROT_WRITE, MAP_SHARED, mmapfd, 0x40006000);
	counter_trigger_cfg = mmap(NULL, sysconf(_SC_PAGESIZE), PROT_READ|PROT_WRITE, MAP_SHARED, mmapfd, 0x40008000);
	counter_trigger_sts = mmap(NULL, sysconf(_SC_PAGESIZE), PROT_READ|PROT_WRITE, MAP_SHARED, mmapfd, 0x40007000);
	cfg = mmap(NULL, sysconf(_SC_PAGESIZE), PROT_READ|PROT_WRITE, MAP_SHARED, mmapfd, 0x40004000);
	ram = mmap(NULL, sizeof(int32_t)*ADC_BUFF_SIZE, PROT_READ|PROT_WRITE, MAP_SHARED, mmapfd, ADC_BUFF_MEM_ADDRESS);
	xadc = mmap(NULL, 16*sysconf(_SC_PAGESIZE), PROT_READ|PROT_WRITE, MAP_SHARED, mmapfd, 0x40010000);
	awg_0_cfg = mmap(NULL, AWG_BUFF_SIZE*sizeof(uint32_t)/2, PROT_READ|PROT_WRITE, MAP_SHARED, mmapfd, 0x80020000);
	awg_1_cfg = mmap(NULL, AWG_BUFF_SIZE*sizeof(uint32_t)/2, PROT_READ|PROT_WRITE, MAP_SHARED, mmapfd, 0x80028000);
	version_sts  = mmap(NULL, sysconf(_SC_PAGESIZE), PROT_READ|PROT_WRITE, MAP_SHARED, mmapfd, 0x40009000);
	ctrl_cfg = mmap(NULL, sysconf(_SC_PAGESIZE), PROT_READ|PROT_WRITE, MAP_SHARED, mmapfd, 0x40002000);
	clk_guard = mmap(NULL, sysconf(_SC_PAGESIZE), PROT_READ|PROT_WRITE, MAP_SHARED, mmapfd, 0x4000A000);

	// Release the PL resets (FCLK_RESET0_N) and set the HP0 bus width to 64 bits
	slcr[2] = 0xDF0D;
	slcr[144] = 0;
	axi_hp0[0] &= ~1;
	axi_hp0[5] &= ~1;

	// With the clock guard this read is answered also without PL clock (secondary
	// board without SATA clock); on images without it, it would hang then.
	uint32_t versionRaw = *version_sts;
	clockGuardPresent = (versionRaw == CLOCK_GUARD_POISON) || ((versionRaw & IMAGE_FEATURE_CLOCK_GUARD) != 0);
	if (clockGuardPresent && !waitForPLClock(2000)) {
		printf("PL clock missing (clock status 0x%08x), PL defaults not applied\n", getClockStatus());
		calib_Init();
		return PL_CLOCK_MISSING;
	}
	printf("FPGA Image Version %u\n", getFPGAImageVersion());
	printf("Server Version %u\n", getServerVersion());

	calib_Init(); // Load calibration from EEPROM

	initDefaults();
	clearClockStatus();
	return 0;
}

// Default PL configuration, also applied after the PL registers were reset by a
// loss of the PL clock.
void initDefaults() {
	calib_apply();

	// Explicitly set default values
	setDecimation(16);
	printf("Decimation = %d \n", getDecimation());
	setDACMode(DAC_MODE_STANDARD);
	// The control thread of the server feeds the watchdog in every pass (at most
	// about 1 ms apart); the timeout leaves room for scheduling delays.
	setWatchdogTimeout(DEFAULT_WATCHDOG_TIMEOUT);
	setWatchdogAlive(OFF);
	setInstantResetForwarding(OFF);
	setTriggerWait(0);
	setLeadIn(ON);
	setDACInterval(1);
	setWatchdogMode(ON);
	clearStatusFlags();

	// Sine components without chirp and complex amplitude
	for (int channel = 0; channel < 2; channel++) {
		for (int component = 0; component < 3; component++) {
			setChirpRate(0, channel, component);
			setChirpEnd(0, channel, component);
			amplitudeWord(channel, component)[0] &= ~(1u << 16);
			amplitudeWord(channel, component)[1] = 0;
		}
	}

	// Input filter on, coefficients from the calibration
	for (int channel = 0; channel < 2; channel++) {
		loadInputFilter(channel);
		setInputFilterEnabled(channel, ON);
	}
	setRAMWriterMode(ADC_MODE_TRIGGERED);
	setFIREnabled(ON);
	setMasterTrigger(OFF);
	setInstantResetMode(OFF);
	setCounterSamplesPerStep(0);

	stopTxImmediately();
	for (int channel = 0; channel < 2; channel++) {
		setSignalType(SIGNAL_TYPE_SINE, channel, 3);
	}

	setPhase(0, 0, 0);
	setPhase(0, 0, 1);
	setPhase(0, 0, 2);
	setPhase(0, 0, 3);
	setPhase(0, 1, 0);
	setPhase(0, 1, 1);
	setPhase(0, 1, 2);
	setPhase(0, 1, 3);

	setOffset(0, 0);
	setOffset(0, 1);
}

// fast DAC

uint16_t getAmplitude(int channel, int component) {
	if(channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}

	if(component < 0 || component > 3) {
		return INVALID_COMPONENT;
	}

	uint64_t register_value = *(dac_cfg + COMPONENT_START_OFFSET + AMPLITUDE_OFFSET + COMPONENT_OFFSET*component + CHANNEL_OFFSET*channel);
	uint16_t amplitude = (uint16_t)(register_value >> 48);
	return amplitude;
}

// Chirp of the sine components 0..2 (image 12): the phase increment grows by
// rate*t, t in clock cycles since the start of the waveform (trigger or resync
// of the sequence step). Words 11..22 of the configuration register at
// 0x40002000 hold rate and end of the components 0..2 of channel 0, then channel 1.
// The rate is a signed fixed-point number with 12 fractional bits in phase-increment LSB per
// clock cycle; one LSB of the phase increment per cycle is BASE_FREQUENCY^2/2^48 Hz/s.
// The end is the frequency in units of BASE_FREQUENCY/2^32, 0: no end.
#define CHIRP_FRACTION_BITS 12

static volatile uint32_t *chirpWords(int channel, int component) {
	return ctrl_cfg + 11 + 2*(3*channel + component);
}

int setChirpRate(double rate, int channel, int component) {
	if (channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}
	if (component < 0 || component > 2) {
		return INVALID_COMPONENT;
	}
	double k = rate * pow(2, 48 + CHIRP_FRACTION_BITS) / ((double) BASE_FREQUENCY * BASE_FREQUENCY);
	if (!(k >= (double) INT32_MIN && k <= (double) INT32_MAX)) {
		return INVALID_VALUE;
	}
	chirpWords(channel, component)[0] = (uint32_t)(int32_t) round(k);
	return 0;
}

double getChirpRate(int channel, int component) {
	if (channel < 0 || channel > 1 || component < 0 || component > 2) {
		return NAN;
	}
	int32_t k = (int32_t) chirpWords(channel, component)[0];
	return k * ((double) BASE_FREQUENCY * BASE_FREQUENCY) / pow(2, 48 + CHIRP_FRACTION_BITS);
}

// Frequency in Hz at which the chirp stops and stays until the waveform restarts, 0: no end.
int setChirpEnd(double frequency, int channel, int component) {
	if (channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}
	if (component < 0 || component > 2) {
		return INVALID_COMPONENT;
	}
	if (!(frequency >= 0 && frequency < BASE_FREQUENCY / 2.0)) {
		return INVALID_VALUE;
	}
	uint32_t end = (uint32_t) round(frequency * pow(2, 32) / BASE_FREQUENCY);
	if (frequency > 0 && end == 0) {
		return INVALID_VALUE;
	}
	chirpWords(channel, component)[1] = end;
	return 0;
}

double getChirpEnd(int channel, int component) {
	if (channel < 0 || channel > 1 || component < 0 || component > 2) {
		return NAN;
	}
	return chirpWords(channel, component)[1] * ((double) BASE_FREQUENCY / pow(2, 32));
}

// Complex amplitude of a sine component (image 12). The 64-bit amplitude word of a component holds
// the amplitude in bits 63:48, q in bits 47:32, the mode (iq_mode in the FPGA) in bit 16 and the
// signal type in bits 15:0. With the mode on the component outputs i*sine + q*cosine of its DDS
// phase, with i the amplitude field read as signed at half the amplitude scale; i and q are in the
// upper 32-bit word and change together with one write.
// The reference defines the complex amplitude c of this output:
//   sine:   |c| sin(phase + arg c), c = i + jq
//   cosine: |c| cos(phase + arg c), c = q - ji
static bool cosineReference[2][3];

static volatile uint32_t *amplitudeWord(int channel, int component) {
	return (volatile uint32_t *)(dac_cfg + COMPONENT_START_OFFSET + AMPLITUDE_OFFSET + COMPONENT_OFFSET*component + CHANNEL_OFFSET*channel);
}

int getComplexAmplitudeMode(int channel, int component) {
	if (channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}
	if (component < 0 || component > 2) {
		return INVALID_COMPONENT;
	}
	if (((amplitudeWord(channel, component)[0] >> 16) & 1) == 0) {
		return COMPLEX_AMPLITUDE_OFF;
	}
	return cosineReference[channel][component] ? COMPLEX_AMPLITUDE_COSINE : COMPLEX_AMPLITUDE_SINE;
}

// The H-bridge signals of channel 0 are on DIO7_P and DIO7_N (bits 0 and 1), those of channel 1
// on DIO6_P and DIO6_N (bits 2 and 3). Their pulse width is the amplitude field of component 0,
// which holds the signed i with a complex amplitude.
static bool isHBridgeOn(int channel) {
	return (*((uint8_t *)(cfg + 11)) >> (2*channel)) & 0x3;
}

// Phase in 0...2 pi of the output as a sine, with the mode on
static double complexAmplitudePhase(int channel, int component) {
	uint32_t upper = amplitudeWord(channel, component)[1];
	double phase = atan2((int16_t)(upper & 0xFFFF), (int16_t)(upper >> 16));
	return (phase < 0) ? phase + 2*M_PI : phase;
}

// Switching keeps the signal, but takes several register writes, so the output should be off. With the
// mode on, i and q hold amplitude and phase, and the phase offset of the DDS is 0, so c alone defines
// the signal. Between the references only the meaning of c changes.
int setComplexAmplitudeMode(int mode, int channel, int component) {
	int current = getComplexAmplitudeMode(channel, component);
	if (current < 0) {
		return current;
	}
	if (mode != COMPLEX_AMPLITUDE_OFF && mode != COMPLEX_AMPLITUDE_SINE && mode != COMPLEX_AMPLITUDE_COSINE) {
		return INVALID_VALUE;
	}
	volatile uint32_t *word = amplitudeWord(channel, component);
	uint16_t field = word[1] >> 16;
	int16_t q = (int16_t)(word[1] & 0xFFFF);
	if (current == COMPLEX_AMPLITUDE_OFF && mode != COMPLEX_AMPLITUDE_OFF) {
		if (isHBridgeOn(channel)) {
			return COMPLEX_AMPLITUDE_WITH_HBRIDGE;
		}
		// q always weights the cosine, so the output is c times the signal only for a sine
		if (getSignalType(channel, component) != SIGNAL_TYPE_SINE) {
			return COMPLEX_AMPLITUDE_NEEDS_SINE;
		}
		double phase = getPhase(channel, component);
		int16_t i = (int16_t) round((field >> 1) * cos(phase));
		q = (int16_t) round((field >> 1) * sin(phase));
		setPhase(0, channel, component);
		word[1] = (uint32_t)(uint16_t) i << 16 | (uint16_t) q;
		word[0] |= (1u << 16);
	} else if (current != COMPLEX_AMPLITUDE_OFF && mode == COMPLEX_AMPLITUDE_OFF) {
		double amplitude = round(2.0 * hypot((int16_t) field, q));
		if (amplitude > UINT16_MAX) {
			return INVALID_VALUE;
		}
		double phase = complexAmplitudePhase(channel, component);
		word[0] &= ~(1u << 16);
		setPhase(phase, channel, component);
		word[1] = (uint32_t) amplitude << 16;
	}
	cosineReference[channel][component] = (mode == COMPLEX_AMPLITUDE_COSINE);
	return 0;
}

// Real and imaginary part in volts at the output (calibrated like setAmplitudeVolt); the absolute
// value must not exceed 1 V. Only with the mode on.
int setComplexAmplitudeVolt(double re, double im, int channel, int component) {
	int mode = getComplexAmplitudeMode(channel, component);
	if (mode < 0) {
		return mode;
	}
	if (mode == COMPLEX_AMPLITUDE_OFF) {
		return WRONG_COMPLEX_AMPLITUDE_MODE;
	}
	if (!(sqrt(re*re + im*im) <= 1.0)) {
		return INVALID_VALUE;
	}
	double i = (mode == COMPLEX_AMPLITUDE_COSINE) ? -im : re;
	double q = (mode == COMPLEX_AMPLITUDE_COSINE) ? re : im;
	double scale = DAC_BASESCALE * getDACScale(channel);
	double iField = round(i * scale), qField = round(q * scale);
	if (iField < -32768 || iField > 32767 || qField < -32768 || qField > 32767) {
		return INVALID_VALUE;
	}
	amplitudeWord(channel, component)[1] = ((uint32_t)(uint16_t)(int16_t) iField << 16) | (uint16_t)(int16_t) qField;
	return 0;
}

// c[0] is the real, c[1] the imaginary part.
int getComplexAmplitudeVolt(double *c, int channel, int component) {
	int mode = getComplexAmplitudeMode(channel, component);
	if (mode < 0) {
		return mode;
	}
	if (mode == COMPLEX_AMPLITUDE_OFF) {
		return WRONG_COMPLEX_AMPLITUDE_MODE;
	}
	uint32_t upper = amplitudeWord(channel, component)[1];
	double scale = DAC_BASESCALE * getDACScale(channel);
	double i = (int16_t)(upper >> 16) / scale;
	double q = (int16_t)(upper & 0xFFFF) / scale;
	c[0] = (mode == COMPLEX_AMPLITUDE_COSINE) ? q : i;
	c[1] = (mode == COMPLEX_AMPLITUDE_COSINE) ? -i : q;
	return 0;
}

double getAmplitudeVolt(int channel, int component) {
	if (getComplexAmplitudeMode(channel, component) > COMPLEX_AMPLITUDE_OFF) {
		double c[2];
		getComplexAmplitudeVolt(c, channel, component);
		return hypot(c[0], c[1]);
	}
	return getAmplitude(channel, component) / DAC_BASESCALE / getDACScale(channel) / 2.0;
}

int setAmplitudeVolt(double amplitude, int channel, int component) {
	double scaledAmplitude = amplitude*DAC_BASESCALE*getDACScale(channel)*2.0; // The factor of two is corrected in the FPGA, but allows more discrete amplitude values
	if (scaledAmplitude < 0 || scaledAmplitude > 2.0*DAC_BASESCALE){
		return INVALID_VALUE;
	}
	return setAmplitude((uint16_t)(scaledAmplitude), channel, component);
}

// With a complex amplitude the amplitude field holds i; use setComplexAmplitudeVolt then.
int setAmplitude(uint16_t amplitude, int channel, int component) {

	if(channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}

	if(component < 0 || component > 3) {
		return INVALID_COMPONENT;
	}

	if(component < 3 && getComplexAmplitudeMode(channel, component) != COMPLEX_AMPLITUDE_OFF) {
		return WRONG_COMPLEX_AMPLITUDE_MODE;
	}

	uint64_t register_value = *(dac_cfg + COMPONENT_START_OFFSET + AMPLITUDE_OFFSET + COMPONENT_OFFSET*component + CHANNEL_OFFSET*channel);
	register_value = (register_value & MASK_LOWER_48) | ((((uint64_t) amplitude) << 48) & ~MASK_LOWER_48);
	*(dac_cfg + COMPONENT_START_OFFSET + AMPLITUDE_OFFSET + COMPONENT_OFFSET*component + CHANNEL_OFFSET*channel) = register_value;

	return 0;
}

int16_t getOffset(int channel) {
	if(channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}

	uint64_t register_value = *(dac_cfg + CHANNEL_OFFSET*channel);
	int16_t offset = (int16_t)(register_value >> 48);

	return offset;
}

int setOffsetVolt(double offset, int channel) {

	double scaledOffset = offset*DAC_BASESCALE*getDACScale(channel);
	if (scaledOffset < -DAC_BASESCALE || scaledOffset > DAC_BASESCALE){
		return INVALID_VALUE;
	}
	return setOffset((int16_t)scaledOffset, channel);
}

int setOffset(int16_t offset, int channel) {

	if(channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}

	uint64_t register_value = *(dac_cfg + CHANNEL_OFFSET*channel);
	register_value = (register_value & MASK_LOWER_48) | ((((int64_t) offset) << 48) & ~MASK_LOWER_48);

	*(dac_cfg + CHANNEL_OFFSET*channel) = register_value;

	return 0;
}

double getFrequency(int channel, int component) {
	if(channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}

	if(component < 0 || component > 3) {
		return INVALID_COMPONENT;
	}

	uint64_t register_value = *(dac_cfg + COMPONENT_START_OFFSET + FREQ_OFFSET + COMPONENT_OFFSET*component + CHANNEL_OFFSET*channel) & MASK_LOWER_48;
	double frequency = -1;
	if(getDACMode() == DAC_MODE_STANDARD) {
		// Calculate frequency from phase increment
		frequency = register_value*((double)BASE_FREQUENCY)/pow(2, 48);
	} else {
		// TODO AWG
	}

	return frequency;
}

int setFrequency(double frequency, int channel, int component)
{
	if(frequency < 0.03 || frequency >= ((double)BASE_FREQUENCY)) {
		return INVALID_VALUE;
	}

	if(channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}

	if(component < 0 || component > 3) {
		return INVALID_COMPONENT;
	}

	if(getDACMode() == DAC_MODE_STANDARD) {
		// Calculate phase increment
		uint64_t phase_increment = (uint64_t)round(frequency*pow(2, 48)/((double)BASE_FREQUENCY));

		if(verbose) {
			printf("Phase_increment for frequency %f Hz is %08llx.\n", frequency, phase_increment);
		}

		uint64_t register_value = *(dac_cfg + COMPONENT_START_OFFSET + FREQ_OFFSET + COMPONENT_OFFSET*component + CHANNEL_OFFSET*channel);
		register_value = (register_value & ~MASK_LOWER_48) | ( phase_increment & MASK_LOWER_48);
		*(dac_cfg + COMPONENT_START_OFFSET + FREQ_OFFSET + COMPONENT_OFFSET*component + CHANNEL_OFFSET*channel) = register_value;

	} else {
		// TODO AWG
	}

	return 0;
}


double getPhase(int channel, int component)
{
	if(channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}

	if(component < 0 || component > 3) {
		return INVALID_COMPONENT;
	}

	if (component < 3 && getComplexAmplitudeMode(channel, component) != COMPLEX_AMPLITUDE_OFF) {
		return complexAmplitudePhase(channel, component);
	}

	// Get register value
	uint64_t register_value = *(dac_cfg + COMPONENT_START_OFFSET + PHASE_OFFSET + COMPONENT_OFFSET*component + CHANNEL_OFFSET*channel) & MASK_LOWER_48;
	double phase_factor = -1;
	if(getDACMode() == DAC_MODE_STANDARD) {
		// Calculate phase factor from phase offset
		phase_factor = register_value/pow(2, 48);
	} else {
		// TODO AWG
	}

	return phase_factor*2*M_PI;
}

int setPhase(double phase, int channel, int component)
{
	phase = fmod(phase, 2*M_PI);
	phase = (phase < 0) ? phase+2*M_PI : phase;

	double phase_factor = phase / (2*M_PI);

	if(channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}

	if(component < 0 || component > 3) {
		return INVALID_COMPONENT;
	}

	// With a complex amplitude the phase is part of it
	if (component < 3 && getComplexAmplitudeMode(channel, component) != COMPLEX_AMPLITUDE_OFF) {
		return WRONG_COMPLEX_AMPLITUDE_MODE;
	}

	if(getDACMode() == DAC_MODE_STANDARD) {
		// Calculate phase offset
		uint64_t phase_offset = (uint64_t)floor(phase_factor*pow(2, 48));

		if(verbose) {
			printf("phase_offset for %f*2*pi rad is %08llx.\n", phase_factor, phase_offset);
		}

		uint64_t register_value = *(dac_cfg + COMPONENT_START_OFFSET + PHASE_OFFSET + COMPONENT_OFFSET*component + CHANNEL_OFFSET*channel);
		register_value = (register_value & ~MASK_LOWER_48) | ( phase_offset & MASK_LOWER_48);
		*(dac_cfg + COMPONENT_START_OFFSET + PHASE_OFFSET + COMPONENT_OFFSET*component + CHANNEL_OFFSET*channel) = register_value;
		
	} else {
		// TODO AWG
	}

	return 0;
}

int setDACMode(int mode) {
	//if(mode == DAC_MODE_STANDARD) {
	//    *((uint32_t *)(cfg + 0)) &= ~8;
	//} else if(mode == DAC_MODE_AWG) {
	// TODO AWG
	//*((uint32_t *)(cfg + 0)) |= 8;
	//} else {
	//    return -1;
	//}

	return 0;
}

int getDACMode() {
	return DAC_MODE_STANDARD;
	//uint32_t register_value = *((uint32_t *)(cfg + 0));
	//return ((register_value & 0x00000008) >> 3);
}

int setSignalType(int signal_type, int channel, int component) {
	if(channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}

	if(component == 3) {
		return setAWGSignalType(signal_type, channel);
	}

	if(component < 0 || component > 2) {
		return INVALID_COMPONENT;
	}

	if((signal_type != SIGNAL_TYPE_SINE)
			&& (signal_type != SIGNAL_TYPE_SQUARE)
			&& (signal_type != SIGNAL_TYPE_TRIANGLE)
			&& (signal_type != SIGNAL_TYPE_SAWTOOTH)) {
		return INVALID_VALUE;
	}
	if(signal_type != SIGNAL_TYPE_SINE && getComplexAmplitudeMode(channel, component) != COMPLEX_AMPLITUDE_OFF) {
		return COMPLEX_AMPLITUDE_NEEDS_SINE;
	}
	
	uint64_t register_value = *(dac_cfg + COMPONENT_START_OFFSET + COMPONENT_OFFSET*component + CHANNEL_OFFSET * channel);
	uint64_t mask = 0x000000000000ffff;
	register_value = (register_value & ~mask) | (signal_type & mask);
	*(dac_cfg + COMPONENT_START_OFFSET + COMPONENT_OFFSET*component + CHANNEL_OFFSET * channel) = register_value;

	return 0;
}

int getSignalType(int channel, int component) {
	if(channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}

	if(component == 3) {
		return awgSignalType[channel];
	}

	if(component < 0 || component > 2) {
		return INVALID_COMPONENT;
	}

	uint64_t register_value = *(dac_cfg + COMPONENT_START_OFFSET + COMPONENT_OFFSET*component + CHANNEL_OFFSET * channel);
	uint64_t mask = 0x000000000000ffff;
	int value = (int) (register_value & mask);
	return value;
}

int setCalibDACScale(float value, int channel) {
	if (channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}

	int16_t scale = (int16_t)(value*8191.0);
	if (scale < -8191 || scale >= 8192) {
		return INVALID_VALUE;
	}
	// Config scale is stored in first component freq
	uint64_t register_value = *(dac_cfg + COMPONENT_START_OFFSET + FREQ_OFFSET + COMPONENT_OFFSET*0 + CHANNEL_OFFSET*channel);
	register_value = (register_value & MASK_LOWER_48) | ((((int64_t) scale) << 48) & ~MASK_LOWER_48);
	*(dac_cfg + COMPONENT_START_OFFSET + FREQ_OFFSET + COMPONENT_OFFSET*0 + CHANNEL_OFFSET*channel) = register_value;
	return 0;
}

int setCalibDACOffset(float value, int channel) {
	if (channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}

	float scaledValue = value*DAC_BASESCALE*getCalibDACScale(channel,false);

	if (scaledValue < -DAC_BASESCALE || scaledValue > DAC_BASESCALE){
		return INVALID_VALUE;
	}

	int16_t offset = (int16_t)scaledValue;

	// Config offset is stored in first component phase
	uint64_t register_value = *(dac_cfg + COMPONENT_START_OFFSET + PHASE_OFFSET + COMPONENT_OFFSET*0 + CHANNEL_OFFSET*channel);
	register_value = (register_value & MASK_LOWER_48) | ((((int64_t) offset) << 48) & ~MASK_LOWER_48);
	*(dac_cfg + COMPONENT_START_OFFSET + PHASE_OFFSET + COMPONENT_OFFSET*0 + CHANNEL_OFFSET*channel) = register_value;
	return 0;
}

int setCalibDACLowerLimit(float value, int channel) {
	if (channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}
	
	float scaledValue = (value+getCalibDACOffset(channel))*DAC_BASESCALE*getCalibDACScale(channel,false) ; //todo check if + or -

	if (scaledValue < -DAC_BASESCALE){
		scaledValue = -DAC_BASESCALE;
	}
	else if (scaledValue>DAC_BASESCALE){
		scaledValue = DAC_BASESCALE;
	}
	
	
	int16_t limit = (int16_t)scaledValue;
	
	// Config lower limit is stored in second component freq
	uint64_t register_value = *(dac_cfg + COMPONENT_START_OFFSET + FREQ_OFFSET + COMPONENT_OFFSET*1 + CHANNEL_OFFSET*channel);
	register_value = (register_value & MASK_LOWER_48) | ((((int64_t) limit) << 48) & ~MASK_LOWER_48);
	*(dac_cfg + COMPONENT_START_OFFSET + FREQ_OFFSET + COMPONENT_OFFSET*1 + CHANNEL_OFFSET*channel) = register_value;
	return 0;
}


int setCalibDACUpperLimit(float value, int channel) {
	if (channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}
	
	float scaledValue = (value+getCalibDACOffset(channel))*DAC_BASESCALE*getCalibDACScale(channel,false); //todo check if + or -

	if (scaledValue < -DAC_BASESCALE){
		scaledValue = -DAC_BASESCALE;
	}
	else if (scaledValue>DAC_BASESCALE){
		scaledValue = DAC_BASESCALE;
	}
	
	int16_t limit = (int16_t)scaledValue;

	// Config upper limit is stored in second component phase
	uint64_t register_value = *(dac_cfg + COMPONENT_START_OFFSET + PHASE_OFFSET + COMPONENT_OFFSET*1 + CHANNEL_OFFSET*channel);
	register_value = (register_value & MASK_LOWER_48) | ((((int64_t) limit) << 48) & ~MASK_LOWER_48);
	*(dac_cfg + COMPONENT_START_OFFSET + PHASE_OFFSET + COMPONENT_OFFSET*1 + CHANNEL_OFFSET*channel) = register_value;
	return 0;
}

// Component 3 plays a table of one period, which the FPGA multiplies by the amplitude of the
// component like the sine of the other components. The table holds the samples (peak 1) with a peak
// of 2^14, the peak of that sine. On an error nothing is changed.
#define AWG_PEAK 16384.0
static int writeAWG(const float *values, int channel) {
	for (int i = 0; i < AWG_BUFF_SIZE; i++) {
		if (!(fabs(values[i]) <= 1.0)) {
			return INVALID_VALUE;
		}
	}
	uint32_t *awg_cfg = (channel == 0) ? awg_0_cfg : awg_1_cfg;
	for (int i = 0; i < AWG_BUFF_SIZE/2; i++) {
		// Without cast to uint the sign is mistakenly taken into account
		uint16_t lower = (uint16_t)(int16_t) lround(values[2*i] * AWG_PEAK);
		uint16_t upper = (uint16_t)(int16_t) lround(values[2*i+1] * AWG_PEAK);
		*(awg_cfg + i) = (uint32_t) upper << 16 | lower;
	}
	return 0;
}

int setArbitraryWaveform(const float *values, int channel) {
	if (channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}
	int result = writeAWG(values, channel);
	if (result < 0) {
		return result;
	}
	memcpy(awgWaveform[channel], values, sizeof(awgWaveform[channel]));
	awgSignalType[channel] = SIGNAL_TYPE_ARBITRARY;
	return 0;
}

const float *getArbitraryWaveform(int channel) {
	return (channel == 0 || channel == 1) ? awgWaveform[channel] : NULL;
}

// The same shapes as the sine components, with a peak of 1
static int setAWGSignalType(int signal_type, int channel) {
	float values[AWG_BUFF_SIZE];
	for (int i = 0; i < AWG_BUFF_SIZE; i++) {
		double x = (double) i / AWG_BUFF_SIZE;
		switch (signal_type) {
			case SIGNAL_TYPE_SINE:
				values[i] = sin(2*M_PI*x);
				break;
			case SIGNAL_TYPE_TRIANGLE:
				values[i] = (x < 0.25) ? 4*x : (x < 0.75) ? 2 - 4*x : 4*x - 4;
				break;
			case SIGNAL_TYPE_SAWTOOTH:
				values[i] = (x < 0.5) ? 2*x : 2*x - 2;
				break;
			default:
				return INVALID_VALUE;
		}
	}
	int result = setArbitraryWaveform(values, channel);
	if (result == 0) {
		awgSignalType[channel] = signal_type;
	}
	return result;
}


// Fast ADC

int setDecimation(uint16_t decimation) {
	if(!(decimation % 2 == 0)) {
		return INVALID_VALUE;
	}

	if(decimation < 8 || decimation > 8192) {
		return INVALID_VALUE;
	}
    
	uint16_t internalDecimation;
	if(getFIREnabled()) {
		// FIR Compensation filter also decimates by 2
		internalDecimation = decimation/2;
	} else {
        internalDecimation = decimation;
	}
	
	*((uint16_t *)(cfg + 2)) = internalDecimation;
	if (leadIn) {
		setLeadIn(ON);
	}
	return 0;
}

uint16_t getDecimation() {
	uint16_t value = *((uint16_t *)(cfg + 2));
	if(getFIREnabled()) {
		// FIR Compensation filter also decimates by 2
		return value*2;
	} else {
        return value;
	}	
}

// Digital delays of image 12 in clock cycles (8 ns), counted from the clock cycle in
// which the trigger state of the FPGA rises; the DAC and ADC chips and the analog
// stages are not included.
// DAC: the first sample of a sine component (at its phase offset) is at the DAC
// pins after DAC_DIGITAL_DELAY cycles and the lead-in.
// ADC: a signal at the ADC pins at cycle t appears at sample (t + delay)/D of the
// recorded data (write pointer 0 = first sample after the trigger), D the total
// decimation; the delay holds the group delays of CIC and FIR, the decimation
// phase of the FIR and the start of the filters. It does not depend on the input
// filter, whose bypass has the same delay.
// With a longer update interval the outputs hold each value, which is a delay of
// (interval - 1)/2 cycles on average.
double getDelayDAC() {
	return DAC_DIGITAL_DELAY + getLeadInCycles() + (getDACInterval() - 1) / 2.0;
}

// Clock cycles between two updates of both outputs: 1, 2, 4 or 8 (bits 4 and 5 of word 8
// of the configuration register at 0x40002000 hold the exponent).
int setDACInterval(int cycles) {
	for (uint32_t exponent = 0; exponent < 4; exponent++) {
		if (cycles == (1 << exponent)) {
			ctrl_cfg[8] = (ctrl_cfg[8] & ~(3u << 4)) | (exponent << 4);
			return 0;
		}
	}
	return INVALID_VALUE;
}

int getDACInterval() {
	return 1 << ((ctrl_cfg[8] >> 4) & 3);
}

double getDelayADC() {
	double D = getDecimation();
	return getFIREnabled() ? 24.75 * D - 52.5 : 3.0 * D - 52.5;
}

#define BIT_MASK(__TYPE__, __ONE_COUNT__) \
	((__TYPE__) (-((__ONE_COUNT__) != 0))) \
	& (((__TYPE__) -1) >> ((sizeof(__TYPE__) * CHAR_BIT) - (__ONE_COUNT__)))

uint32_t getWritePointer() {
	uint32_t val = getTotalWritePointer();
	uint32_t mask = BIT_MASK(uint64_t, ADC_BUFF_NUM_BITS); // Extract lower bits
	return val&mask;
}

uint32_t getInternalWritePointer(uint64_t wp) {
	uint32_t mask = BIT_MASK(uint64_t, ADC_BUFF_NUM_BITS+1); // Extract lower bits
	return wp&mask;
}

uint32_t getInternalPointerOverflows(uint64_t wp) {
	return wp >> (ADC_BUFF_NUM_BITS + 1);
}

uint32_t getWritePointerOverflows() {
	return getTotalWritePointer() >> ADC_BUFF_NUM_BITS; // Extract upper bits
}

// The 64-bit counter is read in two 32-bit accesses: read high, low, high and repeat until
// both high words agree, so a carry into the high word between the reads is not missed.
uint64_t getTotalWritePointer() {
	volatile uint32_t *words = (volatile uint32_t *) adc_sts;
	uint32_t hi, lo;
	do {
		hi = words[1];
		lo = words[0];
	} while (hi != words[1]);
	return ((uint64_t) hi << 32) | lo;
}

uint32_t getWritePointerDistance(uint32_t start_pos, uint32_t end_pos) {
	end_pos   = end_pos   % ADC_BUFF_SIZE;
	start_pos = start_pos % ADC_BUFF_SIZE;
	if (end_pos < start_pos)
		end_pos += ADC_BUFF_SIZE;
	return end_pos - start_pos + 1;
}

void readADCData(uint32_t wp, uint32_t size, uint32_t* buffer) {
	if(wp+size <= ADC_BUFF_SIZE) {

		memcpy(buffer, ram + sizeof(uint32_t)*wp, size*sizeof(uint32_t));

	} else {
		uint32_t size1 = ADC_BUFF_SIZE - wp;
		uint32_t size2 = size - size1;

		memcpy(buffer, ram + sizeof(uint32_t)*wp, size1*sizeof(uint32_t));
		memcpy(buffer+size1, ram, size2*sizeof(uint32_t));
	}
}

// Slow IO
int setEnableDACAll(int8_t value, int channel) {
	for(int i=0; i<PDM_BUFF_SIZE; i++) {
		setEnableDAC(value,channel,i);
	}
	return 0;
}

int setEnableDAC(int8_t value, int channel, int index) {

	if(value < 0 || value >= 2) {
		return INVALID_VALUE;
	}

	if(channel < 0 || channel >= SEQ_CHANNELS) {
		return INVALID_CHANNEL;
	}

	int bitpos = channel;
	int offset = 8 * index + 6;
	// The enable bits are in the 6-th slowDAC channel
	// clear the bit
	*((int16_t *)(pdm_cfg + offset)) &= ~(1u << bitpos);
	// set the bit
	*((int16_t *)(pdm_cfg + offset)) |= (value << bitpos);

	return 0;
}

int setResyncDACAll(int8_t value, int channel) {
	for(int i=0; i<PDM_BUFF_SIZE; i++) {
		setResyncDAC(value,channel,i);
	}
	return 0;
}

int setResyncDAC(int8_t value, int channel, int index) {
	if(channel < 0 || channel >= 2) {
		return INVALID_CHANNEL;
	}

	if (value < 0 || value >= 2)
		return INVALID_VALUE;

	int bitpos = 14;
	// Reset bits are in the 14th bit of the respective DAC channel -> 14 and 30
	int offset = 8 * index + channel;
	// clear the bit
	*((int16_t *)(pdm_cfg + offset)) &= ~(1u << bitpos);
	// set the bit
	*((int16_t *)(pdm_cfg + offset)) |= (value << bitpos);
	//printf("%d reset pdm\n", *((int16_t *)(pdm_cfg + 2*(0+4*index))));
	return 0;
}

int setResetDAC(int8_t value, int index) {
	if (value < 0 || value >= 2)
		return INVALID_VALUE;

	int bitpos = 14;
	// Reset bit is in the 1-th channel
	// clear the bit
	*((int16_t *)(pdm_cfg + 2*(0+4*index))) &= ~(1u << bitpos);
	// set the bit
	*((int16_t *)(pdm_cfg + 2*(0+4*index))) |= (value << bitpos);
	//printf("%d reset pdm\n", *((int16_t *)(pdm_cfg + 2*(0+4*index))));
	return 0;
}

int getRampDownDAC(int channel, int index) {
	if(channel < 0 || channel > 1) {
		return false;
	}
	int bitpos = 14 + channel * 1; // 14 or 15
	return (*((int16_t *)(pdm_cfg + 2*(2+4*index))) >> bitpos) & 1;
}

int setRampDownDACAll(int8_t value, int channel) {
	for(int i=0; i<PDM_BUFF_SIZE; i++) {
		setRampDownDAC(value,channel,i);
	}
	return 0;
}

int setRampDownDAC(int8_t value, int channel, int index) {
	if(value < 0 || value >= 2) {
		return INVALID_VALUE;
	}

	if(channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}

	int bitpos = channel; // 0 or 1
	// Ramp Down bit is in the 7th channel
	// clear the bit
	int offset = 8 * index + 7;
	*((int16_t *)(pdm_cfg + offset)) &= ~(1u << bitpos);
	// set the bit
	*((int16_t *)(pdm_cfg + offset)) |= (value << bitpos);
	return 0;
}

int setSequenceRegisterValue(uint64_t value, int index) {
	//printf("setSequenceRegisterValue: value=%llu index=%d \n", value, index);
	*(((uint64_t *)(pdm_cfg))+index) = value;
	return 0;
}

int setSequenceRegisterAllValues(uint64_t value) {
	for(int i=0; i<PDM_BUFF_SIZE; i++) {
		setSequenceRegisterValue(value,i);
	}
	return 0;
}

int setSequenceValue(int16_t value, int channel, int index) {
	//printf("setSequenceValue: value=%d channel=%d index=%d \n", value, channel, index);

	//if(value < 0 || value >= 2048) {
	/*if( value >= 8192) {
	  return -1;
	  }*/

	if(channel < 0 || channel >= SEQ_CHANNELS) {
		return INVALID_CHANNEL;
	}

	//printf("%p   %p   %d \n", (void*)pdm_cfg, (void*)((uint16_t *)(pdm_cfg+2*(channel+4*index))), 2*(channel+4*index) );
	int offset = 8 * index + channel;
	//int16_t temp = *((int16_t *)(pdm_cfg + offset)); 
	*((int16_t *)(pdm_cfg + offset)) = value;
	
	return 0;
}

int setSequenceAllValues(int16_t value, int channel) {
	for(int i=0; i<PDM_BUFF_SIZE; i++) {
		setSequenceValue(value, channel, i);
	}
	return 0;
}

int setSequenceValueVolt(float voltage, int channel, int index) {
	//    uint16_t val = (uint16_t) (((value - ANALOG_OUT_MIN_VAL) / (ANALOG_OUT_MAX_VAL - ANALOG_OUT_MIN_VAL)) * ANALOG_OUT_MAX_VAL_INTEGER);
	//int n;
	/// Not sure what is correct here: might be helpful https://forum.redpitaya.com/viewtopic.php?f=9&t=614

	//n = (voltage / 1.8) * 2496.;
	//uint16_t val = ((n / 16) << 16) + (0xffff >> (16 - (n % 16)));

	int16_t val;

	if(channel >= 2 ) {
		if (voltage > 1.8) voltage = 1.8;
		if (voltage < 0) voltage = 0;
		val = (voltage / 1.8) * 2048.;
	} else {
		float scaledVoltage = voltage*DAC_BASESCALE*getDACScale(channel)/4.0; // the division by 4 is corrected in the FPGA but is necessary to fit the PDM values into 14 bit to not collide with resync bit
		// clip values to stay within 14-bit signed
		if (scaledVoltage > 8191) scaledVoltage = 8191.0;
		if (scaledVoltage < -8191) scaledVoltage = -8191.0;
		val = (int16_t)scaledVoltage;
	}

	//printf("set val %04x.\n", val);
	return setSequenceValue(val, channel, index);
}

int setSequenceAllValuesVolt(float voltage, int channel) {
	for(int i=0; i<PDM_BUFF_SIZE; i++) {
		setSequenceValueVolt(voltage, channel, i);
	}
	return 0;
}

int getSamplesPerStep() {
	int32_t value = *((int32_t *)(cfg + 4));
	return value/getDecimation();
}

int setSamplesPerStep(int samples) {
	*((int32_t *)(cfg + 4)) = samples*getDecimation();
	return 0;
}

int getCounterSamplesPerStep()  {
	int32_t value = *((int32_t *)(cfg + 12));
	return value/getDecimation();
}

int setCounterSamplesPerStep(int samples)  {
	*((int32_t *)(cfg + 12)) = samples*getDecimation();
	return 0;
}

uint64_t getPDMRegisterValue() {
	uint64_t value = *((uint64_t *)(pdm_cfg));
	return value;
}

uint32_t getPDMTotalWritePointer() {
	uint32_t value = *((uint32_t *)(pdm_sts));
	return value;
}

uint32_t getPDMWritePointer() {
	uint32_t value = getPDMTotalWritePointer();
	return value % PDM_BUFF_SIZE;
}

int* getPDMNextValues() {
	uint64_t register_value = getPDMRegisterValue();
	static int channel_values[4];
	channel_values[0] = (register_value & 0x000000000000FFFF);
	channel_values[1] = (register_value & 0x00000000FFFF0000) >> 16;
	channel_values[2] = (register_value & 0x0000FFFF00000000) >> 32;
	channel_values[3] = (register_value & 0xFFFF000000000000) >> 48;

	return channel_values;
}

int getPDMNextValue(int channel) {
	if(channel < 0 || channel >= 4) {
		return INVALID_CHANNEL;
	}

	int value = (int)(*((uint16_t *)(pdm_cfg + 2*channel)));

	return value;
}


// Slow Analog Inputs

uint32_t getXADCValue(int channel) {
	uint32_t value;
	switch (channel) {
		case 0:  value = xadc[152] >> 4; break;
		case 1:  value = xadc[144] >> 4; break;
		case 2:  value = xadc[145] >> 4; break;
		case 3:  value = xadc[153] >> 4; break;
		default:
			 return 1;
	}
	return value;
}

float getXADCValueVolt(int channel) {
	uint32_t value_raw = getXADCValue(channel);
	return (((float)value_raw / ANALOG_IN_MAX_VAL_INTEGER) * (ANALOG_IN_MAX_VAL - ANALOG_IN_MIN_VAL)) + ANALOG_IN_MIN_VAL;
}

int getWatchdogMode() {
	int value = (((int)(*((uint8_t *)(cfg + 1))) & 0x02) >> 1);

	if(value == 0) {
		return OFF;
	} else if(value == 1) {
		return ON;
	}

	return INVALID_VALUE;
}

int setWatchdogMode(int mode) {
	if(mode == OFF) {
		*((uint8_t *)(cfg + 1)) &= ~2;
	} else if(mode == ON) {
		*((uint8_t *)(cfg + 1)) |= 2;
	} else {
		return INVALID_VALUE;
	}

	return 0;
}

// Watchdog (image 12): enabled by setWatchdogMode(ON), fed by every change of bit 0
// of word 10 of the configuration register at 0x40002000, timeout in word 9 in
// clock cycles. When it is not fed within the timeout while the trigger is on,
// the FPGA ramps down like on an instant reset and keeps the output off until
// the trigger goes off.
static uint32_t watchdogHeartbeat = 0;
static uint32_t watchdogAlive = 0;

static uint32_t instantResetForwarding = 0;
static uint32_t triggerWait = 0;

// Word 10 also holds the forwarding of the instant reset over SATA (bit 2), the trigger
// wait (bits 8 to 14) and the lead-in (bits 16 to 29, in units of 32 clock cycles). The
// decimation as value gives a lead-in of 32 samples.
static void writeWatchdogControl() {
	ctrl_cfg[10] = (leadInValue << 16) | (triggerWait << 8) | (instantResetForwarding << 2) | (watchdogAlive << 1) | watchdogHeartbeat;
}

void feedWatchdog() {
	watchdogHeartbeat ^= 1;
	writeWatchdogControl();
}

int setWatchdogTimeout(double seconds) {
	double cycles = seconds * BASE_FREQUENCY;
	if (!(cycles >= 1.0 && cycles <= (double) UINT32_MAX)) {
		return INVALID_VALUE;
	}
	ctrl_cfg[9] = (uint32_t) round(cycles);
	return 0;
}

double getWatchdogTimeout() {
	return (double) ctrl_cfg[9] / BASE_FREQUENCY;
}

// With ON, the alive signal on DIO4_P pauses while the watchdog is not fed.
int setWatchdogAlive(int mode) {
	if (mode != ON && mode != OFF) {
		return INVALID_VALUE;
	}
	watchdogAlive = (mode == ON);
	writeWatchdogControl();
	return 0;
}

int getWatchdogAlive() {
	return (ctrl_cfg[10] >> 1) & 1;
}

// With ON, an instant reset of this board (DIO3_P or received over SATA) is passed on to the
// next board over the SATA trigger lane. Needs the trigger propagation; the next board acts
// on it if its instant reset mode is on.
int setInstantResetForwarding(int mode) {
	if (mode != ON && mode != OFF) {
		return INVALID_VALUE;
	}
	instantResetForwarding = (mode == ON);
	writeWatchdogControl();
	return 0;
}

int getInstantResetForwarding() {
	return (ctrl_cfg[10] >> 2) & 1;
}

// Clock cycles (8 ns) this board waits after its trigger before it starts output and
// recording. The trigger is passed on to the next board without the wait.
int setTriggerWait(int cycles) {
	if (cycles < 0 || cycles > MAX_TRIGGER_WAIT) {
		return INVALID_VALUE;
	}
	triggerWait = (uint32_t) cycles;
	writeWatchdogControl();
	return 0;
}

int getTriggerWait() {
	return (ctrl_cfg[10] >> 8) & MAX_TRIGGER_WAIT;
}

// With ON, the outputs and the sequence start LEAD_IN_SAMPLES samples after the recording.
// The receive filters start from zero at the trigger and need 24 samples to settle.
int setLeadIn(int mode) {
	if (mode != ON && mode != OFF) {
		return INVALID_VALUE;
	}
	leadIn = (mode == ON);
	leadInValue = leadIn ? getDecimation() : 0;
	writeWatchdogControl();
	return 0;
}

int getLeadIn() {
	return getLeadInCycles() > 0 ? ON : OFF;
}

static uint32_t getLeadInCycles() {
	return LEAD_IN_SAMPLES * ((ctrl_cfg[10] >> 16) & 0x3FFF);
}

// Bit 0: the watchdog tripped since the last clearStatusFlags() (latched),
// bit 1: the watchdog is not fed within the timeout now.
int getWatchdogState() {
	uint32_t sts = *((uint32_t *) reset_sts);
	return ((sts >> 15) & 1) | (((sts >> 19) & 1) << 1);
}

// Latched saturation flags of channel 0 (A) or 1 (B): bit 0 ADC code at its
// limit, bit 1 input filter output at its limit, bit 2 receive chain output
// limited to 16 bit; since the last clearStatusFlags().
int getSaturation(int channel) {
	if (channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}
	uint32_t sts = *((uint32_t *) reset_sts);
	return ((sts >> (9 + channel)) & 1) | (((sts >> (11 + channel)) & 1) << 1) | (((sts >> (13 + channel)) & 1) << 2);
}

// Input correction filter of receive channel 0 (A) or 1 (B), image 12: words
// 4*channel .. 4*channel+3 of the configuration register at 0x40002000 hold AA
// (18 bit), BB, KK, PP (25 bit each, signed in the FPGA; only positive values are
// meaningful); bit channel of word 8 enables the filter, which is bypassed
// otherwise. The bypass path has the same delay as the filter.
int setInputFilterCoefficients(int channel, uint32_t aa, uint32_t bb, uint32_t kk, uint32_t pp) {
	if (channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}
	if (aa >= (1u << 17) || bb >= (1u << 24) || kk >= (1u << 24) || pp >= (1u << 24)) {
		return INVALID_VALUE;
	}
	ctrl_cfg[4*channel + 0] = aa;
	ctrl_cfg[4*channel + 1] = bb;
	ctrl_cfg[4*channel + 2] = kk;
	ctrl_cfg[4*channel + 3] = pp;
	return 0;
}

int getInputFilterCoefficients(int channel, uint32_t *coeffs) {
	if (channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}
	for (int i = 0; i < 4; i++) {
		coeffs[i] = ctrl_cfg[4*channel + i];
	}
	return 0;
}

int setInputFilterEnabled(int channel, int mode) {
	if (channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}
	if (mode == ON) {
		ctrl_cfg[8] |= (1u << channel);
	} else if (mode == OFF) {
		ctrl_cfg[8] &= ~(1u << channel);
	} else {
		return INVALID_VALUE;
	}
	return 0;
}

int getInputFilterEnabled(int channel) {
	if (channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}
	return (ctrl_cfg[8] >> channel) & 1;
}

// Clears the latched saturation flags and the latched watchdog trip.
void clearStatusFlags() {
	ctrl_cfg[8] |= 4;
	ctrl_cfg[8] &= ~4u;
}

// Stops the outputs like an instant reset, also with the instant reset mode off: channels with
// ramping enabled ramp down, the others and the slow outputs stop at once, and all stay off until
// the trigger goes off. The FPGA holds the stop after the pulse of bit 3 of word 8.
void stopOutputs() {
	ctrl_cfg[8] |= 8;
	ctrl_cfg[8] &= ~8u;
}

int getFIREnabled() {
	int value = (((int)(*((uint8_t *)(cfg + 1))) & 0x80) >> 7);

	if(value == 0) {
		return OFF;
	} else if(value == 1) {
		return ON;
	}

	return -1;
}

int setFIREnabled(int mode) {

	uint16_t decimation = getDecimation();

	if(mode == OFF) {
		*((uint8_t *)(cfg + 1)) &= ~128;
	} else if(mode == ON) {
		*((uint8_t *)(cfg + 1)) |= 128;
	} else {
		return -1;
	}

	setDecimation(decimation);

	return 0;
}

int getRAMWriterMode() {
	int value = (((int)(*((uint8_t *)(cfg + 1))) & 0x01) >> 0);

	if(value == 0) {
		return ADC_MODE_CONTINUOUS;
	} else if(value == 1) {
		return ADC_MODE_TRIGGERED;
	}

	return INVALID_VALUE;
}

int setRAMWriterMode(int mode) {
	if(mode == ADC_MODE_CONTINUOUS) {
		*((uint8_t *)(cfg + 1)) &= ~1;
	} else if(mode == ADC_MODE_TRIGGERED) {
		*((uint8_t *)(cfg + 1)) |= 1;
	} else {
		return INVALID_VALUE;
	}

	return 0;
}

int getTriggerMode() {
	int value = (((int)(*((uint8_t *)(cfg + 1))) & 0x10) >> 4);

	if(value == 0) {
		return TRIGGER_MODE_INTERNAL;
	} else if(value == 1) {
		return TRIGGER_MODE_EXTERNAL;
	}

	return INVALID_VALUE;
}

int setTriggerMode(int mode) {
	if(mode == TRIGGER_MODE_INTERNAL) {
		*((uint8_t *)(cfg + 1)) &= ~16;
	} else if(mode == TRIGGER_MODE_EXTERNAL) {
		*((uint8_t *)(cfg + 1)) |= 16;
	} else {
		return INVALID_VALUE;
	}

	return 0;
}

int getTriggerPropagation() {
	int value = (((int)(*((uint8_t *)(cfg + 1))) & 0x04) >> 2);

	if(value == 0) {
		return OFF;
	} else if(value == 1) {
		return ON;
	}

	return INVALID_VALUE;
}

int setTriggerPropagation(int mode) {
	if(mode == OFF) {
		*((uint8_t *)(cfg + 1)) &= ~4;
	} else if(mode == ON) {
		*((uint8_t *)(cfg + 1)) |= 4;
	} else {
		return INVALID_VALUE;
	}

	return 0;
}

// Without PL clock the status registers read as a placeholder; the trigger cannot be on then.
int getMasterTrigger() {
	int value;

	if (!isPLClockOK())
		return OFF;

	value = ((int)(*((uint8_t *)(reset_sts + 1))) & 0x01);

	if(value == 0) {
		return OFF;
	} else if(value == 1) {
		return ON;
	}

	return INVALID_VALUE;
}

int setMasterTrigger(int mode) {
	if(mode == OFF) {
		setKeepAliveReset(ON);
		//double waitTime = getSamplesPerStep() * getDecimation() / 125e6;
		//usleep( 10*waitTime * 1000000);
		*((uint8_t *)(cfg + 1)) &= ~(1 << 5);
		//usleep( 10*waitTime * 1000000);
		setRAMWriterMode(ADC_MODE_TRIGGERED);
		setKeepAliveReset(OFF);
	} else if(mode == ON) {
			*((uint8_t *)(cfg + 1)) |= (1 << 5);
	} else {
		return INVALID_VALUE;
	}

	return 0;
}

// RAMPING
int getEnableRamping(int channel) {
	if(channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}

	int value = (int)((*((uint8_t *)(cfg + 10)) >> channel) & 1);

	if(value == 0) {
		return OFF;
	} else if(value == 1) {
		return ON;
	}
	return INVALID_VALUE;
}

int setEnableRamping(int mode, int channel) {
	if (mode != OFF && mode != ON) {
		return INVALID_VALUE;
	}

	if(channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}

	if (mode == OFF) {
		*((uint8_t *)(cfg + 10)) &= ~(1 << channel);
	}
	else {
		*((uint8_t *)(cfg + 10)) |= (1 << channel);
	}
	return 0;
}

int setEnableRampDown(int mode, int channel) {
	if (mode != OFF && mode != ON) {
		return INVALID_VALUE;
	}

	if(channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}

	if (mode == OFF) {
		*((uint8_t *)(cfg + 10)) &= ~(1 << (channel + 2));
	}
	else {
		*((uint8_t *)(cfg + 10)) |= (1 << (channel + 2));
	}
	return 0;
}

int getEnableRampDown(int channel) {
	if(channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}

	int value = (int)((*((uint8_t *)(cfg + 10)) >> (channel + 2)) & 1);

	if(value == 0) {
		return OFF;
	} else if(value == 1) {
		return ON;
	}
	return INVALID_VALUE;	
}

int setRampingFrequency(double period, int channel) {
	if(channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}
	
	if(period < 0.03 || period >= ((double)BASE_FREQUENCY)) {
		return INVALID_VALUE;
	}

	uint64_t phase_increment = (uint64_t)round(period*pow(2, 48)/((double)BASE_FREQUENCY));

	uint64_t register_value = *(dac_cfg + CHANNEL_OFFSET*channel);
	register_value = (register_value & ~MASK_LOWER_48) | (phase_increment & MASK_LOWER_48);
	*(dac_cfg + CHANNEL_OFFSET*channel) = register_value;
	return 0;
}

double getRampingFrequency(int channel) {
	if(channel < 0 || channel > 1) {
		return INVALID_CHANNEL;
	}
	uint64_t register_value = *(dac_cfg + CHANNEL_OFFSET*channel) & MASK_LOWER_48;
	double period_factor = register_value*((double)BASE_FREQUENCY)/pow(2, 48);
	return period_factor;
}

uint8_t getRampingState() {
	if (!isPLClockOK())
		return 0;
	uint8_t value = *((uint8_t *)(reset_sts + 2));
	return value;
}

int getInstantResetMode() {
	int value = (((int)(*((uint8_t *)(cfg + 1))) & 0x08) >> 3);

	if(value == 0) {
		return OFF;
	} else if(value == 1) {
		return ON;
	}

	return INVALID_VALUE;
}

int setInstantResetMode(int mode) {
	if(mode == OFF) {
		*((uint8_t *)(cfg + 1)) &= ~8;
	} else if(mode == ON) {
		*((uint8_t *)(cfg + 1)) |= 8;
	} else {
		return INVALID_VALUE;
	}

	return 0;
}

int getKeepAliveReset() {
	int value = (((int)(*((uint8_t *)(cfg + 1))) & 0x40) >> 6);

	if(value == 0) {
		return OFF;
	} else if(value == 1) {
		return ON;
	}

	return INVALID_VALUE;
}

// Keep-alive keeps the RAM writer running while the trigger is off. OFF releases it
// once the write pointer stands still, waiting at most 500 ms: KEEPALIVE_TRIGGER_ON
// (nothing changed) if the master trigger is still on, KEEPALIVE_TIMEOUT if the
// write pointer kept moving (keep-alive is released anyway; the RAM writer resets
// only between bursts).
int setKeepAliveReset(int mode) {
	if(mode == OFF) {
		if(getMasterTrigger() != OFF) {
			return KEEPALIVE_TRIGGER_ON;
		}
		// one sample period plus margin, at least 100 us
		int pollUs = MAX(100, (int)(4.0 * getDecimation() / 125.0));
		int maxPolls = MAX(10, 500000 / pollUs);
		int polls = 0;
		uint32_t wp, wp_old, size;
		wp_old = getWritePointer();
		do {
			usleep(pollUs);
			wp = getWritePointer();
			size = getWritePointerDistance(wp_old, wp) - 1;
			wp_old = wp;
		} while(size > 0 && ++polls < maxPolls);
		*((uint8_t *)(cfg + 1)) &= ~64;
		if(size > 0) {
			printf("setKeepAliveReset: write pointer still moving after %d polls\n", polls);
			return KEEPALIVE_TIMEOUT;
		}
	} else if(mode == ON) {
		*((uint8_t *)(cfg + 1)) |= 64;
	} else {
		return INVALID_VALUE;
	}

	return 0;
}

int getPeripheralAResetN() {
	int value = (((int)(*((uint8_t *)(reset_sts + 0))) & 0x01) >> 0);

	return value;
}

int getFourierSynthAResetN() {
	int value = (((int)(*((uint8_t *)(reset_sts + 0))) & 0x02) >> 1);

	return value;
}

int getPDMAResetN() {
	int value = (((int)(*((uint8_t *)(reset_sts + 0))) & 0x04) >> 2);

	return value;
}

int getWriteToRAMAResetN() {
	int value = (((int)(*((uint8_t *)(reset_sts + 0))) & 0x08) >> 3);

	return value;
}

int getXADCAResetN() {
	int value = (((int)(*((uint8_t *)(reset_sts + 0))) & 0x10) >> 4);

	return value;
}

int getTriggerStatus() {
	int value;

	if(getTriggerMode() == TRIGGER_MODE_INTERNAL)
	{
		value = (((int)(*((uint8_t *)(cfg + 1))) & 0x20) >> 5);
	} else {
		value = (((int)(*((uint8_t *)(reset_sts + 0))) & 0x20) >> 5);
	}
	return value;
}

int getWatchdogStatus() {
	int value = (((int)(*((uint8_t *)(reset_sts + 0))) & 0x40) >> 6);

	return value;
}

int getInstantResetStatus() {
	if (!isPLClockOK())
		return 0;
	int value = (((int)(*((uint8_t *)(reset_sts + 0))) & 0x80) >> 7);

	return value;
}

int getInternalPINNumber(const char* pin) {
	if(strncmp(pin, "DIO7_P", 6) == 0) {
		return 0;
	} else if(strncmp(pin, "DIO7_N", 6) == 0) {
		return 1;
	} else if(strncmp(pin, "DIO6_P", 6) == 0) {
		return 2;
	} else if(strncmp(pin, "DIO6_N", 6) == 0) {
		return 3;
	} else if(strncmp(pin, "DIO5_N", 6) == 0) {
		return 4;
	} else if(strncmp(pin, "DIO4_N", 6) == 0) {
		return 5;
	} else if(strncmp(pin, "DIO3_N", 6) == 0) {
		return 6;
	} else if(strncmp(pin, "DIO2_N", 6) == 0) {
		return 7;
	} else {
		return -1;
	}
}

char* getPinFromInternalPINNumber(const uint32_t pinNumber) {
	if(pinNumber == 0) {
		return "DIO7_P";
	} else if(pinNumber == 1) {
		return "DIO7_N";
	} else if(pinNumber == 2) {
		return "DIO6_P";
	} else if(pinNumber == 3) {
		return "DIO6_N";
	} else if(pinNumber == 4) {
		return "DIO5_N";
	} else if(pinNumber == 5) {
		return "DIO4_N";
	} else if(pinNumber == 6) {
		return "DIO3_N";
	} else if(pinNumber == 7) {
		return "DIO2_N";
	} else {
		return "ERR";
	}
}

int getDIOHBridge(const char* pin) {
	int pinInternal = getInternalPINNumber(pin);
	if(pinInternal < 0) {
		return INVALID_CHANNEL;
	}

	uint32_t register_value = *((uint8_t *)(cfg + 11));
	register_value = ((register_value & (0x1 << (pinInternal))) >> (pinInternal));

	return register_value;
}

int setDIOHBridge(const char* pin, int value) {
	int pinInternal = getInternalPINNumber(pin);
	if(pinInternal < 0) {
		return INVALID_CHANNEL;
	}

	if(value == DIO_OUT) {
		*((uint8_t *)(cfg + 11)) &= ~(0x1 << (pinInternal));
	} else if(value == DIO_IN) {
		for (int component = 0; pinInternal < 4 && component < 3; component++) {
			if (getComplexAmplitudeMode(pinInternal / 2, component) != COMPLEX_AMPLITUDE_OFF) {
				return COMPLEX_AMPLITUDE_WITH_HBRIDGE;
			}
		}
		*((uint8_t *)(cfg + 11)) |= (0x1 << (pinInternal));
	} else {
		return INVALID_VALUE;
	}

	return 0;
}


int getDIODirection(const char* pin) {
	int pinInternal = getInternalPINNumber(pin);
	if(pinInternal < 0) {
		return INVALID_CHANNEL;
	}

	uint32_t register_value = *((uint8_t *)(cfg + 9));
	register_value = ((register_value & (0x1 << (pinInternal))) >> (pinInternal));
	
	if(register_value == DIO_IN) {
		return DIO_IN;
	} else {
		return DIO_OUT;
	}
}

int setDIODirection(const char* pin, int value) {
	int pinInternal = getInternalPINNumber(pin);
	if(pinInternal < 0) {
		return INVALID_CHANNEL;
	}

	if(value == DIO_OUT) {
		*((uint8_t *)(cfg + 9)) &= ~(0x1 << (pinInternal));
	} else if(value == DIO_IN) {
		*((uint8_t *)(cfg + 9)) |= (0x1 << (pinInternal));
	} else {
		return INVALID_VALUE;
	}

	return 0;
}

int setDIO(const char* pin, int value) {
	int pinInternal = getInternalPINNumber(pin);
	if(pinInternal < 0) {
		return INVALID_CHANNEL;
	}

	if(value == OFF) {
		*((uint8_t *)(cfg + 8)) &= ~(0x1 << (pinInternal));
	} else if(value == ON) {
		*((uint8_t *)(cfg + 8)) |= (0x1 << (pinInternal));
	} else {
		return INVALID_VALUE;
	}

	return 0;
}

int getDIO(const char* pin) {
	int pinInternal = getInternalPINNumber(pin);
	if(pinInternal < 0) {
		return INVALID_CHANNEL;
	}

	uint32_t register_value = *((uint8_t *)(dio_sts));
	return ((register_value & (0x1 << (pinInternal))) >> (pinInternal));
}

// Ramping state of a fast DAC channel in getRampingState(): 2 bits per channel (signal_ramper.v)
#define RAMPING_STATE_DONE 1

// Whether all channels with ramping enabled have ramped down; true if there is none
bool isRampDownDone() {
	uint8_t status = getRampingState();
	for (int ch = 0; ch < 2; ch++) {
		if (getEnableRamping(ch) == ON && ((status >> (4 * ch + 1)) & 0x3) != RAMPING_STATE_DONE) {
			return false;
		}
	}
	return true;
}

void stopTx() {
	// With the trigger on, channels with ramping enabled ramp down before their outputs are
	// set to zero. With the trigger off, the FPGA has stopped the output already.
	if (getMasterTrigger() == ON) {
		double timeout = 0.1; // seconds, added to the longest ramp time
		double longestRamp = 0.0;
		for (int ch = 0; ch < 2; ch++) {
			if (getEnableRamping(ch) == ON) {
				double frequency = getRampingFrequency(ch);
				if (frequency > 0) {
					longestRamp = fmax(longestRamp, 1.0 / frequency);
				}
				setEnableRampDown(ON, ch);
			}
		}
		timeout += longestRamp;

		struct timespec start, now;
		clock_gettime(CLOCK_MONOTONIC, &start);
		while (!isRampDownDone()) {
			clock_gettime(CLOCK_MONOTONIC, &now);
			if ((now.tv_sec - start.tv_sec) + (now.tv_nsec - start.tv_nsec) * 1e-9 > timeout) {
				printf("Ramp-down did not finish within %f s, stopping without it\n", timeout);
				break;
			}
			usleep(1000);
		}
	}
	stopTxImmediately();
	setEnableRampDown(OFF, 0);
	setEnableRampDown(OFF, 1);
}

void stopTxImmediately() {
	// Stop Fast: amplitude (i of a complex amplitude) and q of every component
	for (int channel = 0; channel < 2; channel++) {
		for (int component = 0; component < 4; component++) {
			amplitudeWord(channel, component)[1] = 0;
		}
	}

	// Stop Sequence
	for (int d = 0; d < SEQ_CHANNELS; d++) {
		setSequenceAllValuesVolt(0.0, d);
		setEnableDACAll(1, d);
	}
	// Left in the sequence memory, the flag would ramp down the next output without a sequence
	for (int channel = 0; channel < 2; channel++) {
		setResyncDACAll(0, channel);
		setRampDownDACAll(0, channel);
	}
}

// Calibration

#ifndef EEPROM_DEVICE
#define EEPROM_DEVICE "/sys/bus/i2c/devices/0-0050/eeprom"
#endif

// Loads the filter set of the selected input range into the FPGA. KK is scaled down so the
// gain does not exceed 1; the maximum of the correction is at DC.
static void loadInputFilter(int channel) {
	calib_filter_t f = calib.adc[channel][calib.hv[channel]].filter;
	double gain = calib_filterGain(&f);
	if (gain > 1.0)
		f.kk = (uint32_t)(f.kk / gain);
	setInputFilterCoefficients(channel, f.aa, f.bb, f.kk, f.pp);
}

static bool validChannel(int channel) {
	return channel == 0 || channel == 1;
}

const char *calib_getSource() {
	static const char *names[] = {"IDEAL", "FACTORY", "DAQ3", "DAQ4"};
	return calibDamaged ? "DAMAGED" : names[calibSource];
}

void calib_Init() {
	uint8_t eeprom[CALIB_EEPROM_SIZE];
	if (calib_read(EEPROM_DEVICE, eeprom, stdout))
		memset(eeprom, 0xFF, sizeof(eeprom)); // like an empty EEPROM: ideal values
	calibSource = calib_load(eeprom, &calib, &calibDamaged, stdout);
	if (calib_dacFullScale(eeprom, &dacFullScale, stdout))
		dacFullScale = 0;
	printf("Calibration source %s\n", calib_getSource());
}

static int storeCalib(const calib_daq_t *next) {
	if (calib_write(EEPROM_DEVICE, next, stdout))
		return CALIB_NOT_STORED;
	calib = *next;
	calibSource = CALIB_SOURCE_DAQ4;
	calibDamaged = false;
	return 0;
}

// Address of a value in c and its bit in c->own, NULL for an invalid channel
static double *calibField(calib_daq_t *c, int field, int channel, uint32_t *own) {
	if (!validChannel(channel))
		return NULL;
	int hv = c->hv[channel];
	switch (field) {
		case CALIB_ADC_SCALE: *own = CALIB_OWN_ADC_SCALE(channel, hv); return &c->adc[channel][hv].scale;
		case CALIB_ADC_OFFSET: *own = CALIB_OWN_ADC_OFFSET(channel, hv); return &c->adc[channel][hv].offset;
		case CALIB_DAC_SCALE: *own = CALIB_OWN_DAC_SCALE(channel); return &c->dac[channel].scale;
		case CALIB_DAC_OFFSET: *own = CALIB_OWN_DAC_OFFSET(channel); return &c->dac[channel].offset;
		case CALIB_DAC_LOWER: *own = CALIB_OWN_DAC_LOWER(channel); return &c->dac[channel].lower;
		case CALIB_DAC_UPPER: *own = CALIB_OWN_DAC_UPPER(channel); return &c->dac[channel].upper;
	}
	return NULL;
}

int calib_get(int field, int channel, double *value) {
	uint32_t own;
	double *p = calibField(&calib, field, channel, &own);
	if (!p)
		return INVALID_CHANNEL;
	*value = *p;
	return 0;
}

int calib_set(int field, int channel, double value) {
	calib_daq_t next = calib;
	uint32_t own;
	double *p = calibField(&next, field, channel, &own);
	if (!p)
		return INVALID_CHANNEL;
	*p = value;
	next.own |= own;
	if (!isfinite(value) || ((field == CALIB_ADC_SCALE || field == CALIB_DAC_SCALE) && value <= 0))
		return INVALID_VALUE;
	if (fabs(next.dac[channel].offset * next.dac[channel].scale) > 1.0)
		return INVALID_VALUE;
	int result = storeCalib(&next);
	if (result == 0 && field != CALIB_ADC_SCALE && field != CALIB_ADC_OFFSET)
		calib_apply();
	return result;
}

// Set bits mark values stored by the user. Bits 0 to 3: ADC scale and offset of channel 1,
// then channel 2; bits 4 to 7: the same for the DAC; bits 8 to 11: lower and upper DAC limit.
int calib_getFlags() {
	static const int fields[] = {CALIB_ADC_SCALE, CALIB_ADC_OFFSET, CALIB_DAC_SCALE, CALIB_DAC_OFFSET,
		CALIB_DAC_LOWER, CALIB_DAC_UPPER};
	int flags = 0;
	for (int i = 0; i < 12; i++) {
		uint32_t own = 0;
		calibField(&calib, fields[2 * (i / 4) + i % 2], (i / 2) % 2, &own);
		if (calib.own & own)
			flags |= 1 << i;
	}
	return flags;
}

// Replaces all own values by the factory calibration; the input ranges stay.
int calib_restoreFactory() {
	uint8_t eeprom[CALIB_EEPROM_SIZE];
	calib_daq_t next;
	if (calib_read(EEPROM_DEVICE, eeprom, stdout) || calib_loadFactory(eeprom, &next, stdout))
		return NO_FACTORY_CALIB;
	next.hv[0] = calib.hv[0];
	next.hv[1] = calib.hv[1];
	int result = storeCalib(&next);
	if (result == 0) {
		calib_apply();
		loadInputFilter(0);
		loadInputFilter(1);
	}
	return result;
}

// Input range of a channel: 0 LV (1:1), 1 HV (1:20). The jumper on the board sets the range,
// the server only uses the calibration and the filter set that belong to it.
int calib_getRange(int channel) {
	return validChannel(channel) ? calib.hv[channel] : INVALID_CHANNEL;
}

int calib_setRange(int channel, bool hv) {
	if (!validChannel(channel))
		return INVALID_CHANNEL;
	calib_daq_t next = calib;
	next.hv[channel] = hv;
	int result = storeCalib(&next);
	if (result == 0)
		loadInputFilter(channel);
	return result;
}

// Stored filter set of the selected range, KK not scaled
int calib_getFilter(int channel, calib_filter_t *filter) {
	if (!validChannel(channel))
		return INVALID_CHANNEL;
	*filter = calib.adc[channel][calib.hv[channel]].filter;
	return 0;
}

int calib_setFilter(int channel, const calib_filter_t *filter) {
	if (!validChannel(channel))
		return INVALID_CHANNEL;
	if (!calib_validFilter(filter))
		return INVALID_VALUE;
	calib_daq_t next = calib;
	next.adc[channel][calib.hv[channel]].filter = *filter;
	int result = storeCalib(&next);
	if (result == 0)
		loadInputFilter(channel);
	return result;
}

// Writes the DAC calibration to the FPGA.
void calib_apply() {
	for (int channel = 0; channel < 2; channel++) {
		setCalibDACScale(1.0, channel);
		setCalibDACOffset(calib.dac[channel].offset, channel);
		setCalibDACLowerLimit(calib.dac[channel].lower, channel);
		setCalibDACUpperLimit(calib.dac[channel].upper, channel);
	}

	// set every output to zero to avoid values written to the registers with old scale factors
	stopTxImmediately();
	setOffset(0, 0);
	setOffset(0, 1);
}

/**
 * Memory layout for `counter_trigger_cfg` upper bits 0x40008000
 * 
 * 0 ................................................................................................................. 67 bit |
 * reference_counter (32 bit) | presamples (32 bit) | enable (1 bit) | arm (1 bit) | reset (1 bit) | source selection (5 bit) |
 * 
 * Memory layout for `counter_trigger_sts` lower bits 0x40007000
 * 
 * 0 ............................ 33 bit |
 * last_counter (32 bit) | armed (1 bit) |
 **/

int counter_trigger_setEnabled(bool enable) {
	if (!enable) {
		counter_trigger_disarm(); // Always disarm when disabling
	}

	uint32_t register_value = *(counter_trigger_cfg + 2);
	if (enable) {
		register_value = register_value | (1 << 0);
	}
	else {
		register_value = register_value & ~(1 << 0);
	}
	
	*(counter_trigger_cfg + 2) = register_value;
	return 0;
}

bool counter_trigger_isEnabled() {
	uint32_t register_value = *(counter_trigger_cfg + 2);
	register_value = register_value & (1 << 0);
	return (register_value > 0);
}

int counter_trigger_setPresamples(uint32_t presamples) {
	*(counter_trigger_cfg + 1) = presamples;
	return 0;
}

int counter_trigger_getPresamples() {
	return *(counter_trigger_cfg + 1);
}

int counter_trigger_arm() {
	uint32_t register_value = *(counter_trigger_cfg + 2);
	register_value = register_value | (1 << 1);
	*(counter_trigger_cfg + 2) = register_value;
	return 0;
}

int counter_trigger_disarm() {
	uint32_t register_value = *(counter_trigger_cfg + 2);
	register_value = register_value & ~(1 << 1);
	*(counter_trigger_cfg + 2) = register_value;
	return 0;
}

bool counter_trigger_isArmed() {
	uint32_t register_value = *(counter_trigger_sts + 1);
	register_value = register_value & (1 << 0);
	return (register_value > 0);
}

int counter_trigger_setReset(bool reset) {
	if (reset) {
		counter_trigger_disarm(); // Always disarm when resetting
	}

	uint32_t register_value = *(counter_trigger_cfg + 2);
	if (reset) {
		register_value = register_value | (1 << 2);
	}
	else {
		register_value = register_value & ~(1 << 2);
	}
	
	*(counter_trigger_cfg + 2) = register_value;
	return 0;
}

bool counter_trigger_getReset() {
	uint32_t register_value = *(counter_trigger_cfg + 2);
	register_value = register_value & (1 << 2);
	return (register_value > 0);
}

uint32_t counter_trigger_getLastCounter() {
	return *(counter_trigger_sts + 0);
}

int counter_trigger_setReferenceCounter(uint32_t reference_counter) {
	*(counter_trigger_cfg + 0) = reference_counter;
	return 0;
}

uint32_t counter_trigger_getReferenceCounter() {
	return *(counter_trigger_cfg + 0);
}

char* counter_trigger_getSelectedChannel() {
	uint32_t register_value = *(counter_trigger_cfg + 2);
	return getPinFromInternalPINNumber((register_value & (0b1111 << 3)) >> 3);
}

// The source is a DIO pin, bit 7 stays 0.
uint32_t counter_trigger_setSelectedChannel(const char* channel) {
	int32_t channelNumber = getInternalPINNumber(channel);
	if (channelNumber < 0) {
		return channelNumber;
	}

	uint32_t register_value = *(counter_trigger_cfg + 2);
	*(counter_trigger_cfg + 2) = (register_value & ~(0b11111 << 3)) | (channelNumber << 3);
	return 0;
}
