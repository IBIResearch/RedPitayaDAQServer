export seqChan, seqChan!, samplesPerStep, samplesPerStep!, stepsPerFrame!, AbstractSequence, SimpleSequence, sequence!, clearSequence!, clearTx!, HoldBorderRampingSequence, StartUpSequence, SequenceLUT, seqTiming

"""
  seqChan(rp::RedPitaya)

Return the number of sequence channel.
"""
seqChan(rp::RedPitaya) = query(rp, scpiCommand(seqChan), scpiReturn(seqChan))
scpiCommand(::typeof(seqChan)) = "RP:DAC:SEQ:CHan?"
scpiReturn(::typeof(seqChan)) = Int64

"""
    seqChan!(rp::RedPitaya, value)

Set the number of sequence channel. Valid values are between `1` and `6`. Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.

[`sequence!`](@ref) sets it to the number of rows of the sequence, so programs do not need this function.
"""
function seqChan!(rp::RedPitaya, value)
  if value <= 0 || value > 6
    error("Num sequence channels needs to be between 1 and 6!")
  end
  return query(rp, scpiCommand(seqChan!, value), scpiReturn(seqChan!))
end
scpiCommand(::typeof(seqChan!), value) = string("RP:DAC:SEQ:CHan ", Int64(value))
scpiReturn(::typeof(seqChan!)) =  Bool

"""
    samplesPerStep(rp::RedPitaya)

Return the number of samples per sequence step.
"""
samplesPerStep(rp::RedPitaya) = query(rp, scpiCommand(samplesPerStep), scpiReturn(samplesPerStep))
scpiCommand(::typeof(samplesPerStep)) = "RP:DAC:SEQ:SAMP?"
scpiReturn(::typeof(samplesPerStep)) = Int64

"""
    samplesPerStep!(rp::RedPitaya, value::Integer)

Set the number of samples per sequence step. Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command. A change of the
[`decimation!`](@ref) keeps this number, so the duration of a step changes with it.
"""
function samplesPerStep!(rp::RedPitaya, value::Integer)
  return query(rp, scpiCommand(samplesPerStep!, value), scpiReturn(samplesPerStep!))
end
scpiCommand(::typeof(samplesPerStep!), value) = string("RP:DAC:SEQ:SAMP ", value)
scpiReturn(::typeof(samplesPerStep!)) = Bool

"""
    stepsPerFrame!(rp::RedPitaya, stepsPerFrame)

Set the number of samples per steps s.t. `stepsPerFrame` sequence steps in a frame.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.

See [`samplesPerPeriod!`](@ref), [`periodsPerFrame!`](@ref), [`samplesPerStep!`](@ref).
"""
function stepsPerFrame!(rp::RedPitaya, stepsPerFrame)
  samplesPerFrame = rp.periodsPerFrame * rp.samplesPerPeriod
  samplesPerStep = div(samplesPerFrame, stepsPerFrame)
  return samplesPerStep!(rp, samplesPerStep)
end

"""
    setSequence!(rp::RedPitaya)

Instruct the server to set the current configured sequence for the next acquisition.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
setSequence!(rp::RedPitaya) = query(rp, scpiCommand(setSequence!), scpiReturn(setSequence!))
scpiCommand(::typeof(setSequence!)) = "RP:DAC:SEQ:SET"
scpiReturn(::typeof(setSequence!)) = Bool

"""
    clearSequence!(rp::RedPitaya)

Instruct the server to remove all sequences from its list. Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
clearSequence!(rp::RedPitaya) = query(rp, scpiCommand(clearSequence!), scpiReturn(clearSequence!))
scpiCommand(::typeof(clearSequence!)) = "RP:DAC:SEQ:CLEAR"
scpiReturn(::typeof(clearSequence!)) = Bool

"""
    clearTx!(rp::RedPitaya)

Set everything that `rp` can output to zero: the amplitudes of all components (also complex ones), the
offsets and the slow outputs; the sequence is removed. Frequencies, phases, waveforms, chirps and the
ramping settings stay. Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.

Only in `CONFIGURATION` mode, in which the trigger is off. To stop a running output, call
[`stopOutputsAndTrigger!`](@ref) first, which ramps down.
"""
clearTx!(rp::RedPitaya) = query(rp, scpiCommand(clearTx!), scpiReturn(clearTx!))
scpiCommand(::typeof(clearTx!)) = "RP:DAC:CLEar"
scpiReturn(::typeof(clearTx!)) = Bool

