export SignalType, SINE, TRIANGLE, SAWTOOTH, DACPerformanceData, DACConfig, ArbitraryWaveform, waveformDAC, waveformDAC!, scaleWaveformDAC!,
amplitudeDAC, amplitudeDAC!, offsetDAC, offsetDAC!, outputLoad, outputLoad!, updateIntervalDAC, updateIntervalDAC!, normalize,
frequencyDAC, frequencyDAC!, phaseDAC, phaseDAC!, signalTypeDAC, signalTypeDAC!,
rampingDAC!, rampingDAC, enableRamping!, enableRamping, enableRampDown, enableRampDown!, RampingState, RampingStatus, rampingStatus, rampDownDone, rampUpDone, startRampDown!,
enableInstantReset!, enableInstantReset, instantResetPinStatus, instantResetTriggered, instantResetForwarding, instantResetForwarding!

"""
    SignalType

Represent the different types of signals the fast DAC can have. Valid values are `SINE`, `TRIANGLE` and `SAWTOOTH`.

See [`waveformDAC`](@ref), [`waveformDAC!`](@ref).
"""
@enum SignalType SINE TRIANGLE SAWTOOTH

"""
    ArbitraryWaveform <: AbstractArray

One period of a waveform for component 4 as a vector of $(_awgBufferSize) `Float32` samples. See [`waveformDAC!`](@ref).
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
    return parseErrorCodes(receive(rp), cmd)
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
    cmd = string("RP:DAC:CH", Int(channel)-1, ":COMP", Int(component)-1, ":AWG?")
    send(rp, cmd)
    read!(rp.dataSocket, samples)
    parseErrorCodes(receive(rp), cmd) || error("RP $(rp.host) refused to send the waveform")
  end
  return ArbitraryWaveform(samples)
end
scpiCommand(::typeof(waveformDAC), channel, component) = string("RP:DAC:CH", Int(channel)-1, ":COMP", Int(component)-1, ":SIGnaltype?")
scpiReturn(::typeof(waveformDAC)) = SignalType
parseReturn(::typeof(waveformDAC), ret) = stringToEnum(SignalType, strip(ret, '\"'))

"""
    waveformDAC!(rp::RedPitaya, channel, component, wave)

Set the waveform of `component` for `channel`. Return `true` if the command was successful.

`wave` is a [`SignalType`](@ref) or its name. For component 4 it can also be one period of samples:
an [`ArbitraryWaveform`](@ref) or a vector of $(_awgBufferSize) values. The output is the waveform
times the amplitude set with [`amplitudeDAC!`](@ref), which starts at 0 for every component and is
kept when the waveform changes. Components 1 to 3 take a new waveform at the next trigger.

The FPGA does not scale component 4: the server writes all samples again when its waveform or
amplitude changes. With the output on, the change is not instantaneous, and old and new samples
are mixed for a short time.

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
  return uploadWaveform!(rp, string("RP:DAC:CH", channel-1, ":COMP3:AWG"), wave)
end
waveformDAC!(rp::RedPitaya, channel::Integer, component::Integer, samples::AbstractVector{<:Real}) =
  waveformDAC!(rp, channel, component, ArbitraryWaveform(convert(Vector{Float32}, samples)))
scpiCommand(::typeof(waveformDAC!), channel, component, wave::SignalType) = string("RP:DAC:CH", Int(channel)-1, ":COMP", Int(component)-1, ":SIGnaltype ", wave)
scpiCommand(::typeof(waveformDAC!), channel, component, wave::AbstractString) = scpiCommand(waveformDAC!, channel, component, stringToEnum(SignalType, wave))
scpiReturn(::typeof(waveformDAC!)) = Bool

"""
    waveformDAC!(rp::RedPitaya, channel, wave)

Deprecated, use `waveformDAC!(rp, channel, 4, wave)` and [`amplitudeDAC!`](@ref). This form sets the
waveform of component 4 and its amplitude to 1, so the samples are in volts. `nothing` sets the
waveform to zero.
"""
function waveformDAC!(rp::RedPitaya, channel::Integer, wave::ArbitraryWaveform)
  Base.depwarn("waveformDAC!(rp, channel, wave) is deprecated, use waveformDAC!(rp, channel, 4, wave) and amplitudeDAC!(rp, channel, 4, amplitude)", :waveformDAC!)
  return uploadWaveform!(rp, string("RP:DAC:CH", channel-1, ":AWG"), wave)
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

