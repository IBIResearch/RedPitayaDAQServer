# Internals

This page explains how samples get from the inputs to the client, and how the server and the FPGA image generate the output signals. It is meant for changes to the project and for clients in other languages. How to use these functions is described in [Measuring Signals](acquisition.md) and [Generating Signals](generation.md).

## Sample Buffer
The data acquisition of the RedPitayaDAQServer project is based on two data flows to and from the upper 128 MB of the RedPitaya memory. This memory region acts as a ring buffer for the acquired samples and can be queried by clients using SCPI commands.

Signal acquisition within a cluster is based on a shared clock and trigger signal distributed via cables between the RedPitayas. Once triggered, all FPGAs continuously write the samples from their ADC channel to the sample ring-buffer with each clock tick. Both ADC channels on a RedPitaya are written to the buffer at the same time. The 14-bit values of the ADCs are converted to 16-bit signed integer samples and then concatenated into one 32-bit value, which is then written to the buffer. The sampling rate of the system can be adjusted by setting a decimation parameter and the decimation itself is realized with a CIC filter and an FIR filter, which also decimates by 2 and flattens the frequency response.

Internally, the FPGA keeps track of a 64-bit writepointer register pointing into the ring-buffer and increments this value with each new sample pair. Additionally, the writepointer also counts the number of buffer overflows. As the size of the buffer region is a power of two, these two components of the writepointer can be interpreted as one 64-bit number counting the samples from acquisition start. For the 128 MB buffer, this means that the lower 25 bits of the writepointer are the buffer location and the remaining bits are the overflow counter.

As the writepointer is reset and incremented based on a shared clock and trigger signal, it is synchronized across all FPGA images in a cluster. The logic implemented with the reprogrammable hardware is also the only logic of the RedPitayaDAQServer with predictable timing behaviour. All other components of the system implement their (timing related) logic in reference to the current writepointer values. With a known sampling rate, the writepointer can also be seen as the clock of the server and client components.

## Receive Chain
Each receive channel has a correction filter for the analog input stage of the Red Pitaya between the ADC and the CIC filter, with the coefficient format of the official Red Pitaya calibration. It is on when the server starts; the bypass has the same delay, so switching it changes only the frequency response. Its output has 16 bits, two more than the ADC, so it adds little rounding noise. The coefficients are stored in the EEPROM for both input ranges; the server loads those of the range selected with `inputRangeADC!`. Coefficient sets with a gain above 1 clip signals near full scale.

The receive chain limits values to the 16-bit range instead of wrapping around. Latched flags per channel report an ADC at its limit, an input filter at its limit and a limited output since the trigger; `readSamples` warns about them.

The digital delays of the DAC and ADC paths are known exactly for each image and decimation and are reported by the server; the client shifts the start of a readout by them in whole samples, so that recorded sample n belongs to the DAC output at sample n after the trigger. The remaining fraction of a sample can be corrected as a phase in the frequency domain (`sampleDelay`). The delays of the converters, the analog stages and the cables are not included.

The decimation filters start from zero at the trigger and need 24 samples to settle (about 3 without the FIR filter). A signal that is already present at the trigger, such as an offset, a background or an external source, is therefore wrong in the first samples of a readout: at decimation 64 with the FIR filter by −24 %, +8 %, −5 %, +3 % and −2 % in the samples 0 to 4, at decimation 8 by up to 2 %; from sample 5 on the error is below 1 %. The lead-in removes this: the outputs and the sequence start 32 samples after the trigger, and the client skips these samples. The setting (`leadIn!`) is on by default and has to be the same on all boards of a cluster. The filters also ring around an output that starts abruptly; the lead-in does not change that, use ramping or discard the first period.

## Sample Transmission
To retrieve samples from the server a client can supply a similar pointer, called readpointer, together with the number of samples to retrieve. The server then extracts the buffer position from the readpointer and transmits the requested amount of samples over the data socket. This transmission happens either way, even if the samples are overwritten. However, the server uses the whole readpointer, including the buffer overflows, to check if the requested samples were overwritten.

If the distance between the write- and readpointer is larger than the buffer size the `overflow` status flag is set. If during the transmission the requested samples are overwritten the `corrupted` flag is set. These flags can be queried individually or together in a status byte via SCPI commands.

