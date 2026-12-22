export chirpDAC, chirpDAC!, chirpEndDAC, checkChirp

# Linear chirp of the sine components 1 to 3.

"""
    chirpDAC!(rp::RedPitaya, channel, component, rate; endFrequency = nothing)

Set the chirp rate of sine `component` (1 to 3) of `channel` in Hz/s. The frequency of the
component starts at [`frequencyDAC`](@ref) with every start of the waveform (trigger on, or the
resync bit of a sequence step) and changes by `rate` per second; 0 gives a constant frequency.
Resolution about 0.0136 Hz/s, range ±29 MHz/s.

With `endFrequency` (Hz) the chirp stops there and the output stays at this frequency until the
waveform starts again; it is reached within 0.1 Hz for rates up to 1 MHz/s. Without it the
frequency is not limited. [`checkChirp`](@ref) checks a planned chirp.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
function chirpDAC!(rp::RedPitaya, channel::Integer, component::Integer, rate; endFrequency = nothing)
  isnothing(endFrequency) || 0 < endFrequency < 62.5e6 ||
    throw(ArgumentError("endFrequency must be between 0 and 62.5 MHz, not $endFrequency"))
  cmd = string("RP:DAC:CH", channelIndex(channel), ":COMP", componentIndex(component), ":CHIRP")
  # The end first: a running chirp does not pass it
  return query(rp, string(cmd, ":END ", Float64(something(endFrequency, 0))), Bool) &&
         query(rp, string(cmd, " ", Float64(rate)), Bool)
end
"""
    chirpDAC(rp::RedPitaya, channel, component)

Return the chirp rate of sine `component` of `channel` in Hz/s. See [`chirpDAC!`](@ref).
"""
function chirpDAC(rp::RedPitaya, channel::Integer, component::Integer)
  return query(rp, string("RP:DAC:CH", channelIndex(channel), ":COMP", componentIndex(component), ":CHIRP?"), Float64)
end
chirpDAC!(rpc::RedPitayaCluster, chan::Integer, component::Integer, rate; kwargs...) = chirpDAC!(boardChannel(rpc, chan)..., component, rate; kwargs...)
chirpDAC(rpc::RedPitayaCluster, chan::Integer, component::Integer) = chirpDAC(boardChannel(rpc, chan)..., component)

"""
    chirpEndDAC(rp::RedPitaya, channel, component)

Return the frequency in Hz at which the chirp of sine `component` stops, or `nothing` if it has no
end. See [`chirpDAC!`](@ref).
"""
function chirpEndDAC(rp::RedPitaya, channel::Integer, component::Integer)
  f = query(rp, string("RP:DAC:CH", channelIndex(channel), ":COMP", componentIndex(component), ":CHIRP:END?"), Float64)
  return f == 0 ? nothing : f
end
chirpEndDAC(rpc::RedPitayaCluster, chan::Integer, component::Integer) = chirpEndDAC(boardChannel(rpc, chan)..., component)

"""
    checkChirp(startFrequency, rate, duration; endFrequency = nothing)

Throw an error if a chirp from `startFrequency` (Hz) with `rate` (Hz/s) leaves the range from
0 Hz to the Nyquist frequency of 62.5 MHz within `duration` seconds, or if `endFrequency` is not in
the direction of the chirp. Return the frequency after `duration`.
"""
function checkChirp(startFrequency, rate, duration; endFrequency = nothing)
  last = startFrequency + rate * duration
  if !isnothing(endFrequency)
    (endFrequency - startFrequency) * rate > 0 ||
      error("A chirp from $startFrequency Hz at $rate Hz/s does not reach $endFrequency Hz")
    last = rate > 0 ? min(last, endFrequency) : max(last, endFrequency)
  end
  for f in (startFrequency, last)
    0 < f < 62.5e6 || error("The chirp from $startFrequency Hz at $rate Hz/s over $duration s reaches $f Hz, outside 0 to 62.5 MHz")
  end
  return last
end
