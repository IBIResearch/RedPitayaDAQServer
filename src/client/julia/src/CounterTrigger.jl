export counterTrigger_enabled
"""
    counterTrigger_enabled(rp::RedPitaya)

Return whether the counter trigger is enabled or not.

# Examples
```julia
julia> counterTrigger_enabled!(rp, true)
true

julia> counterTrigger_enabled(rp)
true
```
"""
counterTrigger_enabled(rp::RedPitaya) = parseReturn(counterTrigger_enabled, query(rp, scpiCommand(counterTrigger_enabled)))
scpiCommand(::typeof(counterTrigger_enabled)) = "RP:CounterTrigger:ENable?"
scpiReturn(::typeof(counterTrigger_enabled)) = String
parseReturn(::typeof(counterTrigger_enabled), ret) = occursin("ON", ret)

export counterTrigger_enabled!
"""
    counterTrigger_enabled!(rp::RedPitaya, val)

Set whether the counter trigger is enabled or not. While it is enabled, a board in the trigger mode
`INTERNAL` starts when the counter trigger has fired and its trigger is on. `EXTERNAL` ignores it. Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.

# Examples
```julia
julia> counterTrigger_enabled!(rp, true)
true

julia> counterTrigger_enabled(rp)
true
```
"""
function counterTrigger_enabled!(rp::RedPitaya, val::Bool)
  return query(rp, scpiCommand(counterTrigger_enabled!, val), scpiReturn(counterTrigger_enabled!))
end
scpiCommand(::typeof(counterTrigger_enabled!), val) = string("RP:CounterTrigger:ENable ", val ? "ON" : "OFF")
scpiReturn(::typeof(counterTrigger_enabled!)) = Bool

export counterTrigger_presamples
"""
    counterTrigger_presamples(rp::RedPitaya)

Return how many clock cycles of 8 ns before the reference counter the counter trigger fires.

# Examples
```julia
julia> counterTrigger_presamples!(rp, 50)
true

julia> counterTrigger_presamples(rp)
50
```
"""
counterTrigger_presamples(rp::RedPitaya) = query(rp, scpiCommand(counterTrigger_presamples), scpiReturn(counterTrigger_presamples))
scpiCommand(::typeof(counterTrigger_presamples)) = "RP:CounterTrigger:PREsamples?"
scpiReturn(::typeof(counterTrigger_presamples)) = Int64

export counterTrigger_presamples!
"""
    counterTrigger_presamples!(rp::RedPitaya, presamples)

Set how many clock cycles of 8 ns before the reference counter the counter trigger fires.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.

# Examples
```julia
julia> counterTrigger_presamples!(rp, 50)
true

julia> counterTrigger_presamples(rp)
50
```
"""
function counterTrigger_presamples!(rp::RedPitaya, presamples::T) where T <: Integer
  return query(rp, scpiCommand(counterTrigger_presamples!, presamples), scpiReturn(counterTrigger_presamples!))
end
scpiCommand(::typeof(counterTrigger_presamples!), presamples) = string("RP:CounterTrigger:PREsamples ", presamples)
scpiReturn(::typeof(counterTrigger_presamples!)) = Bool

export counterTrigger_isArmed
"""
    counterTrigger_isArmed(rp::RedPitaya)

Return whether the counter trigger is armed or not.

# Examples
```julia
julia> counterTrigger_arm!(rp, true)
true

julia> counterTrigger_isArmed(rp)
true
```
"""
counterTrigger_isArmed(rp::RedPitaya) = query(rp, scpiCommand(counterTrigger_isArmed), scpiReturn(counterTrigger_isArmed))
scpiCommand(::typeof(counterTrigger_isArmed)) = "RP:CounterTrigger:ARM?"
scpiReturn(::typeof(counterTrigger_isArmed)) = Bool

export counterTrigger_arm!
"""
    counterTrigger_arm!(rp::RedPitaya, val::Bool)

With `true`, arm the counter trigger; it fires when the count reaches the reference counter minus the
presamples. With `false`, withdraw a request that has not taken effect yet; [`counterTrigger_reset!`](@ref) disarms it. Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.

# Examples
```julia
julia> counterTrigger_arm!(rp, true)
true

julia> counterTrigger_isArmed(rp)
true
```
"""
function counterTrigger_arm!(rp::RedPitaya, val=true)
  return query(rp, scpiCommand(counterTrigger_arm!, val), scpiReturn(counterTrigger_arm!))
