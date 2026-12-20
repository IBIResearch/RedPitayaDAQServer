# Generating Signals

Each board has two fast outputs, OUT1 and OUT2, and four slow ones (see [Pins and Connectors](connections.md)). They start with the trigger, together with the recording.

A fast output plays the sum of three parts: waveforms, an offset (`offsetDAC!`) and the values of a sequence.

```math
S_i(t) = seq_i(t) + o_i + W_i(t)
```

This puts a sine of 0.5 V at 10 kHz on OUT1:

```julia
frequencyDAC!(rp, 1, 1, 10e3)   # output 1, component 1
waveformDAC!(rp, 1, 1, SINE)
phaseDAC!(rp, 1, 1, 0.0)
amplitudeDAC!(rp, 1, 1, 0.5)
```

All voltages are in volts at an open output or a high-impedance load, up to ±1 V on Gen 1 boards and ±2 V on Gen 2 boards. For a 50 Ω load see [below](#Load-at-the-Output).

## Waveforms
Each of the 14-bit DAC channels can output a composite waveform with four components. Each component is the product of an amplitude ``a_{i,j}`` (`amplitudeDAC!`) and a waveform ``w_{i,j}`` (`waveformDAC!`: sine, triangle or sawtooth with a peak of 1) with a frequency ``f_{i,j}`` and phase ``\varphi_{i,j}``. Amplitude, frequency and phase can be changed while the output runs; components 1 to 3 take a new waveform at the next trigger:
```math
W_i(t) = \sum_{j=1}^{4}a_{i,j} w_{i,j}(2\pi f_{i,j}t + \varphi_{i, j})
```

The waveform of the fourth component can also be an arbitrary one, given as 16384 samples of one period: `waveformDAC!(rp, channel, 4, samples)`. A change of its waveform or amplitude while the output runs takes a few milliseconds, during which old and new samples are mixed.

## Ramping
The signals output on the DAC channel can also be multiplied with an increasing/decreasing ramping factor ``r(t)``. Ramping and the ramping duration can be enabled and set on a per channel basis. The increasing factor starts from 0 and goes to 1 from the acquisition start on. The decreasing factor goes from 1 to 0.

```math
S_i'(t) = r(t)S(t)
```

```julia
rampingDAC!(rp, 1, 0.5)         # ramp time of 0.5 s for output 1
enableRamping!(rp, 1, true)
```

The ramp up starts with the trigger. `stopSequence!(rp)` ramps down and then switches the trigger off; the [next section](#How-the-Outputs-Stop) lists everything else that stops an output.

## How the Outputs Stop
Switching the trigger off stops all outputs at once. Stops caused by software and the instant reset ramp down the channels with ramping enabled. A channel without ramping has no ramp in any of these cases and stops at once, so enable ramping on every channel that drives a current through a coil.

| Cause | Channels with ramping | Slow outputs |
| :--- | :--- | :--- |
| `masterTrigger!(rp, false)`, external trigger goes low | stop at once | stop at once |
| SATA cable of a secondary pulled (that board and those behind it) | stop at once | stop at once |
| `stopSequence!` | ramp down, then the trigger goes off | stop with the trigger |
| `startRampDown!`, ramp-down step of a sequence | ramp down | continue |
| End of a sequence | ramp down, with the fast outputs of the sequence holding their last step | stop at once |
| Client disconnects, or another client connects | ramp down | stop after the ramp |
| Client is lost, for example by a pulled network cable | ramp down, after about 10 s | stop after the ramp |
| Instant reset (`DIO3_P`, `enableInstantReset!`) | ramp down | stop at once |
| Server crashes or hangs ([watchdog](#Watchdog)) | ramp down, after 0.1 s | stop at once |

An external controller that wants a smooth stop uses the instant reset first and switches the trigger off when the ramp has finished. With an external trigger, low levels shorter than 64 ns are ignored.

In a cluster the trigger of the primary stops all boards at once. An instant reset or the watchdog of one board only stops this board; with `instantResetForwarding!(rpc, true)` the boards behind it in the SATA chain ramp down as well.

After a session the master trigger stays on, because switching it off would stop the other boards of a cluster without a ramp. `RedPitayaCluster` switches it off, with a warning, once all boards are connected. After connecting with `RedPitaya`, call `stopSequence!(rp)`; until then the configuration mode is refused. A new connection waits up to 3 s for a ramp of the last session, and is refused after that: connect again when the ramp has finished.

## Sequences
A sequence changes the outputs step by step while the measurement runs. It is a table with one value per step and output, and a number of repetitions. The first two outputs are the fast ones, where the value is added to the waveforms; the others are the slow outputs.

```julia
seqChan!(rp, 1)                                    # the sequence controls output 1
samplesPerStep!(rp, 1000)                          # length of a step in samples
sequence!(rp, SimpleSequence([0.0, 0.1, 0.2], 5))  # three steps, played five times
```

Up to 100 000 steps per second are safe: on two Gen 1 boards no steps were lost up to 325 000 steps per second, and some from 355 000 on. `serverStatus(rp).stepsLost` tells whether a step was lost.

For every step you can also

* switch an output off (enable flags),
* start the waveforms again with their set phase and frequency (resync flags), for example to change the frequency in time with the steps.

A sequence can have steps for the ramp up before it and for the ramp down after it, see `HoldBorderRampingSequence` and the [example](examples/seqRamping.md).

## Chirp and Complex Amplitude
With FPGA image 12, each of the three sine components of a channel can chirp linearly: its frequency starts at the set frequency whenever the waveform starts (trigger on, or a resync step of a sequence) and changes by a set rate in Hz/s (resolution about 0.014 Hz/s, range ±29 MHz/s). With an end frequency (`chirpDAC!(rp, channel, component, rate; endFrequency = 20e3)`) the chirp stops there and the output stays at this frequency until the waveform starts again; without it the frequency is not limited. `checkChirp` checks a planned chirp. To switch the output off at the end, use the enable flag of a sequence step.

A sine component can also have a complex amplitude ``c`` in place of its amplitude and phase, which then change together with one register write. `complexAmplitudeMode!(rp, channel, component, reference)` selects the reference of its angle, `complexAmplitudeDAC!(rp, channel, component, c)` sets it. The output is ``|c| \sin(2\pi f t + \arg c)`` with `SINE` and ``|c| \cos(2\pi f t + \arg c)`` with `COSINE`. With `COSINE`, ``c`` is the coefficient of the output in the FFT, apart from the factor ``N/2`` for ``N`` samples. `amplitudeDAC!` and `phaseDAC!` are refused in this mode. `OFF` or `false` switches back to them, with the same signal. The mode can only be switched in configuration mode, the complex amplitude can be changed while the output runs.

## Load at the Output
A 50 Ω load halves the voltage of the outputs. On Gen 2 boards, which are specified for both loads, `outputLoad!(rp, channel, :Ohm50)` doubles all voltages of a channel in the server, so amplitudes, offsets, waveforms and sequence values are in volts at the load. This is a fixed factor of two; for a higher accuracy calibrate the DAC with the load connected. The calibration and the DAC limits stay in volts into high impedance. Every connection starts with `:HighZ`: a forgotten setting then halves the output voltage and never doubles it.

## Crosstalk and Update Interval
Both fast outputs share the data lines to the DAC, and the switching of these lines shifts the output voltages by up to about 1 mV. With FPGA image 12 a channel is only sent to the DAC when its code changes, so an idle output does not disturb the other one. Both channels are sent again every 2^16 clock cycles (0.5 ms), which limits the effect of a transmission error.

With large signals on both outputs the lines still switch in almost every clock cycle. If both signals have the same frequency, this adds a 2nd harmonic. `updateIntervalDAC!(rp, cycles)` updates both outputs only every 2, 4 or 8 clock cycles, which reduces the switching accordingly. The signals then have a lower update rate (down to 15.625 MS/s), with stronger images around its multiples and a lower bandwidth.

## Watchdog
If the server crashes or hangs, the FPGA stops the outputs by itself after 0.1 s: channels with ramping enabled ramp down, the others stop at once. The outputs stay off until the trigger goes off. This is on by default (`watchdogMode!`, `watchdogTimeout!`).

The server is started again 3 s after a crash and then switches the trigger off, so ramps should not be longer than 2.9 s; `rampingDAC!` warns about longer ones. With `watchdogAlive!(rp, true)` the alive signal at `DIO4_P` pauses while the server does not run, so an external controller can detect it.