"""
    SequenceLUT(values, repetitions)

Table of a sequence: `values` has a row per output and a column per step, played `repetitions` times.
"""
struct SequenceLUT
  values::Array{Float32}
  repetitions::Int
  function SequenceLUT(values::Array{Float32}, repetitions)
    if repetitions < 0
      throw(ArgumentError("Number of repetitions cannot be a negative number"))
    end
    return new(values, repetitions)
  end
end
values(seq::SequenceLUT) = seq.values
repetitions(seq::SequenceLUT) = seq.repetitions
length(seq::SequenceLUT) = seq.repetitions * size(seq.values, 2)

"""
    AbstractSequence

Abstract struct of client-side representation of a sequence.
"""
abstract type AbstractSequence end

"""
    SimpleSequence(lut, repetitions, enable=nothing, resync=nothing)

Sequence that plays the steps of `lut`, without ramps. See [`sequence!`](@ref).

# Arguments
- `lut`: matrix with a row per output and a column per step, or a vector for `OUT1` only
- `repetitions`: how often the sequence is played
- `enable`: matrix of `Bool` in the size of `lut`; `false` switches the output off in this step
- `resync`: matrix of `Bool` in the size of `lut`; `true` restarts the waveforms of a fast output in this step
"""
struct SimpleSequence <: AbstractSequence
  lut::SequenceLUT
  enable::Union{Matrix{Bool}, Nothing}
  resync::Union{Matrix{Bool}, Nothing}
  function SimpleSequence(lut::Matrix{Float32}, repetitions::Integer, enable::Union{Matrix{Bool}, Nothing}=nothing, resync::Union{Matrix{Bool}, Nothing} = nothing)
    if !isnothing(enable) && size(lut) != size(enable)
      throw(DimensionMismatch("Size of enable LUT does not match size of value LUT"))
    end
    return new(SequenceLUT(lut, repetitions), enable, resync)
  end
end
SimpleSequence(lut::Array{T}, repetitions::Integer, args...) where T <: Real = SimpleSequence(map(Float32, lut), repetitions, args...)
SimpleSequence(lut::Vector{T}, repetitions::Integer, args...) where T <: Real = SimpleSequence(reshape(lut, 1, :), repetitions, args...)

enableLUT(seq::SimpleSequence) = seq.enable
resyncLUT(seq::SimpleSequence) = seq.resync
valueLUT(seq::SimpleSequence) = seq.lut
rampUpLUT(seq::SimpleSequence) = nothing
rampDownLUT(seq::SimpleSequence) = nothing

abstract type RampingSequence <: AbstractSequence end

function timePerStep(rp::RedPitaya)
  dec = decimation(rp)
  perStep = samplesPerStep(rp)
  return perStep/(125e6/dec)
end

"""
    HoldBorderRampingSequence(lut, repetitions, rampingSteps, enable=nothing)

Sequence with steps for the ramps: the first step of `lut` is held for `rampingSteps` steps before the
sequence, the last one for `rampingSteps` steps after it. The other arguments are those of
[`SimpleSequence`](@ref).

    HoldBorderRampingSequence(rp::RedPitaya, lut, repetitions, enable=nothing)

Compute the number of ramping steps from the longest ramp of `rp`, see [`rampingDAC!`](@ref), and the current
decimation and samples per step. Ramping has to be enabled for an output.
"""
struct HoldBorderRampingSequence <: RampingSequence
  lut::SequenceLUT
  enable::Union{Array{Bool}, Nothing}
  resync::Union{Array{Bool}, Nothing}
  rampUp::SequenceLUT
  rampDown::SequenceLUT

  function HoldBorderRampingSequence(lut::Array{Float32}, repetitions::Integer, rampingSteps::Integer, enable::Union{Array{Bool}, Nothing}=nothing, resync::Union{Array{Bool}, Nothing}=nothing)
    if !isnothing(enable) && size(lut) != size(enable)
      throw(DimensionMismatch("Size of enable LUT does not match size of value LUT"))
    end
    up = SequenceLUT(lut[:, 1], rampingSteps)
    down = SequenceLUT(lut[:, end], rampingSteps)
    return new(SequenceLUT(lut, repetitions), enable, resync, up, down)
  end
end

