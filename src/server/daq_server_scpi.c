/*-
 * The following copyright notice is for some parts of the file.
 * The code parts that are covered by this copyright notice have been
 * taken from the examples for the project 'scpi-parser'
 * (https://github.com/j123b567/scpi-parser) and have been modified to suit
 * the needs of the REDPitayaDAQServer project.
 *
 * Copyright (c) 2012-2013 Jan Breuer,
 *
 * All Rights Reserved
 *
 * Redistribution and use in source and binary forms, with or without
 * modification, are permitted provided that the following conditions are
 * met:
 * 1. Redistributions of source code must retain the above copyright notice,
 *    this list of conditions and the following disclaimer.
 * 2. Redistributions in binary form must reproduce the above copyright
 *    notice, this list of conditions and the following disclaimer in the
 *    documentation and/or other materials provided with the distribution.
 *
 * THIS SOFTWARE IS PROVIDED BY THE AUTHORS ``AS IS'' AND ANY EXPRESS OR
 * IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED
 * WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
 * DISCLAIMED. IN NO EVENT SHALL THE AUTHORS OR CONTRIBUTORS BE LIABLE
 * FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
 * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
 * SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
 * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY,
 * WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE
 * OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN
 * IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
 */

#define _GNU_SOURCE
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
#include <poll.h>
#include <netinet/in.h>
#include <netinet/tcp.h>
#include <pthread.h>
#include <sched.h>
#include <sched.h>
#include <errno.h>
#include <signal.h>
#include <time.h>
#include "logger.h"

#include <scpi/scpi.h>

#include "../lib/rp-daq-lib.h"
#include "../server/daq_server_scpi.h"

static serverMode_t serverMode = CONFIGURATION;

serverMode_t getServerMode() {
	return serverMode;
}

void setServerMode(serverMode_t mode) {
	serverMode = mode;
}

_Atomic sequenceState_t seqState;

// Transmission 
transmissionState_t transmissionState;
uint64_t numSamples;
uint64_t reqWP;
uint64_t chunkSize;

double rampUpTime;
double rampUpFraction;
double rampDownTime;
double rampDownFraction;
int numSamplesPerStep = 0; 
int numSlowDACStepsPerSequence = 20;
int numSlowDACChan = 0;
int numSlowADCChan = 0;
int numSlowDACSequencesEnabled = 0;
int numSlowDACLostSteps = 0;

// Performance data
struct performance perf;
_Atomic uint8_t avgDeltaControl = 0;
_Atomic uint8_t avgDeltaSet = 0;
_Atomic uint8_t minDeltaControl = 0;
_Atomic uint8_t maxDeltaSet = 0;

int64_t channel;

bool initialized = false;
// The PL defaults are applied once the PL clock is there (init() without it on a
// secondary board without SATA clock); only on a new connection or by
// RP:CLOCK:RESet/CLEar, never during a session.
bool plDefaultsPending = false;
// Run flags of the control and communication threads (read in their loops from other threads)
atomic_bool controlThreadRunning = false;
atomic_bool commThreadRunning = false;
// Whether pControl / pComm hold a thread that has not been joined yet. Only the main thread
// creates and joins them, so a new connection never runs alongside the previous one's threads
// (they share the SCPI context, the socket variables and the transfer buffer).
static bool controlThreadStarted = false;
static bool commThreadStarted = false;

// A new client waits this long for the end of the last session: a ramp of 3 s, the longest without a
// warning of rampingDAC!, and a margin. Shorter than the reply timeout of the client (5 s by default), so
// the client gets the refusal.
#define SESSION_END_TIMEOUT_MS 3500

bool slowDACInterpolation = false;
float *slowADCBuffer = NULL;

pthread_t pControl;
pthread_t pComm;

int datasockfd;
int clifd;
struct sockaddr_in cliaddr;
socklen_t clilen;

int newdatasockfd;
struct sockaddr_in newdatasockaddr;
socklen_t newdatasocklen;

struct status err;

void getprio( pthread_t id ) {
	int policy;
	struct sched_param param;
	//printf("\t->Thread %ld: ", id);
	if((pthread_getschedparam(id, &policy, &param)) == 0  ) {
		printf("Scheduler: ");
		switch( policy ) {
			case SCHED_OTHER :  printf("SCHED_OTHER; "); break;
			case SCHED_FIFO  :  printf("SCHED_FIFO; ");  break;
			case SCHED_RR    :  printf("SCHED_RR; ");    break;
			default          :  printf("Unknown; ");  break;
		}
		printf("Priority: %d\n", param.sched_priority);
	}
}

// Applies the PL defaults if they are pending and the PL clock is there; returns
// whether the PL is configured.
bool applyPLDefaultsIfClockOK() {
	if (!plDefaultsPending)
		return true;
	if (!isPLClockOK())
		return false;
	initDefaults();
	clearClockStatus();
	plDefaultsPending = false;
	LOG_INFO("PL clock there: PL defaults applied\r\n");
	return true;
}

