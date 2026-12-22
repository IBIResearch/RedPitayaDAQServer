export RedPitayaCluster, master, numChan

import Base: length, iterate, getindex, firstindex, lastindex

export ClusterTriggerSetup, ALL_INTERNAL, ALL_EXTERNAL, MASTER_EXTERNAL
"""
    ClusterTriggerSetup

Trigger modes of the boards of a cluster: `ALL_INTERNAL`, `ALL_EXTERNAL` or `MASTER_EXTERNAL`. See
[`RedPitayaCluster`](@ref).
"""
@enum ClusterTriggerSetup ALL_INTERNAL ALL_EXTERNAL MASTER_EXTERNAL

"""
    RedPitayaCluster

Struct representing a cluster of `RedPitaya`s. Such a cluster should share a common clock and master trigger.

The structure implements the indexing and iterable interfaces.
"""
struct RedPitayaCluster
  rp::Vector{RedPitaya}
end

"""
    RedPitayaCluster(hosts::Vector{String} [, port = 5025, dataPort = 5026]; triggerMode = ALL_INTERNAL, triggerWait = 4)

Construct a `RedPitayaCluster`.

During the construction the first host is labelled the primary RedPitaya of a cluster. The trigger
mode of each RedPitaya follows `triggerMode`: `ALL_INTERNAL` sets all RedPitayas to `INTERNAL`,
`ALL_EXTERNAL` sets all to `EXTERNAL`, and `MASTER_EXTERNAL` sets the primary to `EXTERNAL` and the
others to `INTERNAL`. Trigger propagation is enabled on all RedPitayas except the last one.

`hosts` must be in the order of the SATA cables, since the trigger passes from one RedPitaya to
the next, about 4 clock cycles of 8 ns per cable. `triggerWait` is this lag in clock cycles per
cable: every RedPitaya waits for those behind it, so all start together (see
[`triggerWait!`](@ref)). `0` switches the waits off; each RedPitaya then starts about 30 ns after
the one before. With `ALL_EXTERNAL` the default is `0`, because the trigger reaches all RedPitayas
directly.

The first board of two or more gets the role `PRIMARY` and the others
`SECONDARY` (see [`boardRole!`](@ref)), so the secondaries need no jumper on `DIO0_N`.

A master trigger that an earlier session left on is switched off with a warning: a sequence
started while it is on would begin without a trigger edge. The constructor throws if a
RedPitaya refuses a mode change.

See also [`RedPitaya`](@ref), [`master`](@ref).

# Examples
```julia
julia> rpc = RedPitayaCluster(["192.168.1.100", "192.168.1.101"]);

julia> rp = master(rpc)

julia> rp == rpc[1]
true
```
"""
function RedPitayaCluster(hosts::Vector{String}, port::Int64=5025, dataPort::Int64=5026; triggerMode::ClusterTriggerSetup=ALL_INTERNAL, triggerWait::Union{Real, Nothing}=nothing)
  waits = triggerWaits(something(triggerWait, triggerMode == ALL_EXTERNAL ? 0 : 4), length(hosts))
  triggerMode == ALL_EXTERNAL && any(!iszero, waits) &&
    throw(ArgumentError("triggerWait only applies to a trigger passed on over SATA, not to ALL_EXTERNAL"))
  # the first RP is the primary
  rps = RedPitaya[]
  connectInOrder!(rps, hosts) do i, host
    rp = RedPitaya(host, port, dataPort, i==1)
    try
      prepareClusterClock!(rp, i, length(hosts))
    catch
      disconnect(rp)
      rethrow()
    end
    return rp
  end

  modes = nothing
  if triggerMode == ALL_INTERNAL
    modes = fill(INTERNAL, length(rps))
  elseif triggerMode == ALL_EXTERNAL
    modes = fill(EXTERNAL, length(rps))
  elseif triggerMode == MASTER_EXTERNAL
    modes = fill(INTERNAL, length(rps))
    modes[1] = EXTERNAL
  end

  onAll(enumerate(rps)) do (i, rp)
    enterConfiguration!(rp)
    triggerMode!(rp, modes[i])
    triggerPropagation!(rp, true)
    triggerWait!(rp, waits[i])
  end

  triggerPropagation!(rps[end], false)

  return RedPitayaCluster(rps)
end

