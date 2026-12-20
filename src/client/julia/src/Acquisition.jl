export SampleChunk, sampleDelay, startPipelinedData, readSamples, readFrames, readPeriods, convertSamplesToFrames, convertSamplesToFrames!, convertSamplesToPeriods!
"""
    SampleChunk

Struct containing a matrix of samples and associated `PerformanceData`

# Fields
- `samples::Matrix{Int16}`: `n`x`m` matrix containing `m` samples for `n` channel
- `performance::Vector{PerformanceData}`: `PerformanceData` object for each RedPitaya that transmitted samples
"""
struct SampleChunk
  samples::Matrix{Int16}
  performance::Vector{PerformanceData}
end

"""
    startPipelinedData(rpu::Union{RedPitayaCluster, RedPitayaClusterView}, reqWP::Int64, numSamples::Int64, chunkSize::Int64)

Instruct all `RedPitaya`s to send `numSamples` samples from writepointer `reqWP` in chunks of `chunkSize`.

See [`readSamples`](@ref)
"""
function startPipelinedData(rpu::Union{RedPitayaCluster,RedPitayaClusterView}, reqWP::Int64, numSamples::Int64, chunkSize::Int64)
  @sync for rp in rpu
    @async startPipelinedData(rp, reqWP, numSamples, chunkSize)
  end
end

referenceRP(rp::RedPitaya) = rp
referenceRP(rpu::Union{RedPitayaCluster, RedPitayaClusterView}) = master(rpu)

# Wait until the write pointer reaches wpStart. Ends with an error when the write
# pointer stops advancing for getTimeout() seconds (for example when the trigger is
# switched off) or when `cancel[]` becomes true.
function readSamplesHeartbeat(rpu::Union{RedPitaya,RedPitayaCluster, RedPitayaClusterView}, wpStart::Int64; cancel = nothing)
  samplingRate = 125e6 / decimation(referenceRP(rpu))
  warnInterval = 30.0
  startTime = time()
  nextWarning = warnInterval
  wp = currentWP(rpu)
  lastAdvance = startTime
  while wp < wpStart
    if !isnothing(cancel) && cancel[]
      error("readSamples was cancelled while waiting for write pointer $wpStart (currently $wp)")
    end
    # Sleep for the remaining samples, at most 10 ms, so the queries leave the
    # command connection free for other tasks.
    sleep(min(0.01, (wpStart - wp) / samplingRate))
    newWP = currentWP(rpu)
    now = time()
    if newWP > wp
      lastAdvance = now
    elseif now - lastAdvance > getTimeout()
      error("The write pointer stopped at $newWP before reaching $wpStart (no progress for $(getTimeout()) s). Is the trigger off?")
    end
    wp = newWP
    if now - startTime >= nextWarning
      @warn "Still waiting for write pointer $wpStart (currently $wp)."
      nextWarning += warnInterval
    end
  end
end

# Runs f, which starts and reads a transfer. After an error the transfer is stopped on every board and the
# data already sent is discarded, so the next transfer starts with its own data.
function stopOnError(f, rpu)
  try
    f()
  catch
    @sync for rp in rpu
      rp.isConnected && @async try
        query(rp, scpiCommand(stopTransmission), Bool)
        drainDataSocket(rp)
      catch e
        rp.outOfSync = true
        @warn "RP $(rp.host): the transfer could not be stopped after an error. Call connect(rp) to open a new connection." exception = e
      end
    end
    rethrow()
  end
end

# The samples of a chunk are not valid if a board lost its PL clock during the acquisition.
function checkChunkStatus(rpu, chunk::SampleChunk)
  for (i, perf) in enumerate(chunk.performance)
    if perf.status.plClockMissing || perf.status.plConfigLost
      error("RedPitaya $i lost its PL clock during the acquisition; the samples are not valid")
    end
  end
  return nothing
end

