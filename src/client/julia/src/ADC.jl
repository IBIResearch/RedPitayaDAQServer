export TriggerMode, INTERNAL, EXTERNAL, ADCPerformanceData, RPStatus, PerformanceData, RPPerformance, RPInfo,
decimation, decimation!, numChan, samplesPerPeriod, samplesPerPeriod!, periodsPerFrame, periodsPerFrame!,
currentWP, currentPeriod, currentFrame, masterTrigger, masterTrigger!, keepAliveReset, keepAliveReset!, triggerWait, triggerWait!, leadIn, leadIn!,
triggerMode, triggerMode!, overwritten, corrupted, serverStatus, performanceData,
readSamples, startPipelinedData, stopTransmission, triggerPropagation, triggerPropagation!, firEnabled, firEnabled!

"""
    TriggerMode

Represent the different trigger modes the FPGA image can have. Valid value are `INTERNAL` and `EXTERNAL`.

See [`triggerMode`](@ref), [`triggerMode!`](@ref).
"""
@enum TriggerMode INTERNAL EXTERNAL

"""
    ADCPerformanceData

Performance data of the transfer of a chunk of samples.

# Fields
- `deltaRead`: samples between the write pointer and the start of the chunk when the server began to send it
- `deltaSend`: samples recorded while the chunk was sent
- `chunkSize`: samples in the chunk
"""
struct ADCPerformanceData
  deltaRead::UInt64
  deltaSend::UInt64
  chunkSize::UInt64
end

"""
    RPStatus

Status flags of a RedPitaya, see [`serverStatus`](@ref).

# Fields
- `overwritten`: requested samples were overwritten before they were sent
- `corrupted`: samples could have been overwritten while they were sent
- `stepsLost`: the server did not write steps of the sequence in time
- `adcEnabled`: the master trigger is on
- `dacEnabled`: a sequence is active
- `plClockMissing`: the FPGA has no clock
- `plConfigLost`: the FPGA lost its settings, see [`clearClockStatus!`](@ref)
- `saturated`: a receive channel saturated since the trigger, see [`saturated`](@ref)
"""
struct RPStatus
  overwritten::Bool
  corrupted::Bool
  stepsLost::Bool
  adcEnabled::Bool
  dacEnabled::Bool
  plClockMissing::Bool
  plConfigLost::Bool
  saturated::Bool # a channel since the trigger, see the function saturated
end

RPStatus(statusRaw::Integer) = RPStatus((statusRaw >> 0) & 1, (statusRaw >> 1) & 1, (statusRaw >> 2) & 1, (statusRaw >> 3) & 1, (statusRaw >> 4) & 1,
                                        (statusRaw >> 5) & 1, (statusRaw >> 6) & 1, (statusRaw >> 7) & 1)

"""
    PerformanceData

Performance data and status of a chunk of samples.

# Fields
- `wpRead`: write pointer of the first sample of the chunk
- `adc`: [`ADCPerformanceData`](@ref)
- `dac`: [`DACPerformanceData`](@ref)
- `status`: [`RPStatus`](@ref)
"""
struct PerformanceData
  wpRead::UInt64
  adc::ADCPerformanceData
  dac::DACPerformanceData
  status::RPStatus
end

"""
    RPPerformance

The [`PerformanceData`](@ref) of all chunks that one RedPitaya sent, in the field `data`.
"""
struct RPPerformance
  data::Vector{PerformanceData}
end

"""
    RPInfo()

Collects the performance data of a readout: pass it as `rpInfo` to [`readSamples`](@ref). The field
`performances` has one [`RPPerformance`](@ref) per RedPitaya.
"""
struct RPInfo
  performances::Vector{RPPerformance}
end

function RPInfo()
  return RPInfo([RPPerformance([])])
end

function dataRate(chunkSize, deltaSend, decimation; unit="Mbits")
  bitsPerSample = (chunkSize * 4 * 8) / deltaSend # 4 bytes per samples
  freq = div(125e6, decimation)
  bitsPerSec = bitsPerSample * freq 
  return bitsPerSec/1e6 #TODO unit conversion
end


function dataRate(adc::ADCPerformanceData, decimation; unit ="Mbits")
  return dataRate(adc.chunkSize, adc.deltaSend, decimation)
end