# Call f with every item (a board, or a tuple with one) at the same time and return the results. All calls
# are made also if some fail; refused commands of several boards give one error.
function onAll(f, items)
  items = collect(items)
  results = Vector{Any}(undef, length(items))
  errors = Vector{Any}(nothing, length(items))
  @sync for (i, item) in enumerate(items)
    @async try
      results[i] = f(item)
    catch e
      errors[i] = e
    end
  end
  filter!(!isnothing, errors)
  isempty(errors) && return identity.(results)
  other = findfirst(e -> !(e isa CommandRefusedError), errors)
  isnothing(other) || throw(errors[other])
  throw(CommandRefusedError(reduce(vcat, [e.refusals for e in errors])))
end

# For commands that change a setting: `true` if no board refused
function setAll(f, items)
  onAll(f, items)
  return true
end

# Stop a trigger that an earlier session left on and switch to CONFIGURATION mode. The trigger
# can only be switched off in ACQUISITION mode, and CONFIGURATION is refused while it is on.
function enterConfiguration!(rp::RedPitaya)
  if masterTrigger(rp)
    @warn "RedPitaya $(rp.host): the master trigger was left on by an earlier session, stopping it"
    serverMode!(rp, ACQUISITION)
    stopOutputsAndTrigger!(rp)
    masterTrigger(rp) && error("RedPitaya $(rp.host): the master trigger could not be switched off")
  end
  serverMode!(rp, CONFIGURATION)
  return nothing
end

# Connect one RedPitaya after the other, the primary first: a RedPitaya loads its FPGA image at
# the first connection, and the primary's image drives the clock of the others, whose first
# register access hangs without that clock. If one fails, those connected so far are
# disconnected and the error is rethrown.
function connectInOrder!(connectOne, connected::Vector{RedPitaya}, items)
  try
    for (i, item) in enumerate(items)
      push!(connected, connectOne(i, item))
    end
  catch
    foreach(disconnect, connected)
    rethrow()
  end
  return connected
end

"""
    length(rpc::RedPitayaCluster)

Return the number of `RedPitaya`s in cluster `rpc`.
"""
length(rpc::RedPitayaCluster) = length(rpc.rp)
"""
    numChan(rpc::RedPitayaCluster)

Return the number of ADC channel in cluser `rpc`.
"""
numChan(rpc::RedPitayaCluster) = 2*length(rpc)
"""
    master(rpc::RedPitayaCluster)

Return the primary `RedPitaya` of the cluster.
"""
master(rpc::RedPitayaCluster) = rpc.rp[1]

# Indexing Interface
function getindex(rpc::RedPitayaCluster, index::Integer)
  1 <= index <= length(rpc) || throw(BoundsError(rpc.rp, index))
  return rpc.rp[index]
end
firstindex(rpc::RedPitayaCluster) = start_(rpc)
lastindex(rpc::RedPitayaCluster) = length(rpc)

# Iterable Interface
start_(rpc::RedPitayaCluster) = 1
next_(rpc::RedPitayaCluster,state) = (rpc[state],state+1)
done_(rpc::RedPitayaCluster,state) = state > length(rpc)
iterate(rpc::RedPitayaCluster, s=start_(rpc)) = done_(rpc, s) ? nothing : next_(rpc, s)

batchIndices(f::Function, rpc::RedPitayaCluster, args...) = throwUnsupported(batchIndices, f, args, "a batch for a cluster", "Call it directly, or in a batch for a single RedPitaya if it works there.")
batchTransformArgs(::Function, rpc::RedPitayaCluster, idx, args...) = args

function RPInfo(rpc::RedPitayaCluster)
  return RPInfo([RPPerformance([]) for i = 1:length(rpc)])
end

# These can differ between the boards: the write pointers, states that change by themselves, and the trigger.
for op in [:currentFrame, :currentPeriod, :currentWP, :keepAliveReset,
           :triggerMode, :serverMode, :masterTrigger, :counterTrigger_enabled!,
           :counterTrigger_isArmed, :counterTrigger_arm!, :counterTrigger_reset!, :counterTrigger_lastCounter]

  @eval begin
    @doc """
        $($op)(rpc::RedPitayaCluster)

    As with single RedPitaya, but applied to only the primary.
    """
    $op(rpc::RedPitayaCluster) = $op(master(rpc))
    batchIndices(::typeof($op), rpc::RedPitayaCluster) = 1
  end
end

