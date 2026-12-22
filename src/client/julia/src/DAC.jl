export SignalType, SINE, TRIANGLE, SAWTOOTH, DACPerformanceData, ArbitraryWaveform, waveformDAC, waveformDAC!, scaleWaveformDAC!,
amplitudeDAC, amplitudeDAC!, offsetDAC, offsetDAC!, updateIntervalDAC, updateIntervalDAC!, normalize,
frequencyDAC, frequencyDAC!, phaseDAC, phaseDAC!, signalTypeDAC, signalTypeDAC!,
rampingDAC!, rampingDAC, enableRamping!, enableRamping, enableRampDown, enableRampDown!, RampingState, RampingStatus, rampingStatus, rampDownDone, rampUpDone, startRampDown!,
enableInstantReset!, enableInstantReset, instantResetPinStatus, instantResetTriggered, stopOutputs!, outputsStopped, instantResetForwarding, instantResetForwarding!

"""
    SignalType

Represent the different types of signals the fast DAC can have. Valid values are `SINE`, `TRIANGLE` and `SAWTOOTH`.

See [`waveformDAC`](@ref), [`waveformDAC!`](@ref).
"""
@enum SignalType SINE TRIANGLE SAWTOOTH

"""
    ArbitraryWaveform <: AbstractArray

One period of a waveform for component 4 as a vector of $(_awgBufferSize) `Float32` samples between -1 and 1,
which the amplitude of the component multiplies. See [`waveformDAC!`](@ref).
"""
mutable struct ArbitraryWaveform <: AbstractArray{Float32, 1}
  samples::Vector{Float32}
  ArbitraryWaveform(samples::Vector{Float32}) = length(samples) != _awgBufferSize ? error("Unexpected waveform length $(length(samples)), expected $_awgBufferSize") : new(samples)
end
Base.size(wave::ArbitraryWaveform) = size(wave.samples)
Base.IndexStyle(::Type{<:ArbitraryWaveform}) = IndexLinear()
Base.getindex(wave::ArbitraryWaveform, i::Int) = wave.samples[i]
Base.setindex!(wave::ArbitraryWaveform, v, i::Int) = wave.samples[i] = v
ArbitraryWaveform(samples::Vector{T}) where T <: AbstractFloat = ArbitraryWaveform(convert(Vector{Float32}, samples))
ArbitraryWaveform(f::Function, min=0, max=_awgBufferSize) = ArbitraryWaveform([f(x) for x = range(min, max, length = _awgBufferSize)])

function uploadWaveform!(rp::RedPitaya, cmd::String, wave::ArbitraryWaveform)
  lock(rp.lock) do
    send(rp, cmd)
    write(rp.dataSocket, wave.samples)
    return checkReply(rp, cmd, receive(rp))
  end
end

"""
    waveformDAC(rp::RedPitaya, channel, component)

Return the waveform of `component` for `channel`: a [`SignalType`](@ref), or the
[`ArbitraryWaveform`](@ref) if samples were set for component 4.

See [`waveformDAC!`](@ref).

# Examples
```julia
julia> waveformDAC!(rp, 1, 1, SINE);
true

julia> waveformDAC(rp, 1, 1)
SINE
```
"""
function waveformDAC(rp::RedPitaya, channel, component)
  reply = strip(query(rp, scpiCommand(waveformDAC, channel, component)), '\"')
  reply == "ARBITRARY" || return stringToEnum(SignalType, reply)
  samples = Vector{Float32}(undef, _awgBufferSize)
  lock(rp.lock) do
    cmd = string("RP:DAC:CH", channelIndex(channel), ":COMP", componentIndex(component), ":AWG?")
    send(rp, cmd)
    read!(rp.dataSocket, samples)
    checkReply(rp, cmd, receive(rp))
  end
  return ArbitraryWaveform(samples)
end
scpiCommand(::typeof(waveformDAC), channel, component) = string("RP:DAC:CH", channelIndex(channel), ":COMP", componentIndex(component), ":SIGnaltype?")
scpiReturn(::typeof(waveformDAC)) = SignalType
parseReturn(::typeof(waveformDAC), ret) = stringToEnum(SignalType, strip(ret, '\"'))

