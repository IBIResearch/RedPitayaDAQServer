using RedPitayaDAQServer
using CairoMakie

# obtain the URL of the RedPitaya
include("config.jl")

rp = RedPitaya(URLs[1])
serverMode!(rp, CONFIGURATION)

dec = 64
samplesPerSine = 195
frequency = 125e6 / (dec * samplesPerSine) # about 10 kHz

decimation!(rp, dec)
samplesPerPeriod!(rp, samplesPerSine)
periodsPerFrame!(rp, 1)
triggerMode!(rp, INTERNAL)

# Component 1 gets a complex amplitude with a cosine as reference
clearTx!(rp)
waveformDAC!(rp, 1, 1, SINE)
frequencyDAC!(rp, 1, 1, frequency)
complexAmplitudeMode!(rp, 1, 1, COSINE)

# 60 amplitudes on a spiral: magnitude and phase change together
amplitudes = [0.5 * k / 60 * cis(4pi * k / 60) for k in 1:60]
complexAmplitudeDAC!(rp, 1, 1, amplitudes[1])

serverMode!(rp, ACQUISITION)
masterTrigger!(rp, true)
for c in amplitudes
  complexAmplitudeDAC!(rp, 1, 1, c) # one write, while the output runs
  sleep(0.005)
end
numPeriods = currentPeriod(rp)
u = readPeriods(rp, 0, numPeriods; useCalibration = true)[:, 1, :]
masterTrigger!(rp, false)

serverMode!(rp, CONFIGURATION)
complexAmplitudeMode!(rp, 1, 1, false)
clearTx!(rp)

# Complex amplitude of every period: its Fourier coefficient at the frequency of the sine
reference = cis.(-2pi .* (0:samplesPerSine-1) ./ samplesPerSine)
measured = [2 / samplesPerSine * sum(u[:, p] .* reference) for p in axes(u, 2)]

# One of the changes in detail
step = argmax(abs.(diff(measured)))
window = vec(u[:, step-2:step+3])
t = (0:length(window)-1) .* (dec / 125e6) .* 1e6

fig = Figure(size = (900, 470))
ax = Axis(fig[1, 1], xlabel = "Real part / V", ylabel = "Imaginary part / V", aspect = DataAspect())
scatter!(ax, real.(measured), imag.(measured), markersize = 5, label = "measured, every period")
scatter!(ax, real.(amplitudes), imag.(amplitudes), color = :transparent, strokecolor = :orange, strokewidth = 1.5, markersize = 12, label = "set")
Legend(fig[2, 1:2], ax, orientation = :horizontal)
lines(fig[1, 2], t, window, axis = (xlabel = "Time / µs", ylabel = "Voltage / V"))
save(joinpath(@__DIR__(), "images", "complexAmplitude.png"), fig)
fig
