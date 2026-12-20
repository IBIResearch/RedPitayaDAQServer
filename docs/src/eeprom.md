# Calibration Records

How to calibrate a board is described in [Calibration](calibration.md). This page describes the calibration records in the EEPROM of Red Pitaya 125-14 boards and how the server uses them. The code is in `src/lib/calib_eeprom.c`. The official formats come from the source code of the official software and from EEPROM dumps of eight boards.

## Memory map

The EEPROM has 8 KiB, all values are little endian. On the board it is the file `/sys/bus/i2c/devices/0-0050/eeprom`.

| Address | Content |
|---|---|
| `0x0000` | official user area: calibration in use by the official software |
| `0x0008` | record of this software, over the official record; version 4 ends at `0x00DF` |
| `0x1800`–`0x1BFF` | U-Boot environment: checksum, then `ethaddr`, `hw_rev` (board model) and others |
| `0x1C00`–`0x1FFF` | official factory area: calibration of the manufacturer |

The server writes only its own record. The official calibration in the user area is lost then; the factory area stays intact, and the official software restores its calibration from there (`calib -d`).

## Which calibration the server uses

At its start, the server takes the first usable source:

1. The version 4 record.
2. Without one, it converts the other records: a universal record (version 5 or 6) in the official user area, else the factory record. The values of a version 3 record of this software then replace those of the official record.
3. Ideal values if there is no official record; the DAC scale is then 1 on Gen 1 boards, 0.5 on Gen 2 boards and 0.5 if the board model is not known either.

`RP:CALib:SOURce?` and `calibSource` tell which one it was. The conversion happens in memory. The first command that stores a calibration value writes the complete version 4 record in place of the older one. A record with a wrong checksum is reported as `DAMAGED`; the server then uses the factory calibration.

`RP:CALib:RESet` and `calibReset!` replace all values by the factory calibration.

## Version 4

| Offset | Content |
|---|---|
| `0x00` | `DAQ\0`, then the version 4 as 32-bit number |
| `0x08` | flags of the values stored by the user: bits 0–3 ADC CH1 (LV scale, LV offset, HV scale, HV offset), 4–7 ADC CH2, 8–9 DAC CH1 (scale, offset), 10–11 DAC CH2, 12–13 limits of DAC CH1 (lower, upper), 14–15 DAC CH2 |
| `0x0C` | input range in use: bit 0 CH1, bit 1 CH2; 0 LV, 1 HV |
| `0x10` | CH1: ADC LV, ADC HV (32 bytes each), DAC (32 bytes) |
| `0x70` | CH2: the same |
| `0xD0` | reserved |
| `0xD4` | CRC-32 of the bytes before it |

An ADC entry holds scale and offset as 64-bit floating point numbers and the filter coefficients AA, BB, PP, KK as 32-bit integers. A DAC entry holds scale, offset, lower and upper limit as 64-bit floating point numbers.

- ADC: `V = sample · scale + offset` for the 16-bit samples with the input filter bypassed. With the filter on, the scale is divided by the gain of the filter at DC; the client does that.
- DAC: `value = (V + offset) · scale · 32767`.

Scale and offset pass from the client to the EEPROM and back with at least 15 significant digits. The client converts samples to `Float32`; its rounding error is below 0.01 steps of the 16-bit samples.

### Input range

The jumper on the board sets the input range of a channel, LV (1:1) or HV (1:20). `RP:CALib:ADC:CHannel#:RANGe` and `inputRangeADC!` tell the server which one it is. The server keeps scale, offset and filter coefficients for both ranges; the ADC calibration commands act on the selected range, and the server loads its coefficients into the input filter.

## Conversion of the older records

| Source | Conversion |
|---|---|
| version 3 of this software | the 32-bit values are copied without change; a scale above 4 V per 2^15 steps belongs to the HV range |
| versions 1 and 2 of this software | not used, they belong to an older signal path |
| official version 1, 5 and 6 | see below |
| official version 1 in the user area that differs from the factory area | not used, the direction of its DAC gain is not known |

With the gain `g`, the offset `o` in counts, the range `R` (1 V or 20 V), the gain of the stored filter set at DC `H` and the DAC full scale `D` (1 V, or 2 V on Gen 2 boards):

- ADC: scale `g · R · H / 2^15`, offset `−o · g · R / 2^13` for versions 1 and 5 and `−o · g · R · H / 2^13` for version 6
- DAC: scale `g / D`, offset `o · D / (g · 2^13)`; `g` is `1 / F(x)` for version 1

The program `src/tools/rp_calib.c` shows the result for an EEPROM or a copy of it and never writes to the EEPROM.

## Official versions

The versions 2, 3 and 4 belong to boards this software does not support. They are listed for reference only.