This distance can not only be used to see if samples were overwritten, but also to track how well the client is able to keep up with the FPGA during a series of sample transmissions. If this distance increases over time, the FPGA is creating more samples than the server can transmit to the client. To allow a client to track this value, this distance is stored as a 64-bit value `deltaRead` for the latest transmission and can be queried. Additionally, the server also tracks the duration of the transmission as writepointer "clock ticks" as a 64-bit value `deltaSend`, which is just the difference between the writepointer at the start and end of a transmission.

## Keep-Alive Reset
While the trigger is off, the RAM writer and the sequence memory are in reset. At the moment the trigger goes off, however, the last samples are still on their way to the main memory. The keep-alive bit (`keepAliveReset!`, `RP:TRIGger:ALiVe`) holds off this reset. The server uses it for every `RP:TRIGger OFF`: it sets the bit, switches the trigger off, waits until the write pointer stands still and clears the bit. Without it, images before 12 could be interrupted in the middle of a write to the memory.

In a cluster, the trigger of the secondaries goes off over SATA, so their servers do not know about it. `masterTrigger!(rpc, false)` therefore sets the bit on all boards first and clears it afterwards. This is the only reason why the command is available to clients. It has nothing to do with the alive signal at `DIO4_P` or the watchdog.

## Considerations for Sample Transmission
There are several things to consider when attempting to retrieve samples at a high sampling rate, for larger cluster sizes or for longer periods of time. Most of the following points were implemented/considered in the Julia reference implementation, but would become relevant when implementing custom clients.

As the server will always transmit samples just based on the buffer position of a readpointer, if a client wants to only receive certain samples it needs to wait for them to exist in the buffer. This requires querying the writepointer until it is larger than the desired readpointer.

If the number of requested samples is larger than the buffer, the sample should be requested in smaller chunks as the server would otherwise return samples that were not written yet. In a cluster scenario the i-th chunk should be requested from all RedPitayas in the cluster before requesting the next chunk to avoid "starvation" effects.

The status and performance data of a transmission can only be queried after the transmission has finished, which requires additionaly communication overhead.

To help clients with these issues, the server offers a second type of sample transmission in which samples, status and performance data is pipelined. In such a query a client first transmits a readpointer, together with the number of requested samples and the number of samples belonging to a chunk. The server itself then tracks the writepointer and transmits a chunk as soon as it becomes available and immidiatey follows that up with the status and performance data of the transmission. This way additional communication overheard is reduced and after the inital request a client just needs to read data until the transmission finishes.

## Data Rates and Time-to-Live
The highest supported sampling rate of the RedPitayaDAQServer is 15.625 MHz or 15.625 MS/s, as this is the sampling rate at which a single RedPitaya can produce and transmit samples continously without data loss given the 1 Gbit/s limit of the ethernet connection from the RedPitaya. This rate is a achieved with a decimation of 8 from the base 125 MHz sampling rate of the RedPitaya hardware.

At this sampling rate a single RedPitaya produces new samples at a data rate of 500 Mbit/s. Furthermore at this rate, once a sample has been written to the buffer it exists for 2.15s before being overwritten again (Time-To-Live, TTL). An overview of these metrics for different decimation factors is shown in the following table:

| Decimation | MHz | MByte/s | Mbit/s | TTL |
|:---:|:---:|:---:|:---:|:---:|
|64|1.95|7.81|62.5|17.18s|
|32|3.91|15.63|125|8.59s|
|16|7.81|31.25|250|4.29s|
|8|15.63|62.5|500|2.15s|

The table only refers to the data rate of new samples being produced. The data rate of samples being transmitted to a client can differ greatly depending on how the client queries and processes the samples and the available network bandwidth and usage. At the higher sampling rates it is recommended to have client threads that exclusively receive samples and perform any computation on samples in different threads to maximise the transmission speed, as a server can only transmit data at a rate of just above 500 Mbit/s. This exceeds the highest supported sampling rate by only a few Mbit/s and a client with frequency interruptions of its sample reception might not be able to keep up with the sampling rate.

## Waveform Generation
The figure shows the path of one output channel in the FPGA. Both channels have their own copy.

![Output path of one channel](./assets/outputPath.svg)

The parts of the signal are added first. The enable flag of the current sequence step sets the sum to zero, then the ramp multiplies it, the offset of the calibration is added and the result is limited to the DAC limits of the calibration. The scale of the calibration is not applied in the FPGA: the server multiplies every amplitude, offset and sequence value by it before it writes them. The DAC interface sends a code to the DAC only when it changed, and every 2^16 clock cycles in any case.