// Bits 0-2: errors (getErrorStatus), 3: master trigger on, 4: sequence running,
// 5: PL clock missing, 6: PL configuration lost since the last RP:CLOCK:CLEar,
// 7: a receive channel saturated since the trigger (image 12).
// Without PL clock the trigger and saturation flags cannot be read; bits 3 and 7 are 0 then.
uint8_t getStatus() {
	uint8_t status = getErrorStatus() | (seqState == RUNNING) << 4;
	if (isPLClockOK()) {
		status |= (getMasterTrigger() == ON) << 3;
		if (getFPGAImageVersion() >= 12)
			status |= ((getSaturation(0) | getSaturation(1)) != 0) << 7;
	} else
		status |= 1 << 5;
	if (isPLConfigLost())
		status |= 1 << 6;
	return status;
}

uint8_t getErrorStatus() {
	return err.overwritten | err.corrupted << 1 | err.lostSteps << 2;
}

uint8_t getOverwrittenStatus() {
	return err.overwritten;
}

void clearOverwrittenStatus() {
	err.overwritten = 0;
}

uint8_t getCorruptedStatus() {
	return err.corrupted;
}

void clearCorruptedStatus() {
	err.corrupted = 0;
}

uint8_t getLostStepsStatus() {
	return err.lostSteps;
}

void clearLostStepsStatus() {
	err.lostSteps = 0;
}

// Detect a client that disappeared without closing its connections (e.g. network cable pulled)
// within about 10 s: the communication thread then sees a receive or send error and ends.
// The keepalive covers idle connections; it pauses while sent data is unacknowledged, which
// the user timeout covers (without it, the kernel retransmits for many minutes).
static void setKeepAlive(int fd) {
	int on = 1, idle = 4, intvl = 2, cnt = 3;
	unsigned int userTimeoutMs = (idle + intvl * cnt) * 1000;
	setsockopt(fd, SOL_SOCKET, SO_KEEPALIVE, &on, sizeof(on));
	setsockopt(fd, IPPROTO_TCP, TCP_KEEPIDLE, &idle, sizeof(idle));
	setsockopt(fd, IPPROTO_TCP, TCP_KEEPINTVL, &intvl, sizeof(intvl));
	setsockopt(fd, IPPROTO_TCP, TCP_KEEPCNT, &cnt, sizeof(cnt));
	setsockopt(fd, IPPROTO_TCP, TCP_USER_TIMEOUT, &userTimeoutMs, sizeof(userTimeoutMs));
}

// Ends the session. Returns false if it is still ending after timeoutMs, usually because the outputs
// ramp down; the next call goes on waiting.
static bool joinThreads(int timeoutMs) {
	if (commThreadStarted) {
		commThreadRunning = false;
		for (int waited = 0; pthread_tryjoin_np(pComm, NULL) == EBUSY; waited++) {
			if (waited >= timeoutMs)
				return false;
			usleep(1000);
		}
		commThreadStarted = false;
	}
	if (controlThreadStarted) {
		controlThreadRunning = false;
		pthread_join(pControl, NULL);
		controlThreadStarted = false;
	}
	return true;
}

// Between sessions the main thread feeds the watchdog, so the alive signal shows a running server also
// without a client. Not before the control thread of the last session is joined: if it hangs, the
// feeding stops.
static void feedWatchdogBetweenSessions() {
	if (initialized && !controlThreadStarted)
		feedWatchdog();
}

// Waits for a command connection. Meanwhile it joins the threads of a session that has ended.
static int acceptCommandConnection(int listenfd) {
	struct pollfd pfd = { .fd = listenfd, .events = POLLIN, .revents = 0 };
	do {
		if (commThreadStarted && !commThreadRunning)
			joinThreads(0);
		feedWatchdogBetweenSessions();
	} while (poll(&pfd, 1, 10) <= 0);
	clilen = sizeof (cliaddr);
	return accept(listenfd, (struct sockaddr *) &cliaddr, &clilen);
}

// Answers the first command of a client with BUSY and a reason, then closes its connections.
static void refuseBusy(int commandFd, int dataFd) {
	static const char reply[] = "BUSY the last session is still ending\n";
	char buffer[256];
	// Closing a socket with unread data resets the connection, which can discard the reply
	while (recv(commandFd, buffer, sizeof(buffer), MSG_DONTWAIT) > 0);
	send(commandFd, reply, sizeof(reply) - 1, 0);
	close(dataFd);
	close(commandFd);
}

