export calibDACOffset, calibDACOffset!, calibADCScale, calibADCScale!, calibADCOffset, calibADCOffset!, updateCalib!, calibDACScale!, calibDACScale, calibFlags, calibDACLowerLimit, calibDACLowerLimit!, calibDACUpperLimit, calibDACUpperLimit!, calibDACLimit!, calibReset!, calibSource, calibADCRange, calibADCRange!, calibInputFilter, calibInputFilter!

"""
    calibDACOffset!(rp::RedPitaya, channel::Integer, val)

Store calibration DAC offset `val` for given channel into the RedPitayas EEPROM. 
This value is used by the server to offset the output voltage. Absolute value has to be smaller than 1.0 V. 
"""
function calibDACOffset!(rp::RedPitaya, channel::Integer, val)
  return query(rp, scpiCommand(calibDACOffset!, channel, val), scpiReturn(calibDACOffset!))
end
scpiCommand(::typeof(calibDACOffset!), channel::Integer, val) = string("RP:CALib:DAC:CH", Int(channel) - 1, ":OFF $(Float64(val))")
scpiReturn(::typeof(calibDACOffset!)) = Bool

"""
    calibDACOffset(rp::RedPitaya, channel::Integer)

Retrieve the calibration DAC offset for given channel from the RedPitayas EEPROM 
"""
calibDACOffset(rp::RedPitaya, channel::Integer) = query(rp, scpiCommand(calibDACOffset, channel), scpiReturn(calibDACOffset))
scpiCommand(::typeof(calibDACOffset), channel::Integer) = string("RP:CALib:DAC:CH", Int(channel) - 1, ":OFF?")
scpiReturn(::typeof(calibDACOffset)) = Float64

"""
    calibDACScale(rp::RedPitaya, channel::Integer)

Store calibration DAC scale `val` for given channel into the RedPitayas EEPROM.
This value is used by the server to scale the output voltage.
"""
function calibDACScale!(rp::RedPitaya, channel::Integer, val)
  return query(rp, scpiCommand(calibDACScale!, channel, val), scpiReturn(calibDACScale!))
end
scpiCommand(::typeof(calibDACScale!), channel::Integer, val) = string("RP:CALib:DAC:CH", Int(channel) - 1, ":SCA $(Float64(val))")
scpiReturn(::typeof(calibDACScale!)) = Bool

"""
    calibDACScale(rp::RedPitaya, channel::Integer)

Retrieve the calibration DAC scale for given channel from the RedPitayas EEPROM.
"""
calibDACScale(rp::RedPitaya, channel::Integer) = query(rp, scpiCommand(calibDACScale, channel), scpiReturn(calibDACScale))
scpiCommand(::typeof(calibDACScale), channel::Integer) = string("RP:CALib:DAC:CH", Int(channel) - 1, ":SCA?")
scpiReturn(::typeof(calibDACScale)) = Float64

"""
    calibDACLowerLimit!(rp::RedPitaya, channel::Integer)

Store calibration DAC lower limit `val` for given channel into the RedPitayas EEPROM.
This value is used by the server to limit the output voltage.
"""
function calibDACLowerLimit!(rp::RedPitaya, channel::Integer, val)
  return query(rp, scpiCommand(calibDACLowerLimit!, channel, val), scpiReturn(calibDACLowerLimit!))
end
scpiCommand(::typeof(calibDACLowerLimit!), channel::Integer, val) = string("RP:CALib:DAC:CH", Int(channel) - 1, ":LIM:LOW $(Float64(val))")
scpiReturn(::typeof(calibDACLowerLimit!)) = Bool

"""
    calibDACLowerLimit(rp::RedPitaya, channel::Integer)

Retrieve the calibration DAC lower limit for given channel from the RedPitayas EEPROM.
"""
calibDACLowerLimit(rp::RedPitaya, channel::Integer) = query(rp, scpiCommand(calibDACLowerLimit, channel), scpiReturn(calibDACLowerLimit))
scpiCommand(::typeof(calibDACLowerLimit), channel::Integer) = string("RP:CALib:DAC:CH", Int(channel) - 1, ":LIM:LOW?")
scpiReturn(::typeof(calibDACLowerLimit)) = Float64

"""
    calibDACUpperLimit!(rp::RedPitaya, channel::Integer)

Store calibration DAC upper limit `val` for given channel into the RedPitayas EEPROM.
This value is used by the server to limit the output voltage.
"""
function calibDACUpperLimit!(rp::RedPitaya, channel::Integer, val)
  return query(rp, scpiCommand(calibDACUpperLimit!, channel, val), scpiReturn(calibDACUpperLimit!))