| Version | Boards | Size in bytes | Content |
|---|---|---|---|
| 1 | 125-14, 125-10, also the first Gen 2 software | 48 to 124 | 2 ADC channels LV and HV, 2 DAC channels, see the variants below |
| 2 | 250-12 | 104 | 2 ADC channels LV and HV, each AC and DC; 2 DAC channels with gain 1 and 5; no filter sets |
| 3 | 125-14 4-Input | 200 | 4 ADC channels LV and HV with filter sets, no DAC |
| 4 | 122-16 | 124 | layout of version 1, without HV values |
| 5 | all, software from June 2023 | 8 + 6 per item | universal record, ADC calibration applied in software, behind the input filter |
| 6 | all, software from March 2025 | 8 + 6 per item | universal record, ADC calibration applied in the official FPGA image, in front of the input filter |

The official C structures of the versions 2 and 3 are called `rp_calib_params_v3_t` and `rp_calib_params_v2_t`: the numbers are swapped.

### Version 1

Offsets from the start of the area, 32-bit words, channel 1 first. `F(x) = x / (2^32 / 100)`.

| Offset | Content |
|---|---|
| `0x08` | HV gain: `F(x)` |
| `0x10` | LV gain: `F(x) / 20` |
| `0x18` | LV offset in ADC counts |
| `0x20` | DAC gain: `F(x)`, measured divided by commanded voltage |
| `0x28` | DAC offset in DAC counts |
| `0x30` | magic number |
| `0x34` | HV offset in ADC counts |
| `0x3C` | filter sets LV CH1, LV CH2, HV CH1, HV CH2, each AA, BB, PP, KK |

| Variant | Magic | Difference |
|---|---|---|
| 1a, until about 2015 | any other value | ends at `0x2F`; the LV offset holds for both ranges |
| 1b | `0xAABBCCDD` | HV offsets; the words from `0x3C` are blank (`0xFFFFFFFF`) or hold the filter sets |
| 1c, from OS 1.04 | `0xDDCCBBAA` | filter sets |

### Versions 5 and 6

The item count is a 16-bit number at `0x02`. Each item is a 16-bit id and a 32-bit value. Gains are `value / (2^28 / 100)`, offsets are counts.

| Id | Item |
|---|---|
| 1–4 | DAC gain and offset of CH1, then CH2 |
| 5–8 | the same for the gain 5 of the 250-12 |
| 9–16 | ADC LV gain and offset of CH1 to CH4 |
| 17–24 | ADC HV gain and offset of CH1 to CH4 |
| 25–28, 29–32 | ADC gain and offset with AC coupling, LV and HV, CH1 and CH2 |
| 33–48 | LV filter sets (AA, BB, PP, KK) of CH1 to CH4 |
| 49–64 | HV filter sets of CH1 to CH4 |
| 100–102 | commit of the software (low and high word), time of writing in seconds since 2000 |

The two versions differ in the order of the steps, with `H` for the input filter:

- Version 5: `H(counts) − offset`, times the gain, in software on the recorded samples.
- Version 6: `(counts − offset) · gain` in the FPGA, then `H`. An offset of version 6 is therefore multiplied by the filter gain at DC; one of version 5 is not.

The FPGA image of this software has no calibration stage. The client applies the calibration to the decimated samples, which needs no FPGA resources and does not reduce the input range.

## Pitfalls

- **The direction of the DAC gain changed.** Software before release 2023.2 divides the commanded voltage by the stored DAC gain, later software multiplies by it. The official conversion of old records (`calib -dn`) does not invert the gain. On boards with a gain of 1.09 the output voltage is then about 20 % too high.
- **ADC gains belong to a filter set.** The factory gains were measured behind the input filter, whose gain at DC is not 1: 1.075 for the LV defaults, 1.237 for the HV defaults until OS 1.04 (AA = `0x4C5F`) and 1.431 for the later ones (AA = `0x4205`). Without the filter the gain has to be multiplied by that factor. On three boards with a separate DC calibration without filter this agrees within 0.4 %.
- **The official software replaces the filter sets of variant 1b** by its current defaults. For the HV range this changes the gain by 16 % compared with the stored calibration.
- **Records with blank filter words do not tell how they were measured.** The LV gains of two such boards fit a measurement without filter (1.3 % deviation from a DC calibration on one of them), the HV gains fit the old HV default. The HV scale of these boards should be checked with a known voltage.

## Versions 1 to 3 of this software

Servers before 0.12 wrote these records, also to `0x0008`. A record starts with `DAQ\0`, a 32-bit version and the flags of the fields that were set.

| Version | Content |
|---|---|
| 1 | ADC scale and offset, DAC scale and offset per channel, 32-bit floating point; 14-bit samples |
| 2 | adds the lower and upper limit of the DAC channels |
| 3 | layout of version 2 for 16-bit samples and the changed DAC path |

A server before 0.12 does not know version 4 and uses ideal values; it needs a new calibration.
