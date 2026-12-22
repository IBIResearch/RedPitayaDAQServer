# Changelog

## Unreleased

Requires FPGA image 12 and server 0.12; the Linux image must enable the FPGA clock FCLK0
(devicetree `fclk-enable = <0x1>`, in `image/kernel/zynq-red-pitaya.dts`).

### New defaults
Three corrections of FPGA image 12 are on by default. Each can be switched off in configuration mode.
- **Changed behavior:** the input filter corrects the frequency response of the analog inputs. Without it, a 1 V signal is measured about 6 % too large above 100 kHz in the LV range. Amplitudes and phases change compared with earlier versions (mainly between 1 kHz and 1 MHz), so measure transfer functions and other calibrations with AC signals again. Off: `inputFilterEnabled!(rp, channel, false)`.
- **Changed behavior:** the lead-in lets the outputs start 32 samples after the trigger (2 µs at decimation 8, 16 µs at 64). The client skips these samples. It matters for devices that are started by the same trigger as the board or by `DIO5_P`. Off: `leadIn!(rp, false)`.
- **Changed behavior:** the boards of a SATA cluster start together instead of about 30 ns after one another per cable, so calibrate phases between boards again. Off: `triggerWait = 0` in `RedPitayaCluster` or `triggerWait!(rpc, 0)`.

### FPGA image 12
- **Changed behavior:** the recorded samples are delayed by 8 clock cycles (64 ns) more than with image 11, with and without the new input filter. The client corrects the start of a readout for the delays of the image, see below.
- **Changed behavior:** the receive chain limits values to the range from −32768 to 32767 instead of wrapping around to the opposite sign, with the FIR filter on and off; the ADC code −8192 is passed on as −8191.
- **Changed behavior:** low glitches on the external and the SATA trigger shorter than 64 ns are ignored; switching the trigger off acts 56 ns later.
- **Changed behavior:** the alive signal on `DIO4_P` is 50 ms high and 50 ms low; before, it was 10 ms high and 100 ms low. Optionally it pauses while the server does not run (`watchdogAlive!`).
- **Changed behavior:** a watchdog between server and FPGA is on by default (timeout 0.1 s). If the server stops feeding it while the trigger is on (server killed or hanging), the channels with ramping enabled ramp down, the others and the slow DAC (PDM) outputs stop, and the output stays off until the trigger is switched off.
- New input correction filter for the analog input stage of each receive channel, switched on by the server. Its output has 16 bits, and it carries rounding errors along, so it adds no offset that depends on the signal (the official filter is off by up to several ADC codes).
- New saturation flags per receive channel (ADC at its limit, input filter at its limit, output limited). They and the latched watchdog trip are cleared when the trigger of the board rises, also with an external trigger and on the boards behind the primary.
- Less crosstalk between the fast outputs: a code is only sent to the DAC when it changes. With one output in use, this removes the odd harmonics at a constant level of about −72 dBFS on Gen 1 boards. An optional longer update interval of the outputs reduces the crosstalk further when both are in use.
- Fix small errors of the second fast output at code changes (about 0.15 mV rms at 0.5 V), caused by the timing of the DAC clock.
- New linear chirp of the sine components, with an optional end frequency, and a complex amplitude (amplitude and phase set with one register write).
- New trigger wait per board (0 to 127 clock cycles) that compensates the lag of the trigger over SATA.
- New lead-in: the outputs and the sequence start 32 samples after the recording, when the receive filters have settled. The server switches it on.
- New clock guard: a secondary board without SATA clock no longer hangs at the first register access; the PL clock is monitored and relocked automatically, and a loss of the PL clock is reported.
- A secondary board that loses the SATA clock reports it and sets its outputs to 0 V before its clock stops, also when only the SATA clock MMCM loses its lock.
- The role of a board (primary, secondary) can be set by software; the jumper on `DIO0_N` is not needed any more, and a high level there still forces secondary. The pin is averaged over 84 ms when the role is chosen and ignored afterwards, so hum or noise on an open pin does not make a board secondary.
- New standalone role: a board modified as a secondary runs without SATA clock on a clock of its processor, for tests of a single board.
- **Changed behavior:** component 4 is multiplied by its amplitude in the FPGA, like the other components. Its amplitude changes at once, also while the output runs, and the component starts at its phase in the same clock cycle as the sine components (before, 8 cycles earlier). The samples of an arbitrary waveform must be between −1 and 1; with an amplitude of 1 they are in volts.
- Fix a pulse of 8 ns at the end of every ramp: at the end of the ramp-down the output showed the full signal for one clock cycle, at the end of the ramp-up almost zero.
- Fix the DAC outputs switching on and off every clock cycle after a pulse of only 8 ns on `DIO3_P` with ramping off; such a pulse now acts like a longer one.
- New software stop: a register bit stops the outputs exactly like the instant reset, also with the instant reset input switched off.
- The instant reset can be forwarded over the SATA cable, so one connection to `DIO3_P` of the primary ramps down the whole cluster (off by default). A stop by the watchdog is forwarded as well, so the boards behind a board with a dead server ramp down.
- Each sine component starts at its programmed phase; before, it started with 64 ns of a constant at the start value. In the first trigger window after the frequency or phase was changed, the first sample used the previous setting.
- Fixes in the RAM writer: switching the trigger off during a memory burst no longer leaves an incomplete burst, and a slow sample stream can no longer shift the data against the write pointer.
- The design fits the xc7z010 with all functions; fewer resources for the memory and register paths, the FIR filter uses 14 instead of 26 DSP slices.