"""
    sampleDelay(rp::RedPitaya)

Return `(shift, residual)` for FPGA images from version 12 on: the recorded samples lag the DAC
output by `shift` whole samples at the current decimation (digital delays of the DAC and ADC
paths, from the server); after shifting the start write pointer by `shift`
([`readSamples`](@ref) does that with `correct_filter_delay=true`), sample `j` shows the DAC
output from `residual` seconds before its nominal time, `|residual|` at most half a sample.
A sine of frequency `f` then lags by `2π f residual`; multiply its spectrum by
`exp(im*2π*f*residual)` to align it. The delays of the DAC and ADC chips, the analog stages and
the cables are not included.
"""
function sampleDelay(rp::RedPitaya)
  cycles = query(rp, "RP:DELay?", Float64)
  D = decimation(rp)
  shift = round(Int, cycles / D)
  return (shift = shift, residual = (cycles - shift * D) / 125e6)
end
sampleDelay(rpc::RedPitayaCluster) = sampleDelay(master(rpc))
sampleDelay(rpcv::RedPitayaClusterView) = sampleDelay(rpcv.rpc)

function correctFilterDelay(rpu::Union{RedPitaya, RedPitayaCluster}, wpStart; kwargs...)
  rp = rpu isa RedPitayaCluster ? master(rpu) : rpu
  if imgversion(rp) >= 12
    return wpStart + sampleDelay(rp).shift
  end
  # Images before 12: group delays of CIC and FIR only
  return correctFilterDelay(wpStart, decimation(rpu); fir_enabled=firEnabled(rpu), kwargs...)
end
correctFilterDelay(rpcv::RedPitayaClusterView, wpStart; kwargs...) = correctFilterDelay(rpcv.rpc, wpStart; kwargs...)
function correctFilterDelay(wpStart::Int64, dec::Int64; fir_enabled::Bool = true)
  cic_stages = 6
  fir_taps = 92
  dec_div = fir_enabled ? 2 : 1

  cicDelay = fir_enabled ? ((((dec/dec_div-1)/2*cic_stages))/dec) : (dec-1)/2*cic_stages/dec
  firDelay = fir_enabled ? (((fir_taps-1)/2)/2) : 0
  delay = Int64(round((cicDelay + firDelay), RoundUp))
  correctedWp = wpStart + delay
  @debug "Filter delay corrected $wpStart to $correctedWp ($cicDelay, $firDelay, $delay)"
  return correctedWp
end

# See https://support.xilinx.com/s/question/0D52E00006hpfy6SAA/cic-filter-gain?language=en_US
gain_cic(rp::RedPitaya) = gain_cic(round(Int, rp.decimation / 2), 1, 6) # M and N are fixed due to the FPGA image settings
gain_cic(rpc::RedPitayaCluster) = gain_cic(round(Int, master(rpc).decimation / 2), 1, 6) # M and N are fixed due to the FPGA image settings
gain_cic(rpcv::RedPitayaClusterView) = gain_cic(rpcv.rpc)
gain_cic(R::Int64, M::Int64, N::Int64) = ((R * M)^N) / 2^(ceil(N * log2(R * M)))

