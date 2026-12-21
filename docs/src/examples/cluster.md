# Cluster Example

In this example we generate and acquire sine waves, similar to the first [example](simple.md). However, this time we use two RedPitayas synchronized in a cluster. The example creates a sine wave on the first DAC channel of the primary and a phase shifted sine wave on the first channel of the secondary. Connect the RedPitayas in the following way; the secondary needs the [modification](../cluster.md#Prerequisites) for a cluster:

![RedPitaya](../assets/clusterExample.png)

Note that while the example only plots the first channel of the RedPitaya, both channels are transmitted to the clients.

## Julia Client

This and all other examples are located in the ```examples``` [directory](https://github.com/IBIResearch/RedPitayaDAQServer/tree/master/src/examples/julia)

````@eval
# Adapted from https://github.com/JuliaDocs/Documenter.jl/issues/499
using Markdown
Markdown.parse("""
```julia
$(open(f->read(f, String), "../../../src/examples/julia/cluster.jl"))
```
""")
````