"""
    decimation(rp::RedPitaya)

Return the decimation of the RedPitaya.

# Examples
```julia
julia> decimation!(rp, 8)
true

julia> decimation(rp)
8
```
"""
decimation(rp::RedPitaya) = query(rp, scpiCommand(decimation), scpiReturn(decimation))
scpiCommand(::typeof(decimation)) = "RP:ADC:DECimation?"
scpiReturn(::typeof(decimation)) = Int64
"""
    decimation!(rp::RedPitaya, dec)

Set the decimation of the RedPitaya. Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.

# Examples
```julia
julia> decimation!(rp, 8)
true

julia> decimation(rp)
8
```
"""
function decimation!(rp::RedPitaya, dec)
  if dec < 8 || dec > 8192 || mod(dec, 2) != 0
    error("Decimation must be an even value between 8 and 8192. Supplied value is $dec.")
  end

  result = query(rp, scpiCommand(decimation!, Int64(dec)), scpiReturn(decimation!))
  updateLocalCopy!(rp, decimation!, (dec,), result)
  return result
end
function updateLocalCopy!(rp::RedPitaya, ::typeof(decimation!), (dec,), result)
  result && (rp.decimation = dec)
  return nothing
end
scpiCommand(::typeof(decimation!), dec) = string("RP:ADC:DECimation ", dec)
scpiReturn(::typeof(decimation!)) = Bool
"""
    numChan(rp::RedPitaya)

Return the number of ADC channel of a RedPitaya.
"""
numChan(rp::RedPitaya) = 2

"""
    samplesPerPeriod(rp::RedPitaya)

Return the number of samples per period.

# Example
```julia
julia> samplesPerPeriod!(rp, 256)
true

julia> samplesPerPeriod(rp)
256

```
"""
function samplesPerPeriod(rp::RedPitaya) 
  return rp.samplesPerPeriod
end
"""
    samplesPerPeriod!(rp::RedPitaya, value)
  
Set the number of samples per period.

# Example
```julia
julia> samplesPerPeriod!(rp, 256)
true

julia> samplesPerPeriod(rp)
256

```
"""
function samplesPerPeriod!(rp::RedPitaya, value)
  rp.samplesPerPeriod = value
  return true
end

"""
    periodsPerFrame(rp::RedPitaya)
  
Return the number of periods per frame.

# Example
```julia
julia> periodsPerFrame!(rp, 16)

julia> periodsPerFrame(rp)
16

```
"""
function periodsPerFrame(rp::RedPitaya) 
  return rp.periodsPerFrame
end
"""
    periodsPerFrame(rp::RedPitaya, value)
  
Set the number of periods per frame.

# Example
```julia
julia> periodsPerFrame!(rp, 16)

julia> periodsPerFrame(rp)
16

```
"""
function periodsPerFrame!(rp::RedPitaya, value)
  rp.periodsPerFrame = value
  return true
end

"""
    currentFrame(rp::RedPitaya)

Return the current frame of the RedPitaya based on the current writepointer, samples per period and periods per frame.

See also [`currentWP`](@ref), [`samplesPerPeriod`](@ref), [`periodsPerFrame`](@ref).
"""
function currentFrame(rp::RedPitaya)
  return Int64(floor(currentWP(rp) / (rp.samplesPerPeriod * rp.periodsPerFrame)))
end

"""
    currentPeriod(rp::RedPitaya)

Return the current period of the RedPitaya based on the current writepointer and samples per period.

See also [`currentWP`](@ref), [`samplesPerPeriod`](@ref).
"""
function currentPeriod(rp::RedPitaya) 
  return Int64(floor(currentWP(rp) / (rp.samplesPerPeriod)))
end

"""
    currentWP(rp::RedPitaya)

Return the current writepointer of the RedPitaya.
"""
currentWP(rp::RedPitaya) = query(rp, scpiCommand(currentWP), scpiReturn(currentWP))
scpiCommand(::typeof(currentWP)) = "RP:ADC:WP?"
scpiReturn(::typeof(currentWP)) = Int64

bufferSize(rp::RedPitaya) = query(rp,scpiCommand(bufferSize), scpiReturn(bufferSize))
scpiCommand(::typeof(bufferSize)) = "RP:ADC:BUFFER:SIZE?"
scpiReturn(::typeof(bufferSize)) = Int64

"""
    masterTrigger!(rp::RedPitaya, val::Bool)

Set the master trigger of the RedPitaya to `val`. Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.

# Example
```julia
julia> masterTrigger!(rp, true)
true

julia>masterTrigger(rp)
true
```
"""
function masterTrigger!(rp::RedPitaya, val)
  if val == true || val == "ON"
    checkPLClock(rp)
  end
  return query(rp, scpiCommand(masterTrigger!, val), scpiReturn(masterTrigger!))