The fourth component plays a table of 16384 samples that represents one period, so its waveform can also be an arbitrary one: `waveformDAC!(rp, channel, 4, samples)`. The FPGA multiplies the table by the amplitude of the component, as it does with the sine of the other components; the amplitude changes with one register write. The server writes the table again only when the waveform changes, which is possible only in configuration mode. The chirp and the complex amplitude are only available for components 1 to 3.

Every waveform starts with the sample at its programmed phase at the first DAC sample after the trigger.

The calibration is applied behind all other parts of the signal, with the scale ``c_{i, scale}`` and the offset ``c_{i, offset}`` from the [calibration record](eeprom.md) of the board, also when the master trigger is off:

```math
S_i''(t) = c_{i, scale} (S_i'(t) + c_{i, offset})
```

The DAC scale is the fraction of the DAC range per volt into high impedance. It is close to 1 on Gen 1 boards (range ±1 V) and close to 0.5 on Gen 2 boards (range ±2 V), so the same commanded voltage gives the same output on both.

## Ramp-Down
The ramp down has to be started either by a SCPI command or by a flag from a sequence. Disabling the acquisition trigger removes the ramp down flag, but not the flag that enables ramping itself.

When a client disconnects or another client connects, the server ramps down the channels with ramping enabled and then sets all outputs to zero, including the offsets. A new connection waits for this; if it takes longer than 3.5 s the server refuses the connection, and the client has to connect again later. The master trigger stays on, because switching it off would stop the other boards of a cluster without a ramp. `RedPitayaCluster` stops such a trigger, with a warning, once all boards are connected. After connecting with `RedPitaya`, call `stopOutputsAndTrigger!(rp)`; until then the server refuses the configuration mode. `RedPitayaCluster([host])` does this for a single board as well.

## Sequence Memory
The FPGA image features a LUT containing values for all output channels. This LUT is treated as a ring-buffer through which the image iterates and outputs the values on their respective channel. The image can be configured to increment its LUT access every n samples. One period of a value is also called a step. A sequence is a series of steps and the number of times this series is to be repeated.

As the LUT used by the FPGA image is small in comparison with the main memory and in order to support longer series of steps, the server itselfs maintains a sequence in its main memory and periodically reads the next steps from its sequence and writes them to the LUT of the image.

Comparable to the sample transmission of the acquisition, this updating of the LUT is also a process with timing uncertainty as it is affected by the scheduling and execution of the RedPitayas CPU. While during the sample transmission samples could be lost because they were overwritten, in the signal generation wrong signals could be output because the server was too slow in updating the values. Here, the server tracks similar performance metrics and also features a status flag `lostSteps` for exactly this case. Step rates up to 100 kHz are safe: on two Gen 1 boards the server lost no steps up to 325 kHz (five runs of 5 s at each rate, while samples were read at decimation 32), and lost some from 355 kHz on.

Sequences and their steps also have additional features. A step can be marked such that during its duration the signal is set to 0. Furthermore, a step can be marked such that it triggers the ramp down. To make this easier to manage the server actually manages three sequences, that can be set individually: A ramp up, regular and ramp down sequence. The ramp up sequence is moved to the FPGA LUT at the acquisition start, followed by the regular sequence. Afterwards the ramp down sequence is started and during its execution the ramp down flag is set. Steps can also be marked to resync the fast DACs. During a resync, the signals are set to 0 and afterwards start again with their set phase and frequency. This can be used to change frequency and phase during measurements and s.t. the new phase and frequency is synchronous to the steps.

## Watchdog
With FPGA image 12, a watchdog between server and FPGA is on by default. The server feeds it in every pass of its control loop; if it is not fed within its timeout (0.1 s) while the trigger is on, the FPGA acts like an instant reset: channels with ramping enabled ramp down, the others and the slow DAC outputs stop at once, and the output stays off until the trigger goes off. A restarted server cannot continue the old output. In a cluster with `instantResetForwarding!`, the boards behind it in the SATA chain stop in the same way; without it they keep running. The server is started again 4 s after a crash and then switches the trigger off, so ramps should not be longer than 3 s; `rampingDAC!` warns about longer ones. Optionally the alive signal on DIO4_P pauses while the watchdog is not fed, so an external controller detects a dead server (`watchdogAlive!`). The server feeds the watchdog also while no client is connected.
