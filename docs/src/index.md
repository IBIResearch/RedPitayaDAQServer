# RedPitayaDAQServer

*Advanced DAQ Tools for the RedPitaya (STEMlab 125-14)*

## Introduction

This project contains software to be used with the STEMlab 125-14 device from RedPitaya. It allows for continuous generation and measurement of signals with up to 15.625 MS/s, which is not possible with the standard image of the RedPitaya. In addition, the software allows to synchronize a cluster of multiple RedPitayas. This project contains the following parts:
* Alpine Linux image for the RedPitaya
* FPGA images for the 7010 and 7020
* Library written in C to interact with the FPGA image on the RedPitaya
* SCPI Server for accessing the functionality over TCP/IP
* SCPI Client to access the server

The code is contained in this [repository](https://github.com/IBIResearch/RedPitayaDAQServer).

## Where to Start

**You want to measure or generate signals:** the User Guide covers this, from the SD card to the calibration.

1. [Installation](installation.md): prepare the SD card, the network and the Julia client
2. [Measuring Signals](acquisition.md) and [Generating Signals](generation.md)
3. [Cluster](cluster.md), to use several boards together

The [examples](examples/simple.md) are complete programs to start from, and the [Function Reference](client.md) lists all functions of the Julia client.

**You want to understand or change the project, or write a client in another language:** the Developer Guide starts with the [Architecture](architecture.md) and covers the [SCPI commands](scpi.md), the server and the FPGA image.

## License / Terms of Usage

The source code of this project is licensed under the MIT license. This implies that
you are free to use, share, and adapt it. However, please give appropriate credit
by citing the project.

## Contact

If you have problems using the software, find mistakes, or have general questions please use
the [issue tracker](https://github.com/IBIResearch/RedPitayaDAQServer/issues) to contact us.

## Contributors

* [Tobias Knopp](https://www.tuhh.de/ibi/people/tobias-knopp-head-of-institute.html)
* [Niklas Hackelberg](https://www.tuhh.de/ibi/people/niklas-hackelberg.html)
* [Jonas Schumacher](https://www.imt.uni-luebeck.de/institute/staff/jonas-schumacher.html)
* [Matthias Gräser](https://www.tuhh.de/ibi/people/matthias-graeser.html)
* Justin Ackers

## Credit

This package is partly based on work of Koheron [^1] and Pavel Demin [^2]

[^1]: https://www.koheron.com/blog/2016/11/29/red-pitaya-cluster
[^2]: https://github.com/pavel-demin/red-pitaya-notes
