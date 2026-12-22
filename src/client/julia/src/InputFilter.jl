export InputFilterCoefficients, INPUT_FILTER_LV, INPUT_FILTER_HV, INPUT_FILTER_UNIVERSAL,
  inputFilter, inputFilter!, inputFilterEnabled, inputFilterEnabled!, measureInputFilter

"""
    InputFilterCoefficients(aa, bb, kk, pp)

Coefficients of the correction filter for the analog input stage,
in the integer format of the Red Pitaya calibration: one zero (`bb`), two poles (`aa`, `pp`),
scaling `kk`. Transfer function
`H(z) = kk/2^24 · (1 − (1 − bb/2^28) z⁻¹) / ((1 − (1 − aa/2^25) z⁻¹) (1 − pp/2^16 z⁻¹))`.
Ranges: `aa < 2^17`, `bb`, `kk`, `pp < 2^24`. A gain above 1 clips signals near full scale;
scale `kk` down accordingly.
"""
struct InputFilterCoefficients
  aa::UInt32
  bb::UInt32
  kk::UInt32
  pp::UInt32
end

# Gain at DC. aa = bb = 0: zero and first pole cancel.
function filterGain(c::InputFilterCoefficients)
  gain = c.kk / 2^24 / (1 - c.pp / 2^16)
  return c.aa == 0 && c.bb == 0 ? gain : gain * (c.bb / 2^28) / (c.aa / 2^25)
end

"Official default coefficients of the Red Pitaya for the LV (1:1) input; maximum gain 1.075 at DC."
const INPUT_FILTER_LV = InputFilterCoefficients(0x7D93, 0x437C7, 0xD9999A, 0x2666)
"Official default coefficients of the Red Pitaya for the HV (1:20) input; maximum gain 1.431 at DC."
const INPUT_FILTER_HV = InputFilterCoefficients(0x4205, 0x2F38B, 0xD9999A, 0x2666)
"Official universal default coefficients of newer Red Pitaya software; maximum gain 0.999."
const INPUT_FILTER_UNIVERSAL = InputFilterCoefficients(0x82D5, 0x45EAA, 0xDFFFFF, 0x1040)

"""
    inputFilter!(rp::RedPitaya, channel, coeffs::InputFilterCoefficients)

Set the input filter coefficients of receive `channel` (1 or 2). Only in configuration mode.
After a start of the server the coefficients are those stored for the input range of the channel
([`calibInputFilter!`](@ref), [`inputRangeADC!`](@ref)) scaled to a maximum gain of 1. See [`inputFilterEnabled!`](@ref) to switch the filter off.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
function inputFilter!(rp::RedPitaya, channel::Integer, c::InputFilterCoefficients)
  result = query(rp, string("RP:ADC:CH", channelIndex(channel), ":FILTer:COEFficients ", c.aa, ",", c.bb, ",", c.kk, ",", c.pp), Bool)
  updateCalib!(rp)
  return result
end

function parseFilterCoefficients(rp::RedPitaya, reply)
  values = parse.(UInt32, split(reply, ","))
  length(values) == 4 || error("RP $(rp.host): unexpected reply \"$reply\"")
  return InputFilterCoefficients(values...)
end

"""
    inputFilter(rp::RedPitaya, channel)

Return the input filter coefficients of receive `channel` (1 or 2).
"""
function inputFilter(rp::RedPitaya, channel::Integer)
  return parseFilterCoefficients(rp, query(rp, string("RP:ADC:CH", channelIndex(channel), ":FILTer:COEFficients?")))
end

"""
    inputFilterEnabled!(rp::RedPitaya, channel, val::Bool)

Switch the input filter of receive `channel` on (`true`, the state after a start of the server) or off. The setting stays when the client disconnects.
Both paths have the same delay, so switching changes only the frequency response. The conversion
to volts takes the gain of the filter into account. Only in configuration mode.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
function inputFilterEnabled!(rp::RedPitaya, channel::Integer, val::Bool)
  result = query(rp, string("RP:ADC:CH", channelIndex(channel), ":FILTer ", val ? "ON" : "OFF"), Bool)
  updateCalib!(rp)
  return result
end

