using RedPitayaDAQServer
using Test
using Aqua

@testset "RedPitayaDAQServer" begin
  @testset "Aqua" begin
    Aqua.test_all(RedPitayaDAQServer)
  end

  @testset "ScpiBatch" begin
    batch = ScpiBatch()
    push!(batch, amplitudeDAC! => (1, 1, 0.2))
    @test clear!(batch) === batch
    @test isempty(batch.cmds)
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
end