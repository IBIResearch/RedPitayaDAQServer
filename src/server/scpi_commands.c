#include <stdint.h>
#include <signal.h>
#include <fcntl.h>
#include <sys/mman.h>
#include <sys/ioctl.h>
#include <sys/param.h>
#include <inttypes.h>

#include <stdio.h>
#include <math.h>
#include <string.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/socket.h>
#include <arpa/inet.h>
#include <sys/types.h> 
#include <sys/select.h>
#include <netinet/in.h>
#include <pthread.h>
#include <sched.h>
#include <errno.h>
#include <netinet/tcp.h>

#include "scpi/scpi.h"

#include "../lib/rp-daq-lib.h"
#include "../server/daq_server_scpi.h"
#include "logger.h"

// Longest wait for the control thread to stop a sequence after the trigger went off.
#define SEQUENCE_STOP_TIMEOUT_MS 1000

scpi_choice_def_t onoff_modes[] = {
	{"OFF", OFF},
	{"ON", ON},
	SCPI_CHOICE_LIST_END /* termination of option list */
};

// Read len bytes of binary data. A closed or failed connection, or a receive timeout on the
// data socket, ends the session: the bytes that follow could not be matched to a command.
static bool readAll(int fd, void *buf,  size_t len) {
	size_t left = len;
	char *ptr = (char*) buf;

	while(left > 0) {
		ssize_t n = read(fd, ptr, left);
		if (n < 0 && errno == EINTR) {
			continue;
		}
		if (n <= 0) {
			if (n == 0) {
				LOG_WARN("Data connection closed after %zu of %zu bytes", len - left, len);
			}
			else {
				LOG_WARN("Reading %zu bytes failed after %zu bytes: %s", len, len - left, strerror(errno));
			}
			commThreadRunning = false;
			return false;
		}
		ptr += n;
		left -= n;
	}

	return true;
}

// A refused binary upload: the client has sent its data already. If its length is
// known, the data is read and discarded; otherwise the bytes that follow cannot be
// matched to a command, and the session ends.
static void discardUpload(size_t len, bool lengthKnown) {
	if (!lengthKnown) {
		LOG_WARN("Refused upload of unknown length: session ended");
		commThreadRunning = false;
		return;
	}
	char scratch[4096];
	while (len > 0) {
		size_t n = len < sizeof(scratch) ? len : sizeof(scratch);
		if (!readAll(newdatasockfd, scratch, n)) {
			return;
		}
		len -= n;
	}
}

static sequenceData_t * configSeq = NULL; 

static scpi_result_t returnSCPIBool(scpi_t* context, bool val) {
	if (val) {
		SCPI_ResultBool(context, val);
		return SCPI_RES_OK;
	}
	else {
		SCPI_ResultBool(context, val);
		return SCPI_RES_ERR;
	}
}

// Replies with val; negative values are error codes (INVALID_*), SUCCESS (1) and 0 are no error.
static scpi_result_t returnSCPIStatus(scpi_t* context, int val) {
	SCPI_ResultInt(context, val);
	return val < 0 ? SCPI_RES_ERR : SCPI_RES_OK;
}

static void readyConfigSequence() {
	if (configSeq == NULL) {
		configSeq = allocSequence();
	}
}

scpi_choice_def_t server_modes[] = {
	{"CONFIGURATION", CONFIGURATION},
	{"ACQUISITION", ACQUISITION},
	{"TRANSMISSION", TRANSMISSION},
	SCPI_CHOICE_LIST_END
};

// Commands for functions of a newer FPGA image fail on older images, whose
// registers do not exist.
#define REQUIRE_IMAGE(version) \
	if (getFPGAImageVersion() < (version)) { \
		return returnSCPIStatus(context, INVALID_IMAGE); \
	}

static scpi_result_t RP_GetImageVersion(scpi_t * context) {
	SCPI_ResultUInt32(context, getFPGAImageVersion());
	return SCPI_RES_OK;
}

static scpi_result_t RP_GetClockStatus(scpi_t * context) {
	REQUIRE_IMAGE(12);
	SCPI_ResultUInt32(context, getClockStatus());
	return SCPI_RES_OK;
}

scpi_choice_def_t board_roles[] = {
	{"PRIMARY", ROLE_PRIMARY},
	{"SECONDARY", ROLE_SECONDARY},
	{"STANDALONE", ROLE_STANDALONE},
	SCPI_CHOICE_LIST_END
};

static scpi_result_t RP_GetBoardRole(scpi_t * context) {
	REQUIRE_IMAGE(12);
	const char * name;
	SCPI_ChoiceToName(board_roles, getBoardRole(), &name);
	SCPI_ResultText(context, name);
	return SCPI_RES_OK;
}

// A change of the role switches the PL clock and resets the PL registers, so the PL
// defaults are applied afterwards. Only in configuration mode.
static scpi_result_t RP_SetBoardRole(scpi_t * context) {
	REQUIRE_IMAGE(12);
	int32_t role;
	if (!SCPI_ParamChoice(context, board_roles, &role, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI);
	}
	if (getServerMode() != CONFIGURATION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}
	int result = setBoardRole(role);
	if (result == 0 || result == NO_CLOCK) {
		plDefaultsPending = true;
		applyPLDefaultsIfClockOK();
	}
	return returnSCPIStatus(context, result < 0 ? result : SUCCESS);
}

static scpi_result_t RP_GetClockCounters(scpi_t * context) {
	REQUIRE_IMAGE(12);
	SCPI_ResultUInt32(context, getClockCounters());
	return SCPI_RES_OK;
}

// Resets both MMCMs; the PL registers are reset with them, so the PL defaults are
// applied afterwards. Only in configuration mode.
static scpi_result_t RP_ResetClock(scpi_t * context) {
	REQUIRE_IMAGE(12);
	if (getServerMode() != CONFIGURATION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}
	int result = resetPLClock();
	if (result != 0) {
		return returnSCPIStatus(context, result < 0 ? result : INVALID_VALUE);
	}
	plDefaultsPending = true;
	applyPLDefaultsIfClockOK();
	return returnSCPIStatus(context, SUCCESS);
}