"""
    readSamples(rpu::Union{RedPitaya,RedPitayaCluster, RedPitayaClusterView}, wpStart::Int64, numOfRequestedSamples::Int64; chunkSize::Int64 = 25000, rpInfo=nothing, cancel=nothing)

Request and receive `numOfRequestedSamples` samples from `wpStart` on in a pipelined fashion. Return a matrix of samples.

If `rpInfo` is set to a `RPInfo`, the `PerformanceData` sent after every `chunkSize` samples will be pushed into `rpInfo`.

While the write pointer has not reached `wpStart` yet, the function throws an error if the write pointer
stops advancing for [`getTimeout()`](@ref) seconds (for example because the trigger was switched off), or if
`cancel[]` becomes `true` (for example a `Threads.Atomic{Bool}` set by another task).
"""
function readSamples(rpu::Union{RedPitaya,RedPitayaCluster, RedPitayaClusterView}, wpStart::Int64, numOfRequestedSamples::Int64; 
                     chunkSize::Int64 = 25000, rpInfo=nothing, correct_filter_delay::Bool = true, cancel = nothing)
  numOfReceivedSamples = 0
  index = 1
  rawData = zeros(Int16, numChan(rpu), numOfRequestedSamples)
  chunkBuffer = zeros(Int16, chunkSize * 2, length(rpu))

  if correct_filter_delay
    wpStart = correctFilterDelay(rpu, wpStart)
  end

  readSamplesHeartbeat(rpu, wpStart; cancel)

  channel = Channel{SampleChunk}(1)
  stopOnError(rpu) do
    startPipelinedData(rpu, wpStart, numOfRequestedSamples, chunkSize)
    while numOfReceivedSamples < numOfRequestedSamples
      wpRead = wpStart + numOfReceivedSamples
      chunk = min(numOfRequestedSamples - numOfReceivedSamples, chunkSize)
      collectSamples!(rpu, wpRead, chunk, channel, chunkBuffer)
      numOfReceivedSamples += chunk
      temp = take!(channel)

      # Add Samples
      samples = temp.samples
      rawData[:, index:(index + chunk - 1)] = samples
      index += chunk
      # Add Performance Info
      if !isnothing(rpInfo)
        perfs = temp.performance
        for (i,perf) in enumerate(perfs)
          push!(rpInfo.performances[i].data, perf)
        end
      end
    end
  end
  checkSaturation(rpu)
  return rawData
end

"""
    readSamples(rpu::Union{RedPitaya,RedPitayaCluster, RedPitayaClusterView}, wpStart::Int64, numOfRequestedSamples::Int64, channel::Channel; chunkSize::Int64 = 25000, cancel=nothing)

Request and receive `numOfRequestedSamples` samples from `wpStart` on in a pipelined fashion. The samples and associated `PerformanceData` are pushed into `channel` as a `SampleChunk`.

The wait for `wpStart` ends with an error as described for the method that returns a matrix.

See [`SampleChunk`](@ref).
"""
function readSamples(rpu::Union{RedPitaya,RedPitayaCluster, RedPitayaClusterView}, wpStart::Int64, numOfRequestedSamples::Int64, channel::Channel; 
                     chunkSize::Int64 = 25000, correct_filter_delay::Bool = true, cancel = nothing)
  numOfReceivedSamples = 0
  chunkBuffer = zeros(Int16, chunkSize * 2, length(rpu))

  if correct_filter_delay
    wpStart = correctFilterDelay(rpu, wpStart)
  end

  readSamplesHeartbeat(rpu, wpStart; cancel)

  stopOnError(rpu) do
    startPipelinedData(rpu, wpStart, numOfRequestedSamples, chunkSize)
    while numOfReceivedSamples < numOfRequestedSamples
      wpRead = wpStart + numOfReceivedSamples
      chunk = min(numOfRequestedSamples - numOfReceivedSamples, chunkSize)
      collectSamples!(rpu, wpRead, chunk, channel, chunkBuffer)
      numOfReceivedSamples += chunk
    end
  end
  return nothing
end