### Client
- **Breaking:** the client needs Julia 1.10 or later. Connecting already failed with versions before 1.9.
- **Breaking:** connecting throws an error if the minor versions of the client, the server and the FPGA image differ; before, it logged a warning. Boards with an older version need the client of that version.
- **Breaking:** a command that the server refuses throws a `CommandRefusedError` with the board, the command and the reason. Before, the client logged an error and returned `false`, and programs that did not check it continued with the wrong settings. Programs with `|| error(...)` work as before; those that test for `false` need `try`/`catch`. A `ScpiBatch` or a cluster carries out all other commands first and then throws one error that lists all refused ones.
- **Changed behavior:** for a cluster, `decimation`, `samplesPerStep`, `samplesPerPeriod`, `periodsPerFrame`, `firEnabled` and the settings of the counter trigger throw an error if the boards differ; before, they returned the value of the primary.
- **Changed behavior:** `masterTrigger!(rpc, false)` returns `true` if it was successful, like for a single board; before, it returned the state of the trigger, so `false`. It switches the trigger off also if another board refuses its part.
- Channels and components outside the valid range throw an `ArgumentError`. Before, some getters returned meaningless numbers, and channel 0 of a cluster was taken as channel 2.
- `DIO!`, `DIO`, `DIODirection!`, `DIOHBridge!` and `DIOHBridge` take the pin also as a string, like `DIODirection`.
- **Changed behavior:** `rp.calib` and the calibration functions use `Float64`, and calibration values are sent with all digits; before, they were rounded to 6 digits.
- **Changed behavior:** the conversion to volts takes the gain of the input filter into account.
- **Changed behavior:** `calibReset!` restores the factory calibration of the board instead of ideal values.
- New `outputLoad!`, `outputLoad`: with `:Ohm50` the voltages of a DAC channel are at a 50 Ω load (factor of two, Gen 2 boards only, `:HighZ` after a connection).
- New `inputRangeADC!`, `inputRangeADC` to select the LV or HV input range of a channel (as set by its jumper) with its own calibration and filter coefficients; new `calibInputFilter!`, `calibInputFilter` to store coefficients; new `calibSource`. A connection warns if the stored calibration is damaged or the board has none.
- **Changed behavior:** `readSamples` (with `correct_filter_delay = true`) shifts the start by the delays the server reports for image 12 (DAC and ADC path at the current decimation), so recorded and played samples are aligned, except for about 0.1 µs in the analog parts. The previous correction took only the group delay of the filters into account; with image 12 it would shift 4.2 samples too little at decimation 8 with FIR and 0.2 at 64. It is removed. `sampleDelay` returns the shift and the remaining fraction of a sample.
- **Changed behavior:** `masterTrigger!` with `true` throws if a board has no PL clock or lost its configuration, and `readSamples` throws if a board lost its PL clock during the readout; it warns about saturated channels (`saturationCheck!` selects warning, error or nothing).
- New functions for image 12: `inputFilter!`, `inputFilterEnabled!` with `InputFilterCoefficients` and the official default sets; `saturated`, `clearStatusFlags!`; `chirpDAC!`, `chirpEndDAC`, `checkChirp`; `complexAmplitudeMode!` (with a sine or a cosine as reference), `complexAmplitudeDAC!`; `watchdogMode!`, `watchdogTimeout!`, `watchdogAlive!`, `watchdogStatus`; `clockStatus`, `clockCounters`, `resetClock!`, `clearClockStatus!`.
- **Changed behavior:** with image 12, the `RedPitayaCluster` constructor sets the first board to primary and the others to secondary, and throws if a board has no clock in its role.
- New keyword `triggerWait` of `RedPitayaCluster`, new `triggerWait!` and `triggerWait`: all boards of a SATA cluster start together instead of about 30 ns after one another per cable.
- New `leadIn!`, `leadIn`: with the lead-in, signals that are already present at the trigger are correct from the first sample of a readout on.
- New `clearTx!` sets all amplitudes, offsets and slow outputs to zero and removes the sequence.
- Fix `keepAliveReset`, which returned the state of the trigger.
- The counter trigger no longer offers the ADC channels as source (`COUNTER_TRIGGER_ADC`, `CounterTriggerSourceADCChannel`, `COUNTER_TRIGGER_IN1`, `COUNTER_TRIGGER_IN2`). No working function is lost: in all earlier versions the trigger never fired with an ADC channel. The digital pins work as before.
- `waveformDAC!(rp, channel, component, wave)` sets the waveform of every component, with the new getter `waveformDAC`. Component 4 now takes the same signal types as the others, and samples as before.
- **Changed behavior:** `amplitudeDAC!` scales component 4 as well; before, the value was stored without an effect.
- Deprecated: `signalTypeDAC`, `signalTypeDAC!` (use `waveformDAC`, `waveformDAC!`), `waveformDAC!(rp, channel, wave)` without component (it also sets the amplitude of component 4 to 1) and `scaleWaveformDAC!` (use `amplitudeDAC!` with component 4; a negative scale is refused).
- Fix `waveformDAC!` with `TRIANGLE` and `SAWTOOTH`, which threw a `TypeError`. The shapes are those of the components 1 to 3, between -1 and 1.
- **Breaking:** the functions `offsetDACSeq!`, `frequencyDACSeq!` and `phaseDACSeq!` (not exported) are removed; the server never had their commands.
- After an error, `readSamples` stops the transfer and discards what was sent, so the next readout starts with its own samples.
- **Changed behavior:** `readSamples` with a `Channel` throws as well if a board lost its PL clock during the readout.
- The status in the performance data of every chunk (`RPStatus`) has the new field `saturated`: a receive channel was at its limit since the trigger.
- `getLog` throws if no data arrives within the timeout; commands are sent without the delay of Nagle's algorithm.
- `rampingDAC!` warns about ramps longer than 3 s: the restart after a crash would cut off their ramp-down, and a new connection during it is refused.
- A connection that the server refuses because the last session is still ramping down throws an error that says so, instead of a timeout.
- New `updateIntervalDAC!`, `updateIntervalDAC`: update the fast outputs every 1, 2, 4 or 8 clock cycles.
- New `boardRole`, `boardRole!` with the roles `PRIMARY`, `SECONDARY` and `STANDALONE`; new `instantResetForwarding`, `instantResetForwarding!`.
- `serverStatus` reports a missing PL clock and a lost PL configuration.
- `stopTransmission` discards the part of an interrupted chunk, so the next transfer starts with its own data.
- The `RedPitayaCluster` constructor stops a trigger left on by an earlier session with `rampDownAndStop!`.
- **Changed behavior:** after a reply does not arrive within the timeout, every further command on that `RedPitaya` throws an error until `connect(rp)` is called. Before, a late reply was taken as the reply to the next command.
- `readSamples` throws an error when the write pointer stops before the requested start is reached, and accepts a `cancel` flag that ends the wait.
- New `stopOutputs!`: stops the outputs like the instant reset (channels with ramping ramp down, the others and the slow outputs stop at once, all stay off until the trigger goes off); the recording goes on. New `outputsStopped` replaces `instantResetTriggered` (deprecated); it reports every such stop.
- New `rampDownAndStop!` stops the outputs with `stopOutputs!`, waits for the ramp and then switches the trigger off, with or without a sequence; new `waitSequenceStopped` waits until the server no longer reports a running sequence.
- **Changed behavior:** `serverMode!(rp, CONFIGURATION)` returns only after the sequence has stopped and throws an error if it is still running after the timeout.
- `slowADC(rp, channel)` reads the slow analog inputs AI0 to AI3 again and is exported; before, the server did not answer the query and the call ran into the timeout.
- `sequence!` sets the number of sequence channels to the rows of the table, so `seqChan!` is not needed any more. It throws if the enable, resync or ramp tables do not fit to the value table; before, such a sequence left data behind that the next upload read. The same happened with resync flags for more than two outputs.
- Fix voltages that were `NaN` if `decimation!` was not called after connecting, or wrong if the server refused it, it was called in a batch, or a reset of the clock or a change of the role set it back to the default.
- `complexAmplitudeDAC!`, `complexAmplitudeMode!`, `leadIn!`, `updateIntervalDAC!` and `outputLoad!` can be used in a `ScpiBatch`, for a board and for a cluster.
- Fix `clear!` for a `ScpiBatch`, which always threw an error.
- **Breaking:** the calibration functions (`calib...`) cannot be used in a `ScpiBatch` any more: the server stored the new values, but the client went on converting with the old ones. They already threw in a batch for a cluster. The error of a batch now says whether a function cannot be used there or got wrong arguments.
- **Breaking:** `slowDAC!`, `slowDACClockDivider`, `slowDACClockDivider!` and `SimpleRampingSequence` are removed. None of them worked: the server does not have the commands, and the sequence could not be constructed. Set the slow outputs with a sequence.
- `sequence!(rpc)` for a cluster is removed; it always threw an error. Call `sequence!` for each board, as in `sequence!(rpc[1], seq)`.
- The unused type `DACConfig` is removed, and `collectSamples!` is not exported any more.
- Fix the Python example: it read wrong data for more than 1024 samples and did not skip the lead-in.
- The list of SCPI commands and the function reference are complete. The help of the counter trigger states its values in clock cycles of 8 ns, which the FPGA counts, not in samples.