end
scpiCommand(::typeof(masterTrigger!), val::Bool) = scpiCommand(masterTrigger!, val ? "ON" : "OFF")
scpiCommand(::typeof(masterTrigger!), val::String) = string("RP:TRIGger ", val)
scpiReturn(::typeof(masterTrigger!)) = Bool
"""
    masterTrigger(rp::RedPitaya)

Determine whether the master trigger is set.
# Example
```julia
julia> masterTrigger!(rp, true)

julia>masterTrigger(rp)
true
```
"""
masterTrigger(rp::RedPitaya) = occursin("ON", query(rp, scpiCommand(masterTrigger)))
scpiCommand(::typeof(masterTrigger)) = "RP:TRIGger?"
scpiReturn(::typeof(masterTrigger)) = String
parseReturn(::typeof(masterTrigger), ret) = occursin("ON", ret)

const MAX_TRIGGER_WAIT = 127

"""
    triggerWait!(rp::RedPitaya, cycles::Integer)

Let `rp` wait `cycles` clock cycles of 8 ns (0 to 127) after its trigger before it starts output
and recording; it passes the trigger on over SATA without the wait. In a cluster, the trigger reaches
each board about 4 cycles later than the one before it: with the waits, the first boards start together
with the last one. Only in `CONFIGURATION` mode. For a cluster use the method for `RedPitayaCluster`.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
function triggerWait!(rp::RedPitaya, cycles::Integer)
  return query(rp, string("RP:TRIGger:WAIT ", cycles), Bool)
end

"""
    triggerWait(rp::RedPitaya)

Return the clock cycles `rp` waits after its trigger.
"""
triggerWait(rp::RedPitaya) = query(rp, "RP:TRIGger:WAIT?", Int64)

"""
    leadIn!(rp::RedPitaya, val::Bool)

With `true`, the outputs and the sequence start 32 samples after the recording (the state after a start
of the server). The setting stays when the client disconnects.
The receive filters start from zero at the trigger and need 24 samples to settle: without the
lead-in, signals that are already present at the trigger (offsets, background, external sources)
are wrong in the first samples of a readout. [`readSamples`](@ref) skips the lead-in, so sample 0
still belongs to the start of the output. With `false` the outputs start with the trigger, for example
for devices that are started by the same trigger. The ringing of the filters around an output that starts
abruptly stays; use ramping for that.

Only in `CONFIGURATION` mode.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
function leadIn!(rp::RedPitaya, val::Bool)
  return query(rp, scpiCommand(leadIn!, val), scpiReturn(leadIn!))
end
scpiCommand(::typeof(leadIn!), val::Bool) = string("RP:TRIGger:LEADin ", val ? "ON" : "OFF")
scpiReturn(::typeof(leadIn!)) = Bool

"""
    leadIn(rp::RedPitaya)

Return whether the outputs start after a lead-in.
"""
leadIn(rp::RedPitaya) = occursin("ON", query(rp, "RP:TRIGger:LEADin?"))

"""
    keepAliveReset!(rp::RedPitaya, val::Bool)

With `true`, the memory writer and the sequence memory of the FPGA image are not reset while the trigger
is off. [`masterTrigger!`](@ref) uses this when it switches the trigger off, so that samples on their way
to the memory are still written; `false` then waits until the write pointer stands still. User programs do
not need this function.

It has nothing to do with the alive signal at `DIO4_P`, see [`watchdogAlive!`](@ref).

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
function keepAliveReset!(rp::RedPitaya, val::Bool)
  return query(rp, scpiCommand(keepAliveReset!, val), scpiReturn(keepAliveReset!))
end
scpiCommand(::typeof(keepAliveReset!), val::Bool) = scpiCommand(keepAliveReset!, val ? "ON" : "OFF")
scpiCommand(::typeof(keepAliveReset!), val::String) = string("RP:TRIGger:ALiVe ", val)
scpiReturn(::typeof(keepAliveReset!)) = Bool
"""
    keepAliveReset(rp::RedPitaya)

Determine whether the keepAliveReset is set.
"""
keepAliveReset(rp::RedPitaya) = occursin("ON", query(rp, scpiCommand(keepAliveReset)))
scpiCommand(::typeof(keepAliveReset)) = "RP:TRIGger:ALiVe?"
scpiReturn(::typeof(keepAliveReset)) = String
parseReturn(::typeof(keepAliveReset), ret) = occursin("ON", ret)

"""
    firEnabled!(rp::RedPitaya, val::Bool)

