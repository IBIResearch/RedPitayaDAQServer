export calibDACOffset, calibDACOffset!, calibADCScale, calibADCScale!, calibADCOffset, calibADCOffset!, updateCalib!, calibDACScale!, calibDACScale, calibFlags, calibDACLowerLimit, calibDACLowerLimit!, calibDACUpperLimit, calibDACUpperLimit!, calibDACLimit!, calibReset!, calibSource, inputRangeADC, inputRangeADC!, calibInputFilter, calibInputFilter!

"""
    calibDACOffset!(rp::RedPitaya, channel::Integer, val)

Store calibration DAC offset `val` for given channel into the RedPitayas EEPROM. 
This value is used by the server to offset the output voltage. Absolute value has to be smaller than 1.0 V. 

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
function calibDACOffset!(rp::RedPitaya, channel::Integer, val)
  return query(rp, string("RP:CALib:DAC:CH", channelIndex(channel), ":OFF $(Float64(val))"), Bool)
end

"""
    calibDACOffset(rp::RedPitaya, channel::Integer)

Retrieve the calibration DAC offset for given channel from the RedPitayas EEPROM 
"""
calibDACOffset(rp::RedPitaya, channel::Integer) = query(rp, string("RP:CALib:DAC:CH", channelIndex(channel), ":OFF?"), Float64)

"""
    calibDACScale!(rp::RedPitaya, channel::Integer)

Store calibration DAC scale `val` for given channel into the RedPitayas EEPROM.
This value is used by the server to scale the output voltage.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
function calibDACScale!(rp::RedPitaya, channel::Integer, val)
  return query(rp, string("RP:CALib:DAC:CH", channelIndex(channel), ":SCA $(Float64(val))"), Bool)
end

"""
    calibDACScale(rp::RedPitaya, channel::Integer)

Retrieve the calibration DAC scale for given channel from the RedPitayas EEPROM.
"""
calibDACScale(rp::RedPitaya, channel::Integer) = query(rp, string("RP:CALib:DAC:CH", channelIndex(channel), ":SCA?"), Float64)

"""
    calibDACLowerLimit!(rp::RedPitaya, channel::Integer)

Store calibration DAC lower limit `val` for given channel into the RedPitayas EEPROM.
This value is used by the server to limit the output voltage.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
function calibDACLowerLimit!(rp::RedPitaya, channel::Integer, val)
  return query(rp, string("RP:CALib:DAC:CH", channelIndex(channel), ":LIM:LOW $(Float64(val))"), Bool)
end

"""
    calibDACLowerLimit(rp::RedPitaya, channel::Integer)

Retrieve the calibration DAC lower limit for given channel from the RedPitayas EEPROM.
"""
calibDACLowerLimit(rp::RedPitaya, channel::Integer) = query(rp, string("RP:CALib:DAC:CH", channelIndex(channel), ":LIM:LOW?"), Float64)

"""
    calibDACUpperLimit!(rp::RedPitaya, channel::Integer)

Store calibration DAC upper limit `val` for given channel into the RedPitayas EEPROM.
This value is used by the server to limit the output voltage.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
function calibDACUpperLimit!(rp::RedPitaya, channel::Integer, val)
  return query(rp, string("RP:CALib:DAC:CH", channelIndex(channel), ":LIM:UP $(Float64(val))"), Bool)
end

"""
    calibDACUpperLimit(rp::RedPitaya, channel::Integer)

Retrieve the calibration DAC upper limit for given channel from the RedPitayas EEPROM.
"""
calibDACUpperLimit(rp::RedPitaya, channel::Integer) = query(rp, string("RP:CALib:DAC:CH", channelIndex(channel), ":LIM:UP?"), Float64)

"""
    calibDACLimit!(rp::RedPitaya, channel, val)

Applies `val` with a positive sign as the upper and with a negative sign as the lower calibration DAC limit.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.

See also [`calibDACUpperLimit!`](@ref), [`calibDACLowerLimit!`](@ref)
"""
function calibDACLimit!(rp::RedPitaya, channel::Integer, val)
  val = abs(val)
  result = calibDACLowerLimit!(rp, channel, -val)
  result &= calibDACUpperLimit!(rp, channel, val)
  return result
end

"""
    calibADCOffset!(rp::RedPitaya, channel::Integer, val)

Store calibration ADC offset `val` in V for given channel and its input range
([`inputRangeADC!`](@ref)) into the RedPitayas EEPROM.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.

See also [`convertSamplesToPeriods!`](@ref),[`convertSamplesToFrames`](@ref).
"""
function calibADCOffset!(rp::RedPitaya, channel::Integer, val)
  result = query(rp, string("RP:CALib:ADC:CH", channelIndex(channel), ":OFF $(Float64(val))"), Bool)
  updateCalib!(rp)
  return result
end

"""
    calibADCOffset(rp::RedPitaya, channel::Integer)

Retrieve the calibration ADC offset for given channel from the RedPitayas EEPROM.

See also [`convertSamplesToPeriods!`](@ref),[`convertSamplesToFrames`](@ref).
"""
calibADCOffset(rp::RedPitaya, channel::Integer) = query(rp, string("RP:CALib:ADC:CH", channelIndex(channel), ":OFF?"), Float64)

"""
    calibADCScale!(rp::RedPitaya, channel::Integer, val)

Store calibration ADC scale `val` for given channel and its input range ([`inputRangeADC!`](@ref))
into the RedPitayas EEPROM: volts per step of the 16-bit samples, measured with the input filter
bypassed. The client corrects the scale for the gain of the filter when it is on.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.

See also [`convertSamplesToPeriods!`](@ref),[`convertSamplesToFrames`](@ref).
"""
function calibADCScale!(rp::RedPitaya, channel::Integer, val)
  result = query(rp, string("RP:CALib:ADC:CH", channelIndex(channel), ":SCA $(Float64(val))"), Bool)
  updateCalib!(rp)
  return result
