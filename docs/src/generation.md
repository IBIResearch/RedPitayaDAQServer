# Signal Generation
Once the acquisition is triggered, each RedPitaya also starts producing signals on their output channels. Each RedPitaya features six such channels, two of those are the 14-bit DAC channel and four of those are digital pins using PDM, see [Connections](connections.md). The output signals are composed of three parts: parameterized waveforms ``W_i(t)``, an offset ``o_i`` and repeating arbitrary LUT tables. The latter are called sequences ``seq_i(t)``. The resulting signal of the DAC channel can be described as: 

```math
S_i(t) = seq_i(t) + o_i + W_i(t)
```
## Waveforms
Each of the 14-bit DAC channels can output a composite waveform with four components. Each component is the product of an amplitude ``a_{i,j}`` (`amplitudeDAC!`) and a waveform ``w_{i,j}`` (`waveformDAC!`: sine, triangle or sawtooth with a peak of 1) with a frequency ``f_{i,j}`` and phase ``\varphi_{i,j}``. Amplitude, frequency and phase can be changed while the output runs; components 1 to 3 take a new waveform at the next trigger:
```math
W_i(t) = \sum_{j=1}^{4}a_{i,j} w_{i,j}(2\pi f_{i,j}t + \varphi_{i, j})
```

The fourth component plays a table of 16384 samples that represents one period, so its waveform can also be an arbitrary one: `waveformDAC!(rp, channel, 4, samples)`. The FPGA does not scale this table. The server writes all samples again when the waveform or the amplitude of this component changes, so with the output on the change is not instantaneous; the amplitude of the other components changes with one register write. The chirp and the complex amplitude are only available for components 1 to 3.
## Ramping
The signals output on the DAC channel can also be multiplied with an increasing/decreasing ramping factor ``r(t)``. Ramping and the ramping duration can be enabled and set on a per channel basis. The increasing factor starts from 0 and goes to 1 from the acquisition start on. The decreasing factor goes from 1 to 0.

```math
S_i'(t) = r(t)S(t)
```

The ramp down has to be started either by a SCPI command or by a flag from a sequence. Disabling the acquisition trigger removes the ramp down flag, but not the flag that enables ramping itself.

When a client disconnects or another client connects, the server ramps down the channels with ramping enabled and then sets all outputs to zero, including the offsets. A new connection waits for this; if it takes longer than 3 s the server refuses the connection, and the client has to connect again later. The master trigger stays on, because switching it off would stop the other boards of a cluster without a ramp. `RedPitayaCluster` stops such a trigger, with a warning, once all boards are connected. After connecting with `RedPitaya`, call `stopSequence!(rp)`; until then the server refuses the configuration mode. `RedPitayaCluster([host])` does this for a single board as well.

## How the Outputs Stop
Switching the trigger off stops all outputs at once. Stops caused by software and the instant reset ramp down the channels with ramping enabled. A channel without ramping has no ramp in any of these cases and stops at once, so enable ramping on every channel that drives a current through a coil.

| Cause | Channels with ramping | Slow outputs |
| :--- | :--- | :--- |
| `masterTrigger!(rp, false)`, external trigger goes low | stop at once | stop at once |
| SATA cable of a slave pulled (that board and those behind it) | stop at once | stop at once |
| `stopSequence!` | ramp down, then the trigger goes off | stop with the trigger |
| `startRampDown!`, ramp-down step of a sequence | ramp down | continue |
| End of a sequence | ramp down, with the fast outputs of the sequence holding their last step | stop at once |
| Client disconnects, or another client connects | ramp down | stop after the ramp |
| Client is lost, for example by a pulled network cable | ramp down, after about 10 s | stop after the ramp |
| Instant reset (`DIO3_P`, `enableInstantReset!`) | ramp down | stop at once |
| Server crashes or hangs (watchdog) | ramp down, after 0.1 s | stop at once |

An external controller that wants a smooth stop uses the instant reset first and switches the trigger off when the ramp has finished. With an external trigger, low levels shorter than 64 ns are ignored.

In a cluster the trigger of the master stops all boards at once. An instant reset or the watchdog of one board only stops this board; with `instantResetForwarding!(rpc, true)` the boards behind it in the SATA chain ramp down as well.

## Sequences
The FPGA image features a LUT containing values for all output channels. This LUT is treated as a ring-buffer through which the image iterates and outputs the values on their respective channel. The image can be configured to increment its LUT access every n samples. One period of a value is also called a step. A sequence is a series of steps and the number of times this series is to be repeated.

As the LUT used by the FPGA image is small in comparison with the main memory and in order to support longer series of steps, the server itselfs maintains a sequence in its main memory and periodically reads the next steps from its sequence and writes them to the LUT of the image.

Comparable to the sample transmission of the acquisition, this updating of the LUT is also a process with timing uncertainty as it is affected by the scheduling and execution of the RedPitayas CPU. While during the sample transmission samples could be lost because they were overwritten, in the signal generation wrong signals could be output because the server was too slow in updating the values. Here, the server tracks similar performance metrics and also features a status flag `lostSteps` for exactly this case. Step rates up to 100 kHz are safe: on two Gen 1 boards the server lost no steps up to 325 kHz (five runs of 5 s at each rate, while samples were read at decimation 32), and lost some from 355 kHz on.

