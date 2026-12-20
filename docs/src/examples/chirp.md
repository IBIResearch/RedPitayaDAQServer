# Chirp Example

In this example the frequency of a sine on DAC channel 1 rises linearly from 1 kHz to 20 kHz within 2 ms and then stays at 20 kHz. The lower plot compares the frequency between two zero crossings of the measured signal with the set one. See [Chirp](../generation.md#Chirp) for the settings.

To run this example connect the RedPitaya in the following way.

![RedPitaya](../assets/simpleExample.png)

## Julia Client

This and all other examples are located in the ```examples``` [directory](https://github.com/IBIResearch/RedPitayaDAQServer/tree/master/src/examples/julia)

````@eval
# Adapted from https://github.com/JuliaDocs/Documenter.jl/issues/499
using Markdown
Markdown.parse("""
```julia
$(open(f->read(f, String), "../../../src/examples/julia/chirp.jl"))
```
""")
````

![Chirp Example Results](../assets/chirp.png)