"""
    waveformDAC!(rp::RedPitaya, channel, component, wave)

Set the waveform of `component` for `channel`. Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.

`wave` is a [`SignalType`](@ref) or its name. For component 4 it can also be one period of samples:
an [`ArbitraryWaveform`](@ref) or a vector of $(_awgBufferSize) values between -1 and 1. The output is the
waveform times the amplitude set with [`amplitudeDAC!`](@ref), which starts at 0 for every component and is
kept when the waveform changes. Only in configuration mode; amplitude, frequency and phase can be
changed while the output runs.

# Examples
```julia
julia> waveformDAC!(rp, 1, 1, SINE);
true

julia> waveformDAC!(rp, 1, 4, ArbitraryWaveform(x -> sin(x)^3, 0, 2pi));
true

julia> amplitudeDAC!(rp, 1, 4, 0.5);
true
```
"""
function waveformDAC!(rp::RedPitaya, channel::Integer, component::Integer, wave::Union{SignalType, AbstractString})
  return query(rp, scpiCommand(waveformDAC!, channel, component, wave), Bool)
end
function waveformDAC!(rp::RedPitaya, channel::Integer, component::Integer, wave::ArbitraryWaveform)
  component == 4 || throw(ArgumentError("only component 4 can play samples, not component $component"))
  return uploadWaveform!(rp, string("RP:DAC:CH", channelIndex(channel), ":COMP3:AWG"), wave)
end
waveformDAC!(rp::RedPitaya, channel::Integer, component::Integer, samples::AbstractVector{<:Real}) =
  waveformDAC!(rp, channel, component, ArbitraryWaveform(convert(Vector{Float32}, samples)))
scpiCommand(::typeof(waveformDAC!), channel, component, wave::SignalType) = string("RP:DAC:CH", channelIndex(channel), ":COMP", componentIndex(component), ":SIGnaltype ", wave)
scpiCommand(::typeof(waveformDAC!), channel, component, wave::AbstractString) = scpiCommand(waveformDAC!, channel, component, stringToEnum(SignalType, wave))
scpiReturn(::typeof(waveformDAC!)) = Bool

"""
    waveformDAC!(rp::RedPitaya, channel, wave)

Deprecated, use `waveformDAC!(rp, channel, 4, wave)` and [`amplitudeDAC!`](@ref). This form sets the
waveform of component 4 and its amplitude to 1, so the samples are in volts (at most 1 V). `nothing` sets the
waveform to zero.
"""
function waveformDAC!(rp::RedPitaya, channel::Integer, wave::ArbitraryWaveform)
  Base.depwarn("waveformDAC!(rp, channel, wave) is deprecated, use waveformDAC!(rp, channel, 4, wave) and amplitudeDAC!(rp, channel, 4, amplitude)", :waveformDAC!)
  return uploadWaveform!(rp, string("RP:DAC:CH", channelIndex(channel), ":AWG"), wave)
end
waveformDAC!(rp::RedPitaya, channel::Integer, samples::Vector{T}) where T <: AbstractFloat = waveformDAC!(rp, channel, ArbitraryWaveform(samples))
waveformDAC!(rp::RedPitaya, channel::Integer, ::Nothing) = waveformDAC!(rp, channel, ArbitraryWaveform(zeros(Float32, _awgBufferSize)))
function waveformDAC!(rp::RedPitaya, channel::Integer, signal::SignalType)
  Base.depwarn("waveformDAC!(rp, channel, signal) is deprecated, use waveformDAC!(rp, channel, 4, signal) and amplitudeDAC!(rp, channel, 4, amplitude)", :waveformDAC!)
  return waveformDAC!(rp, channel, 4, signal) && amplitudeDAC!(rp, channel, 4, 1.0)
end

"""
    scaleWaveformDAC!(rp::RedPitaya, channel::Integer, scale)

Deprecated, use [`amplitudeDAC!`](@ref) with component 4.
"""
function scaleWaveformDAC!(rp::RedPitaya, channel::Integer, scale::Real)
  Base.depwarn("scaleWaveformDAC!(rp, channel, scale) is deprecated, use amplitudeDAC!(rp, channel, 4, scale)", :scaleWaveformDAC!)
  return amplitudeDAC!(rp, channel, 4, scale)
end

"""
    normalize(wave::ArbitraryWaveform)

Return `wave` scaled to a peak of 1.
"""
normalize(wave::ArbitraryWaveform) = ArbitraryWaveform(wave/maximum(abs.(wave)))


