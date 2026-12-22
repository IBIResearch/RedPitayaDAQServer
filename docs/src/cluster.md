# Cluster

The RedPitayaDAQServer allows to use multiple RedPitayas in a fully synchronized fashion. One of the RedPitayas will act as the primary and distribute its clock to all other RedPitayas acting as secondaries.

## Prerequisites

Unfortunately, the STEMlab 125-4 does not allow cluster synchronization without hardware modifications. It is therefore necessary to resolder all secondaries according to [this](https://redpitaya.readthedocs.io/en/latest/developerGuide/hardware/GEN1/125-14/top.html#external-adc-clock) documentation. The required mode for this project is 'Directly from FPGA' which requires resistors on R27 and R28. The heatsink has to be removed temporarily in order to unsolder the two resistor below it. In the following image you can see the new position of the 0 Ohm 0402 resistors. Since they get lost easily, make sure you have some in stock.

[![Cluster](./assets/soldering_small.jpg)](./assets/soldering.jpg)

## Connections

To run a cluster of RedPitayas one needs to connect the devices using different cables. An exemplary cluster with 3 devices is shown in the following image.

![Cluster](./assets/cluster.png)

The SATA cables (green) pass the clock and the trigger from the primary to the first secondary and on to the next boards. Additional secondaries can be used by connecting the next secondary to the previous one. The jumpers from +3.3 Volt to `DIO0_N` on the secondaries (blue) are optional with FPGA image 12: the `RedPitayaCluster` constructor sets the clock source of every board, and a jumper only forces its board to be a secondary. Older images need them.

The trigger that starts the acquisition and the signal generation needs no further cable: `masterTrigger!(rpc, true)` sets it on the primary, and every board passes it on over SATA. Only an external trigger has to be wired, depending on the argument `triggerMode` of `RedPitayaCluster`:

* `MASTER_EXTERNAL`: connect the trigger signal to `DIO0_P` of the primary. The other boards get it over SATA.
* `ALL_EXTERNAL`: connect the trigger signal to `DIO0_P` of every board. It can also come from `DIO5_P` of the primary, which follows `masterTrigger!`.

## Settings of a cluster

Most functions also take a cluster. Settings such as `decimation!(rpc, 64)` go to all boards. The getters of settings that have to be the same on all boards (`decimation`, `samplesPerStep`, `firEnabled`, `leadIn` and others) return the common value and throw an error if the boards differ. `triggerMode`, `masterTrigger`, `serverMode` and `currentWP` return the value of the primary. Channels are counted through the cluster, two per board: channel 4 is the second channel of the second board.

If boards refuse a command, all others still carry it out, and one `CommandRefusedError` names the boards that refused.

## Gen 2 boards

The STEMlab 125-14 Pro and Pro Z7020 Gen 2 have USB-C connectors S1 and S2 in place of the SATA connectors. The base model of Gen 2 has none and cannot be part of a cluster.

* Connect S1 of a board with S2 of the next one, starting at the primary. S1 is the output and S2 the input.
* S1 and S2 carry the clock and the trigger, not USB. Never connect them to a USB port of a computer, a charger or another device.
* Secondaries need a hardware modification, see below.
* Use either only Gen 1 or only Gen 2 boards in a cluster.
* On boards without the modification, the pin `ADC CLK SEL` on the connector E2 selects the clock of the ADC: connected to GND, the board expects an external clock; open or at 3.3 V, it uses its own oscillator. On Gen 1 boards this pin is GND. An extension board made for Gen 1 can therefore switch a Gen 2 board to the external clock, without which the image does not run ([migration guide](https://redpitaya.readthedocs.io/en/latest/developerGuide/hardware/migration_guide/migration_guide_OG_Gen2.html)).

### Modification of the secondaries

As on Gen 1, the ADC of a secondary has to take its clock from the FPGA. Move the 0 Ohm resistors R78 and R80 (red) to R81 and R82 (green). They are on the bottom side of the board:

![Position of the resistors on the bottom side](./assets/gen2_clock_resistors.png)

R78 and R80 connect the clock multiplexer U8 to the ADC, R81 and R82 connect the FPGA to it (`FCLK_P`, `FCLK_N`). R78 and R80 must not stay on the board, otherwise U8 and the FPGA drive the same lines. `ADC CLK SEL` then has no effect on the ADC.

![Clock selection of the ADC](./assets/gen2_clock_schematic.png)

Both images are taken from the [schematic](https://downloads.redpitaya.com/doc/Schematics/Schematics_STEM_125-14_PRO_Gen2_V2r0_RevA.pdf) of the STEMlab 125-14 Pro Gen 2 V2r0 by Red Pitaya (sheets 4 and 11, colored circles added). Compare the resistor numbers with the schematic if you have another model or board revision. The modification is derived from the schematic and has not been tested yet.

### State of the support

A cluster of Gen 2 boards has not been tested with this project yet. Red Pitaya itself recommends another method of synchronization for Gen 2, with clock and trigger over the connectors E1 and E2; this project does not support it.

For the output voltages of Gen 2 boards see [Load at the Output](generation.md#Load-at-the-Output).

## Starting all boards together

The trigger over SATA passes from board to board. Each board starts its output and recording 3 clock cycles (24 ns) plus the signal run time after the one before, in total about 30 ns per cable. The lag is constant, so it appears as a fixed phase between the boards: 0.3° at 25 kHz and 11° at 1 MHz between neighbors.

With FPGA image 12 each board therefore waits for those behind it, and all start together. `RedPitayaCluster` sets this up by default:

```julia
rpc = RedPitayaCluster(["192.168.1.100", "192.168.1.101", "192.168.1.102"])                   # triggerWait = 4
rpc = RedPitayaCluster(["192.168.1.100", "192.168.1.101", "192.168.1.102"]; triggerWait = 0)  # without waits
```

The hosts must be listed in the order of the SATA cables. `triggerWait` is the lag per cable in clock cycles of 8 ns: with 4, the first of three boards waits 8 cycles, the second 4 and the last none. `4` fits cables up to about 1.5 m. [`triggerWait!`](@ref) changes the waits later. They change the phase between the boards compared with earlier versions, so calibrate phases again.

The waits have steps of 8 ns, so a few nanoseconds remain. With more than two boards the error of `triggerWait` adds up along the chain; use the measured lag then, for example `triggerWait = 3.7`, and each wait is rounded on its own. To measure the lag, switch the waits off and record the same sine (for example 1 MHz, split and led to both boards with cables of equal length) with the first and the last board. A phase difference of `φ` degrees at the frequency `f` is a lag of `φ / 360 / f`, divided by the number of SATA cables between the two boards.

The waits do not apply to a trigger that is wired to every board (`triggerMode = ALL_EXTERNAL`).

## Using a secondary alone

The ADC of a modified board has no clock without the FPGA, so such a board does not start on its own. With FPGA image 12 it can run alone on a clock of its processor:

```julia
rp = RedPitaya("192.168.1.101")
serverMode!(rp, CONFIGURATION)
boardRole!(rp, STANDALONE)
```

This clock has more jitter than the ADC clock and the SATA clock, so use it for tests of a single board and not for the primary of a cluster. `DIO0_N` must not be connected to +3.3 Volt.
