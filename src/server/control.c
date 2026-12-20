#include <arpa/inet.h>
#include <errno.h>
#include <fcntl.h>
#include <inttypes.h>
#include <math.h>
#include <netinet/in.h>
#include <pthread.h>
#include <sched.h>
#include <scpi/scpi.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/mman.h>
#include <sys/param.h>
#include <sys/select.h>
#include <sys/socket.h>
#include <sys/types.h>
#include <unistd.h>
#include <limits.h>

#include "../lib/rp-daq-lib.h"
#include "../server/daq_server_scpi.h"
#include "logger.h"

static uint64_t wp;
static uint64_t currentSlowDACStepTotal;
static uint64_t currentSetSlowDACStepTotal; //Up to which step are the values already set
static uint64_t currentSequenceBaseStep;
static uint64_t oldSlowDACStepTotal;
static int sleepTime = 0;
static int baseSleep = 20;
// Upper limit of the sleep time: the loop must react within this time to a stopped trigger
// and keep its pass interval short for the watchdog.
static const int maxSleep = 1000;

static sequenceData_t * activeSequence;
static sequenceInterval_t prevInterval;

static int lastStep = INT_MAX;

// The sequence has ended and the channels with ramping enabled ramp down, since rampDownStart
static bool rampingDown = false;
static struct timespec rampDownStart;

static int lookahead = PDM_BUFF_SIZE * 0.9;

sequenceData_t * allocSequence() {
	sequenceData_t * seq = (sequenceData_t*) calloc(1, sizeof(sequenceData_t));
	seq->LUT = NULL;
	seq->enableLUT = NULL;
	seq->rampUp = NULL;
	seq->rampDown = NULL;
	seq->resyncLUT = NULL;
	return seq; 
}

void freeSequence(sequenceData_t *seqData) {
		if (seqData->LUT != NULL) {
		free(seqData->LUT);
		seqData->LUT = NULL;
	}
	if (seqData->enableLUT != NULL) {
		free(seqData->enableLUT);
		seqData->enableLUT = NULL;
	}
	if (seqData->rampUp != NULL) {
		freeRamping(seqData->rampUp);
		seqData->rampUp = NULL;
	}
	if (seqData->rampDown != NULL) {
		freeRamping(seqData->rampDown);
		seqData->rampDown = NULL;
	}
	if (seqData->resyncLUT != NULL) {
		free(seqData->resyncLUT);
		seqData->resyncLUT = NULL;
	}
}

rampingData_t * allocRamping() {
	rampingData_t * ramp = (rampingData_t*) calloc(1, sizeof(rampingData_t));
	ramp->LUT = NULL;
	return ramp;
}

void freeRamping(rampingData_t * rampData) {
	if (rampData->LUT != NULL) {
		free(rampData->LUT);
		rampData->LUT = NULL;
	}
}

sequenceData_t *setSequence(sequenceData_t *seq) {
	sequenceData_t * old = activeSequence;
	activeSequence = seq;
	return old;
}

void clearSequence() {
	// The control thread must not start a sequence without its tables at the next trigger
	seqState = CONFIG;
	if (activeSequence != NULL) {
		freeSequence(activeSequence);
		free(activeSequence);
		activeSequence = NULL;
	}
	
	setPDMAllValuesVolt(0.0, 0);
	setPDMAllValuesVolt(0.0, 1);
	setPDMAllValuesVolt(0.0, 2);
	setPDMAllValuesVolt(0.0, 3);

	for(int d=0; d<6; d++) {
		setEnableDACAll(1,d);
    setResyncDACAll(0,d);
	}
	for(int d=0; d<2; d++) {
		setRampDownDACAll(false,d);
	}
}

bool isSequenceConfigurable() {
	return getServerMode() == CONFIGURATION && (seqState == CONFIG || seqState == PREPARED || seqState == FINISHED);
}

float getSequenceValue(sequenceData_t *seqData, int seqStep, int channel) {
	int localStep = seqStep % seqData->numStepsPerRepetition;
	return seqData->LUT[localStep * numSlowDACChan + channel];
}