"""
    DACPerformanceData

Performance data of a sequence, in steps, at most 255.

# Fields
- `uDeltaControl`: average number of steps that the server had written ahead of the current one
- `uDeltaSet`: average number of steps that passed while the server wrote new ones
- `minDeltaControl`: smallest number of steps ahead since the last performance data
- `maxDeltaSet`: largest number of steps that passed during writing since the last performance data
"""
struct DACPerformanceData
  uDeltaControl::UInt8
  uDeltaSet::UInt8
  minDeltaControl::UInt8
  maxDeltaSet::UInt8
end

function readDACPerformanceData(rp::RedPitaya)
  perf = read!(rp.dataSocket, Array{UInt8}(undef, 4))
  return DACPerformanceData(perf[1], perf[2], perf[3], perf[4])
end

"""
    RampingState

State of the ramp of an output: `NORMAL` (full output), `DONE` (ramped down), `UP` or `DOWN` (ramp running).
"""
@enum RampingState NORMAL DONE UP DOWN
"""
    RampingStatus

Ramps of both outputs, see [`rampingStatus`](@ref).

# Fields
- `enableCh1`, `enableCh2`: whether ramping is enabled
- `stateCh1`, `stateCh2`: [`RampingState`](@ref)
"""
struct RampingStatus
  enableCh1::Union{Bool, Nothing}
  enableCh2::Union{Bool, Nothing}
  stateCh1::Union{RampingState, Nothing}
  stateCh2::Union{RampingState, Nothing}
end

"""
    amplitudeDAC(rp::RedPitaya, channel, component)

Return the amplitude of composite waveform `component` for `channel`.

See [`amplitudeDAC!`](@ref).

# Examples
```julia
julia> amplitudeDAC!(rp, 1, 1, 0.5);
true

julia> amplitudeDAC(rp, 1, 1)
0.5
```
"""
function amplitudeDAC(rp::RedPitaya, channel, component)
  command = scpiCommand(amplitudeDAC, channel, component)
  return query(rp, command, Float64)
end
scpiCommand(::typeof(amplitudeDAC), channel, component) = string("RP:DAC:CH", channelIndex(channel), ":COMP", componentIndex(component), ":AMP?")
scpiReturn(::typeof(amplitudeDAC)) = Float64

"""
    amplitudeDAC!(rp::RedPitaya, channel, component, value)

Set the amplitude of composite waveform `component` for `channel`. Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.

See [`amplitudeDAC`](@ref).

# Examples
```julia
julia> amplitudeDAC!(rp, 1, 1, 0.5);
true

julia> amplitudeDAC(rp, 1, 1)
0.5
```
"""
function amplitudeDAC!(rp::RedPitaya, channel, component, value)
  command = scpiCommand(amplitudeDAC!, channel, component, value)
  return query(rp, command, Bool)
end
scpiCommand(::typeof(amplitudeDAC!), channel, component, value) = string("RP:DAC:CH", channelIndex(channel), ":COMP", componentIndex(component), ":AMP ", Float64(value))
scpiReturn(::typeof(amplitudeDAC!)) = Bool

"""
    updateIntervalDAC!(rp::RedPitaya, cycles)

Update both outputs only every `cycles` clock cycles of 8 ns: 1 (the default), 2, 4 or 8, i.e. at
125, 62.5, 31.25 or 15.625 MS/s. Between the updates the outputs hold their values.

The data lines to the DAC are shared by both outputs, and their switching disturbs the outputs.
With large signals of the same frequency on both outputs this adds a 2nd harmonic, which a longer
interval reduces. The cost is stronger images at multiples of the update rate and a lower
bandwidth: the interval should be much shorter than the period of the signal. With one active
output or small signals the lines switch rarely anyway.

Only in `CONFIGURATION` mode.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
function updateIntervalDAC!(rp::RedPitaya, cycles::Integer)
  return query(rp, scpiCommand(updateIntervalDAC!, cycles), scpiReturn(updateIntervalDAC!))
end
function scpiCommand(::typeof(updateIntervalDAC!), cycles::Integer)
  cycles in (1, 2, 4, 8) || throw(ArgumentError("the update interval must be 1, 2, 4 or 8 cycles, not $cycles"))
  return string("RP:DAC:INTerval ", cycles)
end
scpiReturn(::typeof(updateIntervalDAC!)) = Bool

"""
    updateIntervalDAC(rp::RedPitaya)

