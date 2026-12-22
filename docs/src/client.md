# Function Reference
This page contains documentation of the public API of the Julia client. In the Julia
REPL one can access this documentation by entering the help mode with `?` and
then writing the function for which the documentation should be shown.

Functions that change a setting on the board return `true`, also for a cluster. If the server refuses the command, they throw a [`CommandRefusedError`](@ref RedPitayaDAQServer.CommandRefusedError), so programs do not need to check the returned value.

## Connection and Communication
```@docs
RedPitayaDAQServer.RedPitaya
RedPitayaDAQServer.RedPitaya(::String, ::Int64, ::Int64, ::Bool)
RedPitayaDAQServer.send(::RedPitaya, ::String)
RedPitayaDAQServer.query
RedPitayaDAQServer.receive
RedPitayaDAQServer.CommandRefusedError
RedPitayaDAQServer.ServerMode
RedPitayaDAQServer.serverMode
RedPitayaDAQServer.serverMode!
RedPitayaDAQServer.ScpiBatch
RedPitayaDAQServer.@add_batch
RedPitayaDAQServer.execute!
RedPitayaDAQServer.push!(::ScpiBatch, ::Pair{K, T}) where {K<:Function, T<:Tuple}
RedPitayaDAQServer.pop!(::ScpiBatch)
RedPitayaDAQServer.clear!(::ScpiBatch)
RedPitayaDAQServer.RedPitayaCluster
RedPitayaDAQServer.RedPitayaCluster(::Vector{String}, ::Int64, ::Int64)
RedPitayaDAQServer.length(::RedPitayaCluster)
RedPitayaDAQServer.numChan
RedPitayaDAQServer.disconnect
RedPitayaDAQServer.ClusterTriggerSetup
RedPitayaDAQServer.RedPitayaClusterView
RedPitayaDAQServer.viewToCluster
RedPitayaDAQServer.clusterToView
RedPitayaDAQServer.master
RedPitayaDAQServer.setTimeout
RedPitayaDAQServer.getTimeout
RedPitayaDAQServer.getLog
```
## ADC Configuration
```@docs
RedPitayaDAQServer.TriggerMode
RedPitayaDAQServer.triggerMode
RedPitayaDAQServer.triggerMode!
RedPitayaDAQServer.triggerPropagation
RedPitayaDAQServer.triggerPropagation!
RedPitayaDAQServer.keepAliveReset
RedPitayaDAQServer.keepAliveReset!
RedPitayaDAQServer.triggerWait
RedPitayaDAQServer.triggerWait!
RedPitayaDAQServer.leadIn
RedPitayaDAQServer.leadIn!
RedPitayaDAQServer.decimation
RedPitayaDAQServer.decimation!
RedPitayaDAQServer.firEnabled
RedPitayaDAQServer.firEnabled!
RedPitayaDAQServer.samplesPerPeriod
RedPitayaDAQServer.samplesPerPeriod!
RedPitayaDAQServer.periodsPerFrame
RedPitayaDAQServer.periodsPerFrame!
RedPitayaDAQServer.calibADCOffset
RedPitayaDAQServer.calibADCOffset!
RedPitayaDAQServer.calibADCScale
RedPitayaDAQServer.calibADCScale!
RedPitayaDAQServer.updateCalib!
```
## DAC Configuration
```@docs
RedPitayaDAQServer.amplitudeDAC
RedPitayaDAQServer.amplitudeDAC!
RedPitayaDAQServer.offsetDAC
RedPitayaDAQServer.offsetDAC!
RedPitayaDAQServer.outputLoad
RedPitayaDAQServer.outputLoad!
RedPitayaDAQServer.updateIntervalDAC
RedPitayaDAQServer.updateIntervalDAC!
RedPitayaDAQServer.frequencyDAC
RedPitayaDAQServer.frequencyDAC!
RedPitayaDAQServer.phaseDAC
RedPitayaDAQServer.phaseDAC!
RedPitayaDAQServer.SignalType
RedPitayaDAQServer.ArbitraryWaveform
RedPitayaDAQServer.waveformDAC
RedPitayaDAQServer.waveformDAC!
RedPitayaDAQServer.normalize
RedPitayaDAQServer.clearTx!
RedPitayaDAQServer.calibDACOffset
RedPitayaDAQServer.calibDACOffset!
RedPitayaDAQServer.calibDACScale
RedPitayaDAQServer.calibDACScale!
RedPitayaDAQServer.calibDACUpperLimit!
RedPitayaDAQServer.calibDACLowerLimit!
```
## Ramping
```@docs
RedPitayaDAQServer.rampingDAC
RedPitayaDAQServer.rampingDAC!
RedPitayaDAQServer.enableRamping
RedPitayaDAQServer.enableRamping!
RedPitayaDAQServer.startRampDown!
RedPitayaDAQServer.rampingStatus
RedPitayaDAQServer.RampingStatus
RedPitayaDAQServer.RampingState
RedPitayaDAQServer.rampUpDone
RedPitayaDAQServer.rampDownDone
```
## Sequences
```@docs
RedPitayaDAQServer.AbstractSequence
RedPitayaDAQServer.SimpleSequence
RedPitayaDAQServer.HoldBorderRampingSequence
RedPitayaDAQServer.StartUpSequence
RedPitayaDAQServer.SequenceLUT
RedPitayaDAQServer.sequence!
RedPitayaDAQServer.clearSequence!
RedPitayaDAQServer.seqTiming
RedPitayaDAQServer.samplesPerStep
RedPitayaDAQServer.samplesPerStep!
RedPitayaDAQServer.stepsPerFrame!
RedPitayaDAQServer.seqChan
RedPitayaDAQServer.seqChan!
```
## Measurement and Transmission
```@docs
RedPitayaDAQServer.masterTrigger
RedPitayaDAQServer.masterTrigger!
RedPitayaDAQServer.stopOutputsAndTrigger!
RedPitayaDAQServer.stopOutputs!
RedPitayaDAQServer.outputsStopped
RedPitayaDAQServer.waitSequenceStopped
RedPitayaDAQServer.currentWP
RedPitayaDAQServer.currentFrame
RedPitayaDAQServer.currentPeriod
RedPitayaDAQServer.SampleChunk
RedPitayaDAQServer.startPipelinedData
RedPitayaDAQServer.readSamples
RedPitayaDAQServer.readFrames
RedPitayaDAQServer.readPeriods
RedPitayaDAQServer.convertSamplesToFrames
RedPitayaDAQServer.convertSamplesToFrames!
RedPitayaDAQServer.convertSamplesToPeriods!
```
## Status and Performance
```@docs
RedPitayaDAQServer.serverStatus
RedPitayaDAQServer.RPStatus
RedPitayaDAQServer.overwritten
RedPitayaDAQServer.corrupted
RedPitayaDAQServer.performanceData
RedPitayaDAQServer.PerformanceData
RedPitayaDAQServer.ADCPerformanceData
RedPitayaDAQServer.DACPerformanceData
RedPitayaDAQServer.RPPerformance
RedPitayaDAQServer.RPInfo
```
## FPGA Image 12 Functions
```@docs
RedPitayaDAQServer.sampleDelay
RedPitayaDAQServer.InputFilterCoefficients
RedPitayaDAQServer.INPUT_FILTER_LV
RedPitayaDAQServer.INPUT_FILTER_HV
RedPitayaDAQServer.INPUT_FILTER_UNIVERSAL
RedPitayaDAQServer.inputFilter!
RedPitayaDAQServer.inputFilter
RedPitayaDAQServer.inputFilterEnabled!
RedPitayaDAQServer.inputFilterEnabled
RedPitayaDAQServer.measureInputFilter
RedPitayaDAQServer.saturated
RedPitayaDAQServer.clearStatusFlags!
RedPitayaDAQServer.saturationCheck
RedPitayaDAQServer.saturationCheck!
RedPitayaDAQServer.chirpDAC
RedPitayaDAQServer.chirpDAC!
RedPitayaDAQServer.chirpEndDAC
RedPitayaDAQServer.checkChirp
RedPitayaDAQServer.complexAmplitudeMode!
RedPitayaDAQServer.complexAmplitudeMode
RedPitayaDAQServer.ComplexAmplitudeMode
RedPitayaDAQServer.complexAmplitudeDAC!
RedPitayaDAQServer.complexAmplitudeDAC
RedPitayaDAQServer.watchdogMode
RedPitayaDAQServer.watchdogMode!
RedPitayaDAQServer.watchdogTimeout!
RedPitayaDAQServer.watchdogTimeout
RedPitayaDAQServer.watchdogAlive
RedPitayaDAQServer.watchdogAlive!
RedPitayaDAQServer.watchdogStatus
RedPitayaDAQServer.ClockStatus
RedPitayaDAQServer.clockStatus
RedPitayaDAQServer.clockCounters
RedPitayaDAQServer.resetClock!
RedPitayaDAQServer.clearClockStatus!
RedPitayaDAQServer.BoardRole
RedPitayaDAQServer.boardRole
RedPitayaDAQServer.boardRole!
RedPitayaDAQServer.enableInstantReset!
RedPitayaDAQServer.enableInstantReset
RedPitayaDAQServer.instantResetPinStatus
RedPitayaDAQServer.instantResetForwarding
RedPitayaDAQServer.instantResetForwarding!
RedPitayaDAQServer.stopTransmission
```
## Slow IO
```@autodocs
Modules = [RedPitayaDAQServer]
Pages   = ["SlowIO.jl"]
```
## Calibration
```@autodocs
Modules = [RedPitayaDAQServer]
Pages   = ["EEPROM.jl"]
```
## Counter
```@docs
RedPitayaDAQServer.counterSamplesPerStep
RedPitayaDAQServer.counterSamplesPerStep!
```
## Counter Trigger
```@docs
RedPitayaDAQServer.counterTrigger_enabled
RedPitayaDAQServer.counterTrigger_enabled!
RedPitayaDAQServer.counterTrigger_sourceType
RedPitayaDAQServer.counterTrigger_sourceType!
RedPitayaDAQServer.counterTrigger_sourceChannel
RedPitayaDAQServer.counterTrigger_sourceChannel!
RedPitayaDAQServer.counterTrigger_lastCounter
RedPitayaDAQServer.counterTrigger_referenceCounter
RedPitayaDAQServer.counterTrigger_referenceCounter!
RedPitayaDAQServer.counterTrigger_presamples
RedPitayaDAQServer.counterTrigger_presamples!
RedPitayaDAQServer.counterTrigger_isArmed
RedPitayaDAQServer.counterTrigger_arm!
RedPitayaDAQServer.counterTrigger_reset
RedPitayaDAQServer.counterTrigger_reset!
RedPitayaDAQServer.CounterTriggerSourceType
```
## Deprecated Functions
```@docs
RedPitayaDAQServer.signalTypeDAC
RedPitayaDAQServer.signalTypeDAC!
RedPitayaDAQServer.scaleWaveformDAC!
RedPitayaDAQServer.enableRampDown
RedPitayaDAQServer.enableRampDown!
RedPitayaDAQServer.instantResetTriggered
```