bool getSequenceEnableValue(sequenceData_t *seqData, int seqStep, int channel) {
	bool result = true;
	if (seqData->enableLUT != NULL) {
		int localStep = seqStep % seqData->numStepsPerRepetition;
		result = seqData->enableLUT[localStep * numSlowDACChan + channel];
	}
	return result;
}

bool getSequenceResyncValue(sequenceData_t *seqData, int seqStep, int channel) {
	bool result = false;
	int numChan = numSlowDACChan > 2 ? 2 : numSlowDACChan;
	if (seqData->resyncLUT != NULL && channel < numChan) {
		int localStep = seqStep % seqData->numStepsPerRepetition;
		result = seqData->resyncLUT[localStep * numChan + channel];
	}
	return result;
}

float getRampingValue(rampingData_t *rampData, int rampStep, int channel) {
	int localStep = rampStep % rampData->numStepsPerRepetition;
	return rampData->LUT[localStep * numSlowDACChan + channel];
}

int getRampingSteps(rampingData_t *rampData) {
	return rampData->numRepetitions * rampData->numStepsPerRepetition;
}

int getRampUpSteps(sequenceData_t *seqData) {
	if (seqData->rampUp != NULL) {
		return getRampingSteps(seqData->rampUp);
	}
	return 0;
}

int getRampDownSteps(sequenceData_t *seqData) {
	if (seqData->rampDown != NULL) {
		return getRampingSteps(seqData->rampDown);
	}
	return 0;
}

int getSequenceSteps(sequenceData_t *seqData) {
	return seqData->numRepetitions * seqData->numStepsPerRepetition;
}

int getTotalSteps(sequenceData_t *seqData) {
	return getRampUpSteps(seqData) + getSequenceSteps(seqData) + getRampDownSteps(seqData);
}

sequenceInterval_t computeInterval(sequenceData_t *seqData, int step) {
	if (step < getRampUpSteps(seqData)) {
		return RAMPUP;
	}
	else if (step < getRampUpSteps(seqData) + getSequenceSteps(seqData)) {
		return REGULAR;
	}
	else if (step < getTotalSteps(seqData)) {
		return RAMPDOWN;
	}
	else {
		return DONE;
	}
}

static void initSlowDAC() {
	for (int d = 0; d < numSlowDACChan; d++) {
		setEnableDACAll(1, d);
	}

	//Reset Lost Steps Flag
	err.lostSteps = 0;
}

static void cleanUpSlowDAC() {
	stopTx();
	rampingDown = false;
	seqState = CONFIG;
	printf("Seq finished\n");
}

// Whether the sequence and the ramp-down after its last step are over. It does not wait for the
// ramp, so the control loop goes on feeding the watchdog and the sequence memory.
static bool isSequenceOver() {
	if (currentSlowDACStepTotal < (uint64_t) lastStep) {
		return false;
	}
	double longestRamp = 0.0;
	for (int ch = 0; ch < 2; ch++) {
		if (getEnableRamping(ch) == ON) {
			if (!rampingDown) {
				setEnableRampDown(ON, ch);
			}
			double frequency = getRampingFrequency(ch);
			if (frequency > 0) {
				longestRamp = fmax(longestRamp, 1.0 / frequency);
			}
		}
	}
	struct timespec now;
	clock_gettime(CLOCK_MONOTONIC, &now);
	if (!rampingDown) {
		rampingDown = true;
		rampDownStart = now;
	}
	if (isRampDownDone()) {
		return true;
	}
	// A sequence shorter than the ramp first completes its ramp-up.
	double elapsed = (now.tv_sec - rampDownStart.tv_sec) + (now.tv_nsec - rampDownStart.tv_nsec) * 1e-9;
	return elapsed > 2 * longestRamp + 0.1;
}

static int getBaseStep(sequenceData_t*seqData, sequenceInterval_t interval) {
	switch(interval) {
		case RAMPUP:
			return 0;
		case REGULAR:
			return getRampUpSteps(seqData);
		case RAMPDOWN:
			return getRampUpSteps(seqData) + getSequenceSteps(seqData);
		case DONE:
			return getTotalSteps(seqData);
	}
}

