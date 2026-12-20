# Calibration

The calibration converts between the numbers of the converters and volts, for the inputs and the outputs. It is stored on the board, so it has to be done only once per board.

## Do I need to calibrate?

Usually not. Without a calibration of your own, the server uses the factory calibration of the board. `calibSource` tells what is in use:

```julia
julia> calibSource(rp)
"FACTORY"
```

| Reply | Meaning |
| :--- | :--- |
| `"FACTORY"` | the calibration of the manufacturer |
| `"DAQ4"`, `"DAQ3"` | your own calibration, stored with this software (`"DAQ3"`: before version 0.12) |
| `"IDEAL"` | the board has no calibration: calibrate it if you need volts |
| `"DAMAGED"` | your own calibration cannot be read, the factory calibration is used: calibrate again |

To check it, connect a known voltage to an input and compare it with the [measured one](#Measuring-a-voltage). Calibrate the board if the difference is too large for your measurement.

## Select the input range

Each input has a jumper for its range: LV (±1 V) or HV (±20 V). The server cannot see the jumper, so tell it when you use HV:

```julia
serverMode!(rp, CONFIGURATION)
calibADCRange!(rp, 1, :HV)   # input 1; :LV is the default
```

The choice is stored on the board. Both ranges have their own calibration.

## Measuring a voltage

The steps below need the average voltage at an input. This function measures it with the calibration in use:

```julia
using RedPitayaDAQServer, Statistics

rp = RedPitaya("192.168.1.100")

# Average voltage at input `channel`, with `output` volts at the output `channel`
function measure(rp, channel; output = 0.0)
  serverMode!(rp, CONFIGURATION)
  decimation!(rp, 64)
  samplesPerPeriod!(rp, 1000)
  periodsPerFrame!(rp, 1)
  triggerMode!(rp, INTERNAL)
  for component in 1:4
    amplitudeDAC!(rp, channel, component, 0.0)
  end
  offsetDAC!(rp, channel, output)
  serverMode!(rp, ACQUISITION)
  masterTrigger!(rp, true)
  frames = readFrames(rp, 100, 200; useCalibration = true)   # 0.1 s, after a short wait
  masterTrigger!(rp, false)
  offsetDAC!(rp, channel, 0.0)
  serverMode!(rp, CONFIGURATION)
  return mean(frames[:, channel, :, :])
end
```

## Calibrate an input

You need an adjustable DC voltage source and a multimeter that is more accurate than the calibration you want.

1. Connect the source to the input, and the multimeter in parallel.
2. Set two voltages that use most of the range, for example −0.8 V and 0.8 V for LV or −15 V and 15 V for HV. Measure both with the board, and note what the multimeter shows:

```julia
channel = 1
m1 = measure(rp, channel)    # source at about -0.8 V
u1 = -0.8012                 # reading of the multimeter
```
```julia
m2 = measure(rp, channel)    # source at about 0.8 V
u2 = 0.7995
```

3. Calculate the new values and store them:

```julia
scale, offset = calibADCScale(rp, channel), calibADCOffset(rp, channel)
newScale = scale * (u2 - u1) / (m2 - m1)
newOffset = u1 - (m1 - offset) * newScale / scale

calibADCScale!(rp, channel, newScale)
calibADCOffset!(rp, channel, newOffset)
```

4. Check it: `measure(rp, channel)` now agrees with the multimeter.

Leave the [input filter](acquisition.md#Input-Filter) off during these steps, as it is after a connection. Its gain is taken into account when you switch it on.

## Calibrate an output

Calibrate the input first, because it measures the output here. With a multimeter at the output you can also enter its readings as `m1` and `m2`.

1. Connect the output to the input with the same number, for example OUT1 to IN1, without a 50 Ω termination. The input has to be in the LV range.
2. Measure two voltages, calculate the new values and store them:

```julia
channel = 1
u1, u2 = -0.5, 0.5
m1 = measure(rp, channel; output = u1)
m2 = measure(rp, channel; output = u2)

scale, offset = calibDACScale(rp, channel), calibDACOffset(rp, channel)
gain = (m2 - m1) / (u2 - u1)

calibDACScale!(rp, channel, scale / gain)
calibDACOffset!(rp, channel, gain * (u1 + offset) - m1)
```

3. Check it: `measure(rp, channel; output = 0.5)` returns 0.5.

For a 50 Ω load at the output of a Gen 2 board see [Load at the Output](generation.md#Load-at-the-Output).

## Limit the output voltage

To protect a connected device, limit the voltage of an output. The limit is stored on the board as well:

```julia
calibDACLimit!(rp, 1, 0.4)   # output 1 stays between -0.4 V and 0.4 V
```

## Back to the factory calibration

```julia
calibReset!(rp)
```

This replaces all stored values of the board, also the limits.

How the values are stored and where the factory values come from is described in [Calibration Records](eeprom.md).
