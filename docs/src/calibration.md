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
inputRangeADC!(rp, 1, :HV)   # input 1; :LV is the default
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

The [input filter](acquisition.md#Input-Filter) can be on or off during these steps: the client takes its gain into account.

## Calibrate the input filter

This is usually not necessary in the LV range, but recommended for the HV range of Gen 1 boards. Largest deviation of the gain from the one at 1 kHz, up to 1 MHz, on one board each:

| Board and range | Stored coefficients | With this calibration |
| :--- | :---: | :---: |
| Gen 1, LV | 0.9 % | 0.3 % |
| Gen 1, HV | 13 % | 0.3 % |
| Gen 2, LV | 0.9 % | 0.2 % |
| Gen 2, HV | 0.7 % | 0.5 % |

The deviation of 13 % comes from an older default of the manufacturer for the HV range (`aa = 0x4C5F`; the current one is `0x4205`). `calibInputFilter(rp, channel)` shows the coefficients of your board.

In the LV range, a calibration is useful if you need a higher accuracy at different frequencies and do not already correct the frequency response, for example with a measured transfer function of the whole setup.

`measureInputFilter` records a square wave of 1 kHz with the filter off. Such a signal contains all odd multiples of 1 kHz with known amplitudes, so one recording shows the gain at many frequencies. The function uses those up to 100 kHz and returns the coefficients that make the gain equal there. Above 100 kHz, the gain of the inputs hardly changes any more.

1. Connect the output to the input with the same number, for example OUT1 to IN1. On Gen 2 boards, do not add a 50 Ω termination.
2. Measure the coefficients. This takes about a second and sets all outputs of the board to zero afterwards:

```julia
channel = 1
serverMode!(rp, CONFIGURATION)
coefficients = measureInputFilter(rp, channel)
```

3. To try them out, load them with `inputFilter!(rp, channel, coefficients)`, and compare the amplitude of a sine at different frequencies. They are used until the server starts again.
4. Store them on the board, for the input range selected with `inputRangeADC!`:

```julia
calibInputFilter!(rp, channel, coefficients)
```

Repeat this for the other input, and for the other input range if you use both.

### With an external generator

The errors of the output are part of the result above. In the HV range, the output also reaches only a small part of the ±20 V. This is enough for the values in the table; for a higher accuracy, connect a function generator instead, and measure with

```julia
coefficients = measureInputFilter(rp, channel; generator = true)
```

| Setting of the generator | Value |
| :--- | :--- |
| Waveform | square wave, 1 kHz, duty cycle 50 % |
| Voltage in the LV range | −0.5 V to 0.5 V |
| Voltage in the HV range | −10 V to 10 V |
| Rise and fall time | less than 200 ns |

The generator does not have to be synchronous to the board, and needs no trigger: the function measures the actual frequency and corrects small deviations of the duty cycle. The edges and the flat parts of the square wave have to be clean, because their errors go into the result. Use the same cable and termination as in your measurements.

### The four coefficients

| Coefficient | Effect | Set by `measureInputFilter` |
| :--- | :--- | :---: |
| `aa` | how much the gain changes between low and high frequencies, together with `bb` | yes |
| `bb` | at which frequency it changes, about 10 to 20 kHz | yes |
| `pp` | low-pass filter far above the signals: with the value of Gen 1 boards, −0.03 % at 1 MHz and −1.5 % at 7.8 MHz | no, the stored value is kept |
| `kk` | gain at all frequencies | only to the largest value that does not cut off signals |

The gain at all frequencies does not have to be adjusted here: the conversion to volts takes the gain of the filter into account, and the [calibration of the input](#Calibrate-an-input) corrects the rest.

The filter cannot correct a deviation in a narrow range of frequencies. For example, the output of the Gen 1 board we measured has a resonance at about 200 kHz (2 % with a 50 Ω load, 0.5 % without), which `measureInputFilter` leaves out.

## Calibrate an output

Calibrate the input first, because it measures the output here. With a multimeter at the output you can also enter its readings as `m1` and `m2`.

1. Connect the output to the input with the same number, for example OUT1 to IN1. On Gen 2 boards, do not add a 50 Ω termination. The input has to be in the LV range.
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