"""
    inputFilterEnabled(rp::RedPitaya, channel)

Return whether the input filter of receive `channel` is on. See [`inputFilterEnabled!`](@ref).
"""
function inputFilterEnabled(rp::RedPitaya, channel::Integer)
  return occursin("ON", query(rp, string("RP:ADC:CH", channelIndex(channel), ":FILTer?")))
end

const _squareWaveFrequency = 1e3

"""
    measureInputFilter(rp::RedPitaya, channel; generator = false, amplitude)

Measure the frequency response of receive `channel` (1 or 2) with a square wave of 1 kHz and return the
[`InputFilterCoefficients`](@ref) that make it flat, for the input range set with [`inputRangeADC!`](@ref).
Nothing is stored; use [`calibInputFilter!`](@ref) for that. Only in configuration mode.

By default the board plays the square wave on the output with the same number, which has to be connected to
the input, with `amplitude` in volts (0.5 V in the LV and 0.9 V in the HV range). With `generator = true` the
square wave comes from an external generator: 1 kHz ± 2 %, duty cycle 50 % ± 1 %, edges shorter than 200 ns.
It does not have to be synchronous to the board.

All outputs of the board are set to zero, before and after the measurement. Throws an error if there is no
such square wave at the input, if it saturates the ADC, or if no filter makes the response flat.
"""
function measureInputFilter(rp::RedPitaya, channel::Integer; generator::Bool = false,
    amplitude::Real = inputRangeADC(rp, channel) == :HV ? 0.9 : 0.5)
  serverMode(rp) == CONFIGURATION || error("RP $(rp.host): measureInputFilter needs the configuration mode")
  pp = calibInputFilter(rp, channel).pp
  settings = (decimation!, decimation(rp)), (firEnabled!, firEnabled(rp)), (triggerMode!, triggerMode(rp))
  filterEnabled = inputFilterEnabled(rp, channel)
  periods = 200
  # Overshoots of a few ns at the edges can reach the limit of the ADC and set its flag. They do not
  # change the result; `squareWaveResponse` checks the voltages between the edges.
  check = saturationCheck()
  saturationCheck!(:off)
  try
    clearTx!(rp)
    decimation!(rp, 16)
    firEnabled!(rp, true)
    triggerMode!(rp, INTERNAL)
    inputFilterEnabled!(rp, channel, false)
    if !generator
      waveformDAC!(rp, channel, 4, ArbitraryWaveform(t -> t < 0.5 ? 1.0 : -1.0, 0, 1))
      frequencyDAC!(rp, channel, 4, _squareWaveFrequency)
      amplitudeDAC!(rp, channel, 4, amplitude)
    end
    fs = 125e6 / decimation(rp)
    period = round(Int, fs / _squareWaveFrequency)
    serverMode!(rp, ACQUISITION)
    masterTrigger!(rp, true)
    # The first periods contain the start of the output
    samples = readSamples(rp, 5 * period, periods * period)
    masterTrigger!(rp, false)
    # Steps of the ADC: 14 of the 16 bits of a sample
    u = samples[channel, :] ./ (4 * gain_cic(rp))
    return fitInputFilter(squareWaveResponse(u, fs)..., pp)
  finally
    saturationCheck!(check)
    masterTrigger!(rp, false)
    serverMode!(rp, CONFIGURATION)
    clearTx!(rp)
    foreach(((set!, value),) -> set!(rp, value), settings)
    inputFilterEnabled!(rp, channel, filterEnabled)
  end
end

# Complex amplitude of `u` at the frequency `f`. The Hann window suppresses the other harmonics also
# if `u` does not contain a whole number of periods.
function amplitudeAt(u::AbstractVector, f, fs)
  n = length(u)
  step, windowStep = cis(-2π * f / fs), cis(2π / n)
  phasor, window = complex(1.0), complex(1.0)
  s = complex(0.0)
  for x in u
    s += x * (1 - real(window)) * phasor
    phasor *= step
    window *= windowStep
  end
  return 2s / n
end

