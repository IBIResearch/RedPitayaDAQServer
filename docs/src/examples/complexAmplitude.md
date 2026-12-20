# Complex Amplitude Example

In this example the amplitude and the phase of a sine change together 60 times while the output runs. The complex amplitudes are points on a spiral. The left plot shows the complex amplitude of every measured period: all periods lie on the set points, except those during which a change took place. The right plot shows one change. See [Complex Amplitude](../generation.md#Complex-Amplitude) for the advantages of this mode.

To run this example connect the RedPitaya in the following way.

![RedPitaya](../assets/simpleExample.png)

## Julia Client

This and all other examples are located in the ```examples``` [directory](https://github.com/IBIResearch/RedPitayaDAQServer/tree/master/src/examples/julia)

````@eval
# Adapted from https://github.com/JuliaDocs/Documenter.jl/issues/499
using Markdown
Markdown.parse("""
```julia
$(open(f->read(f, String), "../../../src/examples/julia/complexAmplitude.jl"))
```
""")
````

![Complex Amplitude Example Results](../assets/complexAmplitude.png)
