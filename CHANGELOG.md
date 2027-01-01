# Changelog

## Unreleased

This release needs the client, the server and the FPGA image of version 0.12 together.

The first section lists what is most likely to change your results or break a program. Every section starts with the most important points.

### Upgrading from 0.11

#### Installation
- **Breaking:** connecting throws an error if the minor versions of the client, the server and the FPGA image differ; before, it logged a warning. The SD card image contains the server and the FPGA image.
- **Breaking:** the calibration in the EEPROM has a new format (record version 4) with values for both input ranges, 64-bit numbers and a checksum. The server converts calibrations of older servers and the factory records of all 125-14 boards. A server before 0.12 cannot read a calibration that this version stored and uses ideal values then. If you may go back, save the EEPROM first: `ssh root@<board> "cat /sys/bus/i2c/devices/0-0050/eeprom" > eeprom.bin` (8192 bytes; not in Windows PowerShell, which changes binary output).
- **Breaking:** the client needs Julia 1.10 or later. Connecting already failed with versions before 1.9.

#### Results that change
Measure transfer functions, phases between boards and other calibrations again. The first three points are new defaults and can be switched off in configuration mode.
- **Changed behavior:** a filter in the FPGA corrects the frequency response of the analog inputs. Without it, a 1 V signal is measured about 6 % too large above 100 kHz in the LV range. Amplitudes and phases change mainly between 1 kHz and 1 MHz. The conversion to volts takes the gain of the filter into account. Off: `inputFilterEnabled!(rp, channel, false)`; other coefficients: `inputFilter!`.
- **Changed behavior:** the boards of a SATA cluster start together instead of about 30 ns after one another per cable. Each board waits for those behind it (`triggerWait!`). Off: `triggerWait = 0` in `RedPitayaCluster` or `triggerWait!(rpc, 0)`.
- **Changed behavior:** the outputs and the sequence start 32 samples after the recording (2 µs at decimation 8, 16 µs at 64), when the receive filters have settled. Signals that are already present at the trigger are then correct from the first real sample on. `readSamples` automatically skips these lead-in sample; it only matters for external devices that are started by the same trigger as the board or by `DIO5_P`. Off: `leadIn!(rp, false)`.
- **Changed behavior:** `readSamples` (with `correct_filter_delay = true`, the default) now correctly aligns the recorded samples with the output taking in the complete digital delay in the FPGA. It uses a delay reported by the server; the previous client-side correction only knew the group delay of the filters. `sampleDelay` returns the shift and the remaining fraction of a sample.
- **Changed behavior:** a board without an own calibration uses its factory calibration (by RedPitaya) instead of ideal values (typically 12 % for the inputs, 9 % for the outputs). An own calibration is kept. `calibReset!` restores the factory calibration.
- **Changed behavior:** the receive chain now correctly limits values to the 16-bit range instead of wrapping around to the opposite sign.