# Frequency of a square wave of about 1 kHz, from the phase between consecutive parts of `u`
function squareWaveFrequency(u::AbstractVector, fs)
  f = _squareWaveFrequency
  for parts in (length(u) ÷ round(Int, 10 * fs / f), 2)
    n = length(u) ÷ parts
    # The time of each part starts at 0, so the phase advance of `f` itself is subtracted
    c = [amplitudeAt(view(u, (k-1)*n+1:k*n), f, fs) * cis(-2π * f * (k - 1) * n / fs) for k in 1:parts]
    f += angle(sum(conj(c[k]) * c[k+1] for k in 1:parts-1)) * fs / (2π * n)
  end
  return f
end

# Frequencies of the odd harmonics of the square wave `u` in ADC steps, and their amplitudes relative to an
# ideal square wave. Only amplitudes are used: the phase of the generator is unknown. The harmonics end at
# 100 kHz: the input stage has a constant gain above that, and outputs can have a resonance at about 200 kHz
# that depends on the load.
function squareWaveResponse(u::AbstractVector, fs)
  count(>(8100), Iterators.map(abs, u)) > length(u) / 10 && error("the square wave exceeds the input range")
  f = squareWaveFrequency(u, fs)
  c = [abs(amplitudeAt(u, h * f, fs)) * h for h in 1:100]
  isSquare = c[1] > 50 && abs(f / _squareWaveFrequency - 1) < 0.02 && 0.9 < c[3] / c[1] < 1.1
  isSquare || error("no square wave of 1 kHz with a sufficient amplitude at the input; check the connection")
  c[2] / c[1] < 0.07 || error("the duty cycle of the square wave is not 50 % ± 1 %")
  # With a duty cycle of 50 % + d, the odd harmonics have the factor cos(πhd) and the even ones sin(πhd)
  odd = 1:2:99
  R = [sqrt(c[h]^2 + (h == 1 ? c[2]^2 / 4 : (c[h-1]^2 + c[h+1]^2) / 2)) for h in odd]
  return odd .* f, R
end

# Coefficients with pole `aa` and zero `bb` that make the amplitudes `R` at the frequencies `f` equal
function fitInputFilter(f, R, pp)
  weights = (1 ./ f) ./ sum(1 ./ f)   # the same for every decade
  s = @. 2 * sin(π * f / 125e6)^2
  # Logarithm of |1 - (1 - x)/z| and its derivative
  logFactor(x) = @. log(x^2 + 2 * (1 - x) * s) / 2
  derivative(x) = @. (x - s) / (x^2 + 2 * (1 - x) * s)
  centered(y) = y .- sum(weights .* y)
  best = (Inf, 0.0, 0.0)
  for zeroFrequency in exp.(range(log(3e3), log(60e3), length = 200))
    b = 2π * zeroFrequency / 125e6
    a = b
    y = centered(log.(R) .+ logFactor(b))
    for _ in 1:10
      d = centered(derivative(a))
      a += sum(weights .* d .* (y .- centered(logFactor(a)))) / sum(weights .* d .^ 2)
      a = clamp(a, b / 3, 3b)
    end
    residual = sqrt(sum(weights .* (y .- centered(logFactor(a))) .^ 2))
    residual < best[1] && (best = (residual, a, b))
  end
  residual, a, b = best
  if residual > 0.01 || !(0.5 < a / b < 1.5)
    error("the input filter cannot correct this frequency response (remaining deviation $(round(100 * residual, sigdigits = 2)) %)")
  end
  aa, bb = round(Int, a * 2^25), round(Int, b * 2^28)
  # Largest gain without clipping
  kk = floor(Int, 0xffffff * (1 - pp / 2^16) * min(1, 8aa / bb))
  return InputFilterCoefficients(aa, bb, kk, pp)
end

# Cluster versions: channel counts the receive channels of the cluster, two per RedPitaya.
inputFilter!(rpc::RedPitayaCluster, channel::Integer, c::InputFilterCoefficients) = inputFilter!(boardChannel(rpc, channel)..., c)
inputFilter(rpc::RedPitayaCluster, channel::Integer) = inputFilter(boardChannel(rpc, channel)...)
inputFilterEnabled!(rpc::RedPitayaCluster, channel::Integer, val::Bool) = inputFilterEnabled!(boardChannel(rpc, channel)..., val)
inputFilterEnabled(rpc::RedPitayaCluster, channel::Integer) = inputFilterEnabled(boardChannel(rpc, channel)...)