end

"""
    calibADCScale(rp::RedPitaya, channel::Integer)

Retrieve the calibration ADC scale for given channel from the RedPitayas EEPROM.

See also [`convertSamplesToPeriods!`](@ref),[`convertSamplesToFrames`](@ref).
"""
calibADCScale(rp::RedPitaya, channel::Integer) = query(rp, string("RP:CALib:ADC:CH", channelIndex(channel), ":SCA?"), Float64)

"""
    calibFlags(rp::RedPitaya)

Return which calibration values were stored by the user, as a string of 12 bits. From the right: ADC scale
and offset of channel 1, the same of channel 2, DAC scale and offset of channel 1, the same of channel 2,
lower and upper DAC limit of channel 1, the same of channel 2.
"""
calibFlags(rp::RedPitaya) = bitstring(query(rp, "RP:CALib:FLAGs", Int64))[end-11:end]

"""
    calibReset!(rp::RedPitaya)

Replace all calibration values and filter sets by the factory calibration of the board. The input
ranges stay as they are. Fails if the EEPROM holds no factory calibration.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
function calibReset!(rp::RedPitaya)
  result = query(rp, "RP:CALib:RESet", Bool)
  updateCalib!(rp)
  return result
end

"""
    calibSource(rp::RedPitaya)

Return where the calibration in use comes from: `"DAQ4"` (stored by this software), `"DAQ3"`
(stored by a server before 0.12, converted), `"FACTORY"` (record of the manufacturer, converted),
`"IDEAL"` (no calibration found) or `"DAMAGED"` (the stored calibration is not readable; the
server uses the factory calibration).
"""
calibSource(rp::RedPitaya) = String(strip(query(rp, "RP:CALib:SOURce?"), ['"', '\r', '\n', ' ']))

"""
    inputRangeADC!(rp::RedPitaya, channel::Integer, range)

Select the input range of receive `channel`: `:LV` (1:1) or `:HV` (1:20). The jumper on the board
sets the range; this function tells the server which one it is. Calibration and filter
coefficients exist for both ranges, and the server uses those of the selected range. The
selection is stored in the EEPROM.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
function inputRangeADC!(rp::RedPitaya, channel::Integer, range)
  Symbol(range) in (:LV, :HV) || throw(ArgumentError("range must be :LV or :HV, not $range"))
  result = query(rp, string("RP:CALib:ADC:CH", channelIndex(channel), ":RANGe ", range), Bool)
  updateCalib!(rp)
  return result
end

"""
    inputRangeADC(rp::RedPitaya, channel::Integer)

Return the selected input range of receive `channel`, `:LV` or `:HV`.
"""
function inputRangeADC(rp::RedPitaya, channel::Integer)
  reply = query(rp, string("RP:CALib:ADC:CH", channelIndex(channel), ":RANGe?"))
  occursin("LV", reply) && return :LV
  occursin("HV", reply) && return :HV
  error("RP $(rp.host): unexpected reply \"$reply\"")
end

"""
    calibInputFilter!(rp::RedPitaya, channel::Integer, coeffs::InputFilterCoefficients)

Store the input filter coefficients of receive `channel` for its input range in the EEPROM and load
them into the filter. The server scales `kk` down while loading if the gain exceeds 1.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
function calibInputFilter!(rp::RedPitaya, channel::Integer, c::InputFilterCoefficients)
  result = query(rp, string("RP:CALib:ADC:CH", channelIndex(channel), ":FILTer ", c.aa, ",", c.bb, ",", c.kk, ",", c.pp), Bool)
  updateCalib!(rp)
  return result
end

"""
    calibInputFilter(rp::RedPitaya, channel::Integer)

Return the input filter coefficients stored in the EEPROM for receive `channel` and its input range.
"""
function calibInputFilter(rp::RedPitaya, channel::Integer)
  return parseFilterCoefficients(rp, query(rp, string("RP:CALib:ADC:CH", channelIndex(channel), ":FILTer?")))
end

# Cluster versions: channel counts the receive channels of the cluster, two per RedPitaya.
inputRangeADC!(rpc::RedPitayaCluster, channel::Integer, range) = inputRangeADC!(boardChannel(rpc, channel)..., range)
inputRangeADC(rpc::RedPitayaCluster, channel::Integer) = inputRangeADC(boardChannel(rpc, channel)...)
calibInputFilter!(rpc::RedPitayaCluster, channel::Integer, c::InputFilterCoefficients) = calibInputFilter!(boardChannel(rpc, channel)..., c)
calibInputFilter(rpc::RedPitayaCluster, channel::Integer) = calibInputFilter(boardChannel(rpc, channel)...)

"""
    updateCalib!(rp::RedPitaya)

Update the cached calibration values: the scale and offset for the samples as they are recorded,
i.e. the stored scale divided by the gain of the input filter if the filter is on.

See also [`calibADCScale`](@ref), [`calibADCOffset`](@ref).
"""
function updateCalib!(rp::RedPitaya)
  scales = [calibADCScale(rp, channel) for channel in 1:2]
  for channel in 1:2
    scale = scales[channel]
    if inputFilterEnabled(rp, channel)
      scale /= filterGain(inputFilter(rp, channel))
    end
    rp.calib[1, channel] = scale
    rp.calib[2, channel] = calibADCOffset(rp, channel)
  end
end