void createThreads() {
	controlThreadRunning = true;
	commThreadRunning = true;
	controlThreadStarted = true;
	commThreadStarted = true;

	struct sched_param scheduleControl;
	pthread_attr_t attrControl;

	scheduleControl.sched_priority = 5; //SCHED_RR goes from 1 -99
	pthread_attr_init(&attrControl);
	pthread_attr_setinheritsched(&attrControl, PTHREAD_EXPLICIT_SCHED);
	pthread_attr_setschedpolicy(&attrControl, SCHED_FIFO);
	if( pthread_attr_setschedparam(&attrControl, &scheduleControl) != 0)
		LOG_INFO("Failed to set sched param on control thread");
	pthread_create(&pControl, &attrControl, controlThread, NULL);
	//pthread_create(&pControl, NULL, controlThread, NULL);

	struct sched_param scheduleComm;
	pthread_attr_t attrComm;

	scheduleComm.sched_priority = 5; //SCHED_RR goes from 1 -99
	pthread_attr_init(&attrComm);
	pthread_attr_setinheritsched(&attrComm, PTHREAD_EXPLICIT_SCHED);
	pthread_attr_setschedpolicy(&attrComm, SCHED_FIFO);
	if( pthread_attr_setschedparam(&attrComm, &scheduleComm) != 0) 
		LOG_INFO("Failed to set sched param on communication thread");
	pthread_create(&pComm, &attrComm, communicationThread, (void*)clifd);
	//pthread_create(&pComm, NULL, communicationThread, (void*)clifd);

	//pthread_detach(pComm);

	cpu_set_t mask;
	CPU_ZERO(&mask);
	CPU_SET(1, &mask);
	if (pthread_setaffinity_np(pComm, sizeof(mask), &mask))
		printf("CPU Mask Comm failed\n");
	CPU_ZERO(&mask);
	CPU_SET(0, &mask);
	if (pthread_setaffinity_np(pControl, sizeof(mask), &mask))
		printf("CPU Mask Control failed\n");


	return;
}

// Loads the FPGA image and applies the defaults. Runs at the server start; after a failure (e.g. a
// broken bitfile) every new connection tries again. A secondary board without SATA clock gets its
// defaults later; this needs the clock guard of image 12, other images hang the board then.
static bool initialize() {
	int result = init();
	if (result == PL_CLOCK_MISSING) {
		LOG_WARN("PL clock missing: PL defaults are applied once it is there\r\n");
		plDefaultsPending = true;
	} else if (result != 0) {
		LOG_ERROR("Initialization failed: bitfile missing or damaged, or FCLK0 not enabled\r\n");
		return false;
	}
	LOG_INFO("FPGA image loaded\r\n");
	return true;
}

FILE* getLogFile() {
	return fopen("/media/mmcblk0p1/apps/RedPitayaDAQServer/log.txt", "rb");
}

/*
 *
 */