normalize(wave::ArbitraryWaveform) = ArbitraryWaveform(wave/maximum(abs.(wave)))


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

@enum RampingState NORMAL DONE UP DOWN
struct RampingStatus
  enableCh1::Union{Bool, Nothing}
  enableCh2::Union{Bool, Nothing}
  stateCh1::Union{RampingState, Nothing}
  stateCh2::Union{RampingState, Nothing}
end

struct DACConfig
  amplitudes::Array{Union{Float64, Nothing}}
  offsets::Array{Union{Float64, Nothing}}
  frequencies::Array{Union{Float64, Nothing}}
  phases::Array{Union{Float64, Nothing}}
  signalTypes::Array{Union{String, Nothing}}
  jumpSharpness::Array{Union{Float64, Nothing}}
  function DACConfig()
    new(Array{Union{Float64, Nothing}}(nothing, 2,4), Array{Union{Float64, Nothing}}(nothing, 2), 
    Array{Union{Float64, Nothing}}(nothing, 2,4), Array{Union{Float64, Nothing}}(nothing, 2,4), 
    Array{Union{String, Nothing}}(nothing, 2), Array{Union{Float64, Nothing}}(nothing, 2))
  end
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
scpiCommand(::typeof(amplitudeDAC), channel, component) = string("RP:DAC:CH", Int(channel)-1, ":COMP", Int(component)-1, ":AMP?")
scpiReturn(::typeof(amplitudeDAC)) = Float64

"""
    amplitudeDAC!(rp::RedPitaya, channel, component, value)

Set the amplitude of composite waveform `component` for `channel`. Return `true` if the command was successful.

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
scpiCommand(::typeof(amplitudeDAC!), channel, component, value) = string("RP:DAC:CH", Int(channel)-1, ":COMP", Int(component)-1, ":AMP ", Float64(value))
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

Needs FPGA image 12 and `CONFIGURATION` mode.
"""
function updateIntervalDAC!(rp::RedPitaya, cycles::Integer)
  requireImage(rp, 12)
  cycles in (1, 2, 4, 8) || throw(ArgumentError("the update interval must be 1, 2, 4 or 8 cycles, not $cycles"))
  return query(rp, string("RP:DAC:INTerval ", cycles), Bool)
end

"""
    updateIntervalDAC(rp::RedPitaya)

Return the clock cycles between two updates of the outputs. See [`updateIntervalDAC!`](@ref).
"""
updateIntervalDAC(rp::RedPitaya) = (requireImage(rp, 12); query(rp, "RP:DAC:INTerval?", Int64))

"""
    outputLoad!(rp::RedPitaya, channel, load)

Tell the server the load at the output of `channel`: `:HighZ` (high impedance, the state after a
connection) or `:Ohm50`. A 50 Ω load halves the voltage of the output, so with `:Ohm50` the server
doubles amplitudes, offsets, I/Q weights, waveforms and sequence values: all of them are then in
volts at the load. The DAC calibration and its limits ([`calibDACLimit!`](@ref)) stay in volts into
high impedance, so a limit of 1 V allows 0.5 V at 50 Ω.

A change sets the outputs of both channels to zero. Only in configuration mode; `:Ohm50` only on
Gen 2 boards.
"""
function outputLoad!(rp::RedPitaya, channel::Integer, load::Symbol)
  load in (:HighZ, :Ohm50) || throw(ArgumentError("load must be :HighZ or :Ohm50, not $load"))
  return query(rp, string("RP:DAC:CH", channel - 1, ":LOAD ", uppercase(string(load))), Bool)
end

