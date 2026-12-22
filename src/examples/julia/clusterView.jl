using RedPitayaDAQServer
using CairoMakie

include("config.jl")

# Three RedPitayas, in the order of the SATA cables
rpc = RedPitayaCluster(URLs[1:3])
# The view selects the first and the third
rpcv = RedPitayaClusterView(rpc, [true, false, true])

dec = 64
modulus = 4800
base_frequency = 125000000
samples_per_period = div(modulus, dec)
periods_per_frame = 3

serverMode!(rpc, CONFIGURATION)
decimation!(rpc, dec)
samplesPerPeriod!(rpc, samples_per_period)
periodsPerFrame!(rpc, periods_per_frame)

frequencyDAC!(rpc, 1, 1, base_frequency / modulus)
frequencyDAC!(rpc, 3, 1, base_frequency / modulus)
frequencyDAC!(rpc, 5, 1, base_frequency / modulus)


println(" frequency = $(frequencyDAC(rpc,1,1))")
amplitudeDAC!(rpc, 1, 1, 0.5)
phaseDAC!(rpc, 1, 1, 0.0)
waveformDAC!(rpc, 1, 1, SINE)

amplitudeDAC!(rpc, 3, 1, 0.5)
phaseDAC!(rpc, 3, 1, 0.0 )
waveformDAC!(rpc, 3, 1, SINE)

amplitudeDAC!(rpc, 5, 1, 0.5)
phaseDAC!(rpc, 5, 1, 0.0 )
waveformDAC!(rpc, 5, 1, SINE)

serverMode!(rpc, ACQUISITION)
masterTrigger!(rpc, true)
sleep(1.0)

# ClusterView only reads from selected RedPitayas
uCurrentPeriod = readFrames(rpcv, currentFrame(rpc), 1)

masterTrigger!(rpc, false)
serverMode!(rpc, CONFIGURATION)

fig = Figure()
# Channels from result can be mapped to channels in the cluster
lines(fig[1, 1], vec(uCurrentPeriod[:,1,:,:]), axis = (title = "Cluster channel $(viewToCluster(rpcv, 1))",))
lines(fig[1, 2], vec(uCurrentPeriod[:,3,:,:]), axis = (title = "Cluster channel $(viewToCluster(rpcv, 3))",))