end
scpiCommand(::typeof(calibDACUpperLimit!), channel::Integer, val) = string("RP:CALib:DAC:CH", Int(channel) - 1, ":LIM:UP $(Float64(val))")
scpiReturn(::typeof(calibDACUpperLimit!)) = Bool

"""
    calibDACUpperLimit(rp::RedPitaya, channel::Integer)

Retrieve the calibration DAC upper limit for given channel from the RedPitayas EEPROM.
"""
calibDACUpperLimit(rp::RedPitaya, channel::Integer) = query(rp, scpiCommand(calibDACUpperLimit, channel), scpiReturn(calibDACUpperLimit))
scpiCommand(::typeof(calibDACUpperLimit), channel::Integer) = string("RP:CALib:DAC:CH", Int(channel) - 1, ":LIM:UP?")
scpiReturn(::typeof(calibDACUpperLimit)) = Float64

"""
    calibDACLimit!(rp::RedPitaya, channel, val)

Applies `val` with a positive sign as the upper and with a negative sign as the lower calibration DAC limit.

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
([`calibADCRange!`](@ref)) into the RedPitayas EEPROM.

See also [`convertSamplesToPeriods!`](@ref),[`convertSamplesToFrames`](@ref).
"""
function calibADCOffset!(rp::RedPitaya, channel::Integer, val)
  result = query(rp, scpiCommand(calibADCOffset!, channel, val), scpiReturn(calibADCOffset!))
  updateCalib!(rp)
  return result
end
scpiCommand(::typeof(calibADCOffset!), channel::Integer, val) = string("RP:CALib:ADC:CH", Int(channel) - 1, ":OFF $(Float64(val))")
scpiReturn(::typeof(calibADCOffset!)) = Bool

"""
    calibADCOffset(rp::RedPitaya, channel::Integer)

Retrieve the calibration ADC offset for given channel from the RedPitayas EEPROM.

See also [`convertSamplesToPeriods!`](@ref),[`convertSamplesToFrames`](@ref).
"""
calibADCOffset(rp::RedPitaya, channel::Integer) = query(rp, scpiCommand(calibADCOffset, channel), scpiReturn(calibADCOffset))
scpiCommand(::typeof(calibADCOffset), channel::Integer) = string("RP:CALib:ADC:CH", Int(channel) - 1, ":OFF?")
scpiReturn(::typeof(calibADCOffset)) = Float64

"""
    calibADCScale!(rp::RedPitaya, channel::Integer, val)

Store calibration ADC scale `val` for given channel and its input range ([`calibADCRange!`](@ref))
into the RedPitayas EEPROM: volts per step of the 16-bit samples, measured with the input filter
bypassed. The client corrects the scale for the gain of the filter when it is on.

See also [`convertSamplesToPeriods!`](@ref),[`convertSamplesToFrames`](@ref).
"""
function calibADCScale!(rp::RedPitaya, channel::Integer, val)
  result = query(rp, scpiCommand(calibADCScale!, channel, val), scpiReturn(calibADCScale!))
  updateCalib!(rp)
  return result
end
scpiCommand(::typeof(calibADCScale!), channel, val) = string("RP:CALib:ADC:CH", Int(channel) - 1, ":SCA $(Float64(val))")
scpiReturn(::typeof(calibADCScale!)) = Bool

"""
    calibADCScale(rp::RedPitaya, channel::Integer)

Retrieve the calibration ADC scale for given channel from the RedPitayas EEPROM.

See also [`convertSamplesToPeriods!`](@ref),[`convertSamplesToFrames`](@ref).
"""
calibADCScale(rp::RedPitaya, channel::Integer) = query(rp, scpiCommand(calibADCScale, channel), scpiReturn(calibADCScale))
scpiCommand(::typeof(calibADCScale), channel::Integer) = string("RP:CALib:ADC:CH", Int(channel) - 1, ":SCA?")
scpiReturn(::typeof(calibADCScale)) = Float64

calibFlags(rp::RedPitaya) = bitstring(query(rp, scpiCommand(calibFlags), scpiReturn(calibFlags)))[end-11:end]
scpiCommand(::typeof(calibFlags)) = "RP:CALib:FLAGs"
scpiReturn(::typeof(calibFlags)) = Int64

"""
    calibReset!(rp::RedPitaya)

Replace all calibration values and filter sets by the factory calibration of the board. The input
ranges stay as they are. Fails if the EEPROM holds no factory calibration.
"""
function calibReset!(rp::RedPitaya)
  result = query(rp, scpiCommand(calibReset!), scpiReturn(calibReset!))
  updateCalib!(rp)
  return result
end
scpiCommand(::typeof(calibReset!)) = "RP:CALib:RESet"
scpiReturn(::typeof(calibReset!)) = Bool