for op in [:periodsPerFrame, :samplesPerPeriod, :decimation, :samplesPerStep, :firEnabled, :leadIn, :updateIntervalDAC,
           :counterTrigger_enabled, :counterTrigger_presamples, :counterTrigger_reset, :counterTrigger_referenceCounter,
           :counterTrigger_sourceType, :counterTrigger_sourceChannel]
  @eval begin
    @doc """
        $($op)(rpc::RedPitayaCluster)

    As with single RedPitaya. This setting has to be the same on all RedPitayas of a cluster: return the common
    value, or throw an error that names the values if they differ.
    """
    $op(rpc::RedPitayaCluster) = commonValue($op, rpc)
    batchIndices(::typeof($op), rpc::RedPitayaCluster) = collect(1:length(rpc))
  end
end

function commonValue(f, rpc::RedPitayaCluster)
  vals = onAll(f, rpc)
  all(==(first(vals)), vals) ||
    error("$f differs between the RedPitayas of the cluster: ", join(["$(rp.host): $v" for (rp, v) in zip(rpc, vals)], ", "))
  return first(vals)
end

for op in [:periodsPerFrame!, :samplesPerPeriod!, :decimation!, :triggerMode!, :samplesPerStep!,
           :keepAliveReset!, :serverMode!, :firEnabled!,
           :counterTrigger_enabled!, :counterTrigger_presamples!, :counterTrigger_arm!,
           :counterTrigger_reset!, :counterTrigger_referenceCounter!,
           :counterTrigger_sourceType!, :counterTrigger_sourceChannel!, :enableInstantReset!, :leadIn!, :updateIntervalDAC!]
  @eval begin
    @doc """
        $($op)(rpc::RedPitayaCluster, value)

    As with single RedPitaya, but applied to all RedPitayas in a cluster. Return `true`; the
    [`CommandRefusedError`](@ref) names all RedPitayas that refused.
    """
    $op(rpc::RedPitayaCluster, value) = setAll(rp -> $op(rp, value), rpc)
    batchIndices(::typeof($op), rpc::RedPitayaCluster, value) = collect(1:length(rpc))
  end
end

"""
    instantResetForwarding!(rpc::RedPitayaCluster, val::Bool)

As with single RedPitaya, but applied to all RedPitayas in a cluster. `true` also enables the
instant reset of all of them, so that one wire to `DIO3_P` of the primary stops the cluster.
When the server of a RedPitaya dies, its watchdog also stops the RedPitayas behind it in the chain.
If the instant reset is active when the trigger rises, the secondaries do not get the trigger.
"""
function instantResetForwarding!(rpc::RedPitayaCluster, val::Bool)
  val && enableInstantReset!(rpc, true)
  return setAll(rp -> instantResetForwarding!(rp, val), rpc)
end

# Clock cycles each of n boards waits if each starts cyclesPerLink after the one before. The
# total wait is rounded, not the one per link, so the error does not add up along the chain.
function triggerWaits(cyclesPerLink::Real, n::Integer)
  waits = [cyclesPerLink * (n - i) for i in 1:n]
  all(w -> 0 <= w <= MAX_TRIGGER_WAIT, waits) ||
    throw(ArgumentError("a trigger wait of $cyclesPerLink cycles per link is out of range for $n RedPitayas (the first may wait 0 to $MAX_TRIGGER_WAIT cycles)"))
  return round.(Int, waits)
end

"""
    triggerWait!(rpc::RedPitayaCluster, cyclesPerLink::Real)

Let all RedPitayas of the cluster start together, if each would start `cyclesPerLink` clock
cycles of 8 ns after the one before: RedPitaya `i` of `n` waits `cyclesPerLink * (n - i)`
cycles, rounded. `0` switches the waits off.

The lag per link is about 30 ns with short SATA cables, so `4` fits. A measured lag can be given
as a fraction, for example `3.7`; this matters for clusters of more than two. The relative phase
of the RedPitayas changes with this setting.

It does not apply to a trigger wired to every RedPitaya (`ALL_EXTERNAL`).
"""
function triggerWait!(rpc::RedPitayaCluster, cyclesPerLink::Real)
  waits = triggerWaits(cyclesPerLink, length(rpc))
  return setAll(((rp, w),) -> triggerWait!(rp, w), zip(rpc, waits))
end

"""
    triggerWait(rpc::RedPitayaCluster)

Return the trigger wait of every RedPitaya in clock cycles.
"""
triggerWait(rpc::RedPitayaCluster) = [triggerWait(rp) for rp in rpc]