Sequences and their steps also have additional features. A step can be marked such that during its duration the signal is set to 0. Furthermore, a step can be marked such that it triggers the ramp down. To make this easier to manage the server actually manages three sequences, that can be set individually: A ramp up, regular and ramp down sequence. The ramp up sequence is moved to the FPGA LUT at the acquisition start, followed by the regular sequence. Afterwards the ramp down sequence is started and during its execution the ramp down flag is set. Steps can also be marked to resync the fast DACs. During a resync, the signals are set to 0 and afterwards start again with their set phase and frequency. This can be used to change frequency and phase during measurements and s.t. the new phase and frequency is synchronous to the steps.

## Chirp and Complex Amplitude
With FPGA image 12, each of the three sine components of a channel can chirp linearly: its frequency starts at the set frequency whenever the waveform starts (trigger on, or a resync step of a sequence) and changes by a set rate in Hz/s (resolution about 0.014 Hz/s, range ±29 MHz/s). With an end frequency (`chirpDAC!(rp, channel, component, rate; endFrequency = 20e3)`) the chirp stops there and the output stays at this frequency until the waveform starts again; without it the frequency is not limited. `checkChirp` checks a planned chirp. To switch the output off at the end, use the enable flag of a sequence step.

A sine component can also have a complex amplitude ``c`` in place of its amplitude and phase, which then change together with one register write. `complexAmplitudeMode!(rp, channel, component, reference)` selects the reference of its angle, `complexAmplitudeDAC!(rp, channel, component, c)` sets it. The output is ``|c| \sin(2\pi f t + \arg c)`` with `SINE` and ``|c| \cos(2\pi f t + \arg c)`` with `COSINE`. With `COSINE`, ``c`` is the coefficient of the output in the FFT, apart from the factor ``N/2`` for ``N`` samples. `amplitudeDAC!` and `phaseDAC!` are refused in this mode. `OFF` or `false` switches back to them, with the same signal. The mode can only be switched in configuration mode, the complex amplitude can be changed while the output runs.

Every waveform starts with the sample at its programmed phase at the first DAC sample after the trigger.

## Crosstalk and Update Interval
Both fast outputs share the data lines to the DAC, and the switching of these lines shifts the output voltages by up to about 1 mV. With FPGA image 12 a channel is only sent to the DAC when its code changes, so an idle output does not disturb the other one. Both channels are sent again every 2^16 clock cycles (0.5 ms), which limits the effect of a transmission error.

With large signals on both outputs the lines still switch in almost every clock cycle. If both signals have the same frequency, this adds a 2nd harmonic. `updateIntervalDAC!(rp, cycles)` updates both outputs only every 2, 4 or 8 clock cycles, which reduces the switching accordingly. The signals then have a lower update rate (down to 15.625 MS/s), with stronger images around its multiples and a lower bandwidth.

## Watchdog
With FPGA image 12, a watchdog between server and FPGA is on by default. The server feeds it in every pass of its control loop; if it is not fed within its timeout (0.1 s) while the trigger is on, the FPGA acts like an instant reset: channels with ramping enabled ramp down, the others and the slow DAC outputs stop at once, and the output stays off until the trigger goes off. A restarted server cannot continue the old output. In a cluster with `instantResetForwarding!`, the boards behind it in the SATA chain stop in the same way; without it they keep running. The server is started again 3 s after a crash and then switches the trigger off, so ramps should not be longer than 2.9 s; `rampingDAC!` warns about longer ones. Optionally the alive signal on DIO4_P pauses while the watchdog is not fed, so an external controller detects a dead server (`watchdogAlive!`). The server feeds the watchdog also while no client is connected.

## Calibration
Similar to the signal acquisition, there are also calibration scale ``c_{i, scale}`` and offset ``c_{i, offset}`` values  for the signal generation. These are stored in the EEPROM of the RedPitaya and can be updated by a client. The calibration values are always applied, even when the master trigger is off.

Thus the total signal can be described as:
```math
S_i''(t) = c_{i, scale} S_i'(t) + c_{i, offset}
```

The DAC scale is the fraction of the DAC range per volt into high impedance. It is close to 1 on Gen 1 boards (range ±1 V) and close to 0.5 on Gen 2 boards (range ±2 V), so the same commanded voltage gives the same output on both.

## Load at the Output
A 50 Ω load halves the voltage of the outputs. On Gen 2 boards, which are specified for both loads, `outputLoad!(rp, channel, :Ohm50)` doubles all voltages of a channel in the server, so amplitudes, offsets, waveforms and sequence values are in volts at the load. This is a fixed factor of two; for a higher accuracy calibrate the DAC with the load connected. The calibration and the DAC limits stay in volts into high impedance. Every connection starts with `:HighZ`: a forgotten setting then halves the output voltage and never doubles it.