int main(int argc, char** argv) {

	if (!logger_initFileLogger("/media/mmcblk0p1/apps/RedPitayaDAQServer/log.txt", 4 * 1024 * 1024, 2)) {
		// e.g. read-only SD card; a log call without any logger would abort the server
		logger_initConsoleLogger(stderr);
	}
	// INFO and above; lines reach the SD card at the loops' logger_flush() or once a second, not one by one
	logger_setLevel(LogLevel_INFO);
	logger_autoFlush(1000);

	LOG_INFO("Starting RedPitayaDAQServer");

	logger_flush();

	int rc;
	int listenfd;

	// Start socket for sending the data
	datasockfd = createServer(5026);
	newdatasockfd = 0;

	// Set priority of this thread
	struct sched_param p;
	p.sched_priority = 20;
	pthread_t this_thread = pthread_self();
	int ret = pthread_setschedparam(this_thread, SCHED_RR, &p);
	if (ret != 0) {
		LOG_INFO("Unsuccessful in setting thread realtime prio.\n");
		return 1;     
	}

	// Ignore SIGPIPE signal to ensure that process is not silently terminated
	sigaction(SIGPIPE, &(struct sigaction){SIG_IGN}, NULL);

	getprio(pthread_self());

	/* User_context will be pointer to socket */
	scpi_context.user_context = NULL;

	SCPI_Init(&scpi_context,
			scpi_commands,
			&scpi_interface,
			scpi_units_def,
			SCPI_IDN1, SCPI_IDN2, SCPI_IDN3, SCPI_IDN4,
			scpi_input_buffer, SCPI_INPUT_BUFFER_LENGTH,
			scpi_error_queue_data, SCPI_ERROR_QUEUE_SIZE);

	// Before the command port opens: a client that can connect gets its replies without delay.
	initialized = initialize();
	listenfd = createServer(5025);

	//cleanUpSequenceList();

	while (true) {
		logger_flush();
		printf("\033[0m");
		int clifdTmp = acceptCommandConnection(listenfd);
		if (clifdTmp >= 0) {
			LOG_INFO("Connection established %s\r\n", inet_ntoa(cliaddr.sin_addr));
			// The SCPI library writes a reply in several small writes (value, then line end);
			// with Nagle's algorithm the later ones wait for the client's delayed ACK (~40 ms).
			int one = 1;
			setsockopt(clifdTmp, IPPROTO_TCP, TCP_NODELAY, &one, sizeof(one));
			setKeepAlive(clifdTmp);

			// A client connects to the command port, then to the data port. Wait for the data
			// connection only a short time: a bare probe of the command port (or a client that
			// gave up) must not pair the next client's data connection with this one.
			// Wait up to 3 s for the data connection, and notice at once when the command
			// connection closes meanwhile (a bare probe of the port): its waiting time would block
			// the next client.
			// A data connection that its client has already closed is a leftover (a probe of the data port,
			// or a client that gave up): it must not be paired with this command connection.
			bool closedEarly = false;
			int datafdTmp = -1;
			struct timespec start, nowTs;
			clock_gettime(CLOCK_MONOTONIC, &start);
			while (datafdTmp < 0 && !closedEarly) {
				feedWatchdogBetweenSessions();
				clock_gettime(CLOCK_MONOTONIC, &nowTs);
				if (nowTs.tv_sec - start.tv_sec >= 3) break;
				fd_set rd;
				FD_ZERO(&rd);
				FD_SET(datasockfd, &rd);
				FD_SET(clifdTmp, &rd);
				struct timeval tv = { .tv_sec = 0, .tv_usec = 10000 };
				if (select(MAX(datasockfd, clifdTmp) + 1, &rd, NULL, NULL, &tv) > 0) {
					char peek;
					if (FD_ISSET(clifdTmp, &rd) && recv(clifdTmp, &peek, 1, MSG_PEEK | MSG_DONTWAIT) == 0)
						closedEarly = true;
					else if (FD_ISSET(datasockfd, &rd)) {
						newdatasocklen = sizeof(newdatasockaddr);
						datafdTmp = accept(datasockfd, (struct sockaddr *) &newdatasockaddr, &newdatasocklen);
						if (datafdTmp < 0)
							LOG_WARN("Error accepting data socket: %s\r\n", strerror(errno));
						else if (recv(datafdTmp, &peek, 1, MSG_PEEK | MSG_DONTWAIT) == 0) {
							LOG_INFO("Leftover data connection dropped\r\n");
							close(datafdTmp);
							datafdTmp = -1;
						}
					}
					else
						usleep(10000);               // commands already sent: wait for the data connection
				}
			}
			if (datafdTmp < 0 || closedEarly) {
				LOG_INFO(closedEarly ? "Command connection closed before its data connection: skipped\r\n"
				                     : "No data connection after the command connection: closed\r\n");
				if (datafdTmp >= 0)
					close(datafdTmp);
				close(clifdTmp);
				continue;
			}

			// data and command connection come from the same client; a leftover data connection
			// of another host is dropped
			if (newdatasockaddr.sin_addr.s_addr != cliaddr.sin_addr.s_addr) {
				LOG_INFO("Data connection from %s does not match the command connection: dropped\r\n",
				         inet_ntoa(newdatasockaddr.sin_addr));
				close(datafdTmp);
				close(clifdTmp);
				continue;
			}

			// Only a complete connection pair ends the running session. Its threads end before
			// anything of the new one is set up, also when they are still cleaning up after their
			// client closed the connection.
			if (!joinThreads(SESSION_END_TIMEOUT_MS)) {
				LOG_INFO("Connection refused: the last session is still ending\r\n");
				refuseBusy(clifdTmp, datafdTmp);
				continue;
			}

			if (!initialized) {
				initialized = initialize();
				if (!initialized) {
					LOG_ERROR("Connection closed: no FPGA image\r\n");
					close(datafdTmp);
					close(clifdTmp);
					continue;
				}
			} else if (plDefaultsPending) {
				applyPLDefaultsIfClockOK();
			}

			clifd = clifdTmp;
			scpi_context.user_context = &clifd;
			newdatasockfd = datafdTmp;
			setKeepAlive(newdatasockfd);
			// Binary uploads are read blocking; a client that sends fewer bytes than announced
			// must not block the communication thread
			struct timeval rcvTimeout = { .tv_sec = 5, .tv_usec = 0 };
			setsockopt(newdatasockfd, SOL_SOCKET, SO_RCVTIMEO, &rcvTimeout, sizeof(rcvTimeout));
			resetOutputLoad();
			createThreads();
			printf("Created threads\n");
		}
		
	}

	// Exit gracefully
	controlThreadRunning = false;
	stopTx();
	//setMasterTrigger(OFF);
	pthread_join(pControl, NULL);

	return (EXIT_SUCCESS);
}
