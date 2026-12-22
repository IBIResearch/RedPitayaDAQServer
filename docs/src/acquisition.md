# Measuring Signals

Both inputs of a board are recorded at the same time, without gaps, from the moment the trigger is switched on. The outputs start with the same trigger. This page explains how to set up a measurement and how to read the samples.

## A First Measurement

This records 10 frames from both inputs, in volts:

```julia
using RedPitayaDAQServer

rp = RedPitaya("192.168.1.100")

serverMode!(rp, CONFIGURATION)   # settings can be changed in this mode
decimation!(rp, 64)              # 125 MHz / 64 = 1.95 million samples per second
samplesPerPeriod!(rp, 1950)      # about 1 ms
periodsPerFrame!(rp, 1)
triggerMode!(rp, INTERNAL)

serverMode!(rp, ACQUISITION)     # the trigger can be switched in this mode
masterTrigger!(rp, true)         # recording and outputs start
frames = readFrames(rp, 0, 10; useCalibration = true)
masterTrigger!(rp, false)
```

If the server refuses a command, for example a new decimation while the measurement runs, the function throws a `CommandRefusedError` with the reason. Programs do not have to check the return values.

`frames` has the dimensions samples, channels, periods, frames, so `frames[:, 1, 1, 1]` is the first millisecond of input 1. The [examples](examples/simple.md) show complete programs.

## Frames, Periods and Voltage

Samples are grouped for reading: a period consists of `samplesPerPeriod` samples, and a frame of `periodsPerFrame` periods. Choose the period to match your signal, for example one period of a sine. `readFrames` and `readPeriods` count from 0, the moment of the trigger, and wait until the samples are there. `currentFrame` and `currentPeriod` return the latest complete one. `readSamples` reads single samples without this grouping.

With `useCalibration = true` the samples are converted to volts, otherwise they are 16-bit numbers. See [Calibration](calibration.md) if you use the HV input range or need a higher accuracy.

## Sampling Rate

The decimation sets the sampling rate, from 8 upward in steps of 2. The samples are kept on the board for a limited time, and have to be read before they are overwritten:

| Decimation | Samples per second | Data per second | Kept for |
| :---: | :---: | :---: | :---: |
| 64 | 1.95 million | 7.8 MB | 17 s |
| 32 | 3.91 million | 15.6 MB | 8.6 s |
| 16 | 7.81 million | 31.3 MB | 4.3 s |
| 8 | 15.63 million | 62.5 MB | 2.1 s |

At a decimation of 8 the network connection of the board is almost fully used. For long measurements at this rate, receive the samples in a task of its own and process them in another one, see the example [Continuous Signal Acquisition](examples/producerConsumer.md). `readSamples` and `readFrames` take an `RPInfo` object that shows afterwards whether samples were overwritten.

## Signals That Are Too Large

A signal outside the input range is cut off at the limit. `readSamples` then warns that the channel is saturated, and `saturated(rp, channel)` tells where it happened. `saturationCheck!(:error)` turns the warning into an error. A large jump of a signal can overshoot for a short time, so it may reach the limit although its levels are within the range.

## Start of a Measurement

Recorded sample n belongs to the output at sample n after its start: the client corrects the delays inside the board. The delay of the DAC and ADC chips, the analog parts and the cables remains. Above 100 kHz it is about 0.1 µs, which is 1.7 samples at a decimation of 8, 0.8 at 16 and 0.2 at 64; at lower frequencies the analog input changes it. It depends on the board and the cable, so measure it with a cable from an output to an input if it matters.

The filters need a few samples to settle after the trigger. The outputs therefore start 32 samples after the recording (lead-in), and the client skips these samples, so signals that are already present at the trigger are correct from sample 0 on. In time, the lead-in is 2 µs at a decimation of 8 and 16 µs at 64. This matters if another device starts with the same trigger, for example from `DIO5_P`: the outputs follow that much later. Switch the lead-in off then:

```julia
leadIn!(rp, false)   # in configuration mode
```

Without the lead-in, the first samples of a signal that is already present at the trigger are wrong, by up to 24 % at a decimation of 64; from sample 5 on the error is below 1 %. On all boards of a cluster the setting has to be the same.

The filters also ring around an output that starts abruptly, with and without the lead-in. Use [ramping](generation.md#Ramping) against this, or discard the first period.

## Input Filter

The analog input of a board does not have the same gain at all frequencies. Between about 1 kHz and 100 kHz it rises, and it then stays higher. The input filter corrects this and is on by default. Amplitude of a sine from OUT1 to IN1 in the LV range, relative to the one set, measured on one Gen 1 board:

| Frequency | Without filter | With filter |
| :---: | :---: | :---: |
| 1 kHz | 0.997 | 0.997 |
| 10 kHz | 1.010 | 0.995 |
| 20 kHz | 1.029 | 0.992 |
| 100 kHz | 1.058 | 0.987 |
| 1 MHz | 1.063 | 0.989 |

In the HV range the deviation is much larger, about 40 % according to the coefficients of the manufacturer, so leave the filter on there. The filter also corrects the phase. It does not change the delay of the samples. To switch it off, for example to compare with measurements of an earlier version:

```julia
inputFilterEnabled!(rp, 1, false)   # input 1, in configuration mode
```

The filter uses coefficients that are stored on the board. They are the same for all boards of a type, unless the manufacturer stored individual ones. [Calibrating the input filter](calibration.md#Calibrate-the-input-filter) is only necessary if 1 to 2 % between frequencies is not accurate enough.

## How Long Settings Stay

When a client disconnects, the server stops the outputs and sets everything that they put out to zero: the amplitudes of all components (also complex ones), the offsets and the steps of the sequence. Set them again in every session. `outputLoad!` returns to `:HighZ` when the next client connects.

The server keeps all other settings, for example the decimation, frequencies, phases, waveforms, ramping, the lead-in and the input filter. They return to the defaults when the server starts, so after switching the board on. `samplesPerPeriod!` and `periodsPerFrame!` belong to the connection of the Julia client, not to the server.

If several programs use a board, set everything in each program that differs from the defaults.
