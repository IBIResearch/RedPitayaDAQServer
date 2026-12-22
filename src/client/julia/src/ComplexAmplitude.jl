export ComplexAmplitudeMode, COSINE, complexAmplitudeMode, complexAmplitudeMode!, complexAmplitudeDAC, complexAmplitudeDAC!

# Complex amplitude of the sine components 1 to 3.

"""
    ComplexAmplitudeMode

`COSINE`, the reference of [`complexAmplitudeMode!`](@ref) besides the [`SignalType`](@ref) `SINE`.
"""
@enum ComplexAmplitudeMode COSINE

"""
    complexAmplitudeMode!(rp::RedPitaya, channel, component, reference)

Give sine `component` (1 to 3) of `channel` a complex amplitude `c`, set with
[`complexAmplitudeDAC!`](@ref). It replaces the amplitude and the phase of the component, so
[`amplitudeDAC!`](@ref) and [`phaseDAC!`](@ref) fail then. `reference` defines the output at the
frequency `f`, with the time `t` since the start of the waveform:

| `reference` | output |
|:--- |:--- |
| `SINE` | `abs(c) * sin(2pi * f * t + angle(c))` |
| `COSINE` | `abs(c) * cos(2pi * f * t + angle(c))` |
| `false` | back to `amplitudeDAC!` and `phaseDAC!` |

Amplitude and phase change together with one register write. With `COSINE`, `c` is the FFT
coefficient of the output: for `N` samples over whole periods the bin is `N/2 * c`; with `SINE` it
is `-im * N/2 * c`.

Only in configuration mode. Switching keeps the signal: an amplitude `A` and a phase `p` become
`c = A * cis(p)` with `SINE` and `c = -im * A * cis(p)` with `COSINE`, and the reverse for `false`. An
amplitude of 0 has no phase, so the phase is 0 afterwards. [`amplitudeDAC`](@ref) and
[`phaseDAC`](@ref) return the values the component would have with `false`.

The server refuses the mode on a channel whose H-bridge is on (`DIOHBridge!`), and the reverse.
The waveform of the component must be `SINE` ([`waveformDAC!`](@ref)) for both references.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
function complexAmplitudeMode!(rp::RedPitaya, channel::Integer, component::Integer, reference::Union{SignalType, ComplexAmplitudeMode, Bool})
  return query(rp, scpiCommand(complexAmplitudeMode!, channel, component, reference), scpiReturn(complexAmplitudeMode!))
end
function scpiCommand(::typeof(complexAmplitudeMode!), channel::Integer, component::Integer, reference::Union{SignalType, ComplexAmplitudeMode, Bool})
  reference in (SINE, COSINE, false) || throw(ArgumentError("the reference must be SINE, COSINE or false, not $reference"))
  return string("RP:DAC:CH", channelIndex(channel), ":COMP", componentIndex(component), ":CAMPlitude:MODe ", reference == false ? "OFF" : reference)
end
scpiReturn(::typeof(complexAmplitudeMode!)) = Bool

"""
    complexAmplitudeMode(rp::RedPitaya, channel, component)

Return `SINE`, `COSINE` or, without a complex amplitude, `false`. See [`complexAmplitudeMode!`](@ref).
"""
function complexAmplitudeMode(rp::RedPitaya, channel::Integer, component::Integer)
  reply = query(rp, string("RP:DAC:CH", channelIndex(channel), ":COMP", componentIndex(component), ":CAMPlitude:MODe?"))
  strip(reply, '\"') == "OFF" && return false
  for reference in (SINE, COSINE)
    strip(reply, '\"') == string(reference) && return reference
  end
  error("RP $(rp.host): unexpected reply \"$reply\"")
end
complexAmplitudeMode!(rpc::RedPitayaCluster, chan::Integer, component::Integer, reference) = complexAmplitudeMode!(boardChannel(rpc, chan)..., component, reference)
complexAmplitudeMode(rpc::RedPitayaCluster, chan::Integer, component::Integer) = complexAmplitudeMode(boardChannel(rpc, chan)..., component)

"""
    complexAmplitudeDAC!(rp::RedPitaya, channel, component, c::Number)

Set the complex amplitude of sine `component` in volts, `abs(c)` at most 1 V. The reference of its
angle is set with [`complexAmplitudeMode!`](@ref), which has to be on. To update several components or
channels with one exchange over the network, use a [`ScpiBatch`](@ref).

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.

# Examples
```julia
julia> complexAmplitudeMode!(rp, 1, 1, COSINE);
true

julia> complexAmplitudeDAC!(rp, 1, 1, 0.5 * cis(pi/4)); # 0.5 V, phase +45°
true
```
"""
complexAmplitudeDAC!(rp::RedPitaya, channel::Integer, component::Integer, c::Number) =
  query(rp, scpiCommand(complexAmplitudeDAC!, channel, component, c), scpiReturn(complexAmplitudeDAC!))
scpiCommand(::typeof(complexAmplitudeDAC!), channel::Integer, component::Integer, c::Number) =
  string("RP:DAC:CH", channelIndex(channel), ":COMP", componentIndex(component), ":CAMPlitude ", Float64(real(c)), ",", Float64(imag(c)))
scpiReturn(::typeof(complexAmplitudeDAC!)) = Bool

"""
    complexAmplitudeDAC(rp::RedPitaya, channel, component)

Return the complex amplitude of sine `component` in volts. See [`complexAmplitudeDAC!`](@ref).
"""
function complexAmplitudeDAC(rp::RedPitaya, channel::Integer, component::Integer)
  reply = query(rp, string("RP:DAC:CH", channelIndex(channel), ":COMP", componentIndex(component), ":CAMPlitude?"))
  values = tryparse.(Float64, split(reply, ","))
  length(values) == 2 && !any(isnothing, values) ||
    error("RP $(rp.host): no complex amplitude (reply \"$reply\"), see complexAmplitudeMode!")
  return complex(values[1], values[2])
end
complexAmplitudeDAC!(rpc::RedPitayaCluster, chan::Integer, component::Integer, c::Number) = complexAmplitudeDAC!(boardChannel(rpc, chan)..., component, c)
complexAmplitudeDAC(rpc::RedPitayaCluster, chan::Integer, component::Integer) = complexAmplitudeDAC(boardChannel(rpc, chan)..., component)

for op in [:complexAmplitudeMode!, :complexAmplitudeDAC!]
  @eval begin
    batchIndices(::typeof($op), rpc::RedPitayaCluster, chan, component, value) = [boardIndex(rpc, chan)]
    batchTransformArgs(::typeof($op), rpc::RedPitayaCluster, idx, chan, component, value) = (mod1(chan, 2), component, value)
  end
end
