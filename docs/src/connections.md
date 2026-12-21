# Pins and Connectors

An overview of the extension connectors (see also [here](http://redpitaya.readthedocs.io/en/latest/developerGuide/125-14/extent.html)) is given in the following image

![Connectors](./assets/Extension_connector.png)

From the connector E2 only the slow analog inputs and outputs are used. The digital pins are on the connector E1. They work with 3.3 V.

## Pins with a fixed function

| Pin | Direction | Function |
| :--- | :--- | :--- |
| `DIO0_P` | input | **External trigger.** With `triggerMode!(rp, EXTERNAL)`, recording and outputs run as long as it is high. Without effect with the internal trigger. |
| `DIO1_P` | input | **Connection test**, see [below](#Connection-test). Can stay open. |
| `DIO2_P` | output | Repeats the level of `DIO1_P`. |
| `DIO3_P` | input | **Instant reset.** With `enableInstantReset!(rp, true)`, a high level stops the outputs, see [below](#Instant-reset). |
| `DIO4_P` | output | **Alive signal:** 50 ms high, 50 ms low. |
| `DIO5_P` | output | High while the master trigger is on (`masterTrigger!`). Can start other devices; note that the outputs of the board start [32 samples later](acquisition.md#Start-of-a-Measurement). |
| `DIO0_N` | input | High makes the board a secondary of a [cluster](cluster.md). Not needed with FPGA image 12, where the client sets the role. Read only when the image is loaded or the role changes. |
| `DIO1_N` | output | Always low. |

## Connection test

A controller that supervises the board can check that its cable is connected and the FPGA image is running: it changes the level at `DIO1_P` and expects the same level at `DIO2_P`. The FPGA passes the level on by itself, so this says nothing about the server. To supervise the server as well, use the alive signal at `DIO4_P` with `watchdogAlive!(rp, true)`: it then stays low while the server does not run.

`DIO1_P` never stops an output. To stop the outputs from outside, use the instant reset. If you need neither check, leave both pins open.

## Instant reset

A high level at `DIO3_P` stops the fast and slow outputs, like `stopOutputs!(rp)` from a program: channels with ramping enabled ramp down, the others stop at once. The outputs stay off until the trigger is off and `DIO3_P` is low again; a trigger that rises while `DIO3_P` is high does not start them. With `instantResetForwarding!`, the boards of a cluster pass the instant reset on over the SATA cables, so only the primary needs this connection.

## Free pins

* `DIO7_P`, `DIO7_N`, `DIO6_P`, `DIO6_N`, `DIO5_N`, `DIO4_N`, `DIO3_N` and `DIO2_N` can be used as digital outputs (`DIO!`) and inputs (`DIO`), see [Slow IO](client.md#Slow-IO).
* `DIO2_N` (LSB) to `DIO4_N` (MSB) can output a 3-bit counter (`counterSamplesPerStep!`, 0 switches it off).
* `DIO7_P` and `DIO7_N` can output H-bridge signals of channel 1, `DIO6_P` and `DIO6_N` those of channel 2 (`DIOHBridge!`).