function collectSamples!(rpu::Union{RedPitaya,RedPitayaCluster, RedPitayaClusterView}, wpRead::Int64, chunk::Int64, channel::Channel, chunkBuffer)
  done = zeros(Bool, length(rpu))
  iterationDone = Condition()
  timeoutHappened = false
  result = zeros(Int16, numChan(rpu), chunk)
  performances = Vector{PerformanceData}(undef, length(rpu))


  # A failed read (closed socket, parse error) ends the wait at once instead of after the timeout.
  failures = Vector{Any}(nothing, length(rpu))
  readers = map(enumerate(rpu)) do (d, rp)
    @async begin
      try
        buffer = view(chunkBuffer, 1:(2 * chunk), d)
        (u, perf) = readSamplesChunk_(rp, Int64(wpRead), buffer)
        samples = reshape(u, 2, chunk)
        result[2*d-1, :] = samples[1, :]
        result[2*d, :] = samples[2, :]
        performances[d] = perf
        done[d] = true
      catch e
        failures[d] = (rp.host, CapturedException(e, catch_backtrace()))
      end
      if all(done) || failures[d] !== nothing
        notify(iterationDone)
      end
    end
  end

  # Setup Timeout
  t = Timer(getTimeout())
  @async begin
    wait(t)
    notify(iterationDone)
    timeoutHappened = true
  end

  try
    wait(iterationDone)
  finally
    close(t)
    # A reader that still waits would take the first samples of the next transfer
    for reader in readers
      istaskdone(reader) || schedule(reader, EOFError(); error = true)
    end
  end
  d = findfirst(!isnothing, failures)
  if d !== nothing
    host, err = failures[d]
    error("Reading samples from RP $host failed:\n" * sprint(showerror, err))
  end
  if timeoutHappened
    @show done
    error("Timeout reached when reading from sockets")
  end

  chunkResult = SampleChunk(result, performances)
  checkChunkStatus(rpu, chunkResult)
  put!(channel, chunkResult)

end

"""
    readFrames(rpu::Union{RedPitaya,RedPitayaCluster, RedPitayaClusterView}, startFrame, numFrames, numBlockAverages=1, numPeriodsPerPatch=1; rpInfo=nothing, chunkSize = 50000, useCalibration = false)

Request and receive `numFrames` frames from `startFrame` on.

See [`readSamples`](@ref), [`convertSamplesToFrames`](@ref), [`samplesPerPeriod`](@ref), [`periodsPerFrame`](@ref), [`updateCalib!`](@ref).

# Arguments
- `rpu::Union{RedPitaya,RedPitayaCluster, RedPitayaClusterView}`: `RedPitaya`s to receive samples from.
- `startFrame`: frame from which to start transmitting
- `numFrames`: number of frames to read
- `numBlockAverages=1`: see `convertSamplesToFrames`
- `numPeriodsPerPatch=1`: see `convertSamplesToFrames`
- `chunkSize=50000`: see `readSamples`
- `rpInfo=nothing`: see `readSamples`
- `useCalibration`: convert from Int16 samples to Float32 values based on `RedPitaya`s calibration
"""
function readFrames(rpu::Union{RedPitaya,RedPitayaCluster, RedPitayaClusterView}, startFrame, numFrames, numBlockAverages=1, numPeriodsPerPatch=1; useCalibration = false, kwargs...)
  numSampPerPeriod = samplesPerPeriod(rpu)
  numPeriods = periodsPerFrame(rpu)
  numSampPerFrame = numSampPerPeriod * numPeriods

  if rem(numSampPerPeriod,numBlockAverages) != 0
    error("block averages has to be a divider of numSampPerPeriod")
  end

  wpStart = startFrame * numSampPerFrame
  numOfRequestedSamples = numFrames * numSampPerFrame

  # rawSamples Int16 numofChan(rpc) x numOfRequestedSamples
  rawSamples = readSamples(rpu, Int64(wpStart), Int64(numOfRequestedSamples); kwargs...)

  # Reshape/Avg Data
  if useCalibration
    data = convertSamplesToFrames(rpu, rawSamples, numChan(rpu), numSampPerPeriod, numPeriods, numFrames, numBlockAverages, numPeriodsPerPatch)
  else
    data = convertSamplesToFrames(rawSamples, numChan(rpu), numSampPerPeriod, numPeriods, numFrames, numBlockAverages, numPeriodsPerPatch)
  end

  return data
end

"""
    convertSamplesToFrames(rpu::Union{RedPitayaCluster, RedPitayaClusterView}, samples, numChan, numSampPerPeriod, numPeriods, numFrames, numBlockAverages=1, numPeriodsPerPatch=1)

Converts a given set of samples to frames.

See [`readFrames`](@ref)
"""
function convertSamplesToFrames(rpu::Union{RedPitaya, RedPitayaCluster, RedPitayaClusterView}, samples, numChan, numSampPerPeriod, numPeriods, numFrames, numBlockAverages=1, numPeriodsPerPatch=1)
  frames = convertSamplesToFrames(samples, numChan, numSampPerPeriod, numPeriods, numFrames, numBlockAverages, numPeriodsPerPatch)
  calibs = [x.calib for x in rpu]
  calib = hcat(calibs...)
  gainCorr_ = 1 / gain_cic(rpu)
  for d = 1:size(frames, 2)
    frames[:, d, :, :] .*= calib[1, d] * gainCorr_
    frames[:, d, :, :] .+= calib[2, d]
  end
  return frames