#### Programs that need a change
- **Breaking:** a command that the server refuses throws a `CommandRefusedError` with the board, the command and the reason. Before, the client logged an error and returned `false`, and programs that did not check it continued with the wrong settings. Programs with `|| error(...)` work as before; those that test for `false` need `try`/`catch`. A `ScpiBatch` or a cluster carries out all other commands first and then throws one error that lists all refused ones.
- **Changed behavior:** waveforms, `firEnabled!` and `calibReset!` are only accepted in configuration mode. Amplitude, frequency and phase can still change while the output runs.
- **Changed behavior:** `serverMode!(rp, CONFIGURATION)` is refused while the master trigger is on (issue #97), and it returns only after the sequence has stopped.
- **Changed behavior:** `amplitudeDAC!` scales component 4 like the others; before, it had no effect there. The samples of its waveform must be between −1 and 1; with an amplitude of 1 they are in volts.
- **Changed behavior:** for a cluster, functions that change a setting return a single `true` instead of a vector or, for `masterTrigger!`, the state of the trigger. `all(decimation!(rpc, 16))` still works.
- **Changed behavior:** for a cluster, `decimation`, `samplesPerStep`, `samplesPerPeriod`, `periodsPerFrame`, `firEnabled` and the settings of the counter trigger throw an error if the boards differ; before, they returned the value of the primary.
- **Changed behavior:** if a reply does not arrive within the timeout, every further command on that `RedPitaya` throws an error until `connect(rp)` is called. Before, a late reply was taken as the reply to the next command.
- **Changed behavior:** the offsets of the fast outputs are set to zero at the end of a session, like the amplitudes (issue #98); before, the next trigger put them out again.
- **Changed behavior:** a change of the decimation keeps the samples per step of the sequence and of the counter; before, `samplesPerStep!` had to be called again. A decimation that makes a step too long for the FPGA is refused.
- **Breaking:** the calibration functions (`calib...`) cannot be used in a `ScpiBatch`: the server stored the new values, but the client went on converting with the old ones.
- Channels and components outside the valid range throw an `ArgumentError`. Before, some getters returned meaningless numbers, and channel 0 of a cluster was taken as channel 2.

| Deprecated or removed | Use instead |
| :--- | :--- |
| `signalTypeDAC`, `signalTypeDAC!` (deprecated) | `waveformDAC`, `waveformDAC!` |
| `waveformDAC!(rp, channel, wave)` (deprecated) | `waveformDAC!(rp, channel, 4, wave)` and `amplitudeDAC!(rp, channel, 4, 1.0)` |
| `scaleWaveformDAC!(rp, channel, scale)` (deprecated) | `amplitudeDAC!(rp, channel, 4, scale)`, without negative values |
| `instantResetTriggered` (deprecated) | `outputsStopped` |
| `slowDAC!`, `slowDACClockDivider`, `slowDACClockDivider!` | a sequence with rows for the slow outputs |
| `SimpleRampingSequence` | another sequence with ramps, such as `HoldBorderRampingSequence` |
| `sequence!(rpc)` for a cluster | `sequence!` for each board, as in `sequence!(rpc[1], seq)` |
| `offsetDACSeq!`, `frequencyDACSeq!`, `phaseDACSeq!` | – |
| `COUNTER_TRIGGER_ADC`, `COUNTER_TRIGGER_IN1`, `COUNTER_TRIGGER_IN2`, `CounterTriggerSourceADCChannel` | a digital pin as source of the counter trigger |
| `DACConfig`, export of `collectSamples!` | – |

The deprecated functions still work; start Julia with `--depwarn=yes` to see where a program uses them. The removed functions never worked, and an ADC channel never fired the counter trigger.

### New features

#### Generating signals
- Complex amplitude for the sine components: `complexAmplitudeDAC!` sets amplitude and phase in one step while the output runs, with a sine or a cosine as reference (`complexAmplitudeMode!`). It cannot be combined with the H-bridge on the same channel.
- Linear chirp of the sine components, with an optional end frequency (`chirpDAC!`, `chirpEndDAC`, `checkChirp`).
- All four components have the same interface: `waveformDAC!(rp, channel, component, wave)` and the getter `waveformDAC`. Component 4 takes `SINE`, `TRIANGLE` and `SAWTOOTH` as well as samples. All components start at their phase in the same clock cycle.
- `sequence!` sets the number of sequence channels to the rows of the table, so `seqChan!` is not needed any more. It throws if the enable, resync or ramp tables do not fit; before, such a sequence left data behind that the next upload read.
- Less crosstalk between the fast outputs: a code is only sent to the DAC when it changes. With one output in use, this removes the odd harmonics at a constant level of about −72 dBFS on Gen 1 boards. `updateIntervalDAC!` reduces the crosstalk further when both are in use.
- `outputLoad!(rp, channel, :Ohm50)` for 50 Ω loads at the outputs of Gen 2 boards: all voltages are then those at the load. It returns to `:HighZ` at the next connection.
- `clearTx!` sets all amplitudes, offsets and slow outputs to zero and removes the sequence.

#### Stopping the outputs safely
- `stopOutputsAndTrigger!` stops the outputs, waits for the ramps and then switches the trigger off, with or without a sequence. `stopOutputs!` only stops the outputs, like the instant reset at `DIO3_P`, and the recording goes on. `outputsStopped` reports every such stop, `waitSequenceStopped` waits for the end of a sequence.
- **Changed behavior:** a watchdog between server and FPGA is on by default (timeout 0.1 s). If the server crashes or hangs while the trigger is on, channels with ramping ramp down, the other outputs stop, and all stay off until the trigger goes off (`watchdogMode!`, `watchdogTimeout!`, `watchdogStatus`). The alive signal at `DIO4_P` can pause while the server does not run (`watchdogAlive!`).
- **Changed behavior:** when the server stops the outputs itself (a client disconnects, a second client connects, a sequence ends), channels with ramping ramp down first. Switching the trigger off still stops them at once.
- The instant reset and a stop by the watchdog can be passed on over the SATA cable, so one wire to `DIO3_P` of the primary ramps down the whole cluster (`instantResetForwarding!`, off by default).
- The server is started again 4 s after a crash, with the trigger off. The SD card image contains the new service script; on a board updated by hand, `make server` installs it and `lbu commit -d` keeps it. `rampingDAC!` warns about ramps longer than 3 s, which the restart would cut off.
- A new connection waits up to 3.5 s for the end of the last session, including its ramps. After that it throws an error that says so (`BUSY`); before, it ran into the timeout.

#### Cluster and clock
- `RedPitayaCluster` sets the first board to primary and the others to secondary, so the jumper on `DIO0_N` is not needed any more; a high level there still forces secondary (`boardRole!`). It throws if a board has no clock in its role.
- A secondary board without SATA clock no longer hangs. The clock is monitored and comes back by itself; a loss is reported, and the outputs are set to 0 V before the clock stops. `masterTrigger!(rp, true)` and `readSamples` throw if a board has no clock or lost its configuration (`clockStatus`, `clockCounters`, `resetClock!`, `clearClockStatus!`, `serverStatus`).
- A board modified as a secondary can run alone on a clock of its processor, for tests (`boardRole!(rp, STANDALONE)`).

#### Measuring
- Saturation is detected per receive channel: ADC, input filter or output at the limit since the trigger (`saturated`, `clearStatusFlags!`). `readSamples` warns about it; `saturationCheck!` selects warning, error or nothing. The status of every chunk (`RPStatus`) has the new field `saturated`.
- `inputRangeADC!` selects the LV or HV input range of a channel, with its own calibration and filter coefficients (`calibInputFilter!`). `calibSource` tells where the calibration comes from; connecting warns if it is damaged or missing.
- `measureInputFilter` determines the coefficients of the input filter for a board, with a square wave from its own output or from an external generator.
- `readSamples` throws if the write pointer stops before the requested start is reached, and accepts a `cancel` flag that ends the wait.

### Other changes
- **Changed behavior:** the server loads the FPGA image when it starts, also at boot, and no longer at the first connection. A damaged bitfile is detected and no longer hangs the board.
- **Changed behavior:** glitches shorter than 64 ns on the external and the SATA trigger are ignored; switching the trigger off acts 56 ns later.
- **Changed behavior:** the alive signal at `DIO4_P` is 50 ms high and 50 ms low; before, it was 10 ms high and 100 ms low.
- **Changed behavior:** `keepAliveReset!(rp, false)` is refused while the master trigger is on, or if the RAM writer does not stop within 500 ms; before, it was ignored or waited without limit.
- **Changed behavior:** `rp.calib` and the calibration functions use `Float64`, and calibration values are sent with all digits instead of 6. A failed write to the EEPROM is reported.
- The log file is limited to 4 MB with 2 backups; before, it was 1 GiB with 5 backups. `getLog` throws if no data arrives within the timeout.
- `DIO!`, `DIO`, `DIODirection!`, `DIOHBridge!` and `DIOHBridge` take the pin also as a string, like `DIODirection`.
- For clients in other languages: the new functions have SCPI commands, and refused commands return error codes from −8 to −18 for new reasons, see [SCPI commands](docs/src/scpi.md).
- The client sends commands without the delay of Nagle's algorithm, and `RP:PERF?` replies also outside a data transfer.
- The FPGA design fits the xc7z010 with all functions; the FIR filter uses 14 instead of 26 DSP slices.

### Bug fixes
- Fix wrong voltages from decimation 2898 on: the gain of the CIC filter exceeded the range of 64-bit integers.
- Fix timeouts of all later clients after a probe of the data port 5026: the closed connection stayed in the queue and was paired with the next client.
- Fix voltages that were `NaN` if `decimation!` was not called after connecting, or wrong if the server refused it or it was called in a batch.
- Fix `masterTrigger!(rp, false)` not stopping the output while `readSamples` was running. `RP:TRIGger OFF` is accepted in every mode and replies after the sequence has stopped.
- Fix a pulse of 8 ns at the end of every ramp: at the end of the ramp down the output showed the full signal for one clock cycle, at the end of the ramp up almost zero.
- Fix the end of a sequence cutting off channels with ramping enabled that are part of the sequence. They hold their last step and ramp down.
- Fix slow outputs that kept old values after the end of a session, after clearing a sequence, or if the next sequence has fewer channels.
- Fix sequences that started with values of an earlier one: after an upload without a trigger in between, and after `clearSequence!`, which left the cleared sequence active.
- Fix interrupted transfers: after an error or `stopTransmission`, the next readout starts with its own samples, and a refused sequence upload no longer leaves its data for a later transfer. Commands are answered also while the server waits for new samples.
- Fix the DAC offset calibration of channel 2 (also used for its limits): the value of channel 1 was used.
- Fix `slowADC`, which ran into the timeout. It reads the slow analog inputs AI0 to AI3 again and is exported.
- Fix the outputs switching on and off every clock cycle after a pulse of only 8 ns at `DIO3_P` with ramping off; such a pulse now acts like a longer one.
- Fix the start of the sine components: they began with 64 ns of a constant value, and the first sample after a change of frequency or phase used the previous setting.
- Fix small errors of the second fast output at code changes (about 0.15 mV rms at 0.5 V), caused by the timing of the DAC clock.
- Fix the recording after a trigger that goes off during a memory burst, and samples that a slow sample stream could shift against the write pointer.
- Fix `waveformDAC!` with `TRIANGLE` and `SAWTOOTH` for component 4, which threw a `TypeError`.
- Fix `keepAliveReset`, which returned the state of the trigger.
- Fix `clear!` for a `ScpiBatch`, which always threw an error.
- Fix lost reports of missed sequence steps, and extreme values missing in the DAC performance data.
- `RP:DAC:SEQ:CHan` refuses values outside 1 to 6.

### SD card image, build and documentation
- New build of the SD card image in `image/` (Alpine 3.25, Linux 6.18, U-Boot 2026.10): one `docker build` command builds it on Windows, Linux or macOS from pinned sources, and two builds of the same commit give the same zip. The new image has no Wi-Fi support, and each board creates its own `/etc/machine-id`. The build also writes a CycloneDX SBOM that lists every package and version in the image and in the build tools.
- **Breaking for image builds:** the old image build (`make linux`, `scripts/alpine.sh`, `linux-image/`) is removed; `make` now builds the FPGA images.
- The documentation is split into a user guide and a developer guide, with complete lists of the functions and the SCPI commands. The help of the counter trigger states its values in clock cycles of 8 ns, which the FPGA counts, not in samples.
- Fix the Python example, which read wrong data for more than 1024 samples, and the Julia examples `clusterView.jl`, `sequenceMultiChannelWithOffsetAndEnable.jl` and `all.jl`. `showCalibration.jl` replaces `readFullEEPROM.jl`.
- The server compiles with GCC 15.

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