HoldBorderRampingSequence(lut::Array{T}, repetitions::Integer, rampingSteps::Integer, enable::Union{Array{Bool}, Nothing}=nothing) where T <: Real = HoldBorderRampingSequence(map(Float32, lut), repetitions, rampingSteps, enable)
HoldBorderRampingSequence(lut::Vector{T}, repetitions::Integer, rampingSteps::Integer, enable::Union{Array{Bool}, Nothing}=nothing) where T <: Real = HoldBorderRampingSequence(reshape(lut, 1, :), repetitions, rampingSteps, enable)

function HoldBorderRampingSequence(rp::RedPitaya, lut, repetitions, enable=nothing)
  rampTime = maximum([rampingDAC(rp,i) for i=1:2 if enableRamping(rp, i)])
  rampingSteps = Int64(ceil(rampTime/timePerStep(rp)))
  return HoldBorderRampingSequence(lut, repetitions, rampingSteps, enable)
end

enableLUT(seq::HoldBorderRampingSequence) = seq.enable
resyncLUT(seq::HoldBorderRampingSequence) = seq.resync
valueLUT(seq::HoldBorderRampingSequence) = seq.lut
rampUpLUT(seq::HoldBorderRampingSequence) = seq.rampUp
rampDownLUT(seq::HoldBorderRampingSequence) = seq.rampDown

struct ConstantRampingSequence <: RampingSequence
  lut::SequenceLUT
  enable::Union{Array{Bool}, Nothing}
  resync::Union{Array{Bool}, Nothing}
  ramping::SequenceLUT

  function ConstantRampingSequence(lut::Array{Float32}, repetitions::Integer, rampingValue::Float32, rampingSteps::Integer, enable::Union{Array{Bool}, Nothing}=nothing, resync::Union{Array{Bool}, Nothing}=nothing)
    if !isnothing(enable) && size(lut) != size(enable)
      throw(DimensionMismatch("Size of enable LUT does not match size of value LUT"))
    end
    rampingLut = SequenceLUT([rampingValue for i = 1:size(lut, 1)], rampingSteps)
    return new(SequenceLUT(lut, repetitions), enable, resync, rampingLut)
  end
end
ConstantRampingSequence(lut::Array{T}, repetitions::Integer, rampingValue::Real, rampingSteps::Integer, enable::Union{Array{Bool}, Nothing}=nothing) where T <: Real = ConstantRampingSequence(map(Float32, lut), repetitions, Float32(rampingValue), rampingSteps, enable)
ConstantRampingSequence(lut::Vector{Float32}, repetitions::Integer, rampingValue::Float32, rampingSteps::Integer, enable::Union{Array{Bool}, Nothing}=nothing) = ConstantRampingSequence(reshape(lut, 1, :), repetitions, rampingValue, rampingSteps, enable)
ConstantRampingSequence(lut::Vector{T}, repetitions::Integer, rampingValue::Real, rampingSteps::Integer, enable::Union{Array{Bool}, Nothing}=nothing) where T <: Real = ConstantRampingSequence(reshape(lut, 1, :), repetitions, rampingValue, rampingSteps, enable)

enableLUT(seq::ConstantRampingSequence) = seq.enable
resyncLUT(seq::ConstantRampingSequence) = seq.resync
valueLUT(seq::ConstantRampingSequence) = seq.lut
rampUpLUT(seq::ConstantRampingSequence) = seq.ramping
rampDownLUT(seq::ConstantRampingSequence) = seq.ramping

