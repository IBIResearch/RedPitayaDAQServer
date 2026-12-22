module RedPitayaDAQServer

# package code goes here

using Base: UInt16
using Sockets
import Sockets: send, connect

using Statistics
using LinearAlgebra
import LinearAlgebra: normalize

import Base: reset, iterate, length, push!, pop!

export RedPitaya, CommandRefusedError, send, receive, query, disconnect, ServerMode, serverMode, serverMode!, CONFIGURATION, ACQUISITION, TRANSMISSION, getLog, ScpiBatch, execute!, clear!, @add_batch

# TODO: The update stuff increases load times quite a bit. Should we move this to a script?
# using ProgressMeter
# using Downloads
# using Scratch
# using GitHub
# using URIs
# using ZipFile

const _awgBufferSize = 16384

"""
    RedPitaya

Struct representing a connection to a RedPitayaDAQServer.

Contains the sockets used for communication and connection related metadata. Also contains fields for 
client specific concepts such as periods, frames and calibration values. 
"""
mutable struct RedPitaya
  host::String
  port::Int64
  dataPort::Int64
  delim::String
  socket::TCPSocket
  dataSocket::TCPSocket
  # Copy of the setting of the server, so converting samples needs no query
  decimation::Int64
  samplesPerPeriod::Int64
  periodsPerFrame::Int64
  isConnected::Bool
  isMaster::Bool
  destroyed::Bool
  calib::Matrix{Float64}
  # Set when a reply did not arrive in time: it may still arrive and would then be
  # taken as the reply to a later command. Cleared only by a new connection.
  outOfSync::Bool
  # Held for every command/reply exchange, so concurrent tasks do not read each
  # other's replies.
  lock::ReentrantLock
end

# Iterable Interface

length(rp::RedPitaya) = 1
iterate(rp::RedPitaya, state=1) = state > 1 ? nothing : (rp, state + 1)

"""
    send(rp::RedPitaya, cmd::String)

Send a command to the RedPitaya. Appends delimiter.
"""
function send(rp::RedPitaya,cmd::String)
  if rp.outOfSync
    error("RP $(rp.host): a reply did not arrive in time and may still arrive, so replies can no longer be matched to commands. Call connect(rp) to open a new connection; this ends the server session and stops a running output.")
  end
  @debug "RP $(rp.host) sent: $cmd"
  write(rp.socket,cmd*rp.delim)
end

const _timeout = Ref(5.0)
const _scaleWarning = 0.1

"""
    receive(rp::RedPitaya)

Receive a String from the RedPitaya command socket. Reads until a whole line is received
"""
function receive(rp::RedPitaya)
  return readline(rp.socket)[1:end]
end

"""
    receive(rp::RedPitaya, ch::Channel)

Receive a String from the RedPitaya command socket. Reads until a whole line is received and puts it in the supplied channel `ch`.
"""
function receive(rp::RedPitaya, ch::Channel)
  put!(ch, receive(rp))
end

"""
    receive(rp::RedPitaya, timeout::Number)

Receive a string from the RedPitaya command socket. Reads until a whole line is received or timeout seconds passed.
In the latter case an error is thrown.
"""
function receive(rp::RedPitaya, timeout::Number)
  ch = Channel()
  t = @async receive(rp, ch)
  result = nothing
  timeoutTimer = Timer(_ -> close(ch), timeout)
  try 
    result = take!(ch)
  catch e
    @async Base.throwto(t, EOFError())
    if e isa InvalidStateException
      rp.outOfSync = true
      error("Receive ran into timeout on RP $(rp.host); the connection is unusable until connect(rp) is called")
    else
      error("Unexpected state during receive on RP $(rp.host)")
    end
  finally
    close(timeoutTimer)
  end
  @debug "RP $(rp.host) received: $result"
  return result
end

