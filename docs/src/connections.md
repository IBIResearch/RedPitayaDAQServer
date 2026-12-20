# Pins and Connectors

An overview of the extension connectors (see also [here](http://redpitaya.readthedocs.io/en/latest/developerGuide/125-14/extent.html)) is given in the following image

![Connectors](./assets/Extension_connector.png)

The project uses most but not all connections that are used in the original RedPitaya image. From the connector E2 only the analog inputs and outputs are used. From the connector E1 several pins are reserved for the following purposes:
* `DIO0_P` is the input for an external trigger (`triggerMode!`). As long as it is high, the DACs and ADCs are running. With the internal trigger it has no effect; a [cluster](cluster.md) passes the trigger on over the SATA cables.
* `DIO1_P` is an input without effect on the outputs; its level is passed on to `DIO2_P`. The [watchdog](generation.md#Watchdog) between server and FPGA needs no pin.
* `DIO3_P` is the instant reset. When it is enabled (`enableInstantReset!`), a high level stops the DAC outputs: channels with ramping enabled ramp down, the others stop at once. The outputs stay off until the trigger is off and `DIO3_P` is low again; a trigger that rises while `DIO3_P` is high does not start them. With `instantResetForwarding!`, the boards of a cluster pass the instant reset on over the SATA cables, so only the primary needs this connection.
* `DIO4_P` provides an alive signal: 50 ms high, 50 ms low (10 ms high, 100 ms low before FPGA image 12). With `watchdogAlive!` it pauses on low while the server does not run.
* `DIO5_P` is high while the master trigger of the board is on (`masterTrigger!`), so it can trigger other devices.
* `DIO7_P`, `DIO7_N`, `DIO6_P`, `DIO6_N`, `DIO5_N`, `DIO4_N`, `DIO3_N`, `DIO2_N` can be used as arbitrary outputs set via the server.
* `DIO2_N` (LSB) to `DIO4_N` (MSB) can output a 3-bit counter configurable by `counterSamplesPerStep!` (deactivate with 0)
* `DIO7_P` and `DIO7_N` can output H-bridge signals of channel 1, `DIO6_P` and `DIO6_N` those of channel 2 (`DIOHBridge!`).
* `DIO0_N` high forces the board to use the clock of the previous board in a [cluster](cluster.md). It is not needed with FPGA image 12, where the client sets the role. Image 12 averages the pin over 84 ms when it chooses the clock (image load, change of the role) and ignores it while the board runs. `DIO1_N` is low.