// Clears the sticky clock status (lock losses, configuration lost). If the PL
// configuration was lost or never applied, the PL defaults are applied first.
// Only in configuration mode; fails while the PL clock is missing.
static scpi_result_t RP_ClearClockStatus(scpi_t * context) {
	REQUIRE_IMAGE(12);
	if (getServerMode() != CONFIGURATION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}
	if (!isPLClockOK()) {
		return returnSCPIStatus(context, INVALID_VALUE);
	}
	if (isPLConfigLost()) {
		plDefaultsPending = true;
	}
	applyPLDefaultsIfClockOK();
	clearClockStatus();
	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_GetServerVersion(scpi_t * context) {
	SCPI_ResultUInt32(context, getServerVersion());
	return SCPI_RES_OK;
}

static scpi_result_t RP_GetServerMode(scpi_t * context) {
	const char * name;
	SCPI_ChoiceToName(server_modes, getServerMode(), &name);
	SCPI_ResultText(context, name);
	return SCPI_RES_OK;
}

static scpi_result_t RP_SetServerMode(scpi_t * context) {
	int32_t tmpMode;
	
	if (!SCPI_ParamChoice(context, server_modes, &tmpMode, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI);
	}

	serverMode_t current = getServerMode();
	if (current != TRANSMISSION && (tmpMode == CONFIGURATION || tmpMode == ACQUISITION)) {
		// Configuration mode needs the master trigger off (issue #97): RP:TRIGger is
		// refused in configuration mode, so a trigger left on could not be switched off.
		// On secondary boards the trigger comes over SATA and this bit is off.
		if (tmpMode == CONFIGURATION && current != CONFIGURATION && getMasterTrigger() == ON) {
			return returnSCPIStatus(context, INVALID_MODE);
		}
		// Configuration mode implies a stopped sequence. With an external trigger the
		// sequence stops on the control thread's next pass after the trigger goes off.
		if (tmpMode == CONFIGURATION && !waitSequenceStopped(SEQUENCE_STOP_TIMEOUT_MS)) {
			return returnSCPIStatus(context, INVALID_SEQUENCESTATE);
		}
		setServerMode((serverMode_t) tmpMode);
		return returnSCPIStatus(context, SUCCESS);
	}

	return returnSCPIStatus(context, INVALID_MODE);
}

static scpi_result_t RP_DAC_GetAmplitude(scpi_t * context) {
	int32_t numbers[2];
	SCPI_CommandNumbers(context, numbers, 2, 1);
	int channel = numbers[0];
	int component = numbers[1];

	SCPI_ResultDouble(context, getAmplitudeVolt(channel, component));

	return SCPI_RES_OK;
}

static scpi_result_t RP_DAC_SetAmplitude(scpi_t * context) {
	int32_t numbers[2];
	SCPI_CommandNumbers(context, numbers, 2, 1);
	int channel = numbers[0];
	int component = numbers[1];

	double amplitude;
	if (!SCPI_ParamDouble(context, &amplitude, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	int result = setAmplitudeVolt(amplitude, channel, component);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}

	printf("channel = %d; component = %d, amplitude = %f\n", channel, component, amplitude);

	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_DAC_GetOffset(scpi_t * context) {
	int32_t numbers[1];
	SCPI_CommandNumbers(context, numbers, 1, 1);
	int channel = numbers[0];

	double offset = getOffset(channel)/DAC_BASESCALE/getDACScale(channel);
	SCPI_ResultDouble(context, offset);

	return SCPI_RES_OK;
}

static const scpi_choice_def_t output_loads[] = {
	{"HIGHZ", LOAD_HIGH_Z},
	{"OHM50", LOAD_50_OHM},
	SCPI_CHOICE_LIST_END
};

static scpi_result_t RP_DAC_GetLoad(scpi_t * context) {
	int32_t numbers[1];
	SCPI_CommandNumbers(context, numbers, 1, 1);
	int result = getOutputLoad(numbers[0]);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}
	const char * name;
	SCPI_ChoiceToName(output_loads, result, &name);
	SCPI_ResultText(context, name);
	return SCPI_RES_OK;
}

static scpi_result_t RP_DAC_SetLoad(scpi_t * context) {
	if (getServerMode() != CONFIGURATION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}
	int32_t numbers[1];
	SCPI_CommandNumbers(context, numbers, 1, 1);
	int32_t load;
	if (!SCPI_ParamChoice(context, output_loads, &load, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI);
	}
	int result = setOutputLoad(numbers[0], load);
	return returnSCPIStatus(context, result < 0 ? result : SUCCESS);
}

static scpi_result_t RP_DAC_SetOffset(scpi_t * context) {
	int32_t numbers[1];
	SCPI_CommandNumbers(context, numbers, 1, 1);
	int channel = numbers[0];

	double offset;
	if (!SCPI_ParamDouble(context, &offset, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	int result = setOffsetVolt(offset, channel);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}

	return returnSCPIStatus(context, SUCCESS);
}


static scpi_result_t RP_DAC_SetRampingFast(scpi_t * context) {
	int32_t numbers[1];
	SCPI_CommandNumbers(context, numbers, 1, 1);
	int channel = numbers[0];

	double period;
	if (!SCPI_ParamDouble(context, &period, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	int result = setRampingFrequency(1/period, channel);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}
	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_DAC_GetRampingFast(scpi_t * context) {
	int32_t numbers[1];
	SCPI_CommandNumbers(context, numbers, 1, 1);
	int channel = numbers[0];

	double period = getRampingFrequency(channel);
	SCPI_ResultDouble(context, 1/period);
	return SCPI_RES_OK;
}

static scpi_result_t RP_DAC_GetFrequency(scpi_t * context) {
	int32_t numbers[2];
	SCPI_CommandNumbers(context, numbers, 2, 1);
	int channel = numbers[0];
	int component = numbers[1];

	double freq = getFrequency(channel, component);
	SCPI_ResultDouble(context, freq);

	return SCPI_RES_OK;
}

static scpi_result_t RP_DAC_SetFrequency(scpi_t * context) {
	int32_t numbers[2];
	SCPI_CommandNumbers(context, numbers, 2, 1);
	int channel = numbers[0];
	int component = numbers[1];

	double frequency;
	if (!SCPI_ParamDouble(context, &frequency, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	int result = setFrequency(frequency, channel, component);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}

	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_DAC_GetPhase(scpi_t * context) {
	int32_t numbers[2];
	SCPI_CommandNumbers(context, numbers, 2, 1);
	int channel = numbers[0];
	int component = numbers[1];

	SCPI_ResultDouble(context, getPhase(channel, component));

	return SCPI_RES_OK;
}

static scpi_result_t RP_DAC_SetPhase(scpi_t * context) {
	int32_t numbers[2];
	SCPI_CommandNumbers(context, numbers, 2, 1);
	int channel = numbers[0];
	int component = numbers[1];

	double phase;
	if (!SCPI_ParamDouble(context, &phase, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}
	printf("channel = %d; component = %d, phase = %f\n", channel, component, phase);

	int result = setPhase(phase, channel, component);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}

	return returnSCPIStatus(context, SUCCESS);
}

scpi_choice_def_t DAC_modes[] = {
	{"STANDARD", DAC_MODE_STANDARD},
	{"AWG", DAC_MODE_AWG},
	SCPI_CHOICE_LIST_END /* termination of option list */
};

static scpi_result_t RP_DAC_SetDACMode(scpi_t * context) {
	if (getServerMode() != CONFIGURATION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}

	int32_t DAC_mode_selection;

	if (!SCPI_ParamChoice(context, DAC_modes, &DAC_mode_selection, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	int result = setDACMode(DAC_mode_selection);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}

	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_DAC_GetDACMode(scpi_t * context) {
	const char * name;

	SCPI_ChoiceToName(DAC_modes, getDACMode(), &name);
	SCPI_ResultText(context, name);

	return SCPI_RES_OK;
}

scpi_choice_def_t trigger_modes[] = {
	{"INTERNAL", TRIGGER_MODE_INTERNAL},
	{"EXTERNAL", TRIGGER_MODE_EXTERNAL},
	SCPI_CHOICE_LIST_END /* termination of option list */
};

static scpi_result_t RP_DAC_SetTriggerMode(scpi_t * context) {
	if (getServerMode() != CONFIGURATION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}

	int32_t trigger_mode_selection;

	if (!SCPI_ParamChoice(context, trigger_modes, &trigger_mode_selection, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	int result = setTriggerMode(trigger_mode_selection);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}

	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_DAC_GetTriggerMode(scpi_t * context) {
	const char * name;

	SCPI_ChoiceToName(trigger_modes, getTriggerMode(), &name);
	SCPI_ResultText(context, name);

	return SCPI_RES_OK;
}

static scpi_result_t RP_DAC_SetTriggerPropagation(scpi_t * context) {
	if (getServerMode() != CONFIGURATION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}

	int32_t trigger_mode_selection;

	if (!SCPI_ParamChoice(context, onoff_modes, &trigger_mode_selection, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	int result = setTriggerPropagation(trigger_mode_selection);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}

	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_DAC_GetTriggerPropagation(scpi_t * context) {
	const char * name;

	SCPI_ChoiceToName(onoff_modes, getTriggerPropagation(), &name);
	SCPI_ResultText(context, name);

	return SCPI_RES_OK;
}

scpi_choice_def_t signal_types[] = {
	{"SINE", SIGNAL_TYPE_SINE},
	{"SQUARE", SIGNAL_TYPE_SQUARE},
	{"TRIANGLE", SIGNAL_TYPE_TRIANGLE},
	{"SAWTOOTH", SIGNAL_TYPE_SAWTOOTH},
	{"ARBITRARY", SIGNAL_TYPE_ARBITRARY}, // only as a reply
	SCPI_CHOICE_LIST_END /* termination of option list */
};

// Waveforms change only in configuration mode: a new table of component 3 would be written while the
// output plays it.
static scpi_result_t RP_DAC_SetSignalType(scpi_t * context) {
	if (getServerMode() != CONFIGURATION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}
	int32_t numbers[2];
	SCPI_CommandNumbers(context, numbers, 2, 1);
	int channel = numbers[0];
	int component = numbers[1];

	int32_t signal_type_selection;

	if (!SCPI_ParamChoice(context, signal_types, &signal_type_selection, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	int result = setSignalType(signal_type_selection, channel, component);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}

	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_DAC_GetSignalType(scpi_t * context) {
	int32_t numbers[2];
	SCPI_CommandNumbers(context, numbers, 2, 1);
	int channel = numbers[0];
	int component = numbers[1];

	const char * name;

	SCPI_ChoiceToName(signal_types, getSignalType(channel, component), &name);
	SCPI_ResultText(context, name);

	return SCPI_RES_OK;
}

// Without component: samples in volts (at most 1 V), the amplitude of component 3 is set to 1
static scpi_result_t RP_DAC_SetArbitraryWaveform(scpi_t * context) {
	int32_t numbers[1];
	SCPI_CommandNumbers(context, numbers, 1, 1);
	int channel = numbers[0];

	float temp[AWG_BUFF_SIZE];
	if (!readAll(newdatasockfd, temp, AWG_BUFF_SIZE * sizeof(float))) {
		return returnSCPIBool(context, false);
	}
	if (getServerMode() != CONFIGURATION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}
	return returnSCPIBool(context, !setArbitraryWaveform(temp, channel) && !setAmplitudeVolt(1.0, channel, 3));
}

// Samples with a peak of 1; the amplitude of the component stays, like at a change of the signal type
static scpi_result_t RP_DAC_SetComponentWaveform(scpi_t * context) {
	int32_t numbers[2];
	SCPI_CommandNumbers(context, numbers, 2, 1);
	int channel = numbers[0];
	int component = numbers[1];

	float temp[AWG_BUFF_SIZE];
	if (!readAll(newdatasockfd, temp, AWG_BUFF_SIZE * sizeof(float))) {
		return returnSCPIBool(context, false);
	}
	if (getServerMode() != CONFIGURATION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}
	if (component != 3) {
		return returnSCPIStatus(context, INVALID_COMPONENT);
	}
	int result = setArbitraryWaveform(temp, channel);
	return returnSCPIStatus(context, result < 0 ? result : SUCCESS);
}

// Sends the samples over the data connection, then the reply. An error is replied without samples.
static scpi_result_t RP_DAC_GetComponentWaveform(scpi_t * context) {
	int32_t numbers[2];
	SCPI_CommandNumbers(context, numbers, 2, 1);
	const float *samples = getArbitraryWaveform(numbers[0]);
	if (samples == NULL) {
		return returnSCPIStatus(context, INVALID_CHANNEL);
	}
	if (numbers[1] != 3) {
		return returnSCPIStatus(context, INVALID_COMPONENT);
	}
	sendWaveformToClient(samples);
	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_ADC_SetDecimation(scpi_t * context) {
	if (getServerMode() != CONFIGURATION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}

	uint32_t decimation;
	if (!SCPI_ParamInt32(context, &decimation, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	// The registers hold the steps in clock cycles; their length in samples stays the same
	int samplesPerStep = getSamplesPerStep();
	int counterSamplesPerStep = getCounterSamplesPerStep();
	if ((int64_t) MAX(samplesPerStep, counterSamplesPerStep) * decimation > INT32_MAX) {
		return returnSCPIStatus(context, INVALID_VALUE);
	}

	printf("set dec = %d \n", decimation);
	int result = setDecimation((uint16_t)decimation);
	if (result < 0) {
		printf("Could not set decimation!");
		return returnSCPIStatus(context, result);
	}
	setSamplesPerStep(samplesPerStep);
	setCounterSamplesPerStep(counterSamplesPerStep);

	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_ADC_GetDecimation(scpi_t * context) {
	uint16_t dec = getDecimation();
	
	SCPI_ResultUInt16(context, dec);
	return SCPI_RES_OK;
}


static scpi_result_t RP_DAC_SetSamplesPerStep(scpi_t * context) {
	if(!isSequenceConfigurable()) {
		return returnSCPIStatus(context, INVALID_SEQUENCESTATE);
	}

	if (!SCPI_ParamInt32(context, &numSamplesPerStep, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	// Adapt the slowDAC frequency to match the step length
	setSamplesPerStep(numSamplesPerStep);
	seqState = CONFIG;
	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_DAC_GetSamplesPerStep(scpi_t * context) {
	SCPI_ResultInt32(context, getSamplesPerStep());

	return SCPI_RES_OK;
}


static scpi_result_t RP_Counter_SetSamplesPerStep(scpi_t * context) {
	if(!isSequenceConfigurable()) {
		return returnSCPIStatus(context, INVALID_SEQUENCESTATE);
	}

	uint32_t numCounterSamplesPerStep = 0;
	if (!SCPI_ParamInt32(context, &numCounterSamplesPerStep, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	setCounterSamplesPerStep(numCounterSamplesPerStep);
	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_Counter_GetSamplesPerStep(scpi_t * context) {
	SCPI_ResultInt32(context, getCounterSamplesPerStep());

	return SCPI_RES_OK;
}

static scpi_result_t RP_DAC_SetNumSlowDACChan(scpi_t * context) {
	if(!isSequenceConfigurable()) {
		return returnSCPIStatus(context, INVALID_SEQUENCESTATE);
	}

	readyConfigSequence();

	int32_t numChan;
	if (!SCPI_ParamInt32(context, &numChan, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI);
	}
	if (numChan < 1 || numChan > SEQ_CHANNELS) {
		return returnSCPIStatus(context, INVALID_VALUE);
	}
	numSlowDACChan = numChan;

	seqState = CONFIG;
	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_DAC_GetNumSlowDACChan(scpi_t * context) {
	SCPI_ResultInt32(context, numSlowDACChan);

	return SCPI_RES_OK;
}

static scpi_result_t RP_DAC_GetSlowDACLostSteps(scpi_t * context) {
	SCPI_ResultInt32(context, numSlowDACLostSteps);

	return SCPI_RES_OK;
}

static scpi_result_t RP_ADC_SlowDACInterpolation(scpi_t * context) {
	if (getServerMode() != CONFIGURATION) {
		return SCPI_RES_ERR;
	}

	int32_t tmp;
	if (!SCPI_ParamInt32(context, &tmp, TRUE)) {
		return SCPI_RES_ERR;
	}
	slowDACInterpolation = (tmp == 1);

	return SCPI_RES_OK;
}

static scpi_result_t RP_ADC_SetNumSlowADCChan(scpi_t * context) {
	if(!isSequenceConfigurable()) {
		return returnSCPIStatus(context, INVALID_SEQUENCESTATE);
	}

	if (!SCPI_ParamInt32(context, &numSlowADCChan, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}
	
	seqState = CONFIG;
	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_ADC_GetNumSlowADCChan(scpi_t * context) {
	SCPI_ResultInt32(context, numSlowADCChan);

	return SCPI_RES_OK;
}

static scpi_result_t RP_ADC_GetCurrentWP(scpi_t * context) {
	SCPI_ResultUInt64(context, getTotalWritePointer());
	return SCPI_RES_OK;
}

static scpi_result_t RP_ADC_GetBufferSize(scpi_t * context) {
	SCPI_ResultUInt64(context, ADC_BUFF_SIZE);
	return SCPI_RES_OK;
}

static scpi_result_t RP_ADC_GetData(scpi_t * context) {
	// Reading is only possible while an acquisition is running
	if (getServerMode() != ACQUISITION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}

	if (!SCPI_ParamInt64(context, &reqWP, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	if (!SCPI_ParamInt64(context, &numSamples, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	transmissionState = SIMPLE;
	return SCPI_ResultBool(context, true); // Signal that server starts sending
}

static scpi_result_t RP_ADC_GetPipelinedData(scpi_t * context) {
	if (getServerMode() != ACQUISITION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}
	
	if (!SCPI_ParamInt64(context, &reqWP, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	if (!SCPI_ParamInt64(context, &numSamples, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	if (!SCPI_ParamInt64(context, &chunkSize, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	transmissionState = PIPELINE;
	return SCPI_ResultBool(context, true); // Signal that server starts sending;

}

static scpi_result_t RP_ADC_StopData(scpi_t * context) {
	transmissionState_t state = transmissionState;
	transmissionState = IDLE;
	return SCPI_ResultBool(context, state != IDLE);
}

static scpi_result_t RP_ADC_Slow_GetFrames(scpi_t * context) {
	// Reading is only possible while an acquisition is running
	if (getServerMode() != ACQUISITION) {
		return SCPI_RES_ERR;
	}

	int64_t frame;
	if (!SCPI_ParamInt64(context, &frame, TRUE)) {
		return SCPI_RES_ERR;
	}

	int64_t numFrames;
	if (!SCPI_ParamInt64(context, &numFrames, TRUE)) {
		return SCPI_RES_ERR;
	}

	//printf("invoke sendDataToHost()");
	//sendSlowFramesToHost(frame, numFrames);

	return SCPI_RES_OK;
}

static scpi_result_t RP_XADC_GetXADCValueVolt(scpi_t * context) {
	int32_t numbers[1];
	SCPI_CommandNumbers(context, numbers, 1, 1);
	int channel = numbers[0];
	if (channel < 0 || channel > 3) {
		return returnSCPIStatus(context, INVALID_CHANNEL);
	}

	double val = getXADCValueVolt(channel);

	printf("XADC value = %f \n", val);

	SCPI_ResultDouble(context, val);

	return SCPI_RES_OK;
}

scpi_choice_def_t inout_modes[] = {
	{"IN", DIO_IN},
	{"OUT", DIO_OUT},
	SCPI_CHOICE_LIST_END /* termination of option list */
};

static scpi_result_t RP_DIO_GetDIODirection(scpi_t * context, bool pinSide) {
	int32_t numbers[1];
	SCPI_CommandNumbers(context, numbers, 1, 1);
	int pin_number = numbers[0];
	char pin[8];
	pinSide ? sprintf(pin, "DIO%d_P", pin_number) : sprintf(pin, "DIO%d_N", pin_number);

	int result = getDIODirection(pin);

	if (result < 0) {
		return returnSCPIStatus(context, result);
	}

	const char* name;
	SCPI_ChoiceToName(inout_modes, result, &name);
	SCPI_ResultText(context, name);

	return SCPI_RES_OK;
}

static scpi_result_t RP_DIO_GetDIODirectionN(scpi_t * context) {
	return RP_DIO_GetDIODirection(context, false);
}

static scpi_result_t RP_DIO_GetDIODirectionP(scpi_t * context) {
	return RP_DIO_GetDIODirection(context, true);
}

static scpi_result_t RP_DIO_SetDIODirection(scpi_t * context, bool pinSide) {
	int32_t numbers[1];
	SCPI_CommandNumbers(context, numbers, 1, 1);
	int pin_number = numbers[0];
	char pin[8];
	pinSide ? sprintf(pin, "DIO%d_P", pin_number) : sprintf(pin, "DIO%d_N", pin_number);

	int32_t DIO_pin_output_selection;
	if (!SCPI_ParamChoice(context, inout_modes, &DIO_pin_output_selection, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	int result = setDIODirection(pin, DIO_pin_output_selection);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}

	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_DIO_SetDIODirectionN(scpi_t * context) {
	return RP_DIO_SetDIODirection(context, false);
}

static scpi_result_t RP_DIO_SetDIODirectionP(scpi_t * context) {
	return RP_DIO_SetDIODirection(context, true);
}

static scpi_result_t RP_DIO_SetDIOOutput(scpi_t * context, bool pinSide) {
	int32_t numbers[1];
	SCPI_CommandNumbers(context, numbers, 1, 1);
	int pin_number = numbers[0];
	char pin[8];
	pinSide ? sprintf(pin, "DIO%d_P", pin_number) : sprintf(pin, "DIO%d_N", pin_number);

	int32_t DIO_pin_output_selection;
	if (!SCPI_ParamChoice(context, onoff_modes, &DIO_pin_output_selection, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	int result = setDIO(pin, DIO_pin_output_selection);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}

	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_DIO_SetDIOOutputN(scpi_t * context) {
	return RP_DIO_SetDIOOutput(context, false);
}

static scpi_result_t RP_DIO_SetDIOOutputP(scpi_t * context) {
	return RP_DIO_SetDIOOutput(context, true);
}

static scpi_result_t RP_DIO_GetDIOOutput(scpi_t * context, bool pinSide) {
	int32_t numbers[1];
	SCPI_CommandNumbers(context, numbers, 1, 1);
	int pin_number = numbers[0];
	char pin[8];
	pinSide ? sprintf(pin, "DIO%d_P", pin_number) : sprintf(pin, "DIO%d_N", pin_number);
	
	int result = getDIO(pin);

	if (result < 0) {
		return returnSCPIStatus(context, result);
	}

	const char* name;
	SCPI_ChoiceToName(onoff_modes, result,  &name);
	SCPI_ResultText(context, name);

	return SCPI_RES_OK;
}

static scpi_result_t RP_DIO_GetDIOOutputN(scpi_t * context) {
	return RP_DIO_GetDIOOutput(context, false);
}

static scpi_result_t RP_DIO_GetDIOOutputP(scpi_t * context) {
	return RP_DIO_GetDIOOutput(context, true);
}




static scpi_result_t RP_DIO_SetDIOHBridge(scpi_t * context, bool pinSide) {
	int32_t numbers[1];
	SCPI_CommandNumbers(context, numbers, 1, 1);
	int pin_number = numbers[0];
	char pin[8];
	pinSide ? sprintf(pin, "DIO%d_P", pin_number) : sprintf(pin, "DIO%d_N", pin_number);

	int32_t DIO_pin_output_selection;
	if (!SCPI_ParamChoice(context, onoff_modes, &DIO_pin_output_selection, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	int result = setDIOHBridge(pin, DIO_pin_output_selection);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}

	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_DIO_SetDIOHBridgeN(scpi_t * context) {
	return RP_DIO_SetDIOHBridge(context, false);
}

static scpi_result_t RP_DIO_SetDIOHBridgeP(scpi_t * context) {
	return RP_DIO_SetDIOHBridge(context, true);
}

static scpi_result_t RP_DIO_GetDIOHBridge(scpi_t * context, bool pinSide) {
	int32_t numbers[1];
	SCPI_CommandNumbers(context, numbers, 1, 1);
	int pin_number = numbers[0];
	char pin[8];
	pinSide ? sprintf(pin, "DIO%d_P", pin_number) : sprintf(pin, "DIO%d_N", pin_number);
	
	int result = getDIOHBridge(pin);

	if (result < 0) {
		return returnSCPIStatus(context, result);
	}

	const char* name;
	SCPI_ChoiceToName(onoff_modes, result,  &name);
	SCPI_ResultText(context, name);

	return SCPI_RES_OK;
}

static scpi_result_t RP_DIO_GetDIOHBridgeN(scpi_t * context) {
	return RP_DIO_GetDIOHBridge(context, false);
}

static scpi_result_t RP_DIO_GetDIOHBridgeP(scpi_t * context) {
	return RP_DIO_GetDIOHBridge(context, true);
}


static scpi_result_t RP_GetWatchdogMode(scpi_t * context) {
	const char * name;

	SCPI_ChoiceToName(onoff_modes, getWatchdogMode(), &name);
	SCPI_ResultText(context, name);

	return SCPI_RES_OK;
}

static scpi_result_t RP_SetWatchdogMode(scpi_t * context) {
	int32_t watchdog_mode_selection;

	if (!SCPI_ParamChoice(context, onoff_modes, &watchdog_mode_selection, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	int result = setWatchdogMode(watchdog_mode_selection);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}

	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_GetWatchdogTimeout(scpi_t * context) {
	REQUIRE_IMAGE(12);
	SCPI_ResultDouble(context, getWatchdogTimeout());
	return SCPI_RES_OK;
}

static scpi_result_t RP_SetWatchdogTimeout(scpi_t * context) {
	REQUIRE_IMAGE(12);
	if (getServerMode() != CONFIGURATION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}
	double timeout;
	if (!SCPI_ParamDouble(context, &timeout, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI);
	}
	int result = setWatchdogTimeout(timeout);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}
	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_GetWatchdogAlive(scpi_t * context) {
	REQUIRE_IMAGE(12);
	const char * name;
	SCPI_ChoiceToName(onoff_modes, getWatchdogAlive(), &name);
	SCPI_ResultText(context, name);
	return SCPI_RES_OK;
}

static scpi_result_t RP_SetWatchdogAlive(scpi_t * context) {
	REQUIRE_IMAGE(12);
	int32_t mode;
	if (!SCPI_ParamChoice(context, onoff_modes, &mode, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI);
	}
	int result = setWatchdogAlive(mode);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}
	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_GetWatchdogState(scpi_t * context) {
	REQUIRE_IMAGE(12);
	SCPI_ResultInt32(context, getWatchdogState());
	return SCPI_RES_OK;
}

static scpi_result_t RP_ADC_GetSaturation(scpi_t * context) {
	REQUIRE_IMAGE(12);
	int32_t numbers[1];
	SCPI_CommandNumbers(context, numbers, 1, 1);
	SCPI_ResultInt32(context, getSaturation(numbers[0]));
	return SCPI_RES_OK;
}

static scpi_result_t RP_ADC_GetInputFilterCoefficients(scpi_t * context) {
	REQUIRE_IMAGE(12);
	int32_t numbers[1];
	SCPI_CommandNumbers(context, numbers, 1, 1);
	uint32_t coeffs[4];
	int result = getInputFilterCoefficients(numbers[0], coeffs);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}
	SCPI_ResultArrayUInt32(context, coeffs, 4, SCPI_FORMAT_ASCII);
	return SCPI_RES_OK;
}

static scpi_result_t RP_ADC_SetInputFilterCoefficients(scpi_t * context) {
	REQUIRE_IMAGE(12);
	if (getServerMode() != CONFIGURATION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}
	int32_t numbers[1];
	SCPI_CommandNumbers(context, numbers, 1, 1);
	uint32_t coeffs[4];
	for (int i = 0; i < 4; i++) {
		if (!SCPI_ParamUInt32(context, &coeffs[i], TRUE)) {
			return returnSCPIStatus(context, INVALID_SCPI);
		}
	}
	int result = setInputFilterCoefficients(numbers[0], coeffs[0], coeffs[1], coeffs[2], coeffs[3]);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}
	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_ADC_GetInputFilter(scpi_t * context) {
	REQUIRE_IMAGE(12);
	int32_t numbers[1];
	SCPI_CommandNumbers(context, numbers, 1, 1);
	int result = getInputFilterEnabled(numbers[0]);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}
	const char * name;
	SCPI_ChoiceToName(onoff_modes, result, &name);
	SCPI_ResultText(context, name);
	return SCPI_RES_OK;
}

static scpi_result_t RP_ADC_SetInputFilter(scpi_t * context) {
	REQUIRE_IMAGE(12);
	if (getServerMode() != CONFIGURATION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}
	int32_t numbers[1];
	SCPI_CommandNumbers(context, numbers, 1, 1);
	int32_t mode;
	if (!SCPI_ParamChoice(context, onoff_modes, &mode, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI);
	}
	int result = setInputFilterEnabled(numbers[0], mode);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}
	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_DAC_GetChirp(scpi_t * context) {
	REQUIRE_IMAGE(12);
	int32_t numbers[2];
	SCPI_CommandNumbers(context, numbers, 2, 1);
	SCPI_ResultDouble(context, getChirpRate(numbers[0], numbers[1]));
	return SCPI_RES_OK;
}

static scpi_result_t RP_DAC_GetChirpEnd(scpi_t * context) {
	REQUIRE_IMAGE(12);
	int32_t numbers[2];
	SCPI_CommandNumbers(context, numbers, 2, 1);
	SCPI_ResultDouble(context, getChirpEnd(numbers[0], numbers[1]));
	return SCPI_RES_OK;
}

static scpi_result_t RP_DAC_SetChirpEnd(scpi_t * context) {
	REQUIRE_IMAGE(12);
	int32_t numbers[2];
	SCPI_CommandNumbers(context, numbers, 2, 1);
	double frequency;
	if (!SCPI_ParamDouble(context, &frequency, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI);
	}
	int result = setChirpEnd(frequency, numbers[0], numbers[1]);
	return returnSCPIStatus(context, result < 0 ? result : SUCCESS);
}

static scpi_result_t RP_DAC_SetChirp(scpi_t * context) {
	REQUIRE_IMAGE(12);
	int32_t numbers[2];
	SCPI_CommandNumbers(context, numbers, 2, 1);
	double rate;
	if (!SCPI_ParamDouble(context, &rate, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI);
	}
	int result = setChirpRate(rate, numbers[0], numbers[1]);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}
	return returnSCPIStatus(context, SUCCESS);
}

scpi_choice_def_t complex_amplitude_modes[] = {
	{"OFF", COMPLEX_AMPLITUDE_OFF},
	{"SINE", COMPLEX_AMPLITUDE_SINE},
	{"COSINE", COMPLEX_AMPLITUDE_COSINE},
	SCPI_CHOICE_LIST_END /* termination of option list */
};

static scpi_result_t RP_DAC_GetComplexAmplitudeMode(scpi_t * context) {
	REQUIRE_IMAGE(12);
	int32_t numbers[2];
	SCPI_CommandNumbers(context, numbers, 2, 1);
	int result = getComplexAmplitudeMode(numbers[0], numbers[1]);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}
	const char * name;
	SCPI_ChoiceToName(complex_amplitude_modes, result, &name);
	SCPI_ResultText(context, name);
	return SCPI_RES_OK;
}

static scpi_result_t RP_DAC_SetComplexAmplitudeMode(scpi_t * context) {
	REQUIRE_IMAGE(12);
	if (getServerMode() != CONFIGURATION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}

	int32_t numbers[2];
	SCPI_CommandNumbers(context, numbers, 2, 1);
	int32_t mode;
	if (!SCPI_ParamChoice(context, complex_amplitude_modes, &mode, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI);
	}
	int result = setComplexAmplitudeMode(mode, numbers[0], numbers[1]);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}
	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_DAC_GetComplexAmplitude(scpi_t * context) {
	REQUIRE_IMAGE(12);
	int32_t numbers[2];
	SCPI_CommandNumbers(context, numbers, 2, 1);
	double c[2];
	int result = getComplexAmplitudeVolt(c, numbers[0], numbers[1]);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}
	SCPI_ResultArrayDouble(context, c, 2, SCPI_FORMAT_ASCII);
	return SCPI_RES_OK;
}

static scpi_result_t RP_DAC_SetComplexAmplitude(scpi_t * context) {
	REQUIRE_IMAGE(12);
	int32_t numbers[2];
	SCPI_CommandNumbers(context, numbers, 2, 1);
	double re, im;
	if (!SCPI_ParamDouble(context, &re, TRUE) || !SCPI_ParamDouble(context, &im, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI);
	}
	int result = setComplexAmplitudeVolt(re, im, numbers[0], numbers[1]);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}
	return returnSCPIStatus(context, SUCCESS);
}

// Delays in clock cycles (8 ns) for the current decimation and FIR setting; the
// total is DAC + ADC (the analog delay of the board is not part of it).
static scpi_result_t RP_GetDelayDAC(scpi_t * context) {
	REQUIRE_IMAGE(12);
	SCPI_ResultDouble(context, getDelayDAC());
	return SCPI_RES_OK;
}

static scpi_result_t RP_GetDelayADC(scpi_t * context) {
	REQUIRE_IMAGE(12);
	SCPI_ResultDouble(context, getDelayADC());
	return SCPI_RES_OK;
}

static scpi_result_t RP_GetDelay(scpi_t * context) {
	REQUIRE_IMAGE(12);
	SCPI_ResultDouble(context, getDelayDAC() + getDelayADC());
	return SCPI_RES_OK;
}

static scpi_result_t RP_ClearStatusFlags(scpi_t * context) {
	REQUIRE_IMAGE(12);
	clearStatusFlags();
	return returnSCPIStatus(context, SUCCESS);
}

// In every mode: stopping the output must also be possible during a data transfer.
static scpi_result_t RP_DAC_StopOutputs(scpi_t * context) {
	REQUIRE_IMAGE(12);
	stopOutputs();
	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_ADC_GetFIREnabled(scpi_t * context) {
	const char * name;

	SCPI_ChoiceToName(onoff_modes, getFIREnabled(), &name);
	SCPI_ResultText(context, name);
	
	printf("get fir enabled: %d\n", getFIREnabled());

	return SCPI_RES_OK;
}

static scpi_result_t RP_ADC_SetFIREnabled(scpi_t * context) {
	if (getServerMode() != CONFIGURATION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}

	int32_t fir_enabled_selection;

	if (!SCPI_ParamChoice(context, onoff_modes, &fir_enabled_selection, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI);
	}

	printf("set fir enabled: %d\n", fir_enabled_selection);

	int result = setFIREnabled(fir_enabled_selection);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}

	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_GetMasterTrigger(scpi_t * context) {
	const char * name;

	SCPI_ChoiceToName(onoff_modes, getMasterTrigger(), &name);
	SCPI_ResultText(context, name);

	return SCPI_RES_OK;
}

static scpi_result_t RP_SetMasterTrigger(scpi_t * context) {
	int32_t master_trigger_selection;

	if (!SCPI_ParamChoice(context, onoff_modes, &master_trigger_selection, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI);
	}

	// Stopping must be possible in every mode, also during a data transfer.
	if (master_trigger_selection == ON && getServerMode() != ACQUISITION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}

	int result = setMasterTrigger(master_trigger_selection);
	if (master_trigger_selection == OFF) {
		setEnableRampDown(OFF, 0);
		setEnableRampDown(OFF, 1);
	}
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}
	// Reply only after the control thread has stopped the sequence, so the client can
	// configure the next sequence right away.
	if (master_trigger_selection == OFF && !waitSequenceStopped(SEQUENCE_STOP_TIMEOUT_MS)) {
		return returnSCPIStatus(context, INVALID_SEQUENCESTATE);
	}

	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_DAC_SetEnableRamping(scpi_t *context) {
	if (getServerMode() != CONFIGURATION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}

	int32_t numbers[1];
	SCPI_CommandNumbers(context, numbers, 1, 1);
	int channel = numbers[0];

	int32_t ramping_selection;

	if (!SCPI_ParamChoice(context, onoff_modes, &ramping_selection, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	int result = setEnableRamping(ramping_selection, channel);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}
	// The steps after the end of a sequence depend on it, and they can be in the sequence memory already.
	if (seqState == PREPARED) {
		prepareSequence();
	}

	return returnSCPIStatus(context, SUCCESS);

}

static scpi_result_t RP_DAC_GetEnableRamping(scpi_t *context) {
	int32_t numbers[1];
	SCPI_CommandNumbers(context, numbers, 1, 1);
	int channel = numbers[0];

	const char * name;

	SCPI_ChoiceToName(onoff_modes, getEnableRamping(channel), &name);
	SCPI_ResultText(context, name);

	return SCPI_RES_OK;
}

static scpi_result_t RP_DAC_SetEnableRampDown(scpi_t *context) {
	if (!(getServerMode() == ACQUISITION || getServerMode() == TRANSMISSION)) {
		return returnSCPIStatus(context, INVALID_MODE);
	}

	int32_t numbers[1];
	SCPI_CommandNumbers(context, numbers, 1, 1);
	int channel = numbers[0];

	int32_t ramping_selection;

	if (!SCPI_ParamChoice(context, onoff_modes, &ramping_selection, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	int result = setEnableRampDown(ramping_selection, channel);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}

	return returnSCPIStatus(context, SUCCESS);

}

static scpi_result_t RP_DAC_GetEnableRampDown(scpi_t *context) {
	int32_t numbers[1];
	SCPI_CommandNumbers(context, numbers, 1, 1);
	int channel = numbers[0];

	const char * name;

	SCPI_ChoiceToName(onoff_modes, getEnableRampDown(channel), &name);
	SCPI_ResultText(context, name);

	return SCPI_RES_OK;
}

static scpi_result_t RP_DAC_GetRampingStatus(scpi_t *context) {
	int status = getRampingState();
	SCPI_ResultInt(context, status);
	return SCPI_RES_OK;
}

static scpi_result_t RP_GetKeepAliveReset(scpi_t * context) {
	const char * name;

	SCPI_ChoiceToName(onoff_modes, getKeepAliveReset(), &name);
	SCPI_ResultText(context, name);

	return SCPI_RES_OK;
}

// In every mode: a client needs it to switch the trigger of a cluster off.
static scpi_result_t RP_SetKeepAliveReset(scpi_t * context) {
	int32_t param;

	if (!SCPI_ParamChoice(context, onoff_modes, &param, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	int result = setKeepAliveReset(param);
	if (param == OFF) {
		setEnableRampDown(OFF, 0);
		setEnableRampDown(OFF, 1);
	}
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}

	return returnSCPIStatus(context, SUCCESS);
}



static scpi_result_t RP_GetInstantResetMode(scpi_t * context) {
	const char * name;

	SCPI_ChoiceToName(onoff_modes, getInstantResetMode(), &name);
	SCPI_ResultText(context, name);

	return SCPI_RES_OK;
}

static scpi_result_t RP_SetInstantResetMode(scpi_t * context) {
	int32_t instant_reset_mode_selection;

	if (!SCPI_ParamChoice(context, onoff_modes, &instant_reset_mode_selection, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	int result = setInstantResetMode(instant_reset_mode_selection);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}

	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_GetInstantResetForwarding(scpi_t * context) {
	REQUIRE_IMAGE(12);
	const char * name;
	SCPI_ChoiceToName(onoff_modes, getInstantResetForwarding(), &name);
	SCPI_ResultText(context, name);
	return SCPI_RES_OK;
}

static scpi_result_t RP_SetInstantResetForwarding(scpi_t * context) {
	REQUIRE_IMAGE(12);
	int32_t mode;
	if (!SCPI_ParamChoice(context, onoff_modes, &mode, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI);
	}
	int result = setInstantResetForwarding(mode);
	return returnSCPIStatus(context, result < 0 ? result : SUCCESS);
}

static scpi_result_t RP_GetTriggerWait(scpi_t * context) {
	REQUIRE_IMAGE(12);
	SCPI_ResultInt32(context, getTriggerWait());
	return SCPI_RES_OK;
}

static scpi_result_t RP_SetTriggerWait(scpi_t * context) {
	REQUIRE_IMAGE(12);
	if (getServerMode() != CONFIGURATION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}
	int32_t cycles;
	if (!SCPI_ParamInt32(context, &cycles, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI);
	}
	int result = setTriggerWait(cycles);
	return returnSCPIStatus(context, result < 0 ? result : SUCCESS);
}

static scpi_result_t RP_GetLeadIn(scpi_t * context) {
	REQUIRE_IMAGE(12);
	const char * name;
	SCPI_ChoiceToName(onoff_modes, getLeadIn(), &name);
	SCPI_ResultText(context, name);
	return SCPI_RES_OK;
}

static scpi_result_t RP_SetLeadIn(scpi_t * context) {
	REQUIRE_IMAGE(12);
	if (getServerMode() != CONFIGURATION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}
	int32_t mode;
	if (!SCPI_ParamChoice(context, onoff_modes, &mode, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI);
	}
	int result = setLeadIn(mode);
	return returnSCPIStatus(context, result < 0 ? result : SUCCESS);
}

static scpi_result_t RP_DAC_GetInterval(scpi_t * context) {
	REQUIRE_IMAGE(12);
	SCPI_ResultInt32(context, getDACInterval());
	return SCPI_RES_OK;
}

static scpi_result_t RP_DAC_SetInterval(scpi_t * context) {
	REQUIRE_IMAGE(12);
	if (getServerMode() != CONFIGURATION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}
	int32_t cycles;
	if (!SCPI_ParamInt32(context, &cycles, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI);
	}
	int result = setDACInterval(cycles);
	return returnSCPIStatus(context, result < 0 ? result : SUCCESS);
}

static scpi_result_t RP_PeripheralAResetN(scpi_t * context) {
	SCPI_ResultBool(context, getPeripheralAResetN());

	return SCPI_RES_OK;
}

static scpi_result_t RP_FourierSynthAResetN(scpi_t * context) {
	SCPI_ResultBool(context, getFourierSynthAResetN());

	return SCPI_RES_OK;
}

static scpi_result_t RP_PDMAResetN(scpi_t * context) {
	SCPI_ResultBool(context, getPDMAResetN());

	return SCPI_RES_OK;
}

static scpi_result_t RP_WriteToRAMAResetN(scpi_t * context) {
	SCPI_ResultBool(context, getWriteToRAMAResetN());

	return SCPI_RES_OK;
}

static scpi_result_t RP_XADCAResetN(scpi_t * context) {
	SCPI_ResultBool(context, getXADCAResetN());

	return SCPI_RES_OK;
}

static scpi_result_t RP_WatchdogStatus(scpi_t * context) {
	SCPI_ResultBool(context, getWatchdogStatus());

	return SCPI_RES_OK;
}

static scpi_result_t RP_InstantResetStatus(scpi_t * context) {
	SCPI_ResultBool(context, getInstantResetStatus());

	return SCPI_RES_OK;
}

static scpi_result_t RP_InstantResetTriggered(scpi_t * context) {
	SCPI_ResultBool(context, !getFourierSynthAResetN()); // when the instant reset is triggered, the AResetN of the Fourier Synth is low

	return SCPI_RES_OK;
}

static scpi_result_t RP_DAC_SetValueLUT(scpi_t * context) {

	readyConfigSequence();

	int stepsPerRepetition = 0;
	if (!SCPI_ParamInt32(context, &stepsPerRepetition, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	int repetitions = 0;
	if (!SCPI_ParamInt32(context, &repetitions, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	if(numSlowDACChan > 0 && isSequenceConfigurable()) {
		if(configSeq->LUT != NULL) {
			free(configSeq->LUT);
			configSeq->LUT = NULL;
			// Also clear enable, s.t. both are consistent
			if (configSeq->enableLUT != NULL) {
				free(configSeq->enableLUT);
				configSeq->enableLUT = NULL;
			}
		}
		printf("Allocating slowDACLUT\n");
		float * temp  = (float *)calloc(numSlowDACChan, stepsPerRepetition * sizeof(float));

		if (!readAll(newdatasockfd, temp, numSlowDACChan * stepsPerRepetition * sizeof(float))) {
			free(temp);
			return returnSCPIStatus(context, INVALID_VALUE);
		}

		printf("Setting Arbitray LUT\n");
		configSeq->LUT = temp;
		configSeq->numRepetitions = repetitions;
		configSeq->numStepsPerRepetition = stepsPerRepetition;
		seqState = CONFIG;
		return returnSCPIStatus(context, SUCCESS);
	}
	else {
		discardUpload((size_t) numSlowDACChan * stepsPerRepetition * sizeof(float), numSlowDACChan > 0 && stepsPerRepetition >= 0);
		return returnSCPIStatus(context, INVALID_SEQUENCESTATE);
	}
}

static scpi_result_t RP_DAC_SetEnableLUT(scpi_t * context) {
	
	readyConfigSequence();

	if(configSeq->LUT != NULL && numSlowDACChan > 0 && isSequenceConfigurable()) {
		if(configSeq->enableLUT != NULL) {
			free(configSeq->enableLUT);
			configSeq->enableLUT = NULL;
		}
		printf("Allocating enableDACLUT\n");
		configSeq->enableLUT = (bool *)calloc(numSlowDACChan, configSeq->numStepsPerRepetition * sizeof(bool));

		if (!readAll(newdatasockfd, configSeq->enableLUT, numSlowDACChan * configSeq->numStepsPerRepetition * sizeof(bool))) {
			free(configSeq->enableLUT);
			configSeq->enableLUT = NULL;
			return returnSCPIStatus(context, INVALID_VALUE);
		}
		seqState = CONFIG;
		return returnSCPIStatus(context, SUCCESS);
	}
	else {
		// the client sends one value per channel and step of its value LUT
		discardUpload((size_t) numSlowDACChan * (configSeq->LUT != NULL ? configSeq->numStepsPerRepetition : 0) * sizeof(bool),
			configSeq->LUT != NULL && numSlowDACChan > 0);
		return returnSCPIStatus(context, INVALID_SEQUENCESTATE);
	}
}

static scpi_result_t RP_DAC_SetResyncLUT(scpi_t * context) {

	readyConfigSequence();

	if(configSeq->LUT != NULL && numSlowDACChan > 0 && isSequenceConfigurable()) {
		if(configSeq->resyncLUT != NULL) {
			free(configSeq->resyncLUT);
			configSeq->resyncLUT = NULL;
		}

		int numChan = numSlowDACChan > 2 ? 2 : numSlowDACChan;
		printf("Allocating ressyncLUT\n");
		configSeq->resyncLUT = (bool *)calloc(numChan, configSeq->numStepsPerRepetition * sizeof(bool));

		if (!readAll(newdatasockfd, configSeq->resyncLUT, numChan * configSeq->numStepsPerRepetition * sizeof(bool))) {
			free(configSeq->resyncLUT);
			configSeq->resyncLUT = NULL;
			return returnSCPIStatus(context, INVALID_VALUE);
		}
		seqState = CONFIG;
		return returnSCPIStatus(context, SUCCESS);
	}
	else {
		int numChan = numSlowDACChan > 2 ? 2 : numSlowDACChan;
		discardUpload((size_t) numChan * (configSeq->LUT != NULL ? configSeq->numStepsPerRepetition : 0) * sizeof(bool),
			configSeq->LUT != NULL && numSlowDACChan > 0);
		return returnSCPIStatus(context, INVALID_SEQUENCESTATE);
	}

}

static scpi_result_t RP_DAC_SetUpLUT(scpi_t * context) {

	readyConfigSequence();

	int stepsPerRepetition = 0;
	if (!SCPI_ParamInt32(context, &stepsPerRepetition, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	int repetitions = 0;
	if (!SCPI_ParamInt32(context, &repetitions, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	if(numSlowDACChan > 0 && isSequenceConfigurable()) {
		if(configSeq->rampUp != NULL) {
			freeRamping(configSeq->rampUp);
			configSeq->rampUp = NULL;
		}
		printf("Allocating RampUp LUT\n");
		float * temp  = (float *)calloc(numSlowDACChan, stepsPerRepetition * sizeof(float));

		if (!readAll(newdatasockfd, temp, numSlowDACChan * stepsPerRepetition * sizeof(float))) {
			free(temp);
			return returnSCPIStatus(context, INVALID_VALUE);
		}

		printf("Setting RampUp LUT\n");
		rampingData_t * ramp = allocRamping();
		ramp->LUT = temp;
		ramp->numRepetitions = repetitions;
		ramp->numStepsPerRepetition = stepsPerRepetition;
		configSeq->rampUp = ramp;
		seqState = CONFIG;
		return returnSCPIStatus(context, SUCCESS);
	}
	else {
		discardUpload((size_t) numSlowDACChan * stepsPerRepetition * sizeof(float), numSlowDACChan > 0 && stepsPerRepetition >= 0);
		return returnSCPIStatus(context, INVALID_SEQUENCESTATE);
	}
}

static scpi_result_t RP_DAC_SetDownLUT(scpi_t * context) {
	readyConfigSequence();

	int stepsPerRepetition = 0;
	if (!SCPI_ParamInt32(context, &stepsPerRepetition, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	int repetitions = 0;
	if (!SCPI_ParamInt32(context, &repetitions, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	if(numSlowDACChan > 0 && isSequenceConfigurable()) {
		if(configSeq->rampDown != NULL) {
			freeRamping(configSeq->rampDown);
			configSeq->rampDown = NULL;
		}
		printf("Allocating RampDown LUT\n");
		float * temp  = (float *)calloc(numSlowDACChan, stepsPerRepetition * sizeof(float));

		if (!readAll(newdatasockfd, temp, numSlowDACChan * stepsPerRepetition * sizeof(float))) {
			free(temp);
			return returnSCPIStatus(context, INVALID_VALUE);
		}

		printf("Setting RampDown LUT\n");
		rampingData_t * ramp = allocRamping();
		ramp->LUT = temp;
		ramp->numRepetitions = repetitions;
		ramp->numStepsPerRepetition = stepsPerRepetition;
		configSeq->rampDown = ramp;
		seqState = CONFIG;
		return returnSCPIStatus(context, SUCCESS);
	}
	else {
		discardUpload((size_t) numSlowDACChan * stepsPerRepetition * sizeof(float), numSlowDACChan > 0 && stepsPerRepetition >= 0);
		return returnSCPIStatus(context, INVALID_SEQUENCESTATE);
	}
}

static scpi_result_t RP_DAC_SetSequence(scpi_t * context) {
	if (!isSequenceConfigurable()) {
		return returnSCPIStatus(context, INVALID_SEQUENCESTATE);
	}

	if (configSeq != NULL) {
		sequenceData_t *old = setSequence(configSeq);
		if (old != NULL) {
			free(old);
		}
		configSeq = NULL;
	}

	return returnSCPIBool(context, prepareSequence());
}

static scpi_result_t RP_DAC_ClearSequence(scpi_t * context) {
	if (!isSequenceConfigurable()) {
		return returnSCPIStatus(context, INVALID_SEQUENCESTATE);
	}
	clearSequence();
	printf("Cleared Sequence\n");
	return returnSCPIStatus(context, SUCCESS);
}


// Removes the sequence and sets amplitudes, offsets and slow outputs to zero. Everything else
// (frequencies, phases, waveforms, ramping) stays.
static scpi_result_t RP_DAC_ClearOutputs(scpi_t * context) {
	if (getServerMode() != CONFIGURATION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}
	if (!isSequenceConfigurable()) {
		return returnSCPIStatus(context, INVALID_SEQUENCESTATE);
	}
	clearSequence();
	stopTxImmediately();
	setOffset(0, 0);
	setOffset(0, 1);
	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_DAC_PrepareSequence(scpi_t * context) {
	bool result = false;
	if (isSequenceConfigurable() ) {
		result = prepareSequence();
	}
	else {
		return returnSCPIStatus(context, INVALID_SEQUENCESTATE);
	}
	return returnSCPIBool(context, result);	
}

static scpi_result_t RP_GetOverwrittenStatus(scpi_t * context) {
	SCPI_ResultBool(context, getOverwrittenStatus());
	return SCPI_RES_OK;
}


static scpi_result_t RP_GetCorruptedStatus(scpi_t * context) {
	SCPI_ResultBool(context, getCorruptedStatus());
	return SCPI_RES_OK;
}


static scpi_result_t RP_GetStatus(scpi_t * context) {
	SCPI_ResultInt(context, getStatus());
	return SCPI_RES_OK;
}


static scpi_result_t RP_GetLostStatus(scpi_t * context) {
	SCPI_ResultBool(context, getLostStepsStatus());
	return SCPI_RES_OK;
}

static scpi_result_t RP_GetLog(scpi_t * context) {
	FILE * log = getLogFile();
	sendFileToClient(log);
	if (log != NULL) {
		fclose(log);
	}
	return SCPI_RES_OK;
}

static scpi_result_t RP_GetPerformance(scpi_t * context) {
	sendPerformanceDataToClient(false);
	return SCPI_RES_OK;
}

// Counter trigger
static scpi_result_t RP_CounterTrigger_IsEnabled(scpi_t* context) {
	const char * name;

	SCPI_ChoiceToName(onoff_modes, counter_trigger_isEnabled(), &name);
	SCPI_ResultText(context, name);

	return SCPI_RES_OK;
}

static scpi_result_t RP_CounterTrigger_Enable(scpi_t* context) {
	int32_t param;

	if (!SCPI_ParamChoice(context, onoff_modes, &param, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	int result = counter_trigger_setEnabled(param);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}

	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_CounterTrigger_SetPresamples(scpi_t * context) {
	if (getServerMode() != CONFIGURATION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}

	uint32_t presamples;
	if (!SCPI_ParamUInt32(context, &presamples, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	printf("set presamples = %d \n", presamples);
	int result = counter_trigger_setPresamples(presamples);
	if (result < 0) {
		printf("Could not set presamples!\n");
		return returnSCPIStatus(context, result);
	}

	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_CounterTrigger_GetPresamples(scpi_t * context) {
	uint32_t presamples = counter_trigger_getPresamples();
	
	SCPI_ResultUInt32(context, presamples);
	return SCPI_RES_OK;
}

static scpi_result_t RP_CounterTrigger_IsArmed(scpi_t * context) {
	return returnSCPIBool(context, counter_trigger_isArmed());
}

static scpi_result_t RP_CounterTrigger_Arm(scpi_t * context) {
	int32_t param;

	if (!SCPI_ParamChoice(context, onoff_modes, &param, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	int result;
	if (param) {
		result = counter_trigger_arm();
		printf("Counter trigger armed\n");
	} else {
		result = counter_trigger_disarm();
		printf("Counter trigger disarmed\n");
	}
	
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}

	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_CounterTrigger_SetReset(scpi_t* context) {
	int32_t param;

	if (!SCPI_ParamChoice(context, onoff_modes, &param, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	int result = counter_trigger_setReset(param);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}

	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_CounterTrigger_GetReset(scpi_t* context) {
	const char * name;

	SCPI_ChoiceToName(onoff_modes, counter_trigger_getReset(), &name);
	SCPI_ResultText(context, name);

	return SCPI_RES_OK;
}

static scpi_result_t RP_CounterTrigger_GetLastCounter(scpi_t * context) {
	uint32_t last_counter = counter_trigger_getLastCounter();
	
	SCPI_ResultUInt32(context, last_counter);
	return SCPI_RES_OK;
}

static scpi_result_t RP_CounterTrigger_SetReferenceCounter(scpi_t * context) {
	if (getServerMode() != CONFIGURATION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}

	uint32_t reference_counter;
	if (!SCPI_ParamUInt32(context, &reference_counter, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	printf("set reference_counter = %d \n", reference_counter);
	int result = counter_trigger_setReferenceCounter(reference_counter);
	if (result < 0) {
		printf("Could not set reference_counter!\n");
		return returnSCPIStatus(context, result);
	}

	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_CounterTrigger_GetReferenceCounter(scpi_t * context) {
	uint32_t reference_counter = counter_trigger_getReferenceCounter();
	
	SCPI_ResultUInt32(context, reference_counter);
	return SCPI_RES_OK;
}

scpi_choice_def_t source_types[] = {
	{"DIO", COUNTER_TRIGGER_DIO},
	SCPI_CHOICE_LIST_END /* termination of option list */
};

static scpi_result_t RP_CounterTrigger_SetSourceType(scpi_t * context) {
	if (getServerMode() != CONFIGURATION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}

	int32_t source_type; // DIO is the only type
	if (!SCPI_ParamChoice(context, source_types, &source_type, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_CounterTrigger_GetSourceType(scpi_t * context) {
	const char * name;

	SCPI_ChoiceToName(source_types, COUNTER_TRIGGER_DIO, &name);
	SCPI_ResultText(context, name);
	
	return SCPI_RES_OK;
}

static scpi_result_t RP_CounterTrigger_SetSourceChannel(scpi_t * context) {
	if (getServerMode() != CONFIGURATION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}

	const char * source_channel;
	size_t len;
	if (!SCPI_ParamCharacters(context, &source_channel, &len, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI); 
	}

	printf("set source_channel = %s \n", source_channel);
	int result = counter_trigger_setSelectedChannel(source_channel);
	if (result < 0) {
		printf("Could not set source_channel!\n");
		return returnSCPIStatus(context, result);
	}

	return returnSCPIStatus(context, SUCCESS);
}

static scpi_result_t RP_CounterTrigger_GetSourceChannel(scpi_t * context) {
	char* source_channel = counter_trigger_getSelectedChannel();
	
	SCPI_ResultText(context, source_channel);
	return SCPI_RES_OK;
}

// Calibration. The command tag selects the value (CALIB_ADC_SCALE ...).
static scpi_result_t RP_Calib_Get(scpi_t* context) {
	int32_t numbers[1];
	SCPI_CommandNumbers(context, numbers, 1, 1);
	double value = NAN;
	int result = calib_get(SCPI_CmdTag(context), numbers[0], &value);
	SCPI_ResultDouble(context, value);
	return result < 0 ? SCPI_RES_ERR : SCPI_RES_OK;
}

static scpi_result_t RP_Calib_Set(scpi_t* context) {
	if (getServerMode() != CONFIGURATION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}
	int32_t numbers[1];
	SCPI_CommandNumbers(context, numbers, 1, 1);
	double value;
	if (!SCPI_ParamDouble(context, &value, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI);
	}
	int result = calib_set(SCPI_CmdTag(context), numbers[0], value);
	return returnSCPIStatus(context, result < 0 ? result : SUCCESS);
}

static const scpi_choice_def_t input_ranges[] = {
	{"LV", 0},
	{"HV", 1},
	SCPI_CHOICE_LIST_END
};

static scpi_result_t RP_Calib_ADC_GetRange(scpi_t* context) {
	int32_t numbers[1];
	SCPI_CommandNumbers(context, numbers, 1, 1);
	int result = calib_getRange(numbers[0]);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}
	const char * name;
	SCPI_ChoiceToName(input_ranges, result, &name);
	SCPI_ResultText(context, name);
	return SCPI_RES_OK;
}

static scpi_result_t RP_Calib_ADC_SetRange(scpi_t* context) {
	if (getServerMode() != CONFIGURATION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}
	int32_t numbers[1];
	SCPI_CommandNumbers(context, numbers, 1, 1);
	int32_t range;
	if (!SCPI_ParamChoice(context, input_ranges, &range, TRUE)) {
		return returnSCPIStatus(context, INVALID_SCPI);
	}
	int result = calib_setRange(numbers[0], range == 1);
	return returnSCPIStatus(context, result < 0 ? result : SUCCESS);
}

// Coefficients in the order of RP:ADC:CH#:FILTer:COEFficients: AA, BB, KK, PP
static scpi_result_t RP_Calib_ADC_GetFilter(scpi_t* context) {
	int32_t numbers[1];
	SCPI_CommandNumbers(context, numbers, 1, 1);
	calib_filter_t f;
	int result = calib_getFilter(numbers[0], &f);
	if (result < 0) {
		return returnSCPIStatus(context, result);
	}
	uint32_t coeffs[4] = {f.aa, f.bb, f.kk, f.pp};
	SCPI_ResultArrayUInt32(context, coeffs, 4, SCPI_FORMAT_ASCII);
	return SCPI_RES_OK;
}

static scpi_result_t RP_Calib_ADC_SetFilter(scpi_t* context) {
	if (getServerMode() != CONFIGURATION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}
	int32_t numbers[1];
	SCPI_CommandNumbers(context, numbers, 1, 1);
	uint32_t coeffs[4];
	for (int i = 0; i < 4; i++) {
		if (!SCPI_ParamUInt32(context, &coeffs[i], TRUE)) {
			return returnSCPIStatus(context, INVALID_SCPI);
		}
	}
	calib_filter_t f = {.aa = coeffs[0], .bb = coeffs[1], .kk = coeffs[2], .pp = coeffs[3]};
	int result = calib_setFilter(numbers[0], &f);
	return returnSCPIStatus(context, result < 0 ? result : SUCCESS);
}

static scpi_result_t RP_Calib_GetFlags(scpi_t* context) {
	SCPI_ResultInt32(context, calib_getFlags());
	return SCPI_RES_OK;
}

static scpi_result_t RP_Calib_GetSource(scpi_t* context) {
	SCPI_ResultText(context, calib_getSource());
	return SCPI_RES_OK;
}

static scpi_result_t RP_ResetCalibration(scpi_t * context) {
	if (getServerMode() != CONFIGURATION) {
		return returnSCPIStatus(context, INVALID_MODE);
	}
	int result = calib_restoreFactory();
	return returnSCPIStatus(context, result < 0 ? result : SUCCESS);
}

const scpi_command_t scpi_commands[] = {
	/* IEEE Mandated Commands (SCPI std V1999.0 4.1.1) */
	{ .pattern = "*CLS", .callback = SCPI_CoreCls,},
	{ .pattern = "*ESE", .callback = SCPI_CoreEse,},
	{ .pattern = "*ESE?", .callback = SCPI_CoreEseQ,},
	{ .pattern = "*ESR?", .callback = SCPI_CoreEsrQ,},
	{ .pattern = "*IDN?", .callback = SCPI_CoreIdnQ,},
	{ .pattern = "*OPC", .callback = SCPI_CoreOpc,},
	{ .pattern = "*OPC?", .callback = SCPI_CoreOpcQ,},
	{ .pattern = "*RST", .callback = SCPI_CoreRst,},
	{ .pattern = "*SRE", .callback = SCPI_CoreSre,},
	{ .pattern = "*SRE?", .callback = SCPI_CoreSreQ,},
	{ .pattern = "*STB?", .callback = SCPI_CoreStbQ,},
	{ .pattern = "*TST?", .callback = SCPI_CoreTstQ,},
	{ .pattern = "*WAI", .callback = SCPI_CoreWai,},

	/* Required SCPI commands (SCPI std V1999.0 4.2.1) */
	{.pattern = "SYSTem:ERRor[:NEXT]?", .callback = SCPI_SystemErrorNextQ,},
	{.pattern = "SYSTem:ERRor:COUNt?", .callback = SCPI_SystemErrorCountQ,},
	{.pattern = "SYSTem:VERSion?", .callback = SCPI_SystemVersionQ,},

	/* {.pattern = "STATus:OPERation?", .callback = scpi_stub_callback,}, */
	/* {.pattern = "STATus:OPERation:EVENt?", .callback = scpi_stub_callback,}, */
	/* {.pattern = "STATus:OPERation:CONDition?", .callback = scpi_stub_callback,}, */
	/* {.pattern = "STATus:OPERation:ENABle", .callback = scpi_stub_callback,}, */
	/* {.pattern = "STATus:OPERation:ENABle?", .callback = scpi_stub_callback,}, */

	{.pattern = "STATus:QUEStionable[:EVENt]?", .callback = SCPI_StatusQuestionableEventQ,},
	/* {.pattern = "STATus:QUEStionable:CONDition?", .callback = scpi_stub_callback,}, */
	{.pattern = "STATus:QUEStionable:ENABle", .callback = SCPI_StatusQuestionableEnable,},
	{.pattern = "STATus:QUEStionable:ENABle?", .callback = SCPI_StatusQuestionableEnableQ,},

	{.pattern = "STATus:PRESet", .callback = SCPI_StatusPreset,},

	/* RP-DAQ */
	{.pattern = "RP:VERsion:IMAGe?", .callback = RP_GetImageVersion,},
	{.pattern = "RP:CLOCK:STATus?", .callback = RP_GetClockStatus,},
	{.pattern = "RP:CLOCK:COUNTers?", .callback = RP_GetClockCounters,},
	{.pattern = "RP:CLOCK:ROLE?", .callback = RP_GetBoardRole,},
	{.pattern = "RP:CLOCK:ROLE", .callback = RP_SetBoardRole,},
	{.pattern = "RP:CLOCK:RESet", .callback = RP_ResetClock,},
	{.pattern = "RP:CLOCK:CLEar", .callback = RP_ClearClockStatus,},
	{.pattern = "RP:VERsion:SERVer?", .callback = RP_GetServerVersion,},
	{.pattern = "RP:MODe?", .callback = RP_GetServerMode,},
	{.pattern = "RP:MODe", .callback = RP_SetServerMode,},
	// DAC
	{.pattern = "RP:DAC:CHannel#:COMPonent#:AMPlitude?", .callback = RP_DAC_GetAmplitude,},
	{.pattern = "RP:DAC:CHannel#:COMPonent#:AMPlitude", .callback = RP_DAC_SetAmplitude,},
	{.pattern = "RP:DAC:CHannel#:OFFset?", .callback = RP_DAC_GetOffset,},
	{.pattern = "RP:DAC:CHannel#:OFFset", .callback = RP_DAC_SetOffset,},
	{.pattern = "RP:DAC:CLEar", .callback = RP_DAC_ClearOutputs,},
	{.pattern = "RP:DAC:STOP", .callback = RP_DAC_StopOutputs,},
	{.pattern = "RP:DAC:INTerval?", .callback = RP_DAC_GetInterval,},
	{.pattern = "RP:DAC:INTerval", .callback = RP_DAC_SetInterval,},
	{.pattern = "RP:DAC:CHannel#:LOAD?", .callback = RP_DAC_GetLoad,},
	{.pattern = "RP:DAC:CHannel#:LOAD", .callback = RP_DAC_SetLoad,},
	{.pattern = "RP:DAC:CHannel#:COMPonent#:FREQuency?", .callback = RP_DAC_GetFrequency,},
	{.pattern = "RP:DAC:CHannel#:COMPonent#:FREQuency", .callback = RP_DAC_SetFrequency,},
	{.pattern = "RP:DAC:CHannel#:COMPonent#:PHAse?", .callback = RP_DAC_GetPhase,},
	{.pattern = "RP:DAC:CHannel#:COMPonent#:CHIRP", .callback = RP_DAC_SetChirp,},
	{.pattern = "RP:DAC:CHannel#:COMPonent#:CHIRP?", .callback = RP_DAC_GetChirp,},
	{.pattern = "RP:DAC:CHannel#:COMPonent#:CHIRP:END", .callback = RP_DAC_SetChirpEnd,},
	{.pattern = "RP:DAC:CHannel#:COMPonent#:CHIRP:END?", .callback = RP_DAC_GetChirpEnd,},
	{.pattern = "RP:DAC:CHannel#:COMPonent#:CAMPlitude:MODe", .callback = RP_DAC_SetComplexAmplitudeMode,},
	{.pattern = "RP:DAC:CHannel#:COMPonent#:CAMPlitude:MODe?", .callback = RP_DAC_GetComplexAmplitudeMode,},
	{.pattern = "RP:DAC:CHannel#:COMPonent#:CAMPlitude", .callback = RP_DAC_SetComplexAmplitude,},
	{.pattern = "RP:DAC:CHannel#:COMPonent#:CAMPlitude?", .callback = RP_DAC_GetComplexAmplitude,},
	{.pattern = "RP:DAC:CHannel#:COMPonent#:PHAse", .callback = RP_DAC_SetPhase,},
	//{.pattern = "RP:DAC:MODe", .callback = RP_DAC_SetDACMode,},
	//{.pattern = "RP:DAC:MODe?", .callback = RP_DAC_GetDACMode,},
	{.pattern = "RP:DAC:CHannel#:COMPonent#:SIGnaltype", .callback = RP_DAC_SetSignalType,},
	{.pattern = "RP:DAC:CHannel#:COMPonent#:SIGnaltype?", .callback = RP_DAC_GetSignalType,},
	{.pattern = "RP:DAC:CHannel#:AWG", .callback = RP_DAC_SetArbitraryWaveform,},
	{.pattern = "RP:DAC:CHannel#:COMPonent#:AWG", .callback = RP_DAC_SetComponentWaveform,},
	{.pattern = "RP:DAC:CHannel#:COMPonent#:AWG?", .callback = RP_DAC_GetComponentWaveform,},
	// Ramping
	{.pattern = "RP:DAC:CHannel#:RAMPing", .callback = RP_DAC_SetRampingFast,},
	{.pattern = "RP:DAC:CHannel#:RAMPing?", .callback = RP_DAC_GetRampingFast,},
	{.pattern = "RP:DAC:CHannel#:RAMPing:ENaBle", .callback = RP_DAC_SetEnableRamping,},
	{.pattern = "RP:DAC:CHannel#:RAMPing:ENaBle?", .callback = RP_DAC_GetEnableRamping,},
	{.pattern = "RP:DAC:CHannel#:RAMPing:DoWN", .callback = RP_DAC_SetEnableRampDown,},
	{.pattern = "RP:DAC:CHannel#:RAMPing:DoWN?", .callback = RP_DAC_GetEnableRampDown,},
	//{.pattern = "RP:DAC:CHannel#:RAMPing:STATus?", .callback = RP_DAC_GetChannelRampingStatus,},
	{.pattern = "RP:DAC:RAMPing:STATus?", .callback = RP_DAC_GetRampingStatus,},
	// Sequence
	{.pattern = "RP:DAC:SEQ:SAMPlesperstep", .callback = RP_DAC_SetSamplesPerStep,},
	{.pattern = "RP:DAC:SEQ:SAMPlesperstep?", .callback = RP_DAC_GetSamplesPerStep,},
	{.pattern = "RP:DAC:SEQ:CHan", .callback = RP_DAC_SetNumSlowDACChan,},
	{.pattern = "RP:DAC:SEQ:CHan?", .callback = RP_DAC_GetNumSlowDACChan,},
	{.pattern = "RP:DAC:SEQ:LUT", .callback = RP_DAC_SetValueLUT,},
	{.pattern = "RP:DAC:SEQ:LUT:ENaBle", .callback = RP_DAC_SetEnableLUT,},
	{.pattern = "RP:DAC:SEQ:LUT:ReSYNC", .callback = RP_DAC_SetResyncLUT,},
	{.pattern = "RP:DAC:SEQ:LUT:UP", .callback = RP_DAC_SetUpLUT,},
	{.pattern = "RP:DAC:SEQ:LUT:DOWN", .callback = RP_DAC_SetDownLUT,},
	{.pattern = "RP:DAC:SEQ:SET", .callback = RP_DAC_SetSequence,},
	{.pattern = "RP:DAC:SEQ:CLEAR", .callback = RP_DAC_ClearSequence,},
	// Counter Output
	{.pattern = "RP:COUnter:SAMPlesperstep", .callback = RP_Counter_SetSamplesPerStep,},
	{.pattern = "RP:COUnter:SAMPlesperstep?", .callback = RP_Counter_GetSamplesPerStep,},
	// ADC
	//{.pattern = "RP:ADC:SlowADC", .callback = RP_ADC_SetNumSlowADCChan,},
	//{.pattern = "RP:ADC:SlowADC?", .callback = RP_ADC_GetNumSlowADCChan,},
	{.pattern = "RP:ADC:DECimation", .callback = RP_ADC_SetDecimation,},
	{.pattern = "RP:ADC:DECimation?", .callback = RP_ADC_GetDecimation,},
	{.pattern = "RP:ADC:FIREnabled", .callback = RP_ADC_SetFIREnabled,},
	{.pattern = "RP:ADC:FIREnabled?", .callback = RP_ADC_GetFIREnabled,},
	//{.pattern = "RP:ADC:SlowDACInterpolation", .callback = RP_ADC_SlowDACInterpolation,},
	{.pattern = "RP:ADC:WP?", .callback = RP_ADC_GetCurrentWP,},
	{.pattern = "RP:ADC:DATa?", .callback = RP_ADC_GetData,},
	//{.pattern = "RP:ADC:DATa:DETailed?", .callback = RP_ADC_GetDetailedData,},
	{.pattern = "RP:ADC:DATa:PIPElined?", .callback = RP_ADC_GetPipelinedData,},
	{.pattern = "RP:ADC:DATa:SToP?", .callback = RP_ADC_StopData,},
	{.pattern = "RP:ADC:BUFfer:Size?", .callback = RP_ADC_GetBufferSize,},
	//{.pattern = "RP:ADC:Slow:FRAmes:DATa", .callback = RP_ADC_Slow_GetFrames,},
	{.pattern = "RP:XADC:CHannel#?", .callback = RP_XADC_GetXADCValueVolt,},
	{.pattern = "RP:DIO:Pin#:SideN:Dir", .callback = RP_DIO_SetDIODirectionN,},
	{.pattern = "RP:DIO:Pin#:SideP:Dir", .callback = RP_DIO_SetDIODirectionP,},
	{.pattern = "RP:DIO:Pin#:SideN:Dir?", .callback = RP_DIO_GetDIODirectionN,},
	{.pattern = "RP:DIO:Pin#:SideP:Dir?", .callback = RP_DIO_GetDIODirectionP,},
	{.pattern = "RP:DIO:Pin#:SideN", .callback = RP_DIO_SetDIOOutputN,}, 
	{.pattern = "RP:DIO:Pin#:SideP", .callback = RP_DIO_SetDIOOutputP,}, 
	{.pattern = "RP:DIO:Pin#:SideN?", .callback = RP_DIO_GetDIOOutputN,},
	{.pattern = "RP:DIO:Pin#:SideP?", .callback = RP_DIO_GetDIOOutputP,},
	{.pattern = "RP:DIO:Pin#:SideN:HBridge", .callback = RP_DIO_SetDIOHBridgeN,},
	{.pattern = "RP:DIO:Pin#:SideP:HBridge", .callback = RP_DIO_SetDIOHBridgeP,},
	{.pattern = "RP:DIO:Pin#:SideN:HBridge?", .callback = RP_DIO_GetDIOHBridgeN,},
	{.pattern = "RP:DIO:Pin#:SideP:HBridge?", .callback = RP_DIO_GetDIOHBridgeP,},
	{.pattern = "RP:WatchDogMode", .callback = RP_SetWatchdogMode,},
	{.pattern = "RP:WatchDogMode?", .callback = RP_GetWatchdogMode,},
	{.pattern = "RP:WatchDog:TIMEout", .callback = RP_SetWatchdogTimeout,},
	{.pattern = "RP:WatchDog:TIMEout?", .callback = RP_GetWatchdogTimeout,},
	{.pattern = "RP:WatchDog:ALIVE", .callback = RP_SetWatchdogAlive,},
	{.pattern = "RP:WatchDog:ALIVE?", .callback = RP_GetWatchdogAlive,},
	{.pattern = "RP:WatchDog:STATus?", .callback = RP_GetWatchdogState,},
	{.pattern = "RP:ADC:CHannel#:SATurated?", .callback = RP_ADC_GetSaturation,},
	{.pattern = "RP:ADC:CHannel#:FILTer:COEFficients", .callback = RP_ADC_SetInputFilterCoefficients,},
	{.pattern = "RP:ADC:CHannel#:FILTer:COEFficients?", .callback = RP_ADC_GetInputFilterCoefficients,},
	{.pattern = "RP:ADC:CHannel#:FILTer", .callback = RP_ADC_SetInputFilter,},
	{.pattern = "RP:ADC:CHannel#:FILTer?", .callback = RP_ADC_GetInputFilter,},
	{.pattern = "RP:STATus:FLAGs:CLEar", .callback = RP_ClearStatusFlags,},
	{.pattern = "RP:DELay:DAC?", .callback = RP_GetDelayDAC,},
	{.pattern = "RP:DELay:ADC?", .callback = RP_GetDelayADC,},
	{.pattern = "RP:DELay?", .callback = RP_GetDelay,},
	{.pattern = "RP:TRIGger:ALiVe", .callback = RP_SetKeepAliveReset,},
	{.pattern = "RP:TRIGger:ALiVe?", .callback = RP_GetKeepAliveReset,},
	{.pattern = "RP:TRIGger:MODe", .callback = RP_DAC_SetTriggerMode,},
	{.pattern = "RP:TRIGger:MODe?", .callback = RP_DAC_GetTriggerMode,},
	{.pattern = "RP:TRIGger:PROP", .callback = RP_DAC_SetTriggerPropagation,},
	{.pattern = "RP:TRIGger:PROP?", .callback = RP_DAC_GetTriggerPropagation,},
	{.pattern = "RP:TRIGger:WAIT", .callback = RP_SetTriggerWait,},
	{.pattern = "RP:TRIGger:WAIT?", .callback = RP_GetTriggerWait,},
	{.pattern = "RP:TRIGger:LEADin", .callback = RP_SetLeadIn,},
	{.pattern = "RP:TRIGger:LEADin?", .callback = RP_GetLeadIn,},
	{.pattern = "RP:TRIGger", .callback = RP_SetMasterTrigger,},
	{.pattern = "RP:TRIGger?", .callback = RP_GetMasterTrigger,},
	{.pattern = "RP:InstantReset:MODe", .callback = RP_SetInstantResetMode,},
	{.pattern = "RP:InstantReset:MODe?", .callback = RP_GetInstantResetMode,},
	{.pattern = "RP:InstantReset:FORward", .callback = RP_SetInstantResetForwarding,},
	{.pattern = "RP:InstantReset:FORward?", .callback = RP_GetInstantResetForwarding,},
	{.pattern = "RP:InstantReset:STATus?", .callback = RP_InstantResetStatus,},
	{.pattern = "RP:InstantReset:TRIGgered?", .callback = RP_InstantResetTriggered,},
	//{.pattern = "RP:PeripheralAResetN?", .callback = RP_PeripheralAResetN,},
	//{.pattern = "RP:FourierSynthAResetN?", .callback = RP_FourierSynthAResetN,},
	//{.pattern = "RP:PDMAResetN?", .callback = RP_PDMAResetN,},
	//{.pattern = "RP:WriteToRAMAResetN?", .callback = RP_WriteToRAMAResetN,},
	//{.pattern = "RP:XADCAResetN?", .callback = RP_XADCAResetN,},
	//{.pattern = "RP:WatchdogStatus?", .callback = RP_WatchdogStatus,},
	/* RP-DAQ Errors */
	{.pattern = "RP:STATus:OVERwritten?", .callback = RP_GetOverwrittenStatus,},
	{.pattern = "RP:STATus:CORRupted?", .callback = RP_GetCorruptedStatus,},
	{.pattern = "RP:STATus?", .callback = RP_GetStatus,},
	{.pattern = "RP:STATus:LOSTSteps?", .callback = RP_GetLostStatus,},
	{.pattern = "RP:LOG?", .callback = RP_GetLog,},
	{.pattern = "RP:PERF?", .callback = RP_GetPerformance,},

	/* Counter trigger */
	{.pattern = "RP:CounterTrigger:ENable?", .callback = RP_CounterTrigger_IsEnabled,},
	{.pattern = "RP:CounterTrigger:ENable", .callback = RP_CounterTrigger_Enable,},
	{.pattern = "RP:CounterTrigger:PREsamples?", .callback = RP_CounterTrigger_GetPresamples,},
	{.pattern = "RP:CounterTrigger:PREsamples", .callback = RP_CounterTrigger_SetPresamples,},
	{.pattern = "RP:CounterTrigger:ARM?", .callback = RP_CounterTrigger_IsArmed,},
	{.pattern = "RP:CounterTrigger:ARM", .callback = RP_CounterTrigger_Arm,},
	{.pattern = "RP:CounterTrigger:RESet?", .callback = RP_CounterTrigger_GetReset,},
	{.pattern = "RP:CounterTrigger:RESet", .callback = RP_CounterTrigger_SetReset,},
	{.pattern = "RP:CounterTrigger:COUNTer:LAst?", .callback = RP_CounterTrigger_GetLastCounter,},
	{.pattern = "RP:CounterTrigger:COUNTer:REFerence?", .callback = RP_CounterTrigger_GetReferenceCounter,},
	{.pattern = "RP:CounterTrigger:COUNTer:REFerence", .callback = RP_CounterTrigger_SetReferenceCounter,},
	{.pattern = "RP:CounterTrigger:SouRCe:TYPe?", .callback = RP_CounterTrigger_GetSourceType,},
	{.pattern = "RP:CounterTrigger:SouRCe:TYPe", .callback = RP_CounterTrigger_SetSourceType,},
	{.pattern = "RP:CounterTrigger:SouRCe:CHANnel?", .callback = RP_CounterTrigger_GetSourceChannel,},
	{.pattern = "RP:CounterTrigger:SouRCe:CHANnel", .callback = RP_CounterTrigger_SetSourceChannel,},
	
	/* Calibration */
	{.pattern = "RP:CALib:DAC:CHannel#:OFFset?", .callback = RP_Calib_Get, .tag = CALIB_DAC_OFFSET,},
	{.pattern = "RP:CALib:DAC:CHannel#:OFFset", .callback = RP_Calib_Set, .tag = CALIB_DAC_OFFSET,},
	{.pattern = "RP:CALib:DAC:CHannel#:SCAle?", .callback = RP_Calib_Get, .tag = CALIB_DAC_SCALE,},
	{.pattern = "RP:CALib:DAC:CHannel#:SCAle", .callback = RP_Calib_Set, .tag = CALIB_DAC_SCALE,},
	{.pattern = "RP:CALib:DAC:CHannel#:LIMit:LOWer?", .callback = RP_Calib_Get, .tag = CALIB_DAC_LOWER,},
	{.pattern = "RP:CALib:DAC:CHannel#:LIMit:LOWer", .callback = RP_Calib_Set, .tag = CALIB_DAC_LOWER,},
	{.pattern = "RP:CALib:DAC:CHannel#:LIMit:UPper?", .callback = RP_Calib_Get, .tag = CALIB_DAC_UPPER,},
	{.pattern = "RP:CALib:DAC:CHannel#:LIMit:UPper", .callback = RP_Calib_Set, .tag = CALIB_DAC_UPPER,},
	{.pattern = "RP:CALib:ADC:CHannel#:OFFset?", .callback = RP_Calib_Get, .tag = CALIB_ADC_OFFSET,},
	{.pattern = "RP:CALib:ADC:CHannel#:OFFset", .callback = RP_Calib_Set, .tag = CALIB_ADC_OFFSET,},
	{.pattern = "RP:CALib:ADC:CHannel#:SCAle?", .callback = RP_Calib_Get, .tag = CALIB_ADC_SCALE,},
	{.pattern = "RP:CALib:ADC:CHannel#:SCAle", .callback = RP_Calib_Set, .tag = CALIB_ADC_SCALE,},
	{.pattern = "RP:CALib:ADC:CHannel#:RANGe?", .callback = RP_Calib_ADC_GetRange,},
	{.pattern = "RP:CALib:ADC:CHannel#:RANGe", .callback = RP_Calib_ADC_SetRange,},
	{.pattern = "RP:CALib:ADC:CHannel#:FILTer?", .callback = RP_Calib_ADC_GetFilter,},
	{.pattern = "RP:CALib:ADC:CHannel#:FILTer", .callback = RP_Calib_ADC_SetFilter,},
	{.pattern = "RP:CALib:SOURce?", .callback = RP_Calib_GetSource,},
	{.pattern = "RP:CALib:FLAGs", .callback = RP_Calib_GetFlags,},
	{.pattern = "RP:CALib:RESet", .callback = RP_ResetCalibration,},

	SCPI_CMD_LIST_END
};