Return the clock cycles between two updates of the outputs. See [`updateIntervalDAC!`](@ref).
"""
updateIntervalDAC(rp::RedPitaya) = query(rp, "RP:DAC:INTerval?", Int64)

"""
    offsetDAC(rp::RedPitaya, channel)

Return the offset for `channel`.

See [`offsetDAC!`](@ref).

# Examples
```julia
julia> offsetDAC!(rp, 1, 0.2);
true

julia> offsetDAC(rp, 1)
0.2
```
"""
function offsetDAC(rp::RedPitaya, channel)
  command = scpiCommand(offsetDAC, channel)
  return query(rp, command, Float64)
end
scpiCommand(::typeof(offsetDAC), channel) = string("RP:DAC:CH", channelIndex(channel), ":OFF?")
scpiReturn(::typeof(offsetDAC)) = Float64
"""
    offsetDAC!(rp::RedPitaya, channel, value)

Set the offset for `channel`. Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.

See [`offsetDAC`](@ref).

# Examples
```julia
julia> offsetDAC!(rp, 1, 0.2);
true

julia> offsetDAC(rp, 1)
0.2
```
"""
function offsetDAC!(rp::RedPitaya, channel, value)
  command = scpiCommand(offsetDAC!, channel, value)
  return query(rp, command, Bool)
end
scpiCommand(::typeof(offsetDAC!), channel, value) = string("RP:DAC:CH", channelIndex(channel), ":OFF ", Float64(value))
scpiReturn(::typeof(offsetDAC!)) = Bool

"""
    frequencyDAC(rp::RedPitaya, channel, component)

Return the frequency of composite waveform `component` for `channel`.

See [`frequencyDAC!`](@ref).

# Examples
```julia
julia> frequencyDAC!(rp, 1, 1, 2400);
true

julia> frequencyDAC(rp, 1, 1)
2400
```
"""
function frequencyDAC(rp::RedPitaya, channel, component)
  command = scpiCommand(frequencyDAC, channel, component)
  return query(rp, command, Float64)
end
scpiCommand(::typeof(frequencyDAC), channel, component) = string("RP:DAC:CH", channelIndex(channel), ":COMP", componentIndex(component), ":FREQ?")
scpiReturn(::typeof(frequencyDAC)) = Float64
"""
    frequencyDAC!(rp::RedPitaya, channel, component, value)

Set the frequency of composite waveform `component` for `channel`. Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.

See [`frequencyDAC`](@ref).

# Examples
```julia
julia> frequencyDAC!(rp, 1, 1, 2400);
true

julia> frequencyDAC(rp, 1, 1)
2400
```
"""
function frequencyDAC!(rp::RedPitaya, channel, component, value)
  command = scpiCommand(frequencyDAC!, channel, component, value)
  return query(rp, command, Bool)
end
scpiCommand(::typeof(frequencyDAC!), channel, component, value) = string("RP:DAC:CH", channelIndex(channel), ":COMP", componentIndex(component), ":FREQ ", Float64(value))
scpiReturn(::typeof(frequencyDAC!)) = Bool

"""
    phaseDAC(rp::RedPitaya, channel, component)

Return the phase of composite waveform `component` for `channel`.

See [`phaseDAC!`](@ref).

# Examples
```julia
julia> phaseDAC!(rp, 1, 1, 0.0);
true

julia> phaseDAC(rp, 1, 0.0)
0.0
```
"""
function phaseDAC(rp::RedPitaya, channel, component)
  command = scpiCommand(phaseDAC, channel, component)
  return query(rp, command, scpiReturn(phaseDAC))
end
scpiCommand(::typeof(phaseDAC), channel, component) = string("RP:DAC:CH", channelIndex(channel), ":COMP", componentIndex(component), ":PHA?")
scpiReturn(::typeof(phaseDAC)) = Float64
"""
    phaseDAC!(rp::RedPitaya, channel, component, value)

Set the phase of composite waveform `component` for `channel`. Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.

See [`phaseDAC`](@ref).

# Examples
```julia
julia> phaseDAC!(rp, 1, 1, 0.0);
true

julia> phaseDAC(rp, 1, 0.0)
0.0
```
"""
function phaseDAC!(rp::RedPitaya, channel, component, value)
  command = scpiCommand(phaseDAC!, channel, component, value)
  return query(rp, command, Bool)
end
scpiCommand(::typeof(phaseDAC!), channel, component, value) = string("RP:DAC:CH", channelIndex(channel), ":COMP", componentIndex(component), ":PHA ", Float64(value))
scpiReturn(::typeof(phaseDAC!)) = Bool 

"""
    signalTypeDAC(rp::RedPitaya, channel, component)