end

"""
    convertSamplesToFrames(samples, numChan, numSampPerPeriod, numPeriods, numFrames, numBlockAverages=1, numPeriodsPerPatch=1)

Converts a given set of samples to frames.

See [`readFrames`](@ref)
"""
function convertSamplesToFrames(samples, numChan, numSampPerPeriod, numPeriods, numFrames, numBlockAverages=1, numPeriodsPerPatch=1)
  if rem(numSampPerPeriod,numBlockAverages) != 0
    error("block averages has to be a divider of numSampPerPeriod")
  end
  numTrueSampPerPeriod = div(numSampPerPeriod,numBlockAverages*numPeriodsPerPatch)
  frames = zeros(Float32, numTrueSampPerPeriod, numChan, numPeriods*numPeriodsPerPatch, numFrames)
  convertSamplesToFrames!(samples, frames, numChan, numSampPerPeriod, numPeriods, numFrames, numTrueSampPerPeriod, numBlockAverages, numPeriodsPerPatch)
  return frames
end

"""
    convertSamplesToFrames!(rpu::Union{RedPitayaCluster, RedPitayaClusterView}, samples, frames, numChan, numSampPerPeriod, numPeriods, numFrames, numTrueSampPerPeriod, numBlockAverages=1, numPeriodsPerPatch=1)

Converts a given set of samples to frames in-place.

See [`readFrames`](@ref)
"""
function convertSamplesToFrames!(rpu::Union{RedPitaya, RedPitayaCluster, RedPitayaClusterView}, samples, frames, numChan, numSampPerPeriod, numPeriods, numFrames, numTrueSampPerPeriod, numBlockAverages=1, numPeriodsPerPatch=1)
  convertSamplesToFrames!(samples, frames, numChan, numSampPerPeriod, numPeriods, numFrames, numTrueSampPerPeriod, numBlockAverages, numPeriodsPerPatch)
  calibs = [x.calib for x in rpu]
  calib = hcat(calibs...)
  gainCorr_ = 1 / gain_cic(rpu)
  for d = 1:size(frames, 2)
    frames[:, d, :, :] .*= calib[1, d] * gainCorr_
    frames[:, d, :, :] .+= calib[2, d]
  end
end

"""
    convertSamplesToFrames!(samples, frames, numChan, numSampPerPeriod, numPeriods, numFrames, numTrueSampPerPeriod, numBlockAverages=1, numPeriodsPerPatch=1)

Converts a given set of samples to frames in-place.

See [`readFrames`](@ref)
"""
function convertSamplesToFrames!(samples, frames, numChan, numSampPerPeriod, numPeriods, numFrames, numTrueSampPerPeriod, numBlockAverages=1, numPeriodsPerPatch=1)
  temp = reshape(samples, numChan, numSampPerPeriod, numPeriods, numFrames)
  for d = 1:div(numChan,2)
    u = temp[2*d-1:2*d, :, :, :]
    utmp1 = reshape(u,2,numTrueSampPerPeriod,numBlockAverages, size(u,3)*numPeriodsPerPatch,size(u,4))
    utmp2 = numBlockAverages > 1 ? mean(utmp1,dims=3) : utmp1
    frames[:,2*d-1,:,:] = utmp2[1,:,1,:,:]
    frames[:,2*d,:,:] = utmp2[2,:,1,:,:]
  end
end

