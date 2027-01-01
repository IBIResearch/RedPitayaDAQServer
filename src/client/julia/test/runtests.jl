using RedPitayaDAQServer
using Test
using Aqua
using Random

@testset "RedPitayaDAQServer" begin
  @testset "Aqua" begin
    Aqua.test_all(RedPitayaDAQServer)
  end

  @testset "ScpiBatch" begin
    batch = ScpiBatch()
    push!(batch, amplitudeDAC! => (1, 1, 0.2))
    @test clear!(batch) === batch
    @test isempty(batch.cmds)

    cmd = RedPitayaDAQServer.scpiCommand
    @test cmd(amplitudeDAC!, 1, 1, 0.2) == "RP:DAC:CH0:COMP0:AMP 0.2"
    @test_throws "calibADCScale! cannot be used in a batch. Call it directly" cmd(calibADCScale!, 1, 1.0)
    @test_throws "enableRamping! does not accept the arguments (1::Int64, 1::Int64)" cmd(enableRamping!, 1, 1)
    @test cmd(DIO!, "DIO7_P", true) == cmd(DIO!, DIO7_P, true) == "RP:DIO:PIN7:SideP ON"
    @test_throws "channel must be 1 or 2, not 3" cmd(amplitudeDAC, 3, 1)
    @test_throws "component must be between 1 and 4, not 0" cmd(amplitudeDAC, 1, 0)
    cluster = RedPitayaCluster(RedPitaya[])
    indices = RedPitayaDAQServer.batchIndices
    @test_throws "seqChan! cannot be used in a batch for a cluster" indices(seqChan!, cluster, 1)
    @test_throws "amplitudeDAC! does not accept the arguments (1::Int64, 1::Int64)" indices(amplitudeDAC!, cluster, 1, 1)
  end

  @testset "Gain of the CIC filter" begin
    gain(dec) = RedPitayaDAQServer.gain_cic(div(dec, 2), 1, 6)
    exact(dec) = Float64(big(div(dec, 2))^6 // big(2)^ceil(Int, 6 * log2(div(dec, 2))))
    @test all(dec -> gain(dec) ≈ exact(dec), 8:2:8192)
  end

  @testset "Tables of a sequence" begin
    check = RedPitayaDAQServer.checkSequence
    lut = ones(3, 4)
    flags = fill(false, 3, 4)
    @test isnothing(check(SimpleSequence(lut, 1)))
    @test isnothing(check(SimpleSequence(lut, 1, flags, flags)))
    @test isnothing(check(HoldBorderRampingSequence(lut, 1, 2)))
    @test isnothing(check(StartUpSequence(lut, 1, 3, 2)))
    @test_throws "resync table has the size (1, 4)" check(SimpleSequence(lut, 1, nothing, flags[1:1, :]))
    flags[2, 1] = true
    @test isnothing(check(SimpleSequence(lut, 1, nothing, flags)))
    flags[3, 1] = true
    @test_throws "Only the fast outputs" check(SimpleSequence(lut, 1, nothing, flags))
  end

  @testset "Input filter from a square wave" begin
    RP = RedPitayaDAQServer
    fs = 125e6 / 16
    # Gain of the filter at the frequency f, relative to 1 kHz
    H(c, f) = abs((1 - (1 - c.bb / 2^28) * cispi(-2f / 125e6)) / (1 - (1 - c.aa / 2^25) * cispi(-2f / 125e6)))
    # Square wave of an input whose response the filter `c` makes flat
    function squareWave(c, f; amplitude = 2000, duty = 0.5, harmonics = 1:400, periods = 50)
      u = 2.0 .* randn(round(Int, periods * fs / 1e3))
      for h in harmonics
        g = 4amplitude / (π * h) * sinpi(h * duty) / H(c, h * f) * cispi(-h * duty + 0.3h)
        step = cispi(2h * f / fs)
        for i in eachindex(u)
          u[i] += real(g)
          g *= step
        end
      end
      return u
    end
    measure(args...; kwargs...) = RP.fitInputFilter(RP.squareWaveResponse(squareWave(args...; kwargs...), fs)..., 0x2666)
    Random.seed!(1)

    @test RP.squareWaveFrequency(squareWave(INPUT_FILTER_LV, 1003.7; duty = 0.505), fs) ≈ 1003.7 atol = 1e-4
    gen2 = InputFilterCoefficients(25475, 202396, 0, 0)
    for (c, f, duty, amplitude) in ((INPUT_FILTER_LV, 1000.0, 0.5, 4000), (INPUT_FILTER_HV, 1000.0, 0.5, 400),
        (gen2, 1000.0, 0.5, 4000), (INPUT_FILTER_LV, 1003.7, 0.505, 4000), (INPUT_FILTER_HV, 985.3, 0.492, 4000))
      r = measure(c, f; duty, amplitude)
      deviation = [H(r, x) / H(r, 1e3) * H(c, 1e3) / H(c, x) - 1 for x in (3e3, 10e3, 20e3, 50e3, 100e3, 1e6)]
      @test maximum(abs, deviation) < 0.001
      @test r.pp == 0x2666
      @test 0.98 < max(r.kk / 2^24, r.kk / 2^24 * r.bb / 8r.aa) / (1 - r.pp / 2^16) <= 1
    end

    @test_throws "no square wave" measure(gen2, 1000.0; harmonics = 1:0)
    @test_throws "no square wave" measure(gen2, 1000.0; harmonics = 1:1)
    @test_throws "no square wave" measure(gen2, 1050.0)
    @test_throws "exceeds the input range" RP.squareWaveResponse(clamp.(squareWave(gen2, 1000.0; amplitude = 10_000), -8191, 8191), fs)
    @test_throws "duty cycle" measure(gen2, 1000.0; duty = 0.48)
    @test_throws "cannot correct" RP.fitInputFilter(1e3:2e3:99e3, [f < 5e3 ? 1.0 : 2.5 for f in 1e3:2e3:99e3], 0)
  end
end