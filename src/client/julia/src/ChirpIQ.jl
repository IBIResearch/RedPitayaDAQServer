export chirpDAC, chirpDAC!, checkChirp, iqModeDAC, iqModeDAC!, iqDAC, iqDAC!

# FPGA image 12 and later: linear chirp and I/Q weights of the sine components 1 to 3.

boardChannel(rpc::RedPitayaCluster, chan::Integer) = (rpc[div(chan - 1, 2) + 1], mod1(chan, 2))

outputLoad!(rpc::RedPitayaCluster, chan::Integer, load::Symbol) = outputLoad!(boardChannel(rpc, chan)..., load)
outputLoad(rpc::RedPitayaCluster, chan::Integer) = outputLoad(boardChannel(rpc, chan)...)

"""
    chirpDAC!(rp::RedPitaya, channel, component, rate)

Set the chirp rate of sine `component` (1 to 3) of `channel` in Hz/s. The frequency of the
component starts at [`frequencyDAC`](@ref) with every start of the waveform (trigger on, or the
resync bit of a sequence step) and changes by `rate` per second; 0 gives a constant frequency.
Resolution about 0.0136 Hz/s, range ±29 MHz/s. The FPGA does not limit the frequency; see
[`checkChirp`](@ref).
"""
chirpDAC!(rp::RedPitaya, channel::Integer, component::Integer, rate) =
  query(rp, string("RP:DAC:CH", Int(channel) - 1, ":COMP", Int(component) - 1, ":CHIRP ", Float64(rate)), Bool)
function chirpDAC(rp::RedPitaya, channel::Integer, component::Integer)
  requireImage(rp, 12)
  return query(rp, string("RP:DAC:CH", Int(channel) - 1, ":COMP", Int(component) - 1, ":CHIRP?"), Float64)
end
chirpDAC!(rpc::RedPitayaCluster, chan::Integer, component::Integer, rate) = chirpDAC!(boardChannel(rpc, chan)..., component, rate)
chirpDAC(rpc::RedPitayaCluster, chan::Integer, component::Integer) = chirpDAC(boardChannel(rpc, chan)..., component)

"""
    checkChirp(startFrequency, rate, duration)

Throw an error if a chirp from `startFrequency` (Hz) with `rate` (Hz/s) leaves the range from
0 Hz to the Nyquist frequency of 62.5 MHz within `duration` seconds. Return the end frequency.
"""
function checkChirp(startFrequency, rate, duration)
  endFrequency = startFrequency + rate * duration
  for f in (startFrequency, endFrequency)
    0 < f < 62.5e6 || error("The chirp from $startFrequency Hz at $rate Hz/s over $duration s reaches $f Hz, outside 0 to 62.5 MHz")
  end
  return endFrequency
end

"""
    iqModeDAC!(rp::RedPitaya, channel, component, val::Bool)

Switch sine `component` (1 to 3) of `channel` to I/Q mode (`true`): it then outputs
`i·sin(φ) + q·cos(φ)` of its DDS phase `φ`, set with [`iqDAC!`](@ref); amplitude and phase change
together with one register write. Switching keeps the output (amplitude `A` becomes `i = A`,
`q = 0`); switching back needs `q = 0` and `i ≥ 0`. In I/Q mode [`amplitudeDAC!`](@ref) fails.
"""
iqModeDAC!(rp::RedPitaya, channel::Integer, component::Integer, val::Bool) =
  query(rp, string("RP:DAC:CH", Int(channel) - 1, ":COMP", Int(component) - 1, ":IQMode ", val ? "ON" : "OFF"), Bool)
function iqModeDAC(rp::RedPitaya, channel::Integer, component::Integer)
  requireImage(rp, 12)
  return occursin("ON", query(rp, string("RP:DAC:CH", Int(channel) - 1, ":COMP", Int(component) - 1, ":IQMode?")))
end
iqModeDAC!(rpc::RedPitayaCluster, chan::Integer, component::Integer, val::Bool) = iqModeDAC!(boardChannel(rpc, chan)..., component, val)
iqModeDAC(rpc::RedPitayaCluster, chan::Integer, component::Integer) = iqModeDAC(boardChannel(rpc, chan)..., component)

"""
    iqDAC!(rp::RedPitaya, channel, component, i, q)

Set the I/Q weights of sine `component` in volts: the output is `i·sin(φ) + q·cos(φ)`, i.e. an
amplitude of `hypot(i, q)` (at most 1 V) and a phase of `atan(q, i)` relative to the phase set
with [`phaseDAC!`](@ref). Only in I/Q mode, see [`iqModeDAC!`](@ref).
"""
iqDAC!(rp::RedPitaya, channel::Integer, component::Integer, i, q) =
  query(rp, string("RP:DAC:CH", Int(channel) - 1, ":COMP", Int(component) - 1, ":IQ ", Float64(i), ",", Float64(q)), Bool)
function iqDAC(rp::RedPitaya, channel::Integer, component::Integer)
  requireImage(rp, 12)
  reply = query(rp, string("RP:DAC:CH", Int(channel) - 1, ":COMP", Int(component) - 1, ":IQ?"))
  values = parse.(Float64, split(reply, ","))
  length(values) == 2 || error("RP $(rp.host): unexpected reply \"$reply\"")
  return (i = values[1], q = values[2])
end
iqDAC!(rpc::RedPitayaCluster, chan::Integer, component::Integer, i, q) = iqDAC!(boardChannel(rpc, chan)..., component, i, q)
iqDAC(rpc::RedPitayaCluster, chan::Integer, component::Integer) = iqDAC(boardChannel(rpc, chan)..., component)
