export counterSamplesPerStep, counterSamplesPerStep!

"""
    counterSamplesPerStep(rp::RedPitaya)

Return the number of samples per step of the counter at the pins, see [`counterSamplesPerStep!`](@ref).
"""
counterSamplesPerStep(rp::RedPitaya) = query(rp, scpiCommand(counterSamplesPerStep), scpiReturn(counterSamplesPerStep))
scpiCommand(::typeof(counterSamplesPerStep)) = "RP:COU:SAMP?"
scpiReturn(::typeof(counterSamplesPerStep)) = Int64

"""
    counterSamplesPerStep!(rp::RedPitaya, value::Integer)

Set after how many samples the 3-bit counter at `DIO2_N` (LSB) to `DIO4_N` (MSB) advances; 0 switches it
off. Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
function counterSamplesPerStep!(rp::RedPitaya, value::Integer)
  return query(rp, scpiCommand(counterSamplesPerStep!, value), scpiReturn(counterSamplesPerStep!))
end
scpiCommand(::typeof(counterSamplesPerStep!), value) = string("RP:COU:SAMP ", value)
scpiReturn(::typeof(counterSamplesPerStep!)) = Bool