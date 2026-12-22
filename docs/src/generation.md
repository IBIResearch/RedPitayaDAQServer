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

The range is ±1 V on Gen 1 boards, with a 50 Ω load as well as with a high-impedance load. On Gen 2 boards it is ±2 V into high impedance. Which load to use is described [below](#Load-at-the-Output).

## Waveforms
Each of the 14-bit DAC channels can output a composite waveform with four components. Each component is the product of an amplitude ``a_{i,j}`` (`amplitudeDAC!`) and a waveform ``w_{i,j}`` (`waveformDAC!`: sine, triangle or sawtooth with a peak of 1) with a frequency ``f_{i,j}`` and phase ``\varphi_{i,j}``. Amplitude, frequency and phase can be changed while the output runs, the waveform only in configuration mode:
```math
W_i(t) = \sum_{j=1}^{4}a_{i,j} w_{i,j}(2\pi f_{i,j}t + \varphi_{i, j})
```

The waveform of the fourth component can also be an arbitrary one, given as 16384 samples of one period between −1 and 1: `waveformDAC!(rp, channel, 4, samples)`. As for the other components, the FPGA multiplies it by the amplitude, which can be changed at once while the output runs. To give the samples in volts, set the amplitude to 1.

## Ramping
The signals output on the DAC channel can also be multiplied with an increasing/decreasing ramping factor ``r(t)``. Ramping and the ramping duration can be enabled and set on a per channel basis. The increasing factor starts from 0 and goes to 1 from the acquisition start on. The decreasing factor goes from 1 to 0.

```math
S_i'(t) = r(t)S(t)
```

```julia
rampingDAC!(rp, 1, 0.5)         # ramp time of 0.5 s for output 1
enableRamping!(rp, 1, true)
```

The ramp up starts with the trigger. `stopOutputsAndTrigger!(rp)` stops the outputs with a ramp and then switches the trigger off; the [next section](#How-the-Outputs-Stop) lists the ways to stop an output.

## How the Outputs Stop
There are three ways to stop the outputs from a program:

| Function | Outputs | Recording | Returns |
| :--- | :--- | :--- | :--- |
| `stopOutputs!(rp)` | channels with ramping ramp down, the others and the slow outputs stop at once; all stay off until the trigger goes off | goes on | at once |
| `stopOutputsAndTrigger!(rp)` | as `stopOutputs!`, then the trigger goes off when the ramp is done | stops with the trigger | when everything has stopped |
| `masterTrigger!(rp, false)` | all stop at once, without a ramp | stops at once | at once |

`stopOutputs!` does the same as the instant reset at `DIO3_P` and the watchdog, so a stop behaves the same whatever its cause. A channel without ramping has no ramp in any of these cases, so enable ramping on every channel that drives a current through a coil. `outputsStopped(rp)` tells whether the outputs are stopped; it is reset when the trigger goes off. All three work with and without a sequence. `startRampDown!(rp, channel)` starts the ramp of a single channel only and leaves everything else running. `waitSequenceStopped(rp)` stops nothing: it waits until a sequence is over, which means that its last step was played and the ramp-down after it is done, or that the trigger is off.

`clearTx!(rp)` sets the amplitudes, offsets and slow outputs to zero and removes the sequence, so the next measurement starts with silent outputs. It works in configuration mode, that is after the stop.

| Cause | Channels with ramping | Slow outputs |
| :--- | :--- | :--- |
| `masterTrigger!(rp, false)`, external trigger goes low | stop at once | stop at once |
| SATA cable of a secondary pulled (that board and those behind it) | stop at once | stop at once |
| `stopOutputs!` | ramp down | stop at once |
| `stopOutputsAndTrigger!` | ramp down, then the trigger goes off | stop at once |
| `startRampDown!`, ramp-down step of a sequence | ramp down | continue |
| End of a sequence | ramp down, with the fast outputs of the sequence holding their last step | stop at once |
| Client disconnects, or another client connects | ramp down | stop after the ramp |
| Client is lost, for example by a pulled network cable | ramp down, after about 10 s | stop after the ramp |
| Instant reset (`DIO3_P`, `enableInstantReset!`) | ramp down | stop at once |
| Server crashes or hangs ([watchdog](#Watchdog)) | ramp down, after 0.1 s | stop at once |

An external controller that wants a smooth stop uses the instant reset first and switches the trigger off when the ramp has finished. With an external trigger, low levels shorter than 64 ns are ignored.

In a cluster the trigger of the primary stops all boards at once. `stopOutputs!(rpc)` and `stopOutputsAndTrigger!(rpc)` send the stop to every board, a few milliseconds apart. An instant reset, the watchdog or `stopOutputs!` of one board only stops this board; with `instantResetForwarding!(rpc, true)` the boards behind it in the SATA chain stop in the same clock cycle.

After a session the master trigger stays on, because switching it off would stop the other boards of a cluster without a ramp. `RedPitayaCluster` switches it off, with a warning, once all boards are connected. After connecting with `RedPitaya`, call `stopOutputsAndTrigger!(rp)`; until then the configuration mode is refused. A new connection waits up to 3.5 s for a ramp of the last session, and is refused after that: connect again when the ramp has finished.

## Sequences
A sequence changes the outputs step by step while the measurement runs. It is a table with one value per step and output, and a number of repetitions. The first two outputs are the fast ones, where the value is added to the waveforms; the others are the slow outputs.

```julia
samplesPerStep!(rp, 1000)                          # length of a step in samples, also after a change of the decimation
sequence!(rp, SimpleSequence([0.0, 0.1, 0.2], 5))  # three steps for output 1, played five times
```

For several outputs, use a matrix with one row per output: `OUT1`, `OUT2`, then the slow outputs 1 to 4. The slow outputs (0 to 1.8 V) can only be set with a sequence. This sets the slow output 1 to 0.5 V and then to 1 V:

```julia
sequence!(rp, SimpleSequence([0.0 0.0; 0.0 0.0; 0.5 1.0], 5))
```

Up to 100 000 steps per second are safe: on two Gen 1 boards no steps were lost up to 325 000 steps per second, and some from 355 000 on. `serverStatus(rp).stepsLost` tells whether a step was lost.

For every step you can also

* switch an output off (enable flags),
* start the waveforms again with their set phase and frequency (resync flags), for example to change the frequency in time with the steps.

A sequence can have steps for the ramp up before it and for the ramp down after it, see `HoldBorderRampingSequence` and the [example](examples/seqRamping.md).

## Chirp
Each of the three sine components of a channel can change its frequency linearly (FPGA image 12). The chirp starts at the set frequency whenever the waveform starts: with the trigger, or with a resync step of a sequence.

```julia
frequencyDAC!(rp, 1, 1, 1e3)                      # starts at 1 kHz
chirpDAC!(rp, 1, 1, 9.5e6; endFrequency = 20e3)   # +9.5 MHz per second, up to 20 kHz
```

At the end frequency the chirp stops, and the output stays at this frequency until the waveform starts again. Without an end frequency it continues; `checkChirp` tells whether a planned chirp stays in the valid range. The rate is at most ±29 MHz/s, with a resolution of about 0.014 Hz/s. A rate of 0 switches the chirp off. To switch the output off at the end, use the enable flag of a sequence step. The [example](examples/chirp.md) shows a complete program.

## Complex Amplitude
A sine component has an amplitude and a phase. Normally, `amplitudeDAC!` and `phaseDAC!` change them with two commands. Between the two, the output has the new amplitude with the old phase, or the reverse. If a controller updates the output continuously, for example to hold a current in amplitude and phase, each update then adds a short wrong signal.

With a complex amplitude ``c`` both change together, within one clock cycle:

```julia
complexAmplitudeMode!(rp, 1, 1, COSINE)          # in configuration mode
complexAmplitudeDAC!(rp, 1, 1, 0.5 * cis(pi/4))  # 0.5 V, +45°; also while the output runs
```

* There is never a mix of old and new values. The oscillator itself keeps running, so the signal continues at the same frequency and only goes over to the new amplitude and phase.
* A small update gives a small change of the output, however the phase is expressed: there is no wrap between 360° and 0°, and no problem with the phase near an amplitude of zero.
* A controller can work directly with Fourier coefficients. With `COSINE`, ``c`` is the coefficient of the output in the FFT, apart from the factor ``N/2`` for ``N`` samples.

To update several channels, put the calls into a batch. They then need one exchange over the network together, and the channels change shortly after one another:

```julia
execute!(rp) do batch
  @add_batch batch complexAmplitudeDAC!(rp, 1, 1, c1)
  @add_batch batch complexAmplitudeDAC!(rp, 2, 1, c2)
end
```

An update still acts at once, so a large change of ``c`` is a step in the signal. Divide it into small changes if this is a problem.

The output is ``|c| \cos(2\pi f t + \arg c)`` with `COSINE` and ``|c| \sin(2\pi f t + \arg c)`` with `SINE`. `amplitudeDAC!` and `phaseDAC!` are refused in this mode. `false` switches back to them, with the same signal. The mode needs FPGA image 12 and is available for the components 1 to 3. The [example](examples/complexAmplitude.md) shows a complete program.

## Load at the Output
**Gen 1 boards:** a 50 Ω load changes the output voltage only a little, by 3.5 % on the board we measured. For a higher accuracy, calibrate the output with the load you use. A 50 Ω load is recommended, because the outputs then ring less after fast changes. If the device you connect has a high impedance, put a 50 Ω terminator in parallel to it.

**Gen 2 boards:** a 50 Ω load halves the voltage. Tell the server about the load:

```julia
outputLoad!(rp, 1, :Ohm50)   # output 1, in configuration mode
```

It then doubles all voltages of the channel, so amplitudes, offsets, waveforms and sequence values are in volts at the load, up to ±1 V. This is a fixed factor of two; for a higher accuracy calibrate the output with the load connected. The calibration and the DAC limits stay in volts into high impedance. Every connection starts with `:HighZ`: a forgotten setting then halves the output voltage and never doubles it.

## Crosstalk and Update Interval
Both fast outputs share the data lines to the DAC, and the switching of these lines shifts the output voltages by up to about 1 mV. With FPGA image 12 a channel is only sent to the DAC when its code changes, so an idle output does not disturb the other one. Both channels are sent again every 2^16 clock cycles (0.5 ms), which limits the effect of a transmission error.

With large signals on both outputs the lines still switch in almost every clock cycle. If both signals have the same frequency, this adds a 2nd harmonic. `updateIntervalDAC!(rp, cycles)` updates both outputs only every 2, 4 or 8 clock cycles, which reduces the switching accordingly. The signals then have a lower update rate (down to 15.625 MS/s), with stronger images around its multiples and a lower bandwidth.

## Watchdog
If the server crashes or hangs, the FPGA stops the outputs by itself after 0.1 s: channels with ramping enabled ramp down, the others stop at once. The outputs stay off until the trigger goes off. This is on by default (`watchdogMode!`, `watchdogTimeout!`).

The server is started again 4 s after a crash and then switches the trigger off, so ramps should not be longer than 3 s; `rampingDAC!` warns about longer ones. With `watchdogAlive!(rp, true)` the alive signal at `DIO4_P` pauses while the server does not run, so an external controller can detect it.