"""
    StartUpSequence(lut, repetitions, rampingSteps, startUpSteps, enable=nothing)

Sequence with `rampingSteps` steps for each ramp. The ramp up ends with the last `startUpSteps` steps of
`lut`, so a periodic sequence is already running when the first repetition starts; before them, the first of
these steps is held. After the sequence, the last step of `lut` is held. The other arguments are those of
[`SimpleSequence`](@ref).
"""
struct StartUpSequence <: RampingSequence
  lut::SequenceLUT
  enable::Union{Array{Bool}, Nothing}
  resync::Union{Array{Bool}, Nothing}
  rampUp::SequenceLUT
  rampDown::SequenceLUT
  function StartUpSequence(lut::Array{Float32}, repetitions::Integer, rampingSteps::Integer, startUpSteps::Integer, enable::Union{Array{Bool}, Nothing}=nothing, resync::Union{Array{Bool}, Nothing}=nothing)
    if !isnothing(enable) && size(lut) != size(enable)
      throw(DimensionMismatch("Size of enable LUT does not match size of value LUT"))
    end
    if rampingSteps < startUpSteps
      throw(DimensionMismatch("Ramping steps are smaller than start up steps"))
    end
    upLut = zeros(Float32, size(lut, 1), rampingSteps)
    if startUpSteps > 0
      for i = 0:startUpSteps-1
        upLut[:, end-i] = lut[:, end-(i%size(lut, 2))]
      end
      for i = 1:rampingSteps - startUpSteps
        upLut[:, i] = upLut[:, end-(startUpSteps-1)]
      end
    end
    up = SequenceLUT(upLut, 1)
    down = SequenceLUT(lut[:, end], rampingSteps)
    return new(SequenceLUT(lut, repetitions), enable, resync, up, down)
  end
end
StartUpSequence(lut::Array{T}, repetitions::Integer, rampingSteps::Integer, startUpSteps::Integer, enable::Union{Array{Bool}, Nothing}=nothing) where T <: Real = StartUpSequence(map(Float32, lut), repetitions, rampingSteps, startUpSteps, enable)
#StartUpSequence(lut::Vector{Float32}, repetitions::Integer, rampingSteps::Integer, startUpSteps::Integer, enable::Union{Array{Bool}, Nothing}=nothing) = StartUpSequence(reshape(lut, 1, :), repetitions, rampingSteps, startUpSteps, enable)
StartUpSequence(lut::Vector{T}, repetitions::Integer, rampingSteps::Integer, startUpSteps::Integer, enable::Union{Array{Bool}, Nothing}=nothing) where T <: Real = StartUpSequence(reshape(lut, 1, :), repetitions, rampingSteps, startUpSteps, enable)

enableLUT(seq::StartUpSequence) = seq.enable
resyncLUT(seq::StartUpSequence) = seq.resync
valueLUT(seq::StartUpSequence) = seq.lut
rampUpLUT(seq::StartUpSequence) = seq.rampUp
rampDownLUT(seq::StartUpSequence) = seq.rampDown

function computeRamping(dec, samplesPerStep, stepsPerSeq, rampTime, rampFraction)
  bandwidth = 125e6/dec
  samplesPerRotation = samplesPerStep * stepsPerSeq
  totalRotations = Int32(ceil(rampTime/(samplesPerRotation/bandwidth)))
  totalSteps = totalRotations * stepsPerSeq
  steps = Int32(ceil(rampTime * rampFraction/(samplesPerStep/bandwidth)))
  #@show samplesPerRotation totalRotations totalSteps steps rampTime rampFraction
  return (steps, totalSteps)
end
computeRamping(rp::RedPitaya, stepsPerSeq ,rampTime, rampFraction) = computeRamping(decimation(rp), samplesPerStep(rp), stepsPerSeq, rampTime, rampFraction)

"""
    sequence!(rp::RedPitaya, seq::AbstractSequence)

Transmit the client-side representation `seq` to the server, which plays it from the next trigger on. Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.

The rows of the value table are the outputs: `OUT1`, `OUT2` and the slow outputs 1 to 4. The number of
sequence channels ([`seqChan!`](@ref)) is set to the number of rows. Throws a `DimensionMismatch` if the
tables of `seq` do not fit together, and an `ArgumentError` for resync flags of slow outputs, which have
no waveforms.
"""
function sequence!(rp::RedPitaya, seq::AbstractSequence)
  checkSequence(seq)
  seqChan!(rp, size(values(valueLUT(seq)), 1))
  result = valueLUT!(rp, seq)
  result &= enableLUT!(rp, seq)
  result &= resyncLUT!(rp, seq)
  result &= rampUpLUT!(rp, seq)
  result &= rampDownLUT!(rp, seq)
  result &= setSequence!(rp)
  return result
end