for op in [:clearSequence!, :clearTx!, :stopOutputs!]
  @eval begin
    @doc """
        $($op)(rpc::RedPitayaCluster)

    As with single RedPitaya, but applied to all RedPitayas in a cluster. Return `true`; the
    [`CommandRefusedError`](@ref) names all RedPitayas that refused.
    """
    $op(rpc::RedPitayaCluster) = setAll($op, rpc)
    batchIndices(::typeof($op), rpc::RedPitayaCluster) = collect(1:length(rpc))
  end
end

for op in [:stopTransmission, :enableInstantReset, :outputsStopped]
  @eval begin
    @doc """
        $($op)(rpc::RedPitayaCluster)

    As with single RedPitaya, for all RedPitayas in a cluster. Return a vector with one value per RedPitaya.
    """
    $op(rpc::RedPitayaCluster) = onAll($op, rpc)
    batchIndices(::typeof($op), rpc::RedPitayaCluster) = collect(1:length(rpc))
  end
end

"""
    connect(rpc::RedPitayaCluster)

As with single RedPitaya, but applied to all RedPitayas in a cluster, one after the other and
the primary first. If one fails, the RedPitayas connected so far are disconnected again.
"""
function connect(rpc::RedPitayaCluster)
  connectInOrder!(RedPitaya[], rpc) do _, rp
    connect(rp)
    rp
  end
  return nothing
end
batchIndices(::typeof(connect), rpc::RedPitayaCluster) = collect(1:length(rpc))

"""
    disconnect(rpc::RedPitayaCluster)

As with single RedPitaya, but applied to all RedPitayas in a cluster.
"""
function disconnect(rpc::RedPitayaCluster)
  foreach(disconnect, rpc)
  return nothing
end
batchIndices(::typeof(disconnect), rpc::RedPitayaCluster) = collect(1:length(rpc))

"""
    masterTrigger!(rpc::RedPitayaCluster, val::Bool)

Set the master trigger of the cluster to `val`. Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.

For `val` equals to true this is the same as calling the function on the RedPitaya returned by `master(rpc)`.
If `val` is false then the keepAliveReset is set to true for all RedPitayas in the cluster
before the master trigger is disabled. Afterwards the keepAliveReset is set to false again.

See also [`master`](@ref), [`keepAliveReset!`](@ref).
"""
function masterTrigger!(rpc::RedPitayaCluster, val::Bool)
  if val
    foreach(checkPLClock, rpc)
    return masterTrigger!(master(rpc), true)
  end
  # A failure of one step must not keep the trigger on
  try
    keepAliveReset!(rpc, true)
  finally
    try
      masterTrigger!(master(rpc), false)
    finally
      keepAliveReset!(rpc, false)
    end
  end
  return true
end


for op in [:waveformDAC, :signalTypeDAC, :amplitudeDAC, :frequencyDAC, :phaseDAC]
  @eval begin
    @doc """
        $($op)(rpc::RedPitayaCluster, chan::Integer, component::Integer)

    As with single RedPitaya. The `chan` index refers to the total channel available in a cluster, two per `RedPitaya`.
    For example channel `4` would refer to the second channel of the second `RedPitaya`.
    """
    function $op(rpc::RedPitayaCluster, chan::Integer, component::Integer)
      return $op(boardChannel(rpc, chan)..., component)
    end
    batchIndices(::typeof($op), rpc::RedPitayaCluster, chan, component) = [boardIndex(rpc, chan)]
    batchTransformArgs(::typeof($op), rpc::RedPitayaCluster, idx, chan, component) = (mod1(chan, 2), component)
  end
end
for op in [:waveformDAC!, :signalTypeDAC!, :amplitudeDAC!, :frequencyDAC!, :phaseDAC!]
  @eval begin
    @doc """
        $($op)(rpc::RedPitayaCluster, chan::Integer, component::Integer, value)

    As with single RedPitaya. The `chan` index refers to the total channel available in a cluster, two per `RedPitaya`.
    For example channel `4` would refer to the second channel of the second `RedPitaya`.
    """
    function $op(rpc::RedPitayaCluster, chan::Integer, component::Integer, value)
      return $op(boardChannel(rpc, chan)..., component, value)
    end
    batchIndices(::typeof($op), rpc::RedPitayaCluster, chan, component, value) = [boardIndex(rpc, chan)]
    batchTransformArgs(::typeof($op), rpc::RedPitayaCluster, idx, chan, component, value) = (mod1(chan, 2), component, value)
  end
end