static void setLUTValuesFor(int futureStep, int channel, int currPDMIndex) {
	if (activeSequence == NULL) {
		setPDMValueVolt(0.0, channel, currPDMIndex);
		setEnableDAC(false, channel, currPDMIndex);
		setResyncDAC(false, channel, currPDMIndex);
		setRampDownDAC(false, channel, currPDMIndex);
		return;
	}

	// Translate from global timeline to sequence local timeline
	sequenceInterval_t interval = computeInterval(activeSequence, futureStep); 
	int localStep = futureStep - getBaseStep(activeSequence, interval);

	if (interval != prevInterval && interval == DONE) {
		printf("Finished sequence\n");
		lastStep = futureStep;
	}
	prevInterval = interval;

	// PDM Value
	float val = 0.0;
	bool enable = true;
	bool rampDown = false;
	bool resync = false;

	switch(interval) {
		case RAMPUP:
			val = getRampingValue(activeSequence->rampUp, localStep, channel);
			break;
		case REGULAR:
			val = getSequenceValue(activeSequence, localStep, channel);
			enable = getSequenceEnableValue(activeSequence, localStep, channel);
			resync = getSequenceResyncValue(activeSequence, localStep, channel);
			break;
		case RAMPDOWN:
			val = getRampingValue(activeSequence->rampDown, localStep, channel);
			rampDown = true;
			break;
		case DONE:
		default:
			if (channel < 2 && getEnableRamping(channel) == ON) {
				// Hold the last step while the channel ramps down
				if (getRampDownSteps(activeSequence) > 0) {
					val = getRampingValue(activeSequence->rampDown, getRampDownSteps(activeSequence) - 1, channel);
				} else {
					int last = getSequenceSteps(activeSequence) - 1;
					val = getSequenceValue(activeSequence, last, channel);
					enable = getSequenceEnableValue(activeSequence, last, channel);
				}
				rampDown = true;
			} else {
				val = 0.0;
				enable = false;
			}
	}

	//printf("Step %d value %f interval %d \n", futureStep, val, interval);
	if (setPDMValueVolt(val, channel, currPDMIndex) != 0) {
		printf("Could not set AO[%d] voltage.\n", channel);	
	}
	setEnableDAC(enable, channel, currPDMIndex);
	if (channel < 2) {
		setResyncDAC(resync, channel, currPDMIndex);
	}
	setRampDownDAC(rampDown, channel, currPDMIndex);

}

static void setLUTValuesFrom(uint64_t baseStep) {
	uint64_t nextSetStep = 0;
	int64_t nonRedundantSteps = baseStep + lookahead - currentSetSlowDACStepTotal; //upcoming nextSetStep - currentSetStep
	int start = MAX(0, lookahead - nonRedundantSteps);
	
	// "Time" in outer loop as setLUTValuesFor is stateful and advances sequence list based on step/time
	for (int y = start; y < lookahead; y++) {
		for (int chan = 0; chan < numSlowDACChan; chan++) {
			uint64_t futureStep = (baseStep + y); 
			uint64_t currPDMIndex = futureStep % PDM_BUFF_SIZE;
			
			setLUTValuesFor(futureStep, chan, currPDMIndex);

			if (futureStep > nextSetStep) {
				nextSetStep = futureStep;
			}
		}
	}
	currentSetSlowDACStepTotal = nextSetStep + 1;
}



bool prepareSequence() {
	if ((seqState == CONFIG || seqState == PREPARED)) {
		if (activeSequence != NULL) {
			printf("Preparing Sequence\n");
			initSlowDAC();
			// Init Sequence Iteration
			currentSequenceBaseStep = 0;
			currentSetSlowDACStepTotal = 0;
			lastStep = INT_MAX;
			// Init Perfomance
			avgDeltaControl = 0;
			avgDeltaSet = 0;
			minDeltaControl = 0xFF;
			maxDeltaSet = 0x00;
			// Init Sleep
			sleepTime = baseSleep;
			// Set first values
			setLUTValuesFrom(0);
			seqState = PREPARED;
			printf("Prepared Sequence\n");
		} else {
			printf("No sequence to prepare\n");
		}
		return true;
	}
	return false;
}