### Server
- Fix slow outputs that kept old values: `RP:DAC:SEQ:CLEAR` did not set the slow outputs 3 and 4 to zero, the end of a session not the slow output 4, so the next trigger put them out again. A sequence with fewer channels than an earlier one that was not played left the values of the others.
- `RP:DAC:SEQ:CHan` refuses values outside 1 to 6.
- **Changed behavior:** a change of the decimation keeps the samples per step of the sequence and of the counter; before, `samplesPerStep!` had to be called again after `decimation!`. A decimation that makes a step too long for the FPGA is refused.
- **Changed behavior:** `RP:ADC:FIREnabled` (`firEnabled!`) needs the configuration mode; before, it could change the filter during a recording.
- `RP:TRIGger OFF` and `RP:TRIGger:ALiVe` are accepted in every mode.
- Fix a board without PL clock at the start of the server, such as a modified secondary without jumper: it reported image version 0 and refused the commands of image 12, also `RP:CLOCK:ROLE`, which gives it a clock.
- **Changed behavior:** the server loads the FPGA image when it starts, also at boot, and no longer at the first connection. With FPGA images before 12, a secondary board that starts without SATA clock hangs then.
- A damaged bitfile is detected and no longer hangs the board.
- The log file is limited to 4 MB with 2 backups; before, it was 1 GiB with 5 backups. A larger file becomes a backup at the first new entry.
- The server is started again 4 s after a crash, by the new service script. The SD card image of the release contains it; on a board updated by hand, `make server` installs it and `lbu commit -d` keeps it. The trigger is off then.
- **Changed behavior:** the offsets of the fast outputs are set to zero at the end of a session (issue #98); before, the next trigger put them out again.
- A new connection waits up to 3.5 s for the end of the last session, including its ramp-down. After that the server answers the first command with `BUSY` and closes the connection; before, the client ran into its timeout.
- New commands `RP:DAC:CHannel#:COMPonent#:AWG` and `AWG?`; `:SIGnaltype` and `:AMPlitude` work for component 3.
- A complex amplitude is refused on a channel whose H-bridge is on, and the H-bridge on a channel with a complex amplitude (error −16). It needs the waveform `SINE` (error −17) and is switched on and off in configuration mode. It replaces `amplitudeDAC!` and `phaseDAC!` of the component, which are refused while it is on (error −18).
- **Changed behavior:** without an own calibration the server uses the factory calibration of the board instead of ideal values (typically 12 % for the ADC, 9 % for the DAC output). An existing calibration is kept.
- **Changed behavior:** the calibration is stored as a new record (version 4) with LV and HV values, 64-bit numbers and a checksum, in the place of the old one. Calibrations of older servers (version 3) and the factory records of all 125-14 boards are converted. A server before 0.12 cannot read the new record and uses ideal values. See "Calibration Records" in the documentation.
- **Changed behavior:** `RP:CALib:RESet` restores the factory calibration and needs the configuration mode. A failed write to the EEPROM is reported (error −13).
- **Changed behavior:** waveforms (`RP:DAC:CH#:COMP#:SIGnaltype`, `:AWG`, `RP:DAC:CH#:AWG`) can only be changed in configuration mode (error −5); amplitude, frequency and phase still while the output runs.
- New command `RP:TRIGger:WAIT`: clock cycles a board waits after its trigger (image 12).
- New commands `RP:TRIGger:LEADin`, `RP:DAC:CLEar` and `RP:DAC:STOP` (stops the outputs like an instant reset).
- Fix `RP:DAC:SEQ:CLEAR`, which left the cleared sequence active: the next trigger started it without its values.
- `RP:CounterTrigger:SouRCe:TYPe ADC` is refused, see the client section.
- New command `RP:DAC:CH#:LOAD` for 50 Ω loads at the outputs of Gen 2 boards.
- New commands `RP:CALib:ADC:CH#:RANGe`, `RP:CALib:ADC:CH#:FILTer`, `RP:CALib:SOURce?`. New program `src/tools/rp_calib.c` that shows the calibration of an EEPROM.
- **Changed behavior:** `RP:MODe CONFIGURATION` is refused while the master trigger is on (issue #97).
- **Changed behavior:** `RP:TRIGger:ALiVe OFF` returns error −8 while the master trigger is on and −9 if the RAM writer does not stop within 500 ms; before, it ignored the request or waited without limit.
- Fix reports of lost steps that could get lost when a readout set its own error flags at the same moment, and extreme values missing in the DAC performance data.
- New commands for image 12: `RP:ADC:CH#:FILTer`, `RP:ADC:CH#:FILTer:COEFficients`, `RP:ADC:CH#:SATurated?`, `RP:STATus:FLAGs:CLEar`, `RP:DAC:CH#:COMP#:CHIRP`, `:CHIRP:END`, `RP:DAC:CH#:COMP#:CAMPlitude`, `:CAMPlitude:MODe`, `RP:WatchDog:TIMEout`, `:ALIVE`, `:STATus?`, `RP:CLOCK:STATus?`, `:COUNTers?`, `:RESet`, `:CLEar`, `:ROLE` (errors −11 and −12), `RP:InstantReset:FORward`, `RP:DELay?`, `RP:DELay:DAC?`, `RP:DELay:ADC?`; on older images they return error −10. `RP:STATus?` bit 5 reports a missing PL clock, bit 6 a lost PL configuration.
- `RP:VERsion:IMAGe?` reports the image version without the feature bits of the version register.
- `RP:PERF?` replies also outside a data transfer.
- Fix a refused sequence upload leaving its data in the data connection, where a later transfer read it.
- Fix the DAC offset calibration of channel 2 (also used for its limits): channel 1's value was used.
- Fix `RP:TRIGger OFF` being refused during a data transfer: `masterTrigger!(rp, false)` did not stop the output while `readSamples` was running.
- Fix the end of a sequence cutting off channels with ramping enabled that are part of the sequence. They hold their last step and ramp down.
- Fix a sequence that is uploaded after another one without a trigger in between: its first steps were those of the earlier sequence.
- **Changed behavior:** when the server stops the output itself (client disconnects, a second client connects, end of a sequence), channels with ramping enabled ramp down first. Stopping with the trigger stays immediate.
- **Changed behavior:** `RP:TRIGger OFF` and `RP:MODe CONFIGURATION` reply only after the sequence has stopped; the reply is `false` if it is still running after 1 s.
- During a data transfer, commands are answered also while the server waits for new samples, and `RP:ADC:DATa:SToP?` ends the transfer then.
- The server compiles with GCC 15 (Alpine 3.25): fixes in `rp-daq-lib.h`.

### SD card image
- New build of the SD card image in `image/` (Alpine 3.25, Linux 6.18, U-Boot 2026.10): one `docker build` command builds it on Windows, Linux or macOS from pinned sources, and two builds of the same commit give the same zip. The new image has no Wi-Fi support, and each board creates its own `/etc/machine-id`. The build also writes a CycloneDX SBOM that lists every package and version in the image and in the build tools.
- **Breaking for image builds:** the old image build (`make linux`, `scripts/alpine.sh`, `linux-image/`) is removed; `make` now builds the FPGA images.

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