for op in [:offsetDAC, :rampingDAC, :enableRamping, :enableRampDown, :startRampDown!]
  @eval begin
    @doc """
        $($op)(rpc::RedPitayaCluster, chan::Integer)

    As with single RedPitaya. The `chan` index refers to the total channel available in a cluster, two per `RedPitaya`.
    For example channel `4` would refer to the second channel of the second `RedPitaya`.
    """
    function $op(rpc::RedPitayaCluster, chan::Integer)
      return $op(boardChannel(rpc, chan)...)
    end
    batchIndices(::typeof($op), rpc::RedPitayaCluster, chan) = [boardIndex(rpc, chan)]
    batchTransformArgs(::typeof($op), rpc::RedPitayaCluster, idx, chan) = (mod1(chan, 2))
  end
end
for op in [:offsetDAC!, :rampingDAC!, :enableRamping!, :enableRampDown!]
  @eval begin
    @doc """
        $($op)(rpc::RedPitayaCluster, chan::Integer, value)

    As with single RedPitaya. The `chan` index refers to the total channel available in a cluster, two per `RedPitaya`.
    For example channel `4` would refer to the second channel of the second `RedPitaya`.
    """
    function $op(rpc::RedPitayaCluster, chan::Integer, value)
      return $op(boardChannel(rpc, chan)..., value)
    end
    batchIndices(::typeof($op), rpc::RedPitayaCluster, chan, value) = [boardIndex(rpc, chan)]
    batchTransformArgs(::typeof($op), rpc::RedPitayaCluster, idx, chan, value) = (mod1(chan, 2), value)
  end
end

for op in [:waveformDAC!, :scaleWaveformDAC!]
  @eval begin
    function $op(rpc::RedPitayaCluster, channel::Integer, value)
      return $op(boardChannel(rpc, channel)..., value)
    end
  end
end

# Board of channel `chan` of the cluster, two per RedPitaya
function boardIndex(rpc::RedPitayaCluster, chan::Integer)
  1 <= chan <= numChan(rpc) || throw(ArgumentError("channel must be between 1 and $(numChan(rpc)) (two per RedPitaya), not $chan"))
  return div(chan - 1, 2) + 1
end
boardChannel(rpc::RedPitayaCluster, chan::Integer) = (rpc[boardIndex(rpc, chan)], mod1(chan, 2))

function rampingStatus(rpc::RedPitayaCluster)
  result = Array{RampingStatus}(undef, length(rpc))
  @sync for (d, rp) in enumerate(rpc)
    @async result[d] = rampingStatus(rp)
  end
  return result
end
batchIndices(::typeof(rampingStatus), rpc::RedPitayaCluster) = collect(1:length(rpc))

for op in [:rampDownDone, :rampUpDone]
  @eval begin
    function $op(rpc::RedPitayaCluster)
      result = [false for i = 1:length(rpc)]
      @sync for (d, rp) in enumerate(rpc)
        @async result[d] = $op(rp)
      end
      return all(result)
    end
  end
end

"""
    execute!(rpc::RedPitayaCluster, batch::ScpiBatch)

Executes all commands of the given batch. Returns an array of the results in the order of the commands.

Each element of the result array is again an array containing the return values of the RedPitayas.
An element of an inner array is `nothing` if the command has no return value.

Throws a [`CommandRefusedError`](@ref) that lists all refused commands of all RedPitayas. The others have been
carried out then.
"""
function execute!(rpc::RedPitayaCluster, batch::ScpiBatch)
  foreach(((f, args),) -> warnLongRamp(f, args...), batch.cmds)
  # Send cmd after cmd to each "affected" RedPitaya
  cmds = [Vector{String}() for i =1:length(rpc)]
  for (f, args) in batch.cmds
    indices = batchIndices(f, rpc, args...)
    for idx in indices
      push!(cmds[idx], scpiCommand(f, batchTransformArgs(f, rpc, idx, args...)...))
    end
  end
  # Hold the locks of all affected RedPitayas from the first send to the last reply.
  # Taking them in index order keeps two concurrent batches from deadlocking.
  affected = findall(!isempty, cmds)
  foreach(i -> lock(rpc[i].lock), affected)
  try
    return execute_!(rpc, batch, cmds)
  finally
    foreach(i -> unlock(rpc[i].lock), reverse(affected))
  end
end

