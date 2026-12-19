# Cluster

The RedPitayaDAQServer allows to use multiple RedPitayas in a fully synchronized fashion. One of the RedPitayas will act as the master and distribute its clock to all other RedPitayas acting as slaves.

## Prerequisites

Unfortunately, the STEMlab 125-4 does not allow cluster synchronization without hardware modifications. It is therefore necessary to resolder all slaves according to [this](https://redpitaya.readthedocs.io/en/latest/developerGuide/hardware/GEN1/125-14/top.html#external-adc-clock) documentation. The required mode for this project is 'Directly from FPGA' which requires resistors on R27 and R28. The heatsink has to be removed temporarily in order to unsolder the two resistor below it. In the following image you can see the new position of the 0 Ohm 0402 resistors. Since they get lost easily, make sure you have some in stock.

[![Cluster](./assets/soldering_small.jpg)](./assets/soldering.jpg)

## Connections

To run a cluster of RedPitayas one needs to connect the devices using different cables. An exemplary cluster with 3 devices is shown in the following image.

![Cluster](./assets/cluster.png)

The clock is distributed from the master to the first slave via an SATA cable (green). Additional slaves can be used by connecting the next slave to the previous one. With FPGA image 12, the `RedPitayaCluster` constructor sets the clock source of every board. Older images need a connection from +3.3 Volt to `DIO0_N` on all slaves; with image 12 it still works and forces the board to be a slave.

In order to send a mutual trigger signal for starting the acquisition and the signal generation, you also have to connect the master's `DIO5_P` pin with the `DIO0_P` pin of all devices including the master.

## Starting all boards together

The trigger over SATA passes from board to board. Each board starts its output and recording 3 clock cycles (24 ns) plus the signal run time after the one before, in total about 30 ns per cable. The lag is constant, so it appears as a fixed phase between the boards: 0.3° at 25 kHz and 11° at 1 MHz between neighbors.

With FPGA image 12 the boards can wait for those behind them:

```julia
rpc = RedPitayaCluster(["192.168.1.100", "192.168.1.101", "192.168.1.102"]; triggerWait = 4)
```

The hosts must be listed in the order of the SATA cables. `triggerWait` is the lag per cable in clock cycles of 8 ns: here the first board waits 8 cycles, the second 4 and the last none. `4` fits cables up to about 1.5 m. The waits are off by default, and [`triggerWait!`](@ref) changes them later. They change the phase between the boards, so calibrate phases again afterwards.

The waits have steps of 8 ns, so a few nanoseconds remain. With more than two boards the error of `triggerWait` adds up along the chain; use the measured lag then, for example `triggerWait = 3.7`, and each wait is rounded on its own. To measure the lag, switch the waits off and record the same sine (for example 1 MHz, split and led to both boards with cables of equal length) with the first and the last board. A phase difference of `φ` degrees at the frequency `f` is a lag of `φ / 360 / f`, divided by the number of SATA cables between the two boards.

The waits do not apply to a trigger that is wired to every board (`triggerMode = ALL_EXTERNAL`).

## Using a slave alone

The ADC of a modified board has no clock without the FPGA, so such a board does not start on its own. With FPGA image 12 it can run alone on a clock of its processor:

```julia
rp = RedPitaya("192.168.1.101")
serverMode!(rp, CONFIGURATION)
boardRole!(rp, STANDALONE)
```

This clock has more jitter than the ADC clock and the SATA clock, so use it for tests of a single board and not for the master of a cluster. `DIO0_N` must not be connected to +3.3 Volt.