end
scpiCommand(::typeof(counterTrigger_arm!), val::Bool) = string("RP:CounterTrigger:ARM ", val ? "ON" : "OFF")
scpiReturn(::typeof(counterTrigger_arm!)) = Bool

export counterTrigger_reset
"""
    counterTrigger_reset(rp::RedPitaya)

Return the reset status of the counter trigger.

# Example
```julia
julia> counterTrigger_reset!(rp, true)

julia>counterTrigger_reset(rp)
true
```
"""
counterTrigger_reset(rp::RedPitaya) = parseReturn(counterTrigger_reset, query(rp, scpiCommand(counterTrigger_reset)))
scpiCommand(::typeof(counterTrigger_reset)) = "RP:CounterTrigger:RESet?"
scpiReturn(::typeof(counterTrigger_reset)) = String
parseReturn(::typeof(counterTrigger_reset), ret) = occursin("ON", ret)

export counterTrigger_reset!
"""
    counterTrigger_reset!(rp::RedPitaya, val::Bool)

Set the reset of the counter trigger to `val`: `true` disarms it and holds the count at zero until `false`.
Without `val`, reset it and release the reset. Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.

# Example
```julia
julia> counterTrigger_reset!(rp, true)
true

julia>counterTrigger_reset(rp)
true
```
"""
counterTrigger_reset!(rp::RedPitaya, val) = query(rp, scpiCommand(counterTrigger_reset!, val), scpiReturn(counterTrigger_reset!))
function counterTrigger_reset!(rp::RedPitaya)
  counterTrigger_reset!(rp, true)
  sleep(0.05)
  counterTrigger_reset!(rp, false)
end
scpiCommand(::typeof(counterTrigger_reset!), val::Bool) = scpiCommand(counterTrigger_reset!, val ? "ON" : "OFF")
scpiCommand(::typeof(counterTrigger_reset!), val::String) = string("RP:CounterTrigger:RESet ", val)
scpiReturn(::typeof(counterTrigger_reset!)) = Bool

export counterTrigger_lastCounter
"""
    counterTrigger_lastCounter(rp::RedPitaya)

Return the clock cycles of 8 ns between the last two rising edges at the source pin, or the running count while
the counter trigger is armed.

# Examples
```julia
julia> counterTrigger_lastCounter(rp)
123456
```
"""
counterTrigger_lastCounter(rp::RedPitaya) = query(rp, scpiCommand(counterTrigger_lastCounter), scpiReturn(counterTrigger_lastCounter))
scpiCommand(::typeof(counterTrigger_lastCounter)) = "RP:CounterTrigger:COUNTer:LAst?"
scpiReturn(::typeof(counterTrigger_lastCounter)) = Int64

export counterTrigger_referenceCounter
"""
    counterTrigger_referenceCounter(rp::RedPitaya)

Return the reference counter in clock cycles of 8 ns. See [`counterTrigger_referenceCounter!`](@ref).

# Examples
```julia
julia> counterTrigger_referenceCounter!(rp, 250)
true

julia> counterTrigger_referenceCounter(rp)
250
```
"""
counterTrigger_referenceCounter(rp::RedPitaya) = query(rp, scpiCommand(counterTrigger_referenceCounter), scpiReturn(counterTrigger_referenceCounter))
scpiCommand(::typeof(counterTrigger_referenceCounter)) = "RP:CounterTrigger:COUNTer:REFerence?"
scpiReturn(::typeof(counterTrigger_referenceCounter)) = Int64

export counterTrigger_referenceCounter!
"""
    counterTrigger_referenceCounter!(rp::RedPitaya, reference)

Set the reference counter: the clock cycles of 8 ns after a rising edge at the source pin at which the counter
trigger fires, less those of [`counterTrigger_presamples!`](@ref).

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.

# Examples
```julia
julia> counterTrigger_referenceCounter!(rp, 250)
true

julia> counterTrigger_referenceCounter(rp)
250
```
"""
counterTrigger_referenceCounter!(rp::RedPitaya, reference::T) where T <: Integer = query(rp, scpiCommand(counterTrigger_referenceCounter!, reference), scpiReturn(counterTrigger_referenceCounter!))
scpiCommand(::typeof(counterTrigger_referenceCounter!), reference) = string("RP:CounterTrigger:COUNTer:REFerence ", reference)
scpiReturn(::typeof(counterTrigger_referenceCounter!)) = Bool

