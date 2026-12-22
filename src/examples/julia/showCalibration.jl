using RedPitayaDAQServer

# obtain the URL of the RedPitaya
include("config.jl")

# Prints the calibration that the server uses, without changing it
rp = RedPitaya(URLs[1])

println("Source: ", calibSource(rp))
println("Values stored by the user (12 bits, see calibFlags): ", calibFlags(rp))
for ch in 1:2
  println("Input $ch, range ", inputRangeADC(rp, ch))
  println("  scale (V per step)  ", calibADCScale(rp, ch))
  println("  offset (V)          ", calibADCOffset(rp, ch))
  println("  input filter        ", calibInputFilter(rp, ch))
  println("Output $ch")
  println("  scale               ", calibDACScale(rp, ch))
  println("  offset              ", calibDACOffset(rp, ch))
  println("  limits (V)          ", calibDACLowerLimit(rp, ch), " to ", calibDACUpperLimit(rp, ch))
end

disconnect(rp)
