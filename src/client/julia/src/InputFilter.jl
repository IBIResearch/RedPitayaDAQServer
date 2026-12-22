export InputFilterCoefficients, INPUT_FILTER_LV, INPUT_FILTER_HV, INPUT_FILTER_UNIVERSAL,
  inputFilter, inputFilter!, inputFilterEnabled, inputFilterEnabled!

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

# Cluster versions: channel counts the receive channels of the cluster, two per RedPitaya.
inputFilter!(rpc::RedPitayaCluster, channel::Integer, c::InputFilterCoefficients) = inputFilter!(boardChannel(rpc, channel)..., c)
inputFilter(rpc::RedPitayaCluster, channel::Integer) = inputFilter(boardChannel(rpc, channel)...)
inputFilterEnabled!(rpc::RedPitayaCluster, channel::Integer, val::Bool) = inputFilterEnabled!(boardChannel(rpc, channel)..., val)
inputFilterEnabled(rpc::RedPitayaCluster, channel::Integer) = inputFilterEnabled(boardChannel(rpc, channel)...)