static void handleLostSlowDACSteps(uint64_t oldSlowDACStep, uint64_t currentSlowDACStep) {
	LOG_RATE_LIMITED(LogLevel_WARN, "We lost a slow DAC step! oldSlowDACStep %lld newSlowDACStep %lld size=%lld",
			oldSlowDACStep, currentSlowDACStep, currentSlowDACStep - oldSlowDACStep);
	err.lostSteps = 1;
	numSlowDACLostSteps += 1;
}

static void updatePerformance(float alpha) {
	int64_t deltaControl = oldSlowDACStepTotal + lookahead - currentSlowDACStepTotal;
	int64_t deltaSet = (getTotalWritePointer() / numSamplesPerStep) - currentSlowDACStepTotal;

	deltaSet = (deltaSet > 0xFF) ? 0xFF : deltaSet;
	deltaControl = (deltaControl < 0) ? 0 : deltaControl;

	avgDeltaControl = alpha * deltaControl + (1 - alpha) * avgDeltaControl;
	avgDeltaSet = alpha * deltaSet + (1 - alpha) * avgDeltaSet;

	if (deltaControl < minDeltaControl) {
		minDeltaControl = deltaControl;
	}
	if (deltaSet > maxDeltaSet) {
		maxDeltaSet = deltaSet;
	}

}

void *controlThread(void *ch) {
	//Performance related variables
	float alpha = 0.7;

	//Book keeping 
	currentSetSlowDACStepTotal = 0;

	//Sleep
	baseSleep = 20;
	sleepTime = baseSleep;

	//If not initialized then image not loaded and mmaped
	while(!initialized) {
		sleep(1);
	}

	printf("Entering control loop\n");

	bool triggerWasOn = getMasterTrigger() == ON;
	while (controlThreadRunning) {
		feedWatchdog();

		// The status flags (saturation, watchdog trip) refer to the time since the trigger
		bool triggerOn = getMasterTrigger() == ON;
		if (triggerOn && !triggerWasOn && !atomic_exchange(&statusFlagsCleared, false)) {
			clearStatusFlags();
		}
		triggerWasOn = triggerOn;

		if (triggerOn && (seqState == PREPARED || seqState == RUNNING)) {
			if (seqState == PREPARED) {
				printf("Sequence started\n");
				seqState = RUNNING;
			}

			// Handle sequence
			wp = getTotalWritePointer();
			currentSlowDACStepTotal = getPDMTotalWritePointer();
			if (isSequenceOver()) {
				cleanUpSlowDAC();
				currentSetSlowDACStepTotal = 0;
			} else if (currentSlowDACStepTotal > oldSlowDACStepTotal) {

				//printf("Expected step %"PRIu64", actual %"PRIu64", wp %"PRIu64"\n", wp/numSamplesPerStep, currentSlowDACStepTotal, wp);

				if (currentSlowDACStepTotal > oldSlowDACStepTotal + lookahead) {
					handleLostSlowDACSteps(oldSlowDACStepTotal, currentSlowDACStepTotal);
				}

				setLUTValuesFrom(currentSlowDACStepTotal);
				updatePerformance(alpha);
			} else {
				sleepTime = MIN(sleepTime + baseSleep, maxSleep);
			}

			//Iterate
			oldSlowDACStepTotal = currentSlowDACStepTotal;
			usleep(sleepTime);

		} else {

			if (seqState == RUNNING) {
				printf("Sequence was stopped before finishing\n");
				cleanUpSlowDAC();
			}

			// Wait for sequence to be prepared and master trigger	
			usleep(500);
		}
	}

	// clean up
	cleanUpSlowDAC();

	printf("Control thread finished\n");
}

// Wait until the control thread has left RUNNING; it notices a stopped trigger on its next
// pass. Return false if the sequence is still running after timeoutMs milliseconds.
bool waitSequenceStopped(int timeoutMs) {
	for (int waited = 0; seqState == RUNNING; waited++) {
		if (waited >= timeoutMs) {
			return false;
		}
		usleep(1000);
	}
	return true;
}

void joinControlThread() {
	controlThreadRunning = false;
	pthread_join(pControl, NULL);
}