"""
    outputLoad(rp::RedPitaya, channel)

Return the load set for the output of `channel`, `:HighZ` or `:Ohm50`. See [`outputLoad!`](@ref).
"""
function outputLoad(rp::RedPitaya, channel::Integer)
  reply = query(rp, string("RP:DAC:CH", channel - 1, ":LOAD?"))
  occursin("HIGHZ", reply) && return :HighZ
  occursin("OHM50", reply) && return :Ohm50
  error("RP $(rp.host): unexpected reply \"$reply\"")
end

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
scpiCommand(::typeof(offsetDAC), channel) = string("RP:DAC:CH", Int(channel)-1, ":OFF?")
scpiReturn(::typeof(offsetDAC)) = Float64
"""
    offsetDAC!(rp::RedPitaya, channel, value)

Set the offset for `channel`. Return `true` if the command was successful.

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
scpiCommand(::typeof(offsetDAC!), channel, value) = string("RP:DAC:CH", Int(channel)-1, ":OFF ", Float64(value))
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
scpiCommand(::typeof(frequencyDAC), channel, component) = string("RP:DAC:CH", Int(channel)-1, ":COMP", Int(component)-1, ":FREQ?")
scpiReturn(::typeof(frequencyDAC)) = Float64
"""
    frequencyDAC!(rp::RedPitaya, channel, component, value)

Set the frequency of composite waveform `component` for `channel`. Return `true` if the command was successful.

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
scpiCommand(::typeof(frequencyDAC!), channel, component, value) = string("RP:DAC:CH", Int(channel)-1, ":COMP", Int(component)-1, ":FREQ ", Float64(value))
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
scpiCommand(::typeof(phaseDAC), channel, component) = string("RP:DAC:CH", Int(channel)-1, ":COMP", Int(component)-1, ":PHA?")
scpiReturn(::typeof(phaseDAC)) = Float64
"""
    phaseDAC!(rp::RedPitaya, channel, component, value)

Set the phase of composite waveform `component` for `channel`. Return `true` if the command was successful.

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
scpiCommand(::typeof(phaseDAC!), channel, component, value) = string("RP:DAC:CH", Int(channel)-1, ":COMP", Int(component)-1, ":PHA ", Float64(value))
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

Configure the DAC of `channel` to ramp for `value` seconds. 
"""
function rampingDAC!(rp::RedPitaya, channel, value)
  command = scpiCommand(rampingDAC!, channel, value)
  return query(rp, command, scpiReturn(rampingDAC!))
end
scpiCommand(::typeof(rampingDAC!), channel, value) = string("RP:DAC:CH", Int(channel)-1, ":RAMP ", Float64(value))
scpiReturn(::typeof(rampingDAC!)) = Bool

function rampingDAC(rp::RedPitaya, channel)
  command = scpiCommand(rampingDAC, channel)
  return query(rp, command, scpiReturn(rampingDAC))
end
scpiCommand(::typeof(rampingDAC), channel) = string("RP:DAC:CH", Int(channel)-1, ":RAMP?")
scpiReturn(::typeof(rampingDAC)) = Float64

function enableRamping!(rp::RedPitaya, channel, value)
  return query(rp, scpiCommand(enableRamping!, channel, value), scpiReturn(enableRamping!))
end
scpiCommand(::typeof(enableRamping!), channel, val::Bool) = scpiCommand(enableRamping!, channel, val ? "ON" : "OFF")
scpiCommand(::typeof(enableRamping!), channel, val::String) = string("RP:DAC:CH", Int(channel)-1, ":RAMPing:ENaBle ", val)
scpiReturn(::typeof(enableRamping!)) = Bool

enableRamping(rp::RedPitaya, channel) = occursin("ON", query(rp, scpiCommand(enableRamping, channel)))
scpiCommand(::typeof(enableRamping), channel) = string("RP:DAC:CH", Int(channel)-1, ":RAMPing:ENaBle?")
scpiReturn(::typeof(enableRamping)) = String
parseReturn(::typeof(enableRamping), ret) = occursin("ON", ret)

function enableRampDown!(rp::RedPitaya, channel, value)
  Base.depwarn("enableRampDown! is deprecated and will potentially be removed in a future relase. Please switch to using startRampDown!", :enableRampDown!)
  return query(rp, scpiCommand(enableRampDown!, channel, value), scpiReturn(enableRampDown!))