"""
    query(rp::RedPitaya, cmd [, timeout = 5.0, N = 100])

Send a query to the RedPitaya command socket. Return reply as String.

Waits for `timeout` seconds and checks every `timeout/N` seconds.

See also [`receive`](@ref).
"""
function query(rp::RedPitaya, cmd::String, timeout::Number=getTimeout())
  lock(rp.lock) do
    send(rp, cmd)
    Sockets.quickack(rp.socket, true)
    receive(rp, timeout)
  end
end

const ERROR_CODES = Dict(
  0=>"The command failed",
  -1=>"Unspecified Error",
  -2=>"Value invalid or out of range!",
  -3=>"Channel index out of range!",
  -4=>"Component index out of range!",
  -5=>"Server is in invalid mode! Use serverMode! to switch",
  -6=>"Error during parsing of the SCPI command!",
  -7=>"Sequence is in invalid state",
  -8=>"Master trigger is on",
  -9=>"RAM writer did not stop within 500 ms",
  -10=>"Not supported by the FPGA image of this RedPitaya",
  -11=>"DIO0_N is high, which forces the role SECONDARY; remove the jumper",
  -12=>"No PL clock in this role",
  -13=>"The calibration could not be written to the EEPROM",
  -14=>"The EEPROM holds no usable factory calibration",
  -15=>"Only the outputs of Gen 2 boards support this load",
  -16=>"A complex amplitude and the H-bridge cannot be used on the same channel",
  -17=>"A complex amplitude needs the waveform SINE",
  -18=>"amplitudeDAC! and phaseDAC! need complexAmplitudeMode! false, complexAmplitudeDAC! needs it with SINE or COSINE",
)

"""
    CommandRefusedError

Thrown if a server refuses commands, for example a setting that needs `CONFIGURATION` mode during a
measurement. `refusals` holds the `host`, the `command` and the error `code` of each refused command;
a [`ScpiBatch`](@ref) or a cluster can have several. All other commands of the batch, and those to the
other boards of a cluster, have been carried out.
"""
struct CommandRefusedError <: Exception
  refusals::Vector{NamedTuple{(:host, :command, :code), Tuple{String, String, Int}}}
end
CommandRefusedError(rp::RedPitaya, command, code) = CommandRefusedError([(host = rp.host, command = command, code = code)])

function Base.showerror(io::IO, e::CommandRefusedError)
  lines = map(e.refusals) do r
    "RP $(r.host) refused \"$(r.command)\": " * get(ERROR_CODES, r.code, "Unknown error code $(r.code)")
  end
  print(io, "CommandRefusedError: ", join(lines, "\n"))
end

# The error code if the server refused `command`, otherwise `nothing`. A query (with ?) can reply 0 for
# false, all other commands reply 1 if they were carried out.
function refusalCode(command, reply)
  code = parse(Int, reply)
  return code < 0 || (code == 0 && !occursin('?', command)) ? code : nothing
end

# Bool reply of `command`; throws if the server refused it.
function checkReply(rp::RedPitaya, command, reply)
  code = refusalCode(command, reply)
  isnothing(code) || throw(CommandRefusedError(rp, command, code))
  return parseReturn(Bool, reply)
end

parseReturn(f::Function, ret) = parseReturn(scpiReturn(f), ret)
function parseReturn(T::DataType, ret)
  if T == String
    return ret[2:end-1] # Strings are wrapped like this: "\"OUT\""
  elseif T == Bool
    return parse(Int, ret) > 0
  else
    parse(T, ret)
  end
end

# Channel and component numbers of the client start at 1, those of the server at 0.
channelIndex(channel) = 1 <= channel <= 2 ? Int(channel) - 1 : throw(ArgumentError("channel must be 1 or 2, not $channel"))
componentIndex(component) = 1 <= component <= 4 ? Int(component) - 1 : throw(ArgumentError("component must be between 1 and 4, not $component"))

"""
    query(rp::RedPitaya, cmd, T::Type [timeout = 5.0, N = 100])

Send a query to the RedPitaya. Parse reply as `T`. With `Bool`, throw a [`CommandRefusedError`](@ref) if the
server refuses the command.

Waits for `timeout` seconds and checks every `timeout/N` seconds.
"""
function query(rp::RedPitaya, cmd::String, T::Type, timeout::Number=getTimeout())
  reply = query(rp, cmd, timeout)
  return T == Bool ? checkReply(rp, cmd, reply) : parseReturn(T, reply)
