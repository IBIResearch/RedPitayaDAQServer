# Changelog

## Unreleased

### Client
- **Changed behavior:** after a reply does not arrive within the timeout, every further command on that `RedPitaya` throws an error until `connect(rp)` is called. Before, a late reply was taken as the reply to the next command.
- `readSamples` throws an error when the write pointer stops before the requested start is reached, and accepts a `cancel` flag that ends the wait.
- New `stopSequence!` stops a running sequence with a ramp-down before switching the trigger off; new `waitSequenceStopped` waits until the server no longer reports a running sequence.
- **Changed behavior:** `serverMode!(rp, CONFIGURATION)` returns only after the sequence has stopped and throws an error if it is still running after the timeout.
- `slowADC(rp, channel)` reads the slow analog inputs AI0 to AI3 again and is exported; before, the server did not answer the query and the call ran into the timeout.

### Server
- **Changed behavior:** when the server stops the output itself (client disconnects, a second client connects, end of a sequence), channels with ramping enabled ramp down first. Stopping with the trigger stays immediate.
- **Changed behavior:** `RP:TRIGger OFF` and `RP:MODe CONFIGURATION` reply only after the sequence has stopped; the reply is `false` if it is still running after 1 s.
- During a data transfer, commands are answered also while the server waits for new samples, and `RP:ADC:DATa:SToP?` ends the transfer then.

## 0.11.3

This release tries to fix as many different sources of potential hangs or crashes as possible, aiming at improving stability without major FPGA changes.
More, potentially breaking, improvements will follow in the next release.

### Changed behavior
- **Changed behavior:** a client that disappears without closing its connections (for example a pulled network cable) ends the session after about 10 s, and the server stops the output. Before, a running sequence continued to its end.

### Main Bugfixes
- **Critical** Fix the instant reset (DIO3_P) switching the DAC outputs on while the trigger is off, and a trigger that rises while DIO3_P is high starting the outputs. The outputs now stay off until the trigger is off and DIO3_P is low again.
- Commands sent from several tasks to the same `RedPitaya` no longer receive each other's replies.
- Fix in the FPGA arbitrary waveform generator: at every second sample, the output briefly (one 125 MHz cycle, 8 ns) went back to the sample before the previous one.
- Fix `RedPitayaCluster` leaving a master trigger on that an earlier session left on (for example after the client lost its connection during a sequence): the next sequence then started without a trigger edge and its samples were shifted. The constructor now switches such a trigger off with a warning, and it throws if a RedPitaya refuses a mode change instead of only logging the error.
- Fix the server not noticing a lost client during a data transfer: a client that closes its connections, or a network interruption while data is being sent, now ends the session (and stops the output) within about 10 s. Before, the server could keep waiting for samples or retransmitting for many minutes.
- Fix the arbitrary waveform on DAC channel 2 using the wrong calibration scale of channel 1.
- Fix the server aborting at start when its log file cannot be opened, for example on a read-only SD card. When the log file cannot be opened or written, the server logs to stderr, which the init script `scripts/daq_server_scpi` writes to `/var/log/daq_server_scpi/stderr.log`. `RP:LOG?` sends an empty log when there is no log file; before, the client waited without a timeout.

### FPGA Maintenance
- The FPGA images are built with Vivado 2025.1. Building them requires Vivado 2025.1; the Linux image is unchanged for now.
- Fixes in the FPGA timing: the clock from the master in a daisy chain is now constrained, and the implementation settings close or nearly close timing on both FPGA variants.
- The sine components of the DAC signals use Taylor-series correction instead of phase dithering. The sine deviates from an ideal sine by at most 1 LSB of the internal 16-bit value instead of up to 3.6 LSB and no longer carries dither noise.
- The FPGA design uses about 35 % fewer LUTs. Unused cores and sources were removed from `src/fpga`.
- The PDM outputs follow a new value one 125 MHz cycle (8 ns) later than before in order to improve timing in the different clock domains.
- New script `scripts/build_fpga.tcl` builds the bitfile for one FPGA variant on Linux or Windows and stops with an error if timing is not met.

### Server Improvements
- Lower command latency: replies are no longer delayed by Nagle's algorithm (about 40 ms per command on some clients), and commands are read as soon as they arrive instead of after up to 1 ms.
- Successful setters no longer add "Execution error" to the SCPI error queue and the log.
- The log is written at level INFO and reaches the SD card at most once a second; recurring messages appear at most once a second.

