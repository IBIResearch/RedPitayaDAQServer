using RedPitayaDAQServer
using CairoMakie

# obtain the URL of the RedPitaya
include("config.jl")

rp = RedPitaya(URLs[1])
serverMode!(rp, CONFIGURATION)

dec = 64
samplingRate = 125e6 / dec
duration = 2e-3

decimation!(rp, dec)
samplesPerPeriod!(rp, round(Int, 1.25 * duration * samplingRate))
periodsPerFrame!(rp, 1)
triggerMode!(rp, INTERNAL)

# The frequency grows linearly from 1 kHz to 20 kHz, and then stays at 20 kHz
startFrequency = 1e3
endFrequency = 20e3
rate = (endFrequency - startFrequency) / duration # in Hz/s
checkChirp(startFrequency, rate, duration; endFrequency) # throws if the chirp is not possible

clearTx!(rp)
waveformDAC!(rp, 1, 1, SINE)
phaseDAC!(rp, 1, 1, 0.0)
frequencyDAC!(rp, 1, 1, startFrequency)
chirpDAC!(rp, 1, 1, rate; endFrequency)
amplitudeDAC!(rp, 1, 1, 0.5)

# The chirp starts with the trigger
serverMode!(rp, ACQUISITION)
masterTrigger!(rp, true)
u = vec(readFrames(rp, 0, 1; useCalibration = true)[:, 1, :, :])
masterTrigger!(rp, false)

# A rate of 0 switches back to a constant frequency
serverMode!(rp, CONFIGURATION)
chirpDAC!(rp, 1, 1, 0)
clearTx!(rp)

# Frequency between two rising zero crossings
t = (0:length(u)-1) ./ samplingRate
rising = [i + u[i] / (u[i] - u[i+1]) for i in 1:length(u)-1 if u[i] < 0 <= u[i+1]]
crossings = (rising .- 1) ./ samplingRate

fig = Figure()
lines(fig[1, 1], t .* 1e3, u, axis = (ylabel = "Voltage / V",))
scatter(fig[2, 1], (crossings[1:end-1] .+ crossings[2:end]) ./ 2 .* 1e3, 1 ./ diff(crossings) ./ 1e3, label = "measured",
  axis = (xlabel = "Time / ms", ylabel = "Frequency / kHz"))
lines!(fig[2, 1], t .* 1e3, min.(startFrequency .+ rate .* t, endFrequency) ./ 1e3, color = :orange, label = "set")
axislegend(position = :rb)
save(joinpath(@__DIR__(), "images", "chirp.png"), fig)
fig