"""
    readPeriods(rpu::Union{RedPitaya,RedPitayaCluster, RedPitayaClusterView}, startPeriod, numPeriods, numBlockAverages=1, numPeriodsPerPatch=1; rpInfo=nothing, chunkSize = 50000, useCalibration = false)

Request and receive `numPeriods` Periods from `startPeriod` on.

See [`readSamples`](@ref), [`convertSamplesToPeriods!`](@ref), [`samplesPerPeriod`](@ref).

# Arguments
- `rpu::Union{RedPitaya,RedPitayaCluster, RedPitayaClusterView}`: `RedPitaya`s to receive samples from.
- `startPeriod`: period from which to start transmitting
- `numPeriods`: number of periods to read
- `numBlockAverages=1`: see `convertSamplesToPeriods`
- `chunkSize=50000`: see `readSamples`
- `rpInfo=nothing`: see `readSamples`
- `useCalibration`: convert samples based on `RedPitaya`s calibration
"""
function readPeriods(rpu::Union{RedPitaya,RedPitayaCluster, RedPitayaClusterView}, startPeriod, numPeriods, numBlockAverages=1; useCalibration = false, kwargs...)
  numSampPerPeriod = samplesPerPeriod(rpu)

  if rem(numSampPerPeriod,numBlockAverages) != 0
    error("block averages has to be a divider of numSampPerPeriod")
  end

  numAveragedSampPerPeriod = div(numSampPerPeriod,numBlockAverages)

  data = zeros(Float32, numAveragedSampPerPeriod, numChan(rpu), numPeriods)
  wpStart = startPeriod * numSampPerPeriod
  numOfRequestedSamples = numPeriods * numSampPerPeriod

  # rawSamples Int16 numofChan(rpc) x numOfRequestedSamples
  rawSamples = readSamples(rpu, Int64(wpStart), Int64(numOfRequestedSamples); kwargs...)

  # Reshape/Avg Data
  if useCalibration
    convertSamplesToPeriods!(rpu, rawSamples, data, numChan(rpu), numSampPerPeriod, numPeriods, numBlockAverages)
  else
    convertSamplesToPeriods!(rawSamples, data, numChan(rpu), numSampPerPeriod, numPeriods, numBlockAverages)
  end
  return data
end

"""
    convertSamplesToPeriods!(rpu::Union{RedPitaya, RedPitayaCluster, RedPitayaClusterView}, samples, periods, numChan, numSampPerPeriod, numPeriods, numBlockAverages=1)

Converts a given set of samples to periods in-place.

See [`readPeriods`](@ref)
"""
function convertSamplesToPeriods!(rpu::Union{RedPitaya, RedPitayaCluster, RedPitayaClusterView}, samples, periods, numChan, numSampPerPeriod, numPeriods, numBlockAverages=1)
  convertSamplesToPeriods!(samples, periods, numChan, numSampPerPeriod, numPeriods, numBlockAverages)
  calibs = [x.calib for x in rpu]
  calib = hcat(calibs...)
  gainCorr_ = 1 / gain_cic(rpu)
  for d = 1:size(periods, 2)
    periods[:, d, :] .*= calib[1, d] * gainCorr_
    periods[:, d, :] .+= calib[2, d]
  end
  return periods

end

"""
    convertSamplesToPeriods!(samples, periods, numChan, numSampPerPeriod, numPeriods, numBlockAverages=1)

Converts a given set of samples to periods in-place.

See [`readPeriods`](@ref)
"""
function convertSamplesToPeriods!(samples, periods, numChan, numSampPerPeriod, numPeriods, numBlockAverages=1)
  temp = reshape(samples, numChan, numSampPerPeriod, numPeriods)
  for d = 1:div(numChan,2)
    u = temp[2*d-1:2*d, :, :]
    utmp1 = reshape(u,2,div(numSampPerPeriod,numBlockAverages), numBlockAverages, size(u,3))
    utmp2 = numBlockAverages > 1 ? mean(utmp1,dims=3) : utmp1
    periods[:,2*d-1,:] = utmp2[1,:,1,:]
    periods[:,2*d,:] = utmp2[2,:,1,:]
  end
end
