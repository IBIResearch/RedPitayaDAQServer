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

Recorded sample n belongs to the output at sample n after the trigger: the client corrects the delays inside the board. The delay of the analog parts and the cables, about 0.1 µs, remains.

The filters need a few samples to settle. If a signal is already present at the trigger, the first samples are wrong, by up to 24 % at a decimation of 64; from sample 5 on the error is below 1 %. `leadIn!(rp, true)` removes this: the outputs then start 32 samples after the recording, and the client skips these samples. The setting is off by default and has to be the same on all boards of a cluster. The filters also ring around an output that starts abruptly. Use [ramping](generation.md#Ramping) against this, or discard the first period.

## Input Filter

The analog input of the board does not have the same gain at all frequencies: between a few kHz and 1 MHz it changes by several percent. A filter corrects this with coefficients that are stored on the board. It is off after a connection:

```julia
inputFilterBypass!(rp, 1, false)   # switch the filter of input 1 on
```