Switch the FIR filter after the CIC filter on (`true`, the state after a start of the server) or off. The
decimation stays the same. Only in `CONFIGURATION` mode. Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
function firEnabled!(rp::RedPitaya, val::Bool)
  return query(rp, scpiCommand(firEnabled!, val), scpiReturn(firEnabled!))
end
scpiCommand(::typeof(firEnabled!), val::Bool) = scpiCommand(firEnabled!, val ? "ON" : "OFF")
scpiCommand(::typeof(firEnabled!), val::String) = string("RP:ADC:FIREnabled ", val)
scpiReturn(::typeof(firEnabled!)) = Bool
"""
    firEnabled(rp::RedPitaya)

Return whether the FIR filter is on. See [`firEnabled!`](@ref).
"""
firEnabled(rp::RedPitaya) = occursin("ON", query(rp, scpiCommand(firEnabled)))
scpiCommand(::typeof(firEnabled)) = "RP:ADC:FIREnabled?"
scpiReturn(::typeof(firEnabled)) = String
parseReturn(::typeof(firEnabled), ret) = occursin("ON", ret)




# "INTERNAL" or "EXTERNAL"
"""
    triggerMode!(rp::RedPitaya, mode::String)

Set the trigger mode of the RedPitaya. Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
function triggerMode!(rp::RedPitaya, mode::String)
  return triggerMode!(rp, stringToEnum(TriggerMode, mode))
end
"""
    triggerMode!(rp::RedPitaya, mode::String)

Set the trigger mode of the RedPitaya. Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
function triggerMode!(rp::RedPitaya, mode::TriggerMode)
  return query(rp, scpiCommand(triggerMode!, mode), scpiReturn(triggerMode!))
end
scpiCommand(::typeof(triggerMode!), mode) = string("RP:TRIGger:MODe ", string(mode))
scpiReturn(::typeof(triggerMode!)) = Bool

function triggerMode(rp::RedPitaya)
  return stringToEnum(TriggerMode, strip(query(rp, "RP:TRIGger:MODe?"), '\"'))
end
scpiCommand(::typeof(triggerMode)) = "RP:TRIGger:MODe?"
scpiReturn(::typeof(triggerMode)) = TriggerMode
parseReturn(::typeof(triggerMode), ret) = stringToEnum(TriggerMode, strip(ret, '\"'))

"""
    triggerPropagation!(rp::RedPitaya, val::Bool)

Set the trigger propagation of the RedPitaya to `val`. Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.

# Example
```julia
julia> triggerPropagation!(rp, true)
true

julia>triggerPropagation(rp)
true
```
"""
function triggerPropagation!(rp::RedPitaya, val)
  return query(rp, scpiCommand(triggerPropagation!, val), scpiReturn(triggerPropagation!))
end
scpiCommand(::typeof(triggerPropagation!), val::Bool) = scpiCommand(triggerPropagation!, val ? "ON" : "OFF")
scpiCommand(::typeof(triggerPropagation!), val::String) = string("RP:TRIGger:PROP ", val)
scpiReturn(::typeof(triggerPropagation!)) = Bool
"""
    triggerPropagation(rp::RedPitaya)

Determine whether the trigger propagation is set.
# Example
```julia
julia> triggerPropagation!(rp, true)

julia>triggerPropagation(rp)
true
```
"""
triggerPropagation(rp::RedPitaya) = occursin("ON", query(rp, scpiCommand(triggerPropagation)))
scpiCommand(::typeof(triggerPropagation)) = "RP:TRIGger:PROP?"
scpiReturn(::typeof(triggerPropagation)) = String
parseReturn(::typeof(triggerPropagation), ret) = occursin("ON", ret)


"""
    overwritten(rp::RedPitaya)

Return whether requested samples were overwritten before the server sent them. See [`serverStatus`](@ref).
"""
overwritten(rp::RedPitaya) = query(rp, scpiCommand(overwritten), scpiReturn(overwritten))
scpiCommand(::typeof(overwritten)) = "RP:STATus:OVERwritten?"
scpiReturn(::typeof(overwritten)) = Bool
"""
    corrupted(rp::RedPitaya)

Return whether samples could have been overwritten while the server sent them. See [`serverStatus`](@ref).
"""
corrupted(rp::RedPitaya) = query(rp, scpiCommand(corrupted), scpiReturn(corrupted))
scpiCommand(::typeof(corrupted)) = "RP:STATus:CORRupted?"
scpiReturn(::typeof(corrupted)) = Bool

