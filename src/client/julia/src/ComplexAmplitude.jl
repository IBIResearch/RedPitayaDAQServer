export ComplexAmplitudeMode, OFF, COSINE, complexAmplitudeMode, complexAmplitudeMode!, complexAmplitudeDAC, complexAmplitudeDAC!

# FPGA image 12 and later: complex amplitude of the sine components 1 to 3.

"""
    ComplexAmplitudeMode

`OFF` and `COSINE`, the values of [`complexAmplitudeMode!`](@ref) besides the [`SignalType`](@ref) `SINE`.
"""
@enum ComplexAmplitudeMode OFF COSINE

"""
    complexAmplitudeMode!(rp::RedPitaya, channel, component, reference)

Give sine `component` (1 to 3) of `channel` a complex amplitude `c`, set with
[`complexAmplitudeDAC!`](@ref), in place of the amplitude of [`amplitudeDAC!`](@ref), which fails
then. `reference` defines the output for the phase `φ` of the component:

| `reference` | output |
|:--- |:--- |
| `SINE` | `abs(c) * sin(φ + angle(c))` |
| `COSINE` | `abs(c) * cos(φ + angle(c))` |
| `OFF` or `false` | back to `amplitudeDAC!` |

Amplitude and phase change together with one register write. With `COSINE` and [`phaseDAC!`](@ref)
at 0, `c` is the FFT coefficient of the output: for `N` samples over whole periods the bin is
`N/2 * c`; with `SINE` it is `-im * N/2 * c`.

Switching keeps the output: an amplitude `A` becomes `c = A` with `SINE` and `c = -im * A` with
`COSINE`. Switching off needs an output that `amplitudeDAC!` can give, a sine with phase `φ`;
otherwise set `c` to 0 first.

The server refuses the mode on a channel whose H-bridge is on (`DIOHBridge!`), and the reverse.
The waveform of the component must be `SINE` ([`waveformDAC!`](@ref)) for both references.
"""
function complexAmplitudeMode!(rp::RedPitaya, channel::Integer, component::Integer, reference::Union{SignalType, ComplexAmplitudeMode, Bool})
  reference === false && (reference = OFF)
  reference in (SINE, COSINE, OFF) || throw(ArgumentError("the reference must be SINE, COSINE, OFF or false, not $reference"))
  return query(rp, string("RP:DAC:CH", Int(channel) - 1, ":COMP", Int(component) - 1, ":CAMPlitude:MODe ", reference), Bool)
end

"""
    complexAmplitudeMode(rp::RedPitaya, channel, component)

Return `SINE`, `COSINE` or `OFF`. See [`complexAmplitudeMode!`](@ref).
"""
function complexAmplitudeMode(rp::RedPitaya, channel::Integer, component::Integer)
  requireImage(rp, 12)
  reply = query(rp, string("RP:DAC:CH", Int(channel) - 1, ":COMP", Int(component) - 1, ":CAMPlitude:MODe?"))
  for reference in (SINE, COSINE, OFF)
    strip(reply, '\"') == string(reference) && return reference
  end
  error("RP $(rp.host): unexpected reply \"$reply\"")
end
complexAmplitudeMode!(rpc::RedPitayaCluster, chan::Integer, component::Integer, reference) = complexAmplitudeMode!(boardChannel(rpc, chan)..., component, reference)
complexAmplitudeMode(rpc::RedPitayaCluster, chan::Integer, component::Integer) = complexAmplitudeMode(boardChannel(rpc, chan)..., component)

"""
    complexAmplitudeDAC!(rp::RedPitaya, channel, component, c::Number)

Set the complex amplitude of sine `component` in volts, `abs(c)` at most 1 V. Its angle is relative
to the phase set with [`phaseDAC!`](@ref) and the reference of [`complexAmplitudeMode!`](@ref),
which has to be on.

# Examples
```julia
julia> complexAmplitudeMode!(rp, 1, 1, COSINE);
true

julia> complexAmplitudeDAC!(rp, 1, 1, 0.5 * cis(pi/4)); # 0.5 V, phase +45°
true
```
"""
complexAmplitudeDAC!(rp::RedPitaya, channel::Integer, component::Integer, c::Number) =
  query(rp, string("RP:DAC:CH", Int(channel) - 1, ":COMP", Int(component) - 1, ":CAMPlitude ", Float64(real(c)), ",", Float64(imag(c))), Bool)

"""
    complexAmplitudeDAC(rp::RedPitaya, channel, component)

Return the complex amplitude of sine `component` in volts. See [`complexAmplitudeDAC!`](@ref).
"""
function complexAmplitudeDAC(rp::RedPitaya, channel::Integer, component::Integer)
  requireImage(rp, 12)
  reply = query(rp, string("RP:DAC:CH", Int(channel) - 1, ":COMP", Int(component) - 1, ":CAMPlitude?"))
  values = tryparse.(Float64, split(reply, ","))
  length(values) == 2 && !any(isnothing, values) ||
    error("RP $(rp.host): no complex amplitude (reply \"$reply\"), see complexAmplitudeMode!")
  return complex(values[1], values[2])
end
complexAmplitudeDAC!(rpc::RedPitayaCluster, chan::Integer, component::Integer, c::Number) = complexAmplitudeDAC!(boardChannel(rpc, chan)..., component, c)
complexAmplitudeDAC(rpc::RedPitayaCluster, chan::Integer, component::Integer) = complexAmplitudeDAC(boardChannel(rpc, chan)..., component)