export CounterTriggerSourceType, COUNTER_TRIGGER_DIO
"""
    CounterTriggerSourceType

Represent the source type of the counter trigger. The only valid value is `COUNTER_TRIGGER_DIO`: the source is
a digital pin, see [`counterTrigger_sourceChannel!`](@ref).

See [`counterTrigger_sourceType`](@ref), [`counterTrigger_sourceType!`](@ref).
"""
@enum CounterTriggerSourceType COUNTER_TRIGGER_DIO

export counterTrigger_sourceType!
"""
    counterTrigger_sourceType!(rp::RedPitaya, sourceType::CounterTriggerSourceType)

Set the source type of the counter trigger to `sourceType`.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.

# Example
```julia
julia> counterTrigger_sourceType!(rp, COUNTER_TRIGGER_DIO)
true

julia> counterTrigger_sourceType(rp)
COUNTER_TRIGGER_DIO::CounterTriggerSourceType = 0
```
"""
counterTrigger_sourceType!(rp::RedPitaya, sourceType) = query(rp, scpiCommand(counterTrigger_sourceType!, sourceType), scpiReturn(counterTrigger_sourceType!))
scpiCommand(::typeof(counterTrigger_sourceType!), sourceType::CounterTriggerSourceType) = "RP:CounterTrigger:SouRCe:TYPe DIO"
scpiReturn(::typeof(counterTrigger_sourceType!)) = Bool

export counterTrigger_sourceType
"""
    counterTrigger_sourceType(rp::RedPitaya)

Get the source type of the counter trigger.

# Example
```julia
julia> counterTrigger_sourceType!(rp, COUNTER_TRIGGER_DIO)
true

julia> counterTrigger_sourceType(rp)
COUNTER_TRIGGER_DIO::CounterTriggerSourceType = 0
```
"""
counterTrigger_sourceType(rp::RedPitaya) = parseReturn(counterTrigger_sourceType, query(rp, scpiCommand(counterTrigger_sourceType), scpiReturn(counterTrigger_sourceType)))
scpiCommand(::typeof(counterTrigger_sourceType)) = string("RP:CounterTrigger:SouRCe:TYPe?")
scpiReturn(::typeof(counterTrigger_sourceType)) = String
parseReturn(::typeof(counterTrigger_sourceType), ret) = stringToEnum(CounterTriggerSourceType, "COUNTER_TRIGGER_"*ret)

export counterTrigger_sourceChannel!
"""
    counterTrigger_sourceChannel!(rp::RedPitaya, sourceChannel::DIOPins)

Set the pin that is the source of the counter trigger.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.

# Example
```julia
julia> counterTrigger_sourceChannel!(rp, DIO7_P)
true

julia> counterTrigger_sourceChannel(rp)
DIO7_P::DIOPins = 0
```
"""
counterTrigger_sourceChannel!(rp::RedPitaya, sourceChannel::DIOPins) = query(rp, scpiCommand(counterTrigger_sourceChannel!, sourceChannel), scpiReturn(counterTrigger_sourceChannel!))
scpiCommand(::typeof(counterTrigger_sourceChannel!), sourceChannel::DIOPins) = string("RP:CounterTrigger:SouRCe:CHANnel ", string(sourceChannel))
scpiReturn(::typeof(counterTrigger_sourceChannel!)) = Bool

export counterTrigger_sourceChannel
"""
    counterTrigger_sourceChannel(rp::RedPitaya)

Get the pin that is the source of the counter trigger.
"""
counterTrigger_sourceChannel(rp::RedPitaya) = parseReturn(counterTrigger_sourceChannel, query(rp, scpiCommand(counterTrigger_sourceChannel), scpiReturn(counterTrigger_sourceChannel)))
scpiCommand(::typeof(counterTrigger_sourceChannel)) = string("RP:CounterTrigger:SouRCe:CHANnel?")
scpiReturn(::typeof(counterTrigger_sourceChannel)) = String
parseReturn(::typeof(counterTrigger_sourceChannel), ret) = stringToEnum(DIOPins, ret)