### Minor Fixes
- Fix `serverStatus`, which failed to parse the reply.
- Fix `execute!` on a `RedPitayaCluster` for commands whose result is not of the declared reply type, such as `rampingStatus` and `masterTrigger`.
- Fix `execute!` leaving the remaining replies of a batch unread when a reply could not be parsed; the following queries then received those replies instead of their own.
- Fix a `KeyError` instead of the error message when the server replies with an error code the client does not know.
- Fixes in `readSamples` while waiting for the requested start: no busy loop, and the warning comes after 30 s instead of 30 000 s.
- Fix `readSamples` waiting for the timeout (`getTimeout()`) when reading from a RedPitaya fails, for example because its connection was closed; the error is now thrown at once.
- Fix the control loop reacting to a stopped trigger only after a long delay during long sequence steps; it now checks at least every millisecond.
- Fix connection hand-over: a client that reconnects quickly no longer gets empty replies or timeouts, a bare port probe no longer blocks the next client, and a data connection from another host is dropped.
- Fix the output keeping running when the command connection fails with an error; the server now stops it as for a disconnect.
- Fix the server not noticing a failed load of the FPGA image: it then used the FPGA without an image, which can hang the board. A connection now fails, and the server tries to load the image again at the next connection.
- Fix a rare jump of 2^32 in the write pointer (`currentWP`, and the server's sample transfer) when its lower 32 bits overflowed while it was read. They overflow every 2^32 samples, at decimation 16 about every 9 minutes.
- Fix the server executing a command in two halves when it arrived in two network packets more than 10 ms apart; it now waits for the end of the line.
- Fix the server using incomplete data of an arbitrary waveform or sequence upload when the data connection failed or closed during the upload. The server now rejects the upload and ends the session; it also does so when the announced data does not arrive within 5 s, instead of waiting without limit.
- Fix a connection attempt that does not complete ending a running session, for example a bare probe of port 5025 or a client that gives up while connecting. A new client now takes over only once both its connections are accepted.
- Fix `connect(rp)` right after `disconnect(rp)` doing nothing: `disconnect` closed the connection in the background, so `connect` still saw it open. `disconnect` now closes it before it returns.
- Fix `connect(rpc)` on a `RedPitayaCluster` connecting all RedPitayas at once: a secondary RedPitaya could hang when it was initialized before the master, whose FPGA image drives its clock. `connect(rpc)` now connects one after the other, the master first, like the constructor. When a RedPitaya cannot be connected, the constructor and `connect(rpc)` disconnect the RedPitayas connected so far before they throw.
- Fix every failed connection being reported as a timeout; other errors, such as a refused connection, are now reported as they are.

## 0.11.2

### Fixes
- Fix bug in the FPGA image. The PDM output for channels 2-4 was always off in the reset manager.

## 0.11.1

### Fixes
- Fix communication bugs in the Julia client

## 0.11.0

### Breaking Changes
- **Breaking**: Updated ADC and DAC pipeline requires a new ADC and DAC calibration after the update!
- **Breaking**: When not using the ADC calibration the integer values will now be in the range of [-32768, 32767] instead of [-8192, 8191]

### Updated ADC Pipeline
- The decimating pipeline after the ADC now uses the full 16-bit accuracy decreasing the quantization noise which becomes dominant over the ADC noise at high decimations (>256)
- The FIR filter added in v0.6.0 can now be switched on and off using `firEnabled!`. For all standard applications the filter should be left on for improved anti-aliasing and flatter frequency response. The filter can be turned off for applications where the delay introduced by the filter is unwanted, e.g. time-based multiplexing

### Updated DAC Pipeline
- increased amplitude resolution of waveform signal components to 16-bit, decreasing the discretization of the sine amplitude from 122 µV to 15 µV
- increase resolution of DAC pipeline to 16-bit until the final output quantization for improved accuracy when combining different components
- prevent potential overflow in DAC pipeline when adding multiple components
- reintroduced signal limiter, which was mistakenly removed in a previous release
- removed hard limit of 1 V from amplitude components, as the DAC might be able to produce higher amplitudes depending on the calibration

### General Updates
- extended instant reset to ramp down the outputs if ramping is enabled instead of cutting
- (re)added SCPI interface to enable instant reset
- added 3-bit counter output with configurable counter speed outputting on DIO2_N (LSB) to DIO4_N (MSB)
- Improved passing of error messages from SCPI server to the Julia client, SCPI errors still do not throw, but additional info is output as log messages
- added `calibReset!(rp)` to reset ADC and DAC calibration to default
- added `serverversion(rp)` to query the version of the server running of the RedPitaya
- improved `imgversion` to not error on server versions prior to the introduction
- added two examples on FIR switching
- deprecated `enableRampDown!` and `enableRampDown` due to misleading names and functionality. Use `startRampDown!(rp, channel)` in the future to start a ramp down. It is not and was never possible to stop a triggered ramp down contrary to what the existence of `enableRampDown!(rp, channel, false)` might suggest.