end

# connect with timeout implementation
function connectTimeout(host, port::Integer, timeout::Number)
  s = TCPSocket()
  timedOut = false
  t = Timer(_ -> (timedOut = true; close(s)), timeout)
  try
    Sockets.connect(s, host, port)
  catch e
    timedOut || error("Could not connect to $(host) on port $(port): $(sprint(showerror, e))")
    error("Could not connect to $(host) on port $(port) 
            since the operations was timed out after $(timeout) seconds!")
  finally
    close(t)
  end
  return s
end

# A server from version 0.12 on answers the first command of a connection with BUSY and closes it, if
# the last session does not end within 3 s. This must be the first query of a connection, with the full
# timeout: the server may also load the FPGA image before it answers.
function checkNotBusy(rp::RedPitaya)
  if startswith(query(rp, "RP:MODe?"), "BUSY")
    disconnect(rp)
    error("RP $(rp.host) refused the connection: its last session is still ending, usually because its outputs are ramping down. Connect again when the ramp-down has finished.")
  end
  return nothing
end

# Client, server and FPGA image have to be of the same minor version. The other functions rely on
# it: an older server does not know all commands, and with an older image it answers queries with
# an error code that looks like a value.
function checkVersions(rp::RedPitaya)
  client, server, image = pkgversion(@__MODULE__), serverversion(rp), imgversion(rp)
  if !(client.minor == server == image)
    disconnect(rp)
    serverName = server < 0 ? "before 0.11" : "0.$server"
    imageName = image < 0 ? "before 7" : "$image"
    error("RP $(rp.host): the versions do not fit together: client $client, server $serverName, FPGA image $imageName. Install the client and the SD card image of the same release.")
  end
  return nothing
end

function connect(rp::RedPitaya)
  lock(rp.lock) do
    if rp.outOfSync
      close(rp.socket)
      close(rp.dataSocket)
      rp.isConnected = false
      rp.outOfSync = false
    end
    if !rp.isConnected
      rp.socket = connectTimeout(rp.host, rp.port, getTimeout())
      Sockets.nagle(rp.socket, false)
      rp.dataSocket = connectTimeout(rp.host, rp.dataPort, getTimeout())
      rp.isConnected = true
      checkNotBusy(rp)
      checkVersions(rp)
      updateLocalCopies!(rp)
      temp = findall([calibDACScale(rp, 1) < _scaleWarning, calibDACScale(rp, 2) < _scaleWarning])
      if length(temp) > 0
        @warn "RP $(rp.host): Channels $(string(temp)) have a small DAC scale calibration value. If this is not intended use calibDACScale!(rp, i, 1.0) to set a default scale."
      end

      source = calibSource(rp)
      if source == "DAMAGED"
        @warn "RP $(rp.host): the calibration in the EEPROM is damaged, the server uses the factory calibration. Store the calibration again or call calibReset!(rp)."
      elseif source == "IDEAL"
        @warn "RP $(rp.host): no calibration in the EEPROM, voltages can be wrong by 10 % (LV) to 50 % (HV)."
      end
    end
  end
end

# Closes without taking rp.lock: a task that holds it while it waits for a reply is woken by
# the closed socket.
function disconnect(rp::RedPitaya)
  if rp.isConnected && !rp.destroyed
    rp.isConnected = false
    close(rp.socket)
    close(rp.dataSocket)
  end
  return nothing
end

"""
    getLog(rp::RedPitaya, log::IO)

Write the current log file of the server to `log` and close `log`. Throws if no data arrives for
[`getTimeout()`](@ref) seconds; the connection is unusable then until `connect(rp)` is called.
"""
function getLog(rp::RedPitaya, log)
  lock(rp.lock) do
    lastData = time()
    timedOut = false
    watch = Timer(0.1; interval = 0.1) do _
      if !timedOut && time() - lastData > getTimeout()
        timedOut = true
        rp.outOfSync = true
        close(rp.dataSocket)
      end
    end
    try
      send(rp, "RP:LOG?")
      remaining = read(rp.dataSocket, Int64)
      while remaining > 0
        buff = read(rp.dataSocket, min(1024, remaining))
        isempty(buff) && throw(EOFError())
        remaining -= length(buff)
        lastData = time()
        write(log, buff)
      end
    catch
      timedOut && error("RP $(rp.host): no log data for $(getTimeout()) s; the connection is unusable until connect(rp) is called")
      rethrow()
    finally
      close(watch)
      close(log)
    end
  end
  return nothing
end

function stringToEnum(enumType::Type{T}, value::AbstractString) where {T <: Enum}
  stringInstances = string.(instances(enumType))
  # If lowercase is not sufficient one could try Unicode.normalize with casefolding
  index = findfirst(isequal(lowercase(value)), lowercase.(stringInstances))
  if isnothing(index)
    throw(ArgumentError("$value cannot be resolved to an instance of $(enumType). Possible instances are: " * join(stringInstances, ", ", " and ")))
  end
  return instances(enumType)[index]
end

function imgversion(rp::RedPitaya)
  try 
    return query(rp, scpiCommand(imgversion), scpiReturn(imgversion), 0.5)
  catch e
    # Servers before version 0.7 do not know the command and send no reply, so no
    # late reply is pending; the version query below verifies that the server answers.
    rp.outOfSync = false
    query(rp, "SYSTem:VERSion?", Float32, 0.5)
    @warn "imgversion was added with Version 0.7, the RedPitaya is running an older version!"
    return -1    
  end
end
scpiCommand(::typeof(imgversion)) = "RP:VERsion:IMAGe?"
scpiReturn(::typeof(imgversion)) = UInt32

function serverversion(rp::RedPitaya)
  try 
    return query(rp, scpiCommand(serverversion), scpiReturn(serverversion), 0.5)
  catch e
    # Servers before version 0.11 do not know the command and send no reply, so no
    # late reply is pending; the version query below verifies that the server answers.
    rp.outOfSync = false
    query(rp, "SYSTem:VERSion?", Float32, 0.5)
    @warn "serverversion was added with Version 0.11, the RedPitaya is running an older server!"
    return -1    
  end
end
scpiCommand(::typeof(serverversion)) = "RP:VERsion:SERVer?"
scpiReturn(::typeof(serverversion)) = UInt32

"""
    ServerMode

Represent the different modes the server can be in. Valid values are `CONFIGURATION`, `ACQUISITION` and `TRANSMISSION`.

Many settings can only be changed in `CONFIGURATION` mode. In another mode the server refuses them, and the
client throws a [`CommandRefusedError`](@ref).

See also [`serverMode`](@ref), [`serverMode!`](@ref).
"""
@enum ServerMode CONFIGURATION ACQUISITION TRANSMISSION

"""
    serverMode(rp::RedPitaya)

Return the mode of the server.

# Examples
```julia
julia> serverMode!(rp, ACQUISITION);
true

julia> serverMode(rp)
ACQUISITION
```
"""
function serverMode(rp::RedPitaya)
  return stringToEnum(ServerMode, strip(query(rp, scpiCommand(serverMode)), '\"'))
end
scpiCommand(::typeof(serverMode)) = "RP:MODe?"
scpiReturn(::typeof(serverMode)) = ServerMode
parseReturn(::typeof(serverMode), ret) = stringToEnum(ServerMode, strip(ret, '\"'))

"""
    serverMode!(rp::RedPitaya, mode::ServerMode)

Set the mode of the server. Valid values are "`CONFIGURATION`" and "`ACQUISITION`".

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.

# Examples
```julia
julia> serverMode!(rp, ACQUISITION);
true

julia> serverMode(rp)
ACQUISITION
```
"""
function serverMode!(rp::RedPitaya, mode::String)
  return serverMode!(rp, stringToEnum(ServerMode, mode))
end
"""
    serverMode!(rp::RedPitaya, mode::ServerMode)

Set the mode of the server.

Switching to `CONFIGURATION` returns only after the server no longer reports a running
sequence (see [`waitSequenceStopped`](@ref)); it throws an error if the sequence is still
running after [`getTimeout()`](@ref) seconds, for example because the trigger is still on.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.

# Examples
```julia
julia> serverMode!(rp, ACQUISITION);
true

julia> serverMode(rp)
ACQUISITION
```
"""
function serverMode!(rp::RedPitaya, mode::ServerMode)
  result = query(rp, scpiCommand(serverMode!, mode), scpiReturn(serverMode!))
  if result && mode == CONFIGURATION
    waitSequenceStopped(rp)
  end
  return result
end
scpiCommand(::typeof(serverMode!), mode) = string("RP:MODe ", string(mode))
scpiReturn(::typeof(serverMode!)) = Bool


"""
    ScpiBatch

Struct representing a batch of SCPI commands for a RedPitaya. Only commands that interact exclusively with the command socket should be used in a batch.
The calibration functions (`calib...`) cannot be used in a batch; [`execute!`](@ref) throws before it sends anything.
"""
struct ScpiBatch
  cmds::Vector{Pair{Function, Tuple}}
end
ScpiBatch() = ScpiBatch([])

"""
    push!(batch::ScpiBatch, cmd::Pair{K, T}) where {K<:Function, T<:Tuple}

Add the given function and arguments to the batch
# Examples
```julia
julia> batch = ScpiBatch() 

julia> push!(batch, amplitudeDAC! => (1, 1, 0.2))
```  
"""
push!(batch::ScpiBatch, cmd::Pair{K, T}) where {K<:Function, T<:Tuple} = push!(batch.cmds, cmd)
push!(batch::ScpiBatch, cmd::Pair{K, T}) where {K<:Function, T<:Any} = push!(batch, cmd.first => (cmd.second,))
"""
    pop!(batch::ScpiBatch)

Remove the last added command from the batch
"""
pop!(batch::ScpiBatch) = pop!(batch.cmds)

"""
    clear!(batch::ScpiBatch)

Remove all commands from the batch and return it.
"""
function clear!(batch::ScpiBatch)
  empty!(batch.cmds)
  return batch
end

# Read the settings that `rp` keeps a copy of. Also needed after a command that applies the default
# configuration: it sets the decimation and switches the input filter on, which changes the scale.
function updateLocalCopies!(rp::RedPitaya)
  rp.decimation = decimation(rp)
  updateCalib!(rp)
  return nothing
end

# Settings that `rp` keeps a copy of have a method; called with the result of every batched command.
updateLocalCopy!(rp::RedPitaya, f::Function, args, result) = nothing

"""
    execute!(rp::RedPitaya, batch::ScpiBatch)

Executes all commands of the given batch. Returns an array of the results in the order of the commands.
An element is `nothing` if the command has no return value.

Throws a [`CommandRefusedError`](@ref) that lists all commands the server refused. The others have been
carried out then.
"""
function execute!(rp::RedPitaya, batch::ScpiBatch)
  foreach(((f, args),) -> warnLongRamp(f, args...), batch.cmds)
  lock(rp.lock) do
    # Send everything first
    cmds = [scpiCommand(f, args...) for (f, args) in batch.cmds]
    send(rp, join(cmds, rp.delim))
    # Then receive every reply before parsing any, so a failed parse leaves no reply of this
    # batch in the socket for the following queries
    Sockets.quickack(rp.socket, true)
    replies = Array{Any}(nothing, length(batch.cmds))
    for (i, (f, _)) in enumerate(batch.cmds)
      if !isnothing(scpiReturn(f))
        replies[i] = receive(rp, getTimeout())
        Sockets.quickack(rp.socket, true) # quickack can be reset after tcp operations
      end
    end
    result = Array{Any}(nothing, length(batch.cmds))
    refused = CommandRefusedError([])
    for (i, (f, args)) in enumerate(batch.cmds)
      if !isnothing(replies[i])
        code = scpiReturn(f) == Bool ? refusalCode(cmds[i], replies[i]) : nothing
        if isnothing(code)
          result[i] = parseReturn(f, replies[i])
          updateLocalCopy!(rp, f, args, result[i])
        else
          append!(refused.refusals, CommandRefusedError(rp, cmds[i], code).refusals)
        end
      end
    end
    isempty(refused.refusals) || throw(refused)
    return result
  end
end

"""
    @add_batch batch cmd

Append a usual RedPitaya function to the given batch instead of evaluating it directly.

See also [`ScpiBatch`](@ref), [`push!`](@ref), [`execute!`](@ref)

# Examples
```julia
julia>  execute!(rp) do b
          @add_batch b serverMode!(rp, CONFIGURATION)
        end
```
"""
macro add_batch(batch::Symbol, expr::Expr)
  if expr.head != :call
    throw(ArgumentError("$expr is not a function call"))
  end
  func = expr.args[1]
  tuple = Expr(:call)
  push!(tuple.args, :tuple)
  for arg in expr.args[3:end]
    push!(tuple.args, :($(esc(arg))))
  end
  return :(push!($(esc(batch)), $func => $tuple))
end


include("DAC.jl")
include("Sequence.jl")
include("ADC.jl")
include("Cluster.jl")
include("ClusterView.jl")
include("Acquisition.jl")
include("SlowIO.jl")
include("InputFilter.jl")
include("EEPROM.jl")
include("CounterTrigger.jl")
include("Counter.jl")
include("Clock.jl")
include("Status.jl")
include("Chirp.jl")
include("ComplexAmplitude.jl")
include("Gen2.jl")
#include("Utility.jl")

function destroy(rp::RedPitaya)
  disconnect(rp)
  rp.destroyed = true
end

"""
    RedPitaya(ip [, port = 5025, dataPort=5026, isMaster = false])

Construct a `RedPitaya`.

During the construction the connection
is established and the calibration values are loaded from the RedPitayas EEPROM.
Throws an error if a timeout occurs while attempting to connect, or if the minor versions of the client, the
server and the FPGA image differ.

# Examples
```julia
julia> rp = RedPitaya("192.168.1.100");

julia> decimation!(rp, 8)
true

julia> decimation(rp)
8
```
"""
function RedPitaya(host::String, port::Int64=5025, dataPort::Int64=5026, isMaster::Bool=true)

  rp = RedPitaya(host, port, dataPort, "\n", TCPSocket(), TCPSocket(), 1, 1, 1, false, isMaster, false, zeros(2, 2), false, ReentrantLock())

  connect(rp)

  # Closing a socket waits for libuv, and a finalizer must not switch tasks
  finalizer(d -> @async(destroy(d)), rp)
  return rp
end

scpiCommand(f::Function, args...) = throwUnsupported(scpiCommand, f, args, "a batch", "Call it directly, outside of the batch.")

# Error of the fallback methods of `table`, which has a method for every function that works in a batch.
function throwUnsupported(table::Function, f::Function, args, batch, advice)
  if length(methods(table, Tuple{typeof(f), Vararg})) > 1   # more than the fallback
    throw(ArgumentError("$f does not accept the arguments ($(join(("$(repr(a))::$(typeof(a))" for a in args), ", "))); see ?$f"))
  end
  throw(ArgumentError("$f cannot be used in $batch. $advice"))
end
scpiReturn(f::Function) = typeof(nothing)

export setTimeout
"""
    setTimeout(seconds)

Set the timeout used in all functions of the package (default 5 s).
"""
setTimeout(_timeoutParam::T) where T <: Real = global _timeout[] = _timeoutParam

export getTimeout
"""
    getTimeout()

Return the timeout used in all functions of the package in seconds.
"""
getTimeout() = _timeout[]


end # module