end
scpiCommand(::typeof(enableRampDown!), channel, val::Bool) = scpiCommand(enableRampDown!, channel, val ? "ON" : "OFF")
scpiCommand(::typeof(enableRampDown!), channel, val::String) = string("RP:DAC:CH", Int(channel)-1, ":RAMPing:DoWN ", val)
scpiReturn(::typeof(enableRampDown!)) = Bool

function enableRampDown(rp::RedPitaya, channel) 
  Base.depwarn("enableRampDown is deprecated and will potentially be removed in a future release. Please check if your call to enableRampDown is intended and if yes file an issue",:enableRampDown)
  occursin("ON", query(rp, scpiCommand(enableRampDown, channel)))
end
scpiCommand(::typeof(enableRampDown), channel) = string("RP:DAC:CH", Int(channel)-1, ":RAMPing:DoWN?")
scpiReturn(::typeof(enableRampDown)) = String
parseReturn(::typeof(enableRampDown), ret) = occursin("ON", ret)

function startRampDown!(rp::RedPitaya, channel)
  return query(rp, scpiCommand(startRampDown!, channel), scpiReturn(startRampDown!))
end
scpiCommand(::typeof(startRampDown!), channel) = string("RP:DAC:CH", Int(channel)-1, ":RAMPing:DoWN ON")
scpiReturn(::typeof(startRampDown!)) = Bool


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

function rampDownDone(rp::RedPitaya)
  done = false
  status = rampingStatus(rp)
  done = (!status.enableCh1 || status.stateCh1 == DONE) && (!status.enableCh2 || status.stateCh2 == DONE)
end

function rampUpDone(rp::RedPitaya)
  done = false
  status = rampingStatus(rp)
  done = (!status.enableCh1 || status.stateCh1 != UP) && (!status.enableCh2 || status.stateCh2 != UP)
end

"""
    enableInstantReset!(rp::RedPitaya, value)

Arm or disarm the instant reset pin (DIO3_P). `value` can be either "ON", "OFF" or a boolean.
"""
function enableInstantReset!(rp::RedPitaya, value)
  return query(rp, scpiCommand(enableInstantReset!, value), scpiReturn(enableInstantReset!))
end
scpiCommand(::typeof(enableInstantReset!), val::Bool) = scpiCommand(enableInstantReset!, val ? "ON" : "OFF")
scpiCommand(::typeof(enableInstantReset!), val::String) = string("RP:InstantReset:MODe ", val)
scpiReturn(::typeof(enableInstantReset!)) = Bool

"""
    enableInstantReset(rp::RedPitaya)

Query if the instant reset is enabled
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
    instantResetTriggered(rp::RedPitaya)

Returns `true` if the instant reset has been triggered during the running acquisition. Will reset after turning off the master trigger.
"""
instantResetTriggered(rp::RedPitaya) = query(rp, scpiCommand(instantResetTriggered), scpiReturn(instantResetTriggered))
scpiCommand(::typeof(instantResetTriggered)) = "RP:InstantReset:TRIGgered?"
scpiReturn(::typeof(instantResetTriggered)) = Bool

"""
    instantResetForwarding!(rp::RedPitaya, val::Bool)

Pass an instant reset of `rp` on to the next board over the SATA cable (FPGA image 12 and later;
off by default). It needs the trigger propagation of `rp`, and the next board acts on it if its
instant reset is enabled ([`enableInstantReset!`](@ref)).
"""
function instantResetForwarding!(rp::RedPitaya, val::Bool)
  requireImage(rp, 12)
  return query(rp, string("RP:InstantReset:FORward ", val ? "ON" : "OFF"), Bool)
end

"""
    instantResetForwarding(rp::RedPitaya)

Return whether `rp` passes an instant reset on to the next board.
"""
instantResetForwarding(rp::RedPitaya) = (requireImage(rp, 12); occursin("ON", query(rp, "RP:InstantReset:FORward?")))
