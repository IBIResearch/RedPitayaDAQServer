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