"""
    serverStatus(rp::RedPitaya)

Return the status flags of `rp` as [`RPStatus`](@ref).
"""
serverStatus(rp::RedPitaya) = parseReturn(serverStatus, query(rp, scpiCommand(serverStatus)))
scpiCommand(::typeof(serverStatus)) = "RP:STATus?"
scpiReturn(::typeof(serverStatus)) = RPStatus
parseReturn(::typeof(serverStatus), ret) = RPStatus(parse(Int64, ret))


function readServerStatus(rp::RedPitaya)
  statusRaw = read!(rp.dataSocket, Array{Int8}(undef, 1))[1]
  return RPStatus(statusRaw)
end

"""
    performanceData(rp::RedPitaya)

Return the current performance data of `rp` as a tuple of [`ADCPerformanceData`](@ref) and
[`DACPerformanceData`](@ref). [`readSamples`](@ref) collects them for every chunk, see [`RPInfo`](@ref).
"""
function performanceData(rp::RedPitaya, numSamples = 0)
  lock(rp.lock) do
    send(rp, "RP:PERF?")
    return readPerformanceData(rp, numSamples)
  end
end

function readPerformanceData(rp::RedPitaya, numSamples = 0)
  adc = readADCPerformanceData(rp, numSamples)
  dac = readDACPerformanceData(rp)
  return (adc, dac)
end

function readADCPerformanceData(rp::RedPitaya, numSamples = 0)
  perf = read!(rp.dataSocket, Array{UInt64}(undef, 2))
  return ADCPerformanceData(perf[1], perf[2], numSamples)
end

function readChunkMetaData(rp::RedPitaya, reqWP, numSamples)
  status = readServerStatus(rp)
  (adc, dac) = readPerformanceData(rp, numSamples)
  return PerformanceData(UInt64(reqWP), adc, dac, status)
end

function readSamples!(rp::RedPitaya, data::AbstractArray{Int16})
  return read!(rp.dataSocket, data)
end

# Low level read, reads samples, error and perf. Values need to be already requested
function readSamplesChunk_(rp::RedPitaya, reqWP::Int64, numSamples::Int64)
  buffer = Array{Int16}(undef, 2 * numSamples)
  readSamples!(rp, buffer)
  meta = readChunkMetaData(rp, reqWP, numSamples)
  return (buffer, meta)
end

function readSamplesChunk_(rp::RedPitaya, reqWP::Int64, buffer::AbstractArray{Int16})
  numSamples = div(length(buffer), 2)
  readSamples!(rp, buffer)
  meta = readChunkMetaData(rp, reqWP, numSamples)
  return (buffer, meta)
end

"""
    startPipelinedData(rp::RedPitaya, reqWP, numSamples, chunkSize)

Instruct the `RedPitaya` to send `numSamples` samples from writepointer `reqWP` in chunks of `chunkSize`.
"""
function startPipelinedData(rp::RedPitaya, reqWP::Int64, numSamples::Int64, chunkSize::Int64)
  command = string("RP:ADC:DATA:PIPELINED? ", reqWP, ",", numSamples, ",", chunkSize)
  sending = query(rp, command, Bool)
  
  if !sending
    error("RedPitaya $(rp.host) can not start sample pipeline.")
  end
end

"""
    stopTransmission(rp::RedPitaya)

Stop a running sample transfer. The server stops sending at once, also within a chunk; the
part of the chunk already sent is read from the data connection and discarded, so the next
transfer starts with its own data.
"""
function stopTransmission(rp::RedPitaya)
  stopped = query(rp, scpiCommand(stopTransmission), scpiReturn(stopTransmission))
  stopped && drainDataSocket(rp)
  return stopped
end

# Read and discard what arrives on the data connection until it has been quiet for `quiet`
# seconds; the server sends nothing after a stopped transfer, only bytes already on their way.
function drainDataSocket(rp::RedPitaya; quiet = 0.1)
  Base.start_reading(rp.dataSocket)
  lastData = time()
  while time() - lastData < quiet
    sleep(0.02)
    n = bytesavailable(rp.dataSocket)
    if n > 0
      read(rp.dataSocket, n)
      lastData = time()
    end
  end
  return nothing
end
scpiCommand(::typeof(stopTransmission)) = "RP:ADC:DATa:SToP?"
scpiReturn(::typeof(stopTransmission)) = Bool
