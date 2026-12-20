export watchdogMode, watchdogMode!, watchdogTimeout, watchdogTimeout!, watchdogAlive, watchdogAlive!, watchdogStatus,
  saturated, clearStatusFlags!, saturationCheck, saturationCheck!

"""
    watchdogMode!(rp::RedPitaya, val::Bool)

Enable or disable the watchdog between server and FPGA (FPGA image 12 and later; on by default).
When the server does not feed it within [`watchdogTimeout`](@ref) while the trigger is on, the
FPGA ramps down the channels with ramping enabled, stops the others and the PDM outputs, and
keeps the output off until the trigger goes off.
"""
watchdogMode!(rp::RedPitaya, val::Bool) = query(rp, string("RP:WatchDogMode ", val ? "ON" : "OFF"), Bool)
watchdogMode(rp::RedPitaya) = occursin("ON", query(rp, "RP:WatchDogMode?"))

"""
    watchdogTimeout!(rp::RedPitaya, seconds)

Set the watchdog timeout in seconds (default 0.1). Only in configuration mode.
"""
watchdogTimeout!(rp::RedPitaya, seconds) = query(rp, string("RP:WatchDog:TIMEout ", Float64(seconds)), Bool)

"""
    watchdogTimeout(rp::RedPitaya)

Return the watchdog timeout in seconds.
"""
watchdogTimeout(rp::RedPitaya) = (requireImage(rp, 12); query(rp, "RP:WatchDog:TIMEout?", Float64))

"""
    watchdogAlive!(rp::RedPitaya, val::Bool)

With `true`, the alive signal on DIO4_P pauses while the watchdog is not fed, so an external
controller that monitors the alive signal also detects a dead server. The server feeds it also while
no client is connected. Off after a start of the server.
"""
watchdogAlive!(rp::RedPitaya, val::Bool) = query(rp, string("RP:WatchDog:ALIVE ", val ? "ON" : "OFF"), Bool)
watchdogAlive(rp::RedPitaya) = (requireImage(rp, 12); occursin("ON", query(rp, "RP:WatchDog:ALIVE?")))

"""
    watchdogStatus(rp::RedPitaya)

Return `(tripped, expired)`: `tripped` is set when the watchdog acted since the last
[`clearStatusFlags!`](@ref) or start of a sequence, `expired` while it is not fed.
"""
function watchdogStatus(rp::RedPitaya)
  requireImage(rp, 12)
  raw = query(rp, "RP:WatchDog:STATus?", Int)
  return (tripped = (raw & 1) == 1, expired = (raw >> 1) & 1 == 1)
end

"""
    saturated(rp::RedPitaya, channel)

Return the latched saturation flags of receive `channel` (1 or 2) since the last
[`clearStatusFlags!`](@ref) or start of a sequence: `adc` (the ADC delivered its minimum or
maximum code), `filter` (the input filter output reached its limit), `output` (the receive
chain limited a value to 16 bit). FPGA image 12 and later.
"""
function saturated(rp::RedPitaya, channel::Integer)
  1 <= channel <= 2 || throw(ArgumentError("channel must be 1 or 2"))
  requireImage(rp, 12)
  raw = query(rp, string("RP:ADC:CH", channel - 1, ":SATurated?"), Int)
  return (adc = (raw & 1) == 1, filter = (raw >> 1) & 1 == 1, output = (raw >> 2) & 1 == 1)
end

"""
    saturated(rpc::RedPitayaCluster, channel)

As with a single RedPitaya; `channel` counts the receive channels of the cluster, two per RedPitaya.
"""
saturated(rpc::RedPitayaCluster, channel::Integer) = saturated(rpc[div(channel - 1, 2) + 1], mod1(channel, 2))

"""
    clearStatusFlags!(rp::RedPitaya)

Clear the latched saturation flags and the latched watchdog trip. The server clears them at the
start of every sequence as well.
"""
clearStatusFlags!(rp::RedPitaya) = query(rp, "RP:STATus:FLAGs:CLEar", Bool)
clearStatusFlags!(rpc::RedPitayaCluster) = foreach(clearStatusFlags!, rpc)

const _saturationCheck = Ref(:warn)

"""
    saturationCheck!(mode::Symbol)

Select what [`readSamples`](@ref) does when a saturation flag of a channel it read is set after the
readout: `:warn` (default), `:error` or `:off`.
"""
function saturationCheck!(mode::Symbol)
  mode in (:warn, :error, :off) || throw(ArgumentError("mode must be :warn, :error or :off"))
  _saturationCheck[] = mode
end
saturationCheck() = _saturationCheck[]

boards(rp::RedPitaya) = [rp]
boards(rpc::RedPitayaCluster) = collect(rpc)
boards(rpcv::RedPitayaClusterView) = [rpcv[i] for i in 1:length(rpcv)]

function checkSaturation(rpu)
  saturationCheck() == :off && return nothing
  for rp in boards(rpu), ch in 1:2
    imgversion(rp) >= 12 || continue   # older images have no saturation flags
    flags = saturated(rp, ch)
    if flags.adc || flags.filter || flags.output
      msg = "RP $(rp.host), channel $ch saturated since the start of the sequence: $flags"
      saturationCheck() == :error ? error(msg) : @warn msg
    end
  end
  return nothing
end