Deprecated, use [`waveformDAC`](@ref).
"""
function signalTypeDAC(rp::RedPitaya, channel, component)
  Base.depwarn("signalTypeDAC is deprecated, use waveformDAC", :signalTypeDAC)
  return waveformDAC(rp, channel, component)
end
scpiCommand(::typeof(signalTypeDAC), args...) = scpiCommand(waveformDAC, args...)
scpiReturn(::typeof(signalTypeDAC)) = scpiReturn(waveformDAC)
parseReturn(::typeof(signalTypeDAC), ret) = parseReturn(waveformDAC, ret)

"""
    signalTypeDAC!(rp::RedPitaya, channel, component, value)

Deprecated, use [`waveformDAC!`](@ref).
"""
function signalTypeDAC!(rp::RedPitaya, channel, component, sigType)
  Base.depwarn("signalTypeDAC! is deprecated, use waveformDAC!", :signalTypeDAC!)
  return waveformDAC!(rp, channel, component, sigType)
end
scpiCommand(::typeof(signalTypeDAC!), args...) = scpiCommand(waveformDAC!, args...)
scpiReturn(::typeof(signalTypeDAC!)) = scpiReturn(waveformDAC!)

"""
    rampingDAC!(rp::RedPitaya, channel, value)

Set the duration of the ramps of `channel` to `value` seconds. [`enableRamping!`](@ref) switches them on.

Warns if the ramp is longer than 3 s. A server that crashed is started again after 4 s and switches the
trigger off, which cuts off a ramp-down that still runs. A new connection waits 3.5 s for a ramp-down and
is refused then.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
function rampingDAC!(rp::RedPitaya, channel, value)
  warnLongRamp(rampingDAC!, channel, value)
  command = scpiCommand(rampingDAC!, channel, value)
  return query(rp, command, scpiReturn(rampingDAC!))
end
scpiCommand(::typeof(rampingDAC!), channel, value) = string("RP:DAC:CH", channelIndex(channel), ":RAMP ", Float64(value))
scpiReturn(::typeof(rampingDAC!)) = Bool

# Must stay below respawn_delay in scripts/daq_server_scpi (after a crash the ramp-down starts when the
# watchdog expires, 0.1 s later) and below SESSION_END_TIMEOUT_MS of the server.
const _longestRamp = 3.0
warnLongRamp(f, args...) = nothing
function warnLongRamp(::typeof(rampingDAC!), channel, value)
  if value > _longestRamp
    @warn "Channel $channel: a ramp of $value s is longer than $_longestRamp s. After a crash of the server its ramp-down is cut off by the restart, and a new connection during the ramp-down is refused."
  end
  return nothing
end

"""
    rampingDAC(rp::RedPitaya, channel)

Return the duration of the ramps of `channel` in seconds. See [`rampingDAC!`](@ref).
"""
function rampingDAC(rp::RedPitaya, channel)
  command = scpiCommand(rampingDAC, channel)
  return query(rp, command, scpiReturn(rampingDAC))
end
scpiCommand(::typeof(rampingDAC), channel) = string("RP:DAC:CH", channelIndex(channel), ":RAMP?")
scpiReturn(::typeof(rampingDAC)) = Float64

"""
    enableRamping!(rp::RedPitaya, channel, value::Bool)

Enable or disable ramping for `channel`. With ramping, the output rises from zero when the trigger goes on,
and falls to zero when it is stopped by [`stopOutputsAndTrigger!`](@ref), [`stopOutputs!`](@ref) or the end of a
sequence. Only in `CONFIGURATION` mode. [`rampingDAC!`](@ref) sets the duration.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
function enableRamping!(rp::RedPitaya, channel, value)
  return query(rp, scpiCommand(enableRamping!, channel, value), scpiReturn(enableRamping!))
end
scpiCommand(::typeof(enableRamping!), channel, val::Bool) = scpiCommand(enableRamping!, channel, val ? "ON" : "OFF")
scpiCommand(::typeof(enableRamping!), channel, val::String) = string("RP:DAC:CH", channelIndex(channel), ":RAMPing:ENaBle ", val)
scpiReturn(::typeof(enableRamping!)) = Bool

"""
    enableRamping(rp::RedPitaya, channel)