function execute_!(rpc::RedPitayaCluster, batch::ScpiBatch, cmds::Vector{Vector{String}})
  @sync for (i, cmd) in enumerate(cmds)
    @async begin
      if !isempty(cmd)
        cmdStr = join(cmd, rpc[i].delim)
        send(rpc[i], cmdStr)
        Sockets.quickack(rpc[i].socket, true)
      end
    end
  end
  results = []
  refused = CommandRefusedError([])
  position = zeros(Int, length(rpc))
  # Retrieve results from each "affected" RedPitaya for each cmd
  for (f, args) in batch.cmds
    # Untyped: parseReturn can return a different type than scpiReturn(f).
    result = Array{Any}(nothing, length(rpc))
    indices = batchIndices(f, rpc, args...)
    @sync for idx in indices
      cmd = cmds[idx][position[idx] += 1]
      @async begin
        if !isnothing(scpiReturn(f))
          reply = receive(rpc[idx], getTimeout())
          Sockets.quickack(rpc[idx].socket, true)
          code = scpiReturn(f) == Bool ? refusalCode(cmd, reply) : nothing
          if isnothing(code)
            result[idx] = parseReturn(f, reply)
            updateLocalCopy!(rpc[idx], f, args, result[idx])
          else
            append!(refused.refusals, CommandRefusedError(rpc[idx], cmd, code).refusals)
          end
        end
      end
    end
    push!(results, result)
  end
  isempty(refused.refusals) || throw(refused)
  return results
end

"""
    execute!(f::Function, rp::Union{RedPitaya, RedPitayaCluster})

Open a `ScpiBatch` and evaluate the function `f`. If no exception was thrown, execute the opened batch.

See also [`ScpiBatch`](@ref), [`push!`](@ref), [`@add_batch`](@ref)
# Examples
```julia
julia>  execute!(rp) do b
          @add_batch b serverMode!(rp, CONFIGURATION)
          @add_batch b amplitudeDAC!(rp, 1, 1, 0.2)
        end
```
"""
function execute!(f::Function, rp::Union{RedPitaya, RedPitayaCluster})
  scpiBatch = ScpiBatch()
  try
    f(scpiBatch)
  catch ex
    rethrow()
  end
  return execute!(rp, scpiBatch)
end

export waitSequenceStopped, stopOutputsAndTrigger!

"""
    waitSequenceStopped(rpu::Union{RedPitaya, RedPitayaCluster}; timeout = getTimeout())

Wait until no `RedPitaya` in `rpu` reports a running sequence: either the trigger is off, or the sequence
has played all its steps and the ramp-down after them is over. The function only waits; use
[`stopOutputsAndTrigger!`](@ref) to stop a sequence. Throw an error naming the
`RedPitaya` if its sequence is still running after `timeout` seconds.

After the trigger goes off, the server notices it only on the next pass of its control loop
and rejects sequence commands until then. Call this function before configuring the next
sequence after a trigger window that ended with an external trigger.
"""
function waitSequenceStopped(rpu::Union{RedPitaya, RedPitayaCluster}; timeout = getTimeout())
  deadline = time() + timeout
  for rp in rpu
    while serverStatus(rp).dacEnabled
      if time() > deadline
        error("RP $(rp.host) still reports a running sequence $timeout s after the stop was requested")
      end
      sleep(0.01)
    end
  end
  return nothing
end

"""
    stopOutputsAndTrigger!(rpu::Union{RedPitaya, RedPitayaCluster}; timeout = getTimeout())

Stop the outputs and the recording, with or without a sequence: stop the outputs with
[`stopOutputs!`](@ref) (channels with ramping enabled ramp down, the others and the slow outputs stop
at once), wait until the ramp is done, switch the master trigger off and wait until no `RedPitaya`
reports a running sequence. The recording runs on during the ramp. The master trigger is switched off even if the ramp-down does not
finish within the ramping time plus `timeout` seconds; the function then throws an error. Use
[`masterTrigger!`](@ref) with `false` for an immediate stop.
"""
function stopOutputsAndTrigger!(rpu::Union{RedPitaya, RedPitayaCluster}; timeout = getTimeout())
  if masterTrigger(rpu)
    rampingChannels = [(rp, ch) for rp in rpu for ch in 1:2 if enableRamping(rp, ch)]
    try
      stopOutputs!(rpu)
      if !isempty(rampingChannels)
        deadline = time() + maximum(rampingDAC(rp, ch) for (rp, ch) in rampingChannels) + timeout
        while !all(rampDownDone(rp) for rp in rpu)
          if time() > deadline
            error("The ramp-down did not finish in time; the master trigger was switched off without it")
          end
          sleep(0.01)
        end
      end
    finally
      masterTrigger!(rpu, false)
    end
  end
  waitSequenceStopped(rpu; timeout)
  return nothing
end