"""
    calibSource(rp::RedPitaya)

Return where the calibration in use comes from: `"DAQ4"` (stored by this software), `"DAQ3"`
(stored by a server before 0.12, converted), `"FACTORY"` (record of the manufacturer, converted),
`"IDEAL"` (no calibration found) or `"DAMAGED"` (the stored calibration is not readable; the
server uses the factory calibration).
"""
calibSource(rp::RedPitaya) = String(strip(query(rp, "RP:CALib:SOURce?"), ['"', '\r', '\n', ' ']))

"""
    calibADCRange!(rp::RedPitaya, channel::Integer, range)

Select the input range of receive `channel`: `:LV` (1:1) or `:HV` (1:20). The jumper on the board
sets the range; this function tells the server which one it is. Calibration and filter
coefficients exist for both ranges, and the server uses those of the selected range. The
selection is stored in the EEPROM.
"""
function calibADCRange!(rp::RedPitaya, channel::Integer, range)
  Symbol(range) in (:LV, :HV) || throw(ArgumentError("range must be :LV or :HV, not $range"))
  1 <= channel <= 2 || throw(ArgumentError("channel must be 1 or 2"))
  result = query(rp, string("RP:CALib:ADC:CH", channel - 1, ":RANGe ", range), Bool)
  updateCalib!(rp)
  return result
end

"""
    calibADCRange(rp::RedPitaya, channel::Integer)

Return the selected input range of receive `channel`, `:LV` or `:HV`.
"""
function calibADCRange(rp::RedPitaya, channel::Integer)
  1 <= channel <= 2 || throw(ArgumentError("channel must be 1 or 2"))
  reply = query(rp, string("RP:CALib:ADC:CH", channel - 1, ":RANGe?"))
  occursin("LV", reply) && return :LV
  occursin("HV", reply) && return :HV
  error("RP $(rp.host): unexpected reply \"$reply\"")
end

"""
    calibInputFilter!(rp::RedPitaya, channel::Integer, coeffs::InputFilterCoefficients)

Store the input filter coefficients of receive `channel` for its input range in the EEPROM and load
them into the filter. The server scales `kk` down while loading if the gain exceeds 1.
"""
function calibInputFilter!(rp::RedPitaya, channel::Integer, c::InputFilterCoefficients)
  1 <= channel <= 2 || throw(ArgumentError("channel must be 1 or 2"))
  result = query(rp, string("RP:CALib:ADC:CH", channel - 1, ":FILTer ", c.aa, ",", c.bb, ",", c.kk, ",", c.pp), Bool)
  updateCalib!(rp)
  return result
end

"""
    calibInputFilter(rp::RedPitaya, channel::Integer)

Return the input filter coefficients stored in the EEPROM for receive `channel` and its input range.
"""
function calibInputFilter(rp::RedPitaya, channel::Integer)
  1 <= channel <= 2 || throw(ArgumentError("channel must be 1 or 2"))
  return parseFilterCoefficients(rp, query(rp, string("RP:CALib:ADC:CH", channel - 1, ":FILTer?")))
end

# Cluster versions: channel counts the receive channels of the cluster, two per RedPitaya.
calibADCRange!(rpc::RedPitayaCluster, channel::Integer, range) = calibADCRange!(rpc[div(channel - 1, 2) + 1], mod1(channel, 2), range)
calibADCRange(rpc::RedPitayaCluster, channel::Integer) = calibADCRange(rpc[div(channel - 1, 2) + 1], mod1(channel, 2))
calibInputFilter!(rpc::RedPitayaCluster, channel::Integer, c::InputFilterCoefficients) = calibInputFilter!(rpc[div(channel - 1, 2) + 1], mod1(channel, 2), c)
calibInputFilter(rpc::RedPitayaCluster, channel::Integer) = calibInputFilter(rpc[div(channel - 1, 2) + 1], mod1(channel, 2))

"""
    updateCalib!(rp::RedPitaya)

Update the cached calibration values: the scale and offset for the samples as they are recorded,
i.e. the stored scale divided by the gain of the input filter if the filter is on.

See also [`calibADCScale`](@ref), [`calibADCOffset`](@ref).
"""
function updateCalib!(rp::RedPitaya)
  # First query of a connection: the server may load the FPGA image before it answers, which
  # takes longer than the short timeout of imgversion.
  scales = [calibADCScale(rp, channel) for channel in 1:2]
  hasFilter = imgversion(rp) >= 12
  for channel in 1:2
    scale = scales[channel]
    if hasFilter && !inputFilterBypass(rp, channel)
      scale /= filterGain(inputFilter(rp, channel))
    end
    rp.calib[1, channel] = scale
    rp.calib[2, channel] = calibADCOffset(rp, channel)
  end
end