Return whether ramping is enabled for `channel`. See [`enableRamping!`](@ref).
"""
enableRamping(rp::RedPitaya, channel) = occursin("ON", query(rp, scpiCommand(enableRamping, channel)))
scpiCommand(::typeof(enableRamping), channel) = string("RP:DAC:CH", channelIndex(channel), ":RAMPing:ENaBle?")
scpiReturn(::typeof(enableRamping)) = String
parseReturn(::typeof(enableRamping), ret) = occursin("ON", ret)

"""
    enableRampDown!(rp::RedPitaya, channel, value)

Deprecated, use [`startRampDown!`](@ref).
"""
function enableRampDown!(rp::RedPitaya, channel, value)
  Base.depwarn("enableRampDown! is deprecated and will potentially be removed in a future relase. Please switch to using startRampDown!", :enableRampDown!)
  return query(rp, scpiCommand(enableRampDown!, channel, value), scpiReturn(enableRampDown!))
end
scpiCommand(::typeof(enableRampDown!), channel, val::Bool) = scpiCommand(enableRampDown!, channel, val ? "ON" : "OFF")
scpiCommand(::typeof(enableRampDown!), channel, val::String) = string("RP:DAC:CH", channelIndex(channel), ":RAMPing:DoWN ", val)
scpiReturn(::typeof(enableRampDown!)) = Bool

"""
    enableRampDown(rp::RedPitaya, channel)

Deprecated, use [`rampingStatus`](@ref).
"""
function enableRampDown(rp::RedPitaya, channel) 
  Base.depwarn("enableRampDown is deprecated and will potentially be removed in a future release. Please check if your call to enableRampDown is intended and if yes file an issue",:enableRampDown)
  occursin("ON", query(rp, scpiCommand(enableRampDown, channel)))
end
scpiCommand(::typeof(enableRampDown), channel) = string("RP:DAC:CH", channelIndex(channel), ":RAMPing:DoWN?")
scpiReturn(::typeof(enableRampDown)) = String
parseReturn(::typeof(enableRampDown), ret) = occursin("ON", ret)

"""
    startRampDown!(rp::RedPitaya, channel)

Start the ramp down of `channel` while the trigger is on; the other outputs and the recording go on. Needs
[`enableRamping!`](@ref) for the channel. Not in `CONFIGURATION` mode. [`rampDownDone`](@ref) tells when the
ramp has ended.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
function startRampDown!(rp::RedPitaya, channel)
  return query(rp, scpiCommand(startRampDown!, channel), scpiReturn(startRampDown!))
end
scpiCommand(::typeof(startRampDown!), channel) = string("RP:DAC:CH", channelIndex(channel), ":RAMPing:DoWN ON")
scpiReturn(::typeof(startRampDown!)) = Bool


"""
    rampingStatus(rp::RedPitaya)

Return the state of the ramps of both outputs as [`RampingStatus`](@ref).
"""
function rampingStatus(rp::RedPitaya)
  status = query(rp, scpiCommand(rampingStatus), scpiReturn(rampingStatus))
  result = RampingStatus(status & 1, (status >> 4) & 1,
      RampingState((status >> 1) & 0x7), RampingState((status >> 5) & 0x7))
  return result
end
scpiCommand(::typeof(rampingStatus)) = "RP:DAC:RAMPing:STATus?"
scpiReturn(::typeof(rampingStatus)) = UInt8
function parseReturn(::typeof(rampingStatus), ret)
  status = parse(UInt8, ret)
  result = RampingStatus(status & 1, (status >> 4) & 1,
      RampingState((status >> 1) & 0x7), RampingState((status >> 5) & 0x7))
  return result
end

"""
    rampDownDone(rp::RedPitaya)

Return whether all outputs with ramping enabled have ramped down; `true` if there are none.
"""
function rampDownDone(rp::RedPitaya)
  done = false
  status = rampingStatus(rp)
  done = (!status.enableCh1 || status.stateCh1 == DONE) && (!status.enableCh2 || status.stateCh2 == DONE)
end

