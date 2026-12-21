# Register Map

The C library `rp-daq-lib` (`src/lib/`) accesses the FPGA image through these registers. The table is for work on the library or the FPGA image; clients use the [SCPI commands](scpi.md). Channels and components are counted from 0 here.

| Address | Width in bits | Access | Content |
| :--- | :---: | :---: | :--- |
| `0x40000000` | 1664 | read, write | [Fast outputs](#Fast-Outputs) |
| `0x40001000` | 64 | read | Write pointer: samples since the trigger |
| `0x40002000` | 736 | read, write | [Image 12 settings](#Image-12-Settings) |
| `0x40003000` | 32 | read | Steps of the sequence since the trigger |
| `0x40004000` | 128 | read, write | [General settings](#General-Settings) |
| `0x40005000` | 32 | read | [Status](#Status) |
| `0x40006000` | 32 | read | Levels of the digital pins, bits 0 to 7 in the order of the [pins](#General-Settings) |
| `0x40007000` | 64 | read | Counter trigger: bits 0 to 31 last counter value, bit 32 armed |
| `0x40008000` | 96 | read, write | Counter trigger: bits 0 to 31 reference counter, 32 to 63 samples before the trigger, 64 enable, 65 arm, 66 reset, 67 to 71 source |
| `0x40009000` | 32 | read | Bits 0 to 15 image version, bit 24 set if the image has the clock guard |
| `0x4000A000` | 128 | read, write | [Clock guard](#Clock-Guard) |
| `0x40010000` | | read | XADC with the slow analog inputs |
| `0x80000000` | | read, write | [Sequence memory](#Sequence-Memory), 8192 words of 128 bits |
| `0x80020000`, `0x80028000` | | read, write | Samples of component 3 of channel 0 and 1: 16384 signed values of 16 bits, a peak of 1 is 2^14 |

The samples of the inputs are written to the main memory from `0x18000000` on, 128 MB that Linux does not use.

With FPGA image 12, the registers run on the clock of the board or of the SATA cable. If it is missing, the clock guard answers instead: reads return `0xDEADC10C`, writes are dropped. The registers of the clock guard, the sequence memory and the samples of component 3 stay accessible.

## General Settings
Address `0x40004000`.

| Bits | Content |
| :--- | :--- |
| 0 to 7 | Unused |
| 8 | Trigger mode (1) or continuous mode (0) |
| 9 | Watchdog on |
| 10 | Pass the trigger on over SATA |
| 11 | Instant reset on |
| 12 | External (1) or internal trigger (0) |
| 13 | Internal trigger, also at `DIO5_P` |
| 14 | Keep alive reset |
| 15 | FIR filter on |
| 16 to 31 | Decimation of the CIC filter: half the decimation with the FIR filter, else the decimation |
| 32 to 63 | Clock cycles per step of the sequence |
| 64 to 71 | Output values of the digital pins |
| 72 to 79 | Direction of the digital pins, 1 for input |
| 80, 81 | Ramping on, channel 0 and 1 |
| 82, 83 | Start the ramp down, channel 0 and 1 |
| 88 to 91 | H-bridge signals at `DIO7_P`, `DIO7_N` (channel 0), `DIO6_P`, `DIO6_N` (channel 1) |
| 96 to 127 | Clock cycles per step of the counter at `DIO2_N` to `DIO4_N`, 0 for off |

The digital pins have the order `DIO7_P`, `DIO7_N`, `DIO6_P`, `DIO6_N`, `DIO5_N`, `DIO4_N`, `DIO3_N`, `DIO2_N`, starting with the lowest bit.

## Status
Address `0x40005000`. The bits 9 to 15 stay set until they are cleared, see bit 2 of word 8 below. In the bit pairs the lower bit is channel 0.

| Bits | Content |
| :--- | :--- |
| 0 | Registers out of reset |
| 1 | Outputs enabled, not stopped by an instant reset or the watchdog |
| 2, 3, 4 | Slow outputs, recording and XADC running |
| 5, 6, 7 | Levels of `DIO0_P`, `DIO1_P` and `DIO3_P` |
| 8 | Trigger on, after the trigger wait |
| 9, 10 | ADC at its limit |
| 11, 12 | Input filter at its limit |
| 13, 14 | Samples limited to 16 bits |
| 15 | The watchdog stopped the outputs |
| 16, 20 | Ramping on, channel 0 and 1 |
| 17 to 18, 21 to 22 | Ramp state of channel 0 and 1: 0 normal, 1 done, 2 up, 3 down |
| 19 | Watchdog not fed within its timeout |
| 23 | Instant reset received over SATA |

## Image 12 Settings
Address `0x40002000`, words of 32 bits. All are 0 after the image is loaded.

| Word | Bits | Content |
| :---: | :--- | :--- |
| 0 to 3 | | Input filter of channel 0: AA, BB, KK, PP |
| 4 to 7 | | Input filter of channel 1 |
| 8 | 0, 1 | Input filter on, channel 0 and 1 |
| 8 | 2 | Clear the latched status bits while 1; they are also cleared when the trigger rises |
| 8 | 3 | Software stop: stops the outputs like an instant reset while 1, also with the instant reset mode off; they stay off until the trigger goes off |
| 8 | 4, 5 | Update interval of the fast outputs: 0 to 3 for 1, 2, 4, 8 clock cycles |
| 9 | | Timeout of the watchdog in clock cycles |
| 10 | 0 | Feed the watchdog, by every change |
| 10 | 1 | Pause the alive signal while the watchdog is not fed |
| 10 | 2 | Pass an instant reset and a stop by the watchdog on over SATA |
| 10 | 8 to 14 | Trigger wait in clock cycles |
| 10 | 16 to 29 | Lead-in in units of 32 clock cycles |
| 11, 13, 15 | | Chirp rate of the components 0 to 2 of channel 0, signed, in units of ``f^2 / 2^{60}`` with ``f = 125`` MHz |
| 12, 14, 16 | | End frequency of these chirps in units of ``f / 2^{32}``, 0 for none |
| 17 to 22 | | The same for channel 1 |

## Fast Outputs
Address `0x40000000`, 13 words of 64 bits for channel 0, then 13 for channel 1.

| Word | Bits 0 to 47 | Bits 48 to 63 |
| :---: | :--- | :--- |
| 0 | Phase increment of the ramp | Offset |
| 1, 4, 7 | Signal type and mode of component 0, 1, 2, see below | Amplitude |
| 2, 5, 8 | Phase increment | Calibration scale (word 2), lower limit (word 5) |
| 3, 6, 9 | Phase offset | Calibration offset (word 3), upper limit (word 6) |
| 10 | Unused | Amplitude of component 3 |
| 11 | Phase increment of component 3 | Unused |
| 12 | Phase offset of component 3 | Unused |

In the words 1, 4 and 7, the bits 0 to 15 hold the signal type (0 sine, 2 triangle, 3 sawtooth). Bit 16 switches to the [complex amplitude](generation.md#Complex-Amplitude): the output is then ``i \sin + q \cos`` with ``i`` in the bits 48 to 63 and ``q`` in the bits 32 to 47, both signed. A phase increment of ``2^{48}`` per clock cycle of 8 ns is one period.

## Sequence Memory
Each step is one word of 128 bits, divided into 8 values of 16 bits.

| Value | Content |
| :---: | :--- |
| 0, 1 | Value of fast output 0 and 1, 14 bits, signed. Bit 14 restarts the waveforms of the channel |
| 2 to 5 | Values of the slow outputs, 11 bits |
| 6 | Enable flags: bits 0 and 1 fast outputs, bits 2 to 5 slow outputs |
| 7 | Bits 0 and 1: start the ramp down of fast output 0 and 1 |

## Clock Guard
Address `0x4000A000`, words of 32 bits, readable also without the clock of the other registers. The status bits 8 to 13 stay set until they are cleared.

| Word | Bits | Content |
| :---: | :--- | :--- |
| 0 | 0, 1 | Main clock and SATA clock locked |
| 0 | 2 | Clock running |
| 0 | 3 | Registers accessible |
| 0 | 4 | Primary: the board runs on its own ADC clock |
| 0 | 5 | `DIO0_N` high, averaged |
| 0 | 6 | Access blocked after a timeout until the clock is reset |
| 0 | 7 | Standalone: the board runs on a clock of its processor |
| 0 | 8, 9 | Main clock, SATA clock lost their lock |
| 0 | 10 | The clock stopped |
| 0 | 11, 12 | An access timed out, accesses were blocked |
| 0 | 13 | The registers were reset after a loss of the clock |
| 0 | 14 | Role chosen |
| 0 | 15 | Registers out of reset |
| 0 | 16 to 23 | Number of automatic clock resets |
| 0 | 24 to 31 | `0xA5` |
| 1 | 0 to 15, 16 to 31 | Number of blocked accesses and of timeouts |
| 2 | 0 | Reset the clocks while 1 |
| 2 | 1 | Reset the clocks automatically after a loss, on by default |
| 2 | 2 | Choose the role again |
| 2 | 3 | Reset the registers |
| 2 | 4 | Clear the status bits and counters |
| 2 | 5, 6 | Role: 1 primary, 2 secondary, 3 standalone |