# The server reads as many values from the data connection as the number of channels and steps
# announce; tables of another size would leave data there for the next upload.
function checkSequence(seq::AbstractSequence)
  lut = values(valueLUT(seq))
  for (name, flags) in (("enable", enableLUT(seq)), ("resync", resyncLUT(seq)))
    isnothing(flags) || size(flags) == size(lut) ||
      throw(DimensionMismatch("The $name table has the size $(size(flags)), the value table $(size(lut))"))
  end
  for (name, ramp) in (("ramp-up", rampUpLUT(seq)), ("ramp-down", rampDownLUT(seq)))
    isnothing(ramp) || size(values(ramp), 1) == size(lut, 1) ||
      throw(DimensionMismatch("The $name table has $(size(values(ramp), 1)) channels, the value table $(size(lut, 1))"))
  end
  resync = resyncLUT(seq)
  isnothing(resync) || !any(resync[3:end, :]) ||
    throw(ArgumentError("Only the fast outputs (rows 1 and 2) can have resync flags"))
  return nothing
end

function transmitLUT!(rp::RedPitaya, lut::Array{Float32}, cmd::String, repetitions::Integer)
  lock(rp.lock) do
    send(rp, string(cmd, " ", size(lut, 2), ",", repetitions))
    write(rp.dataSocket, lut)
    return checkReply(rp, cmd, receive(rp))
  end
end

valueLUT!(rp::RedPitaya, lut::AbstractSequence) = valueLUT!(rp, valueLUT(lut))
function valueLUT!(rp::RedPitaya, lut::SequenceLUT)
  lutFloat32 = map(Float32, values(lut))
  return transmitLUT!(rp, lutFloat32, "RP:DAC:SEQ:LUT", repetitions(lut))
end

rampUpLUT!(rp::RedPitaya, lut::AbstractSequence) = rampUpLUT!(rp, rampUpLUT(lut))
function rampUpLUT!(rp::RedPitaya, lut::SequenceLUT)
  lutFloat32 = map(Float32, values(lut))
  return transmitLUT!(rp, lutFloat32, "RP:DAC:SEQ:LUT:UP", repetitions(lut))
end

function rampUpLUT!(rp::RedPitaya, lut::Nothing)
  # NOP
  return true
end

rampDownLUT!(rp::RedPitaya, lut::AbstractSequence) = rampDownLUT!(rp, rampDownLUT(lut))
function rampDownLUT!(rp::RedPitaya, lut::SequenceLUT)
  lutFloat32 = map(Float32, values(lut))
  return transmitLUT!(rp, lutFloat32, "RP:DAC:SEQ:LUT:DOWN", repetitions(lut))
end

function rampDownLUT!(rp::RedPitaya, lut::Nothing)
  # NOP
  return true
end

enableLUT!(rp::RedPitaya, lut::AbstractSequence) = enableLUT!(rp, enableLUT(lut))
function enableLUT!(rp::RedPitaya, lut::Array)
  lutBool = map(Bool, lut)
  lock(rp.lock) do
    send(rp, string("RP:DAC:SEQ:LUT:ENaBle"))
    @debug "Writing enable DAC LUT"
    write(rp.dataSocket, lutBool)
    reply = receive(rp)
    return checkReply(rp, "RP:DAC:SEQ:LUT:ENaBle", reply)
  end
end

function enableLUT!(rp::RedPitaya, lut::Nothing)
  # NOP
  return true
end

resyncLUT!(rp::RedPitaya, lut::AbstractSequence) = resyncLUT!(rp, resyncLUT(lut))
function resyncLUT!(rp::RedPitaya, lut::Array)
  # The server takes the flags of the fast outputs only
  lutBool = map(Bool, lut[1:min(2, end), :])
  lock(rp.lock) do
    send(rp, string("RP:DAC:SEQ:LUT:ReSYNC"))
    @debug "Writing resync DAC LUT"
    write(rp.dataSocket, lutBool)
    reply = receive(rp)
    return checkReply(rp, "RP:DAC:SEQ:LUT:ReSYNC", reply)
  end
end

function resyncLUT!(rp::RedPitaya, lut::Nothing)
  # NOP
  return true
end

"""
    seqTiming(seq::AbstractSequence)

Return the steps at which the parts of `seq` begin, as `(start, down, finish)`: the sequence itself, the ramp
down, and the end. Step 0 is at the trigger.
"""
function seqTiming(seq::AbstractSequence)
  up = 0
  if !isnothing(rampUpLUT(seq)) 
    up = 0 + length(rampUpLUT(seq))
  end
  start = up
  down = length(valueLUT(seq)) + start
  finish = down
  if !isnothing(rampUpLUT(seq)) 
    finish = down + length(rampUpLUT(seq))
  end
  return (start=start, down=down, finish=finish)
end