"""
    rampUpDone(rp::RedPitaya)

Return whether no output with ramping enabled is ramping up; `true` if there are none.
"""
function rampUpDone(rp::RedPitaya)
  done = false
  status = rampingStatus(rp)
  done = (!status.enableCh1 || status.stateCh1 != UP) && (!status.enableCh2 || status.stateCh2 != UP)
end

"""
    enableInstantReset!(rp::RedPitaya, value)

Arm or disarm the instant reset pin (DIO3_P). `value` can be either "ON", "OFF" or a boolean.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
function enableInstantReset!(rp::RedPitaya, value)
  return query(rp, scpiCommand(enableInstantReset!, value), scpiReturn(enableInstantReset!))
end
scpiCommand(::typeof(enableInstantReset!), val::Bool) = scpiCommand(enableInstantReset!, val ? "ON" : "OFF")
scpiCommand(::typeof(enableInstantReset!), val::String) = string("RP:InstantReset:MODe ", val)
scpiReturn(::typeof(enableInstantReset!)) = Bool

"""
    enableInstantReset(rp::RedPitaya)

Return whether the instant reset is enabled. See [`enableInstantReset!`](@ref).
"""
enableInstantReset(rp::RedPitaya) = occursin("ON", query(rp, scpiCommand(enableInstantReset)))
scpiCommand(::typeof(enableInstantReset)) = "RP:InstantReset:MODe?"
scpiReturn(::typeof(enableInstantReset)) = String
parseReturn(::typeof(enableInstantReset), ret) = occursin("ON", ret)

"""
    instantResetPinStatus(rp::RedPitaya)

Returns the current state of the instant reset pin DIO3_P.
"""
instantResetPinStatus(rp::RedPitaya) = query(rp, scpiCommand(instantResetPinStatus), scpiReturn(instantResetPinStatus))
scpiCommand(::typeof(instantResetPinStatus)) = "RP:InstantReset:STATus?"
scpiReturn(::typeof(instantResetPinStatus)) = Bool

"""
    stopOutputs!(rp::RedPitaya)

Stop the outputs of `rp` like the instant reset at `DIO3_P`, also when the instant reset is not
enabled: channels with ramping enabled ramp down, the others and the slow outputs stop at once. The
outputs stay off until the master trigger goes off; the recording goes on. Returns at once, see
[`rampDownDone`](@ref) to wait for the ramp and [`stopOutputsAndTrigger!`](@ref) to also end the recording.
With [`instantResetForwarding!`](@ref), the boards behind `rp` in the SATA chain stop as well. Works in
every server mode.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
function stopOutputs!(rp::RedPitaya)
  return query(rp, scpiCommand(stopOutputs!), scpiReturn(stopOutputs!))
end
scpiCommand(::typeof(stopOutputs!)) = "RP:DAC:STOP"
scpiReturn(::typeof(stopOutputs!)) = Bool

"""
    outputsStopped(rp::RedPitaya)

Return `true` while the outputs of `rp` are stopped by [`stopOutputs!`](@ref), the instant reset or
the watchdog. It becomes `false` when the master trigger goes off.
"""
outputsStopped(rp::RedPitaya) = query(rp, scpiCommand(outputsStopped), scpiReturn(outputsStopped))
scpiCommand(::typeof(outputsStopped)) = "RP:InstantReset:TRIGgered?"
scpiReturn(::typeof(outputsStopped)) = Bool

"""
    instantResetTriggered(rp)

Deprecated, use [`outputsStopped`](@ref).
"""
function instantResetTriggered(rpu)
  Base.depwarn("instantResetTriggered is deprecated, use outputsStopped", :instantResetTriggered)
  return outputsStopped(rpu)
end

"""
    instantResetForwarding!(rp::RedPitaya, val::Bool)

Pass an instant reset of `rp` on to the next board over the SATA cable (off by default), and also the stop by the watchdog when the server of `rp` does not run. It needs the trigger propagation of `rp`, and the next board acts on it if its
instant reset is enabled ([`enableInstantReset!`](@ref)).

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
function instantResetForwarding!(rp::RedPitaya, val::Bool)
  return query(rp, string("RP:InstantReset:FORward ", val ? "ON" : "OFF"), Bool)
end

"""
    instantResetForwarding(rp::RedPitaya)

Return whether `rp` passes an instant reset on to the next board.
"""
instantResetForwarding(rp::RedPitaya) = occursin("ON", query(rp, "RP:InstantReset:FORward?"))
