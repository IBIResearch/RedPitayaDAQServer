export outputLoad, outputLoad!

# Functions for the hardware of Gen 2 boards.

"""
    outputLoad!(rp::RedPitaya, channel, load)

Tell the server the load at the output of `channel`: `:HighZ` (high impedance, the state after a
connection) or `:Ohm50`. A 50 Ω load halves the output voltage of Gen 2 boards, so with `:Ohm50` the server
doubles amplitudes, offsets, complex amplitudes, waveforms and sequence values: all of them are then in
volts at the load. The DAC calibration and its limits ([`calibDACLimit!`](@ref)) stay in volts into
high impedance, so a limit of 1 V allows 0.5 V at 50 Ω.

A change sets the outputs of both channels to zero, so set the load before the amplitudes, also in a batch. Only in configuration mode; `:Ohm50` only on
Gen 2 boards: the output voltage of Gen 1 boards is the same with both loads.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
function outputLoad!(rp::RedPitaya, channel::Integer, load::Symbol)
  return query(rp, scpiCommand(outputLoad!, channel, load), scpiReturn(outputLoad!))
end
function scpiCommand(::typeof(outputLoad!), channel::Integer, load::Symbol)
  load in (:HighZ, :Ohm50) || throw(ArgumentError("load must be :HighZ or :Ohm50, not $load"))
  return string("RP:DAC:CH", channelIndex(channel), ":LOAD ", uppercase(string(load)))
end
scpiReturn(::typeof(outputLoad!)) = Bool

"""
    outputLoad(rp::RedPitaya, channel)

Return the load set for the output of `channel`, `:HighZ` or `:Ohm50`. See [`outputLoad!`](@ref).
"""
function outputLoad(rp::RedPitaya, channel::Integer)
  reply = query(rp, string("RP:DAC:CH", channelIndex(channel), ":LOAD?"))
  occursin("HIGHZ", reply) && return :HighZ
  occursin("OHM50", reply) && return :Ohm50
  error("RP $(rp.host): unexpected reply \"$reply\"")
end

outputLoad!(rpc::RedPitayaCluster, chan::Integer, load::Symbol) = outputLoad!(boardChannel(rpc, chan)..., load)
outputLoad(rpc::RedPitayaCluster, chan::Integer) = outputLoad(boardChannel(rpc, chan)...)
batchIndices(::typeof(outputLoad!), rpc::RedPitayaCluster, chan, load) = [boardIndex(rpc, chan)]
batchTransformArgs(::typeof(outputLoad!), rpc::RedPitayaCluster, idx, chan, load) = (mod1(chan, 2), load)
