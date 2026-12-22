# SCPI Commands

For communication between the server and the client an [SCPI](https://en.wikipedia.org/wiki/Standard_Commands_for_Programmable_Instruments) interface with custom commands is used. In the following tables an overview of the available commands and their behaviour is given. The Julia [Client](client.md) library encapsulates these commands into function calls, abstracting their communication details and also combining commands to manage a cluster of RedPitayas at the same time.

As a safe guard the server has different communication modes and certain commands are only available in certain modes. To give an example, during an acquisition changing the sampling rate would result in unclear behaviour. To stop such a scenario the decimation can only be set in the `CONFIGURATION` mode and an acquisition can only be triggered in the `ACQUISITION` mode. The available modes are `CONFIGURATION`, `ACQUISITION` and `TRANSMISSION` (C, A, T, 😺). The former two are set by the client and the latter is set by the server during sample transmission.

After each SCPI command the server replies on the command socket with `1` if it carried out the command, and with `0` or a negative error code if not. The exception to this rule are the commands which themselves just query values from the server.

## Notation

Commands can be written in full or in the short form, which ends before the first lower-case letter of each word: `RP:ADC:DECimation` or `RP:ADC:DEC`. For words such as `WatchDog` or `InstantReset` the short form is only the first letter (`RP:W:TIME`), so the full word is clearer. Upper and lower case make no difference. Channels and components start at 0; the number replaces the `#`, as in `RP:DAC:CH0:COMP2:AMP`. A `?` marks a query; `RP:CALib:FLAGs` is a query without one.

## Error Codes

| Reply | Meaning |
| :---: | :--- |
| 0 | The command failed |
| −1 | Unspecified error |
| −2 | Value invalid or out of range |
| −3 | Channel or pin does not exist |
| −4 | Component does not exist |
| −5 | Not possible in this server mode |
| −6 | The arguments could not be read |
| −7 | Not possible in this state of the sequence |
| −8 | The master trigger is on |
| −9 | The RAM writer did not stop within 500 ms |
| −10 | Not supported by this FPGA image |
| −11 | `DIO0_N` is high, which forces the role SECONDARY |
| −12 | No PL clock in this role |
| −13 | The calibration could not be written to the EEPROM |
| −14 | The EEPROM holds no usable factory calibration |
| −15 | Only the outputs of Gen 2 boards support this load |
| −16 | A complex amplitude and the H-bridge cannot be used on the same channel |
| −17 | A complex amplitude needs the signal type SINE |
| −18 | AMPlitude and PHAse need the complex amplitude mode OFF, CAMPlitude needs it with SINE or COSINE |

## Server

| Command | Arguments | Description | Mode | Example |
| :--- | :--- | :--- | :---: | :--- |
| RP:MODe | server mode (CONFIGURATION, ACQUISITION) | Set the server mode. CONFIGURATION needs the trigger off (else error −5) and waits up to 1 s for the end of a running sequence (then error −7) | C, A | RP:MOD ACQUISITION |
| RP:MODe? | | Return the server mode | Any | RP:MOD? |
| RP:VERsion:IMAGe? | | Return the version of the FPGA image | Any | RP:VER:IMAG? |
| RP:VERsion:SERVer? | | Return the version of the server | Any | RP:VER:SERV? |
| RP:LOG? | | Send the log file over the data socket: its size in bytes (Int64), then the content. No reply on the command socket | Any | RP:LOG? |

## ADC Configuration

| Command | Arguments | Description | Mode | Example |
| :--- | :--- | :--- | :---: | :--- |
| RP:ADC:DECimation | decimation value [8, ..., n]| Set the decimation factor of the base sampling rate. The samples per step of the sequence and of the counter stay the same | C | RP:ADC:DEC 8 | 
| RP:ADC:DECimation? | | Return the decimation factor | Any | RP:ADC:DEC? |
| RP:ADC:FIREnabled | ON, OFF | Switch the FIR filter on or off (ON when the server starts); the decimation stays the same | C | RP:ADC:FIRE ON |
| RP:ADC:FIREnabled? | | Return whether the FIR filter is on | Any | RP:ADC:FIRE? |
| RP:TRIGger:MODe | trigger mode (EXTERNAL, INTERNAL) | Set the trigger mode, which trigger the RedPitaya listens to | C | RP:TRIG:MOD INTERNAL |
| RP:TRIGger:MODe? |  | Return the trigger mode | Any | RP:TRIG:MOD? |

## DAC Configuration

| Command | Arguments | Description | Mode | Example |
| :--- | :--- | :--- | :---: | :--- |
| RP:DAC:CHannel#:COMPonent#:SIGnaltype | channel (0, 1), component (0, 1, 2, 3), signal type (SINE, TRIANGLE, SAWTOOTH) | Set signal type of given channel and component | C | RP:DAC:CH0:COMP0:SIG SINE |
| RP:DAC:CHannel#:COMPonent#:SIGnaltype? | channel (0, 1), component (0, 1, 2, 3) | Return signal type of given channel and component, ARBITRARY for uploaded samples | Any | RP:DAC:CH1:COMP0:SIG? |
| RP:DAC:CHannel#:COMPonent#:AWG | channel (0, 1), component (3) | Instruct the server to receive 16384 samples (Float32) of one period over the data socket. The output is the samples (between −1 and 1) times the amplitude, which is kept | C | RP:DAC:CH0:COMP3:AWG |
| RP:DAC:CHannel#:COMPonent#:AWG? | channel (0, 1), component (3) | Send the samples of the component over the data socket, then the reply | Any | RP:DAC:CH0:COMP3:AWG? |
| RP:DAC:CHannel#:AWG | channel (0, 1) | Like RP:DAC:CHannel#:COMPonent3:AWG, but set the amplitude to 1 | C | RP:DAC:CH0:AWG |
| RP:DAC:CHannel#:OFFset | channel (0, 1), offset [-1, ..., 1] | Set offset for given channel | Any | RP:DAC:CH1:OFF 0.1 |
| RP:DAC:CHannel#:OFFset? | channel (0, 1) | Return offset of given channel | Any | RP:DAC:CH0:OFF?  |
| RP:DAC:INTerval | clock cycles (1, 2, 4, 8) | Update both outputs only every so many clock cycles of 8 ns, which reduces the switching of the data lines to the DAC (image 12) | C | RP:DAC:INT 4 |
| RP:DAC:INTerval? |  | Return the update interval | Any | RP:DAC:INT? |
| RP:DAC:CHannel#:LOAD | channel (0, 1), load (HIGHZ, OHM50) | Set the load at the output of the channel. With OHM50 (Gen 2 boards only, else error −15) all voltages of the channel are at a 50 Ω load, i.e. doubled at the DAC; calibration and limits stay in volts into high impedance. A change sets the outputs to zero. HIGHZ after a connection | C | RP:DAC:CH0:LOAD OHM50 |
| RP:DAC:CHannel#:LOAD? | channel (0, 1) | Return the load set for the channel | Any | RP:DAC:CH0:LOAD? |
| RP:DAC:CHannel#:COMPonent#:AMPlitude | channel (0, 1), component (0, 1, 2, 3),  amplitude[0, ..., 1] | Set amplitude of given channel and component. For component 3 the peak of samples times amplitude is limited instead | Any | |
| RP:DAC:CHannel#:COMPonent#:AMPlitude? | channel (0, 1), component (0, 1, 2, 3) | Return amplitude of given channel and component | Any | |
| RP:DAC:CHannel#:COMPonent#:FREQuency | channel (0, 1), component (0, 1, 2, 3), frequency | Set frequency of given channel and component | Any | |
| RP:DAC:CHannel#:COMPonent#:FREQuency? | channel (0, 1), component (0, 1, 2, 3) | Return frequency of given channel and component | Any | |
| RP:DAC:CHannel#:COMPonent#:PHAse | channel (0, 1), component (0, 1, 2, 3), phase | Set phase of given channel and component | Any | |
| RP:DAC:CHannel#:COMPonent#:PHAse? | channel (0, 1), component (0, 1, 2, 3) | Return phase of given channel and component | Any | |
| RP:DAC:CHannel#:RAMPing | channel (0, 1), ramping period | Set length of ramping period in seconds | Any | RP:DAC:CH0:RAMP 0.5 |
| RP:DAC:CHannel#:RAMPing? | channel (0, 1) | Return length of ramping period in seconds | Any | RP:DAC:CH0:RAMP? |
| RP:DAC:CHannel#:RAMPing:ENaBle | channel (0, 1), ramping status (OFF, ON)| Enable/disable ramping factor on given channel | C | RP:DAC:CH0:RAMP:EN ON |
| RP:DAC:CHannel#:RAMPing:ENaBle? | channel (0, 1) | Return enable ramping status of given channel | Any | RP:DAC:CH0:RAMP:EN? |
| RP:DAC:CHannel#:RAMPing:DoWN | channel (0, 1), ramp down status (OFF, ON) | Enable/disable ramp down flag for given channel | A, T |  |
| RP:DAC:CHannel#:RAMPing:DoWN? | channel (0, 1) | Get ramp down flag for given channel | Any |  |
| RP:DAC:RAMPing:STATus? | | Return the ramping status with 4 bits per channel, from bit 0 on for channel 0 and from bit 4 on for channel 1: lowest bit ramping enabled, next two bits the state (0 normal, 1 ramped down, 2 ramping up, 3 ramping down) | Any | RP:DAC:RAMP:STAT? |


## Sequence Configuration
A sequence consists of up to three tables (LUTs): the steps for the ramp up, the steps of the sequence itself, and the steps for the ramp down. In the `CONFIGURATION` mode a client sends the tables and then the command `RP:DAC:SEQ:SET`. This makes them the sequence of the next acquisition and writes the first steps to the sequence memory of the FPGA.

While the trigger is on, the server keeps refilling this memory. For the outputs after the last step see [How the Outputs Stop](generation.md#How-the-Outputs-Stop).

| Command | Arguments | Description | Mode | Example |
| :--- | :--- | :--- | :---: | :--- |
| RP:DAC:SEQ:SAMPlesperstep | samples per step | Set the length of a step: the sequence advances every given number of samples | C | RP:DAC:SEQ:SAMP 1000 |
| RP:DAC:SEQ:SAMPlesperstep? |  | Return the number of samples per step | Any | |
| RP:DAC:SEQ:CHan | numChan (1, ..., 6) | Set the number of sequence channels: the two fast outputs, then the four slow ones. The LUTs have one value per channel and step, so set it before sending them | C | RP:DAC:SEQ:CH 2 |
| RP:DAC:SEQ:CHan? |  | Return the number of sequence channels | Any | RP:DAC:SEQ:CH? |
| RP:DAC:SEQ:LUT | steps, repetitions | Instruct the server to receive a LUT over the data socket | C | RP:DAC:SEQ:LUT 10,2 |
| RP:DAC:SEQ:LUT:ENaBle |  | Instruct the server to receive an enable LUT over the data socket of the same shape as the regular LUT| C | |
| RP:DAC:SEQ:LUT:ReSYNC |  | Instruct the server to receive a resync LUT over the data socket. It has the steps of the regular LUT, but only the channels of the fast outputs (at most 2) | C | |
| RP:DAC:SEQ:LUT:UP | steps, repetitions | Instruct the server to receive a ramp up LUT over the data socket | C | |
| RP:DAC:SEQ:LUT:DOWN | steps, repetitions | Instruct the server to receive a ramp down LUT over the data socket | C | |
| RP:DAC:SEQ:CLEAR |  | Remove the sequence | C | |
| RP:DAC:CLEar |  | Remove the sequence and set amplitudes, offsets and slow outputs to zero | C | |
| RP:DAC:STOP |  | Stop the outputs like an instant reset, also with the instant reset mode off; they stay off until the trigger goes off (image 12) | Any | |
| RP:DAC:SEQ:SET |  | Set the current configured sequence as the acquisition sequence | C | |




## Acquisition and Transmission
| Command | Arguments | Description | Mode | Example |
| :--- | :--- | :--- | :---: | :--- |
| RP:TRIGger | trigger status (OFF, ON) | Set the internal trigger status. With OFF, the reply comes after the sequence has stopped; it is the error −7 if the sequence is still running after 1 s | ON: A, OFF: Any | RP:TRIG ON |
| RP:TRIGger? |  | Return the trigger status | Any | RP:TRIG? |
| RP:TRIGger:WAIT | clock cycles of 8 ns (0 to 127) | Set how long the board waits after its trigger before it starts output and recording; the trigger is passed on over SATA without the wait (image 12) | C | RP:TRIG:WAIT 4 |
| RP:TRIGger:WAIT? |  | Return the trigger wait | Any | RP:TRIG:WAIT? |
| RP:TRIGger:LEADin | ON, OFF | Start the outputs and the sequence 32 samples after the recording, so that the receive filters have settled; `RP:DELay:DAC?` includes the lead-in (image 12; ON when the server starts) | C | RP:TRIG:LEAD ON |
| RP:TRIGger:LEADin? |  | Return whether the lead-in is on | Any | RP:TRIG:LEAD? |
| RP:TRIGger:ALiVe | keep alive status (OFF, ON) | Hold off the reset of the RAM writer and the sequence memory while the trigger is off, see [Keep-Alive Reset](internals.md#Keep-Alive-Reset) | Any | RP:TRIG:AL OFF |
| RP:TRIGger:ALiVe? |  | Return the keep alive status | Any | RP:TRIG:AL? |
| RP:TRIGger:PROP | ON, OFF | Pass the trigger on to the next board of a cluster over SATA | C | RP:TRIG:PROP ON |
| RP:TRIGger:PROP? |  | Return whether the trigger is passed on | Any | RP:TRIG:PROP? |
| RP:ADC:WP? |  | Return the current writepointer: the number of samples since the trigger | Any | RP:ADC:WP? |
| RP:ADC:BUFfer:Size? |  | Return the size of the sample buffer in samples per channel | Any | RP:ADC:BUF:SIZE? |
| RP:ADC:DATa? | readpointer, number of samples | Transmit number of samples from the buffer component of the readpointer over the data socket. Return true on the command socket if transmission is started. | A | RP:ADC:DATa? 400,1024 |
| RP:ADC:DATa:PIPElined? | readpointer, number of samples, chunksize | Transmit number of samples from the readpointer on in chunks of chunksize over the data socket. After every chunk status and performance data is transmitted over the data socket. Return true if pipeline was started. | A | RP:ADC:DAT:PIPE? 400,1024,128 |
| RP:ADC:DATa:SToP? |  | Stop a running transmission, also within a chunk. Return 1 if one was running | Any | RP:ADC:DAT:STOP? |
| RP:STATus? |  | Return status as one byte with flags from lower bits: overwritten, corrupted, lost steps, master trigger, sequence active, PL clock missing, PL configuration lost, receive channel saturated since the trigger. The same byte follows every chunk of samples | Any | RP:STAT? |
| RP:STATus:OVERwritten? |  | Return overwritten flag: samples were overwritten before they were sent | Any | RP:STAT:OVER? |
| RP:STATus:CORRupted? |  | Return corrupted flag: samples could have been overwritten while they were sent | Any | RP:STAT:CORR? |
| RP:STATus:LOSTSteps? |  | Return lost steps flag: the server did not write steps of a sequence in time | Any | RP:STAT:LOSTS? |
| RP:PERF? |  | Send the performance data (20 bytes) over the data socket, without a reply on the command socket: two UInt64 with the distance between write and read pointer and the samples recorded while sending, then four UInt8 of the sequence (see `DACPerformanceData` in the [Function Reference](client.md#Status-and-Performance)). The same data follows the status after every chunk of samples | Any | RP:PERF? |

## Calibration
| Command | Arguments | Description | Mode | Example |
| :--- | :--- | :--- | :---: | :--- |
|RP:CALib:ADC:CHannel#:OFFset | channel (0, 1), offset | Store the ADC offset in V for the selected input range of the channel in EEPROM  | C | RP:CAL:ADC:CH0:OFF 0.2 |
|RP:CALib:ADC:CHannel#:OFFset? | channel (0, 1) | Return the ADC offset for the selected input range of the channel | Any | RP:CAL:ADC:CH1:OFF? |
|RP:CALib:ADC:CHannel#:SCAle | channel (0, 1), scale| Store the ADC scale (V per step of the 16-bit samples, input filter bypassed) for the selected input range of the channel in EEPROM | C | RP:CAL:ADC:CH1:SCA 1.0 |
|RP:CALib:ADC:CHannel#:SCAle? | channel (0, 1) | Return the ADC scale for the selected input range of the channel | Any | RP:CAL:ADC:CH1:SCA? |
|RP:CALib:DAC:CHannel#:OFFset | channel (0, 1), offset | Store the DAC offset value for given channel in EEPROM  | C | RP:CAL:DAC:CH0:OFF 0.2 |
|RP:CALib:DAC:CHannel#:OFFset? | channel (0, 1) | Return the DAC offset value for given channel from EEPROM | Any | RP:CAL:DAC:CH1:OFF? |
|RP:CALib:DAC:CHannel#:SCAle | channel (0, 1), scale| Store the DAC scale value for given channel in EEPROM | C | RP:CAL:DAC:CH1:SCA 1.0 |
|RP:CALib:DAC:CHannel#:SCAle? | channel (0, 1) | Return the DAC scale value for given channel from EEPROM | Any | RP:CAL:DAC:CH1:SCA? |
|RP:CALib:DAC:CHannel#:LIMit:UPper | channel (0, 1), upper limit| Store the DAC upper limit value (in V) for given channel in EEPROM | C | RP:CAL:DAC:CH1:LIM:UP 1.0 |
|RP:CALib:DAC:CHannel#:LIMit:UPper? | channel (0, 1) | Return the DAC upper limit value (in V) for given channel from EEPROM | Any | RP:CAL:DAC:CH1:LIM:UP? |
|RP:CALib:DAC:CHannel#:LIMit:LOWer | channel (0, 1), lower limit| Store the DAC lower limit value (in V) for given channel in EEPROM | C | RP:CAL:DAC:CH1:LIM:LOW -1.0 |
|RP:CALib:DAC:CHannel#:LIMit:LOWer? | channel (0, 1) | Return the DAC lower limit value (in V) for given channel from EEPROM | Any | RP:CAL:DAC:CH1:LIM:LOW? |
|RP:CALib:ADC:CHannel#:RANGe | channel (0, 1), range (LV, HV) | Select the input range that the jumper of the channel sets: calibration and filter coefficients of that range are used; stored in EEPROM | C | RP:CAL:ADC:CH0:RANG HV |
|RP:CALib:ADC:CHannel#:RANGe? | channel (0, 1) | Return the selected input range | Any | RP:CAL:ADC:CH0:RANG? |
|RP:CALib:ADC:CHannel#:FILTer | channel (0, 1), AA, BB, KK, PP | Store the input filter coefficients for the selected input range in EEPROM and load them; KK is scaled down while loading if the gain exceeds 1 | C | RP:CAL:ADC:CH0:FILT 32147,276423,14260634,9830 |
|RP:CALib:ADC:CHannel#:FILTer? | channel (0, 1) | Return the stored input filter coefficients of the selected input range | Any | RP:CAL:ADC:CH0:FILT? |
|RP:CALib:SOURce? |  | Return the source of the calibration in use: DAQ4 (stored), DAQ3 or FACTORY (converted), IDEAL (none found), DAMAGED (stored record not readable, factory or ideal values in use) | Any | RP:CAL:SOUR? |
|RP:CALib:FLAGs |  | Return which values were stored by the user, as a sum of bits: 0 to 3 ADC scale and offset of channel 0, then of channel 1; 4 to 7 the same for the DAC; 8 to 11 lower and upper DAC limit of channel 0, then of channel 1 | Any | RP:CAL:FLAG |
|RP:CALib:RESet |  | Replace all calibration values and filter coefficients by the factory calibration; error −14 without one | C | RP:CAL:RES |

Commands that store a value return −13 if the EEPROM could not be written; the calibration in use then stays unchanged.

## FPGA Image 12 Functions

These commands need FPGA image 12 or later; on older images they return error −10. `RP:STATus?` reports a missing PL clock in bit 5 and a lost PL configuration in bit 6.

| Command | Arguments | Description | Mode | Example |
| :--- | :--- | :--- | :---: | :--- |
| RP:ADC:CHannel#:FILTer | ON, OFF | Enable the input correction filter of a receive channel (OFF: bypassed; ON when the server starts) | C | RP:ADC:CH0:FILT ON |
| RP:ADC:CHannel#:FILTer? | | Return whether the input filter is enabled | Any | RP:ADC:CH0:FILT? |
| RP:ADC:CHannel#:FILTer:COEFficients | aa, bb, kk, pp | Set the input filter coefficients (aa < 2^17; bb, kk, pp < 2^24) | C | RP:ADC:CH0:FILT:COEF 32147,276423,13267778,9830 |
| RP:ADC:CHannel#:FILTer:COEFficients? | | Return the input filter coefficients | Any | RP:ADC:CH0:FILT:COEF? |
| RP:ADC:CHannel#:SATurated? | | Return the latched saturation flags: bit 0 ADC at its limit, bit 1 input filter at its limit, bit 2 output limited to 16 bit | Any | RP:ADC:CH0:SAT? |
| RP:STATus:FLAGs:CLEar | | Clear the saturation flags and the latched watchdog trip (the FPGA also clears them when the trigger rises) | Any | RP:STAT:FLAG:CLE |
| RP:DAC:CHannel#:COMPonent#:CHIRP | rate in Hz/s | Set the linear chirp rate of sine component 0 to 2; the frequency restarts at every start of the waveform (trigger, resync) | Any | RP:DAC:CH0:COMP0:CHIRP -100000 |
| RP:DAC:CHannel#:COMPonent#:CHIRP? | | Return the chirp rate | Any | RP:DAC:CH0:COMP0:CHIRP? |
| RP:DAC:CHannel#:COMPonent#:CHIRP:END | frequency in Hz, 0 for none | Set the frequency at which the chirp stops; the output stays at it until the waveform starts again | Any | RP:DAC:CH0:COMP0:CHIRP:END 20000 |
| RP:DAC:CHannel#:COMPonent#:CHIRP:END? | | Return the end frequency, 0 for none | Any | RP:DAC:CH0:COMP0:CHIRP:END? |
| RP:DAC:CHannel#:COMPonent#:CAMPlitude:MODe | SINE, COSINE, OFF | Give a sine component a complex amplitude with this reference; amplitude and phase become the complex amplitude, and the reverse with OFF. AMPlitude and PHAse are refused with error −18 while it is on. Error −16 if the H-bridge of the channel is on, which is refused with a complex amplitude as well; −17 if the signal type is not SINE, another type is refused as well | C | RP:DAC:CH0:COMP0:CAMP:MOD COSINE |
| RP:DAC:CHannel#:COMPonent#:CAMPlitude:MODe? | | Return the reference, or OFF | Any | RP:DAC:CH0:COMP0:CAMP:MOD? |
| RP:DAC:CHannel#:COMPonent#:CAMPlitude | real, imaginary part of c in V | Set the complex amplitude: output abs(c) sin(2πft + arg c) or abs(c) cos(2πft + arg c), abs(c) at most 1 V; error −18 if the mode is OFF | Any | RP:DAC:CH0:COMP0:CAMP 0.3,0.4 |
| RP:DAC:CHannel#:COMPonent#:CAMPlitude? | | Return the complex amplitude | Any | RP:DAC:CH0:COMP0:CAMP? |
| RP:WatchDogMode | ON, OFF | Switch the [watchdog](generation.md#Watchdog) on or off (ON when the server starts) | Any | RP:WATCHDOGMODE ON |
| RP:WatchDogMode? | | Return whether the watchdog is on | Any | RP:WATCHDOGMODE? |
| RP:WatchDog:TIMEout | seconds | Set the watchdog timeout (default 0.1 s) | C | RP:WATCHDOG:TIME 0.2 |
| RP:WatchDog:TIMEout? | | Return the watchdog timeout | Any | RP:WATCHDOG:TIME? |
| RP:WatchDog:ALIVE | ON, OFF | Pause the alive signal on DIO4_P while the watchdog is not fed | Any | RP:WATCHDOG:ALIVE ON |
| RP:WatchDog:ALIVE? | | Return whether the alive signal pauses while the watchdog is not fed | Any | RP:WATCHDOG:ALIVE? |
| RP:WatchDog:STATus? | | Bit 0: the watchdog tripped (latched), bit 1: it is not fed now | Any | RP:WATCHDOG:STAT? |
| RP:CLOCK:STATus? | | Return the status word of the clock supervisor (bit 0 MMCM locked, 1 SATA MMCM locked, 2 clock running, 3 PL reachable, 4 own ADC clock (primary), 5 DIO0_N high (averaged over 84 ms), 7 standalone, 13 configuration lost, 23:16 relocks) | Any | RP:CLOCK:STAT? |
| RP:CLOCK:COUNTers? | | Return timed-out (bits 31:16) and blocked (15:0) register accesses | Any | RP:CLOCK:COUNT? |
| RP:CLOCK:ROLE | PRIMARY, SECONDARY, STANDALONE | Set the clock source: own ADC clock, SATA clock, or clock of the processor for a board modified as a secondary. A change applies the default configuration. Error −11: DIO0_N is high and forces SECONDARY, −12: no clock in this role | C | RP:CLOCK:ROLE SECONDARY |
| RP:CLOCK:ROLE? | | Return the role of the board | Any | RP:CLOCK:ROLE? |
| RP:InstantReset:FORward | ON, OFF | Pass an instant reset and a stop by the watchdog on to the next board over SATA | Any | RP:INSTANTRESET:FOR ON |
| RP:InstantReset:FORward? | | Return whether the instant reset is passed on | Any | RP:INSTANTRESET:FOR? |
| RP:CLOCK:RESet | | Reset the MMCMs and apply the default configuration | C | RP:CLOCK:RES |
| RP:CLOCK:CLEar | | Clear the sticky clock status; apply the default configuration if it was lost | C | RP:CLOCK:CLE |
| RP:DELay? | | Digital DAC to ADC delay in clock cycles at the current decimation | Any | RP:DEL? |
| RP:DELay:DAC? | | Clock cycles from the trigger to the first DAC sample | Any | RP:DEL:DAC? |
| RP:DELay:ADC? | | ADC delay in clock cycles: a signal at the ADC at cycle t is at sample (t + delay)/decimation | Any | RP:DEL:ADC? |

## Instant Reset

| Command | Arguments | Description | Mode | Example |
| :--- | :--- | :--- | :---: | :--- |
| RP:InstantReset:MODe | ON, OFF | Let a high level at `DIO3_P` stop the outputs | Any | RP:INSTANTRESET:MOD ON |
| RP:InstantReset:MODe? | | Return whether the instant reset is enabled | Any | RP:INSTANTRESET:MOD? |
| RP:InstantReset:STATus? | | Return the level of `DIO3_P` (1 for high) | Any | RP:INSTANTRESET:STAT? |
| RP:InstantReset:TRIGgered? | | Return 1 while the outputs are stopped by `RP:DAC:STOP`, the instant reset or the watchdog | Any | RP:INSTANTRESET:TRIG? |

`RP:InstantReset:FORward` is among the functions of image 12 above.

## Pins

The digital pins are addressed by number and side: `RP:DIO:PIN7:SIDEP` is `DIO7_P`. The pins are `DIO7_P`, `DIO6_P` and `DIO7_N` to `DIO2_N`; others return error −3. `SideN` and `SideP` have the same short form, so write them in full.

| Command | Arguments | Description | Mode | Example |
| :--- | :--- | :--- | :---: | :--- |
| RP:DIO:Pin#:SideP:Dir | pin (6, 7), direction (IN, OUT) | Set the direction of the pin | Any | RP:DIO:PIN7:SIDEP:DIR OUT |
| RP:DIO:Pin#:SideP:Dir? | pin (6, 7) | Return the direction | Any | RP:DIO:PIN7:SIDEP:DIR? |
| RP:DIO:Pin#:SideP | pin (6, 7), value (ON, OFF) | Set the output value of the pin | Any | RP:DIO:PIN7:SIDEP ON |
| RP:DIO:Pin#:SideP? | pin (6, 7) | Return the level at the pin | Any | RP:DIO:PIN7:SIDEP? |
| RP:DIO:Pin#:SideP:HBridge | pin (6, 7), value (ON, OFF) | Output the H-bridge signal at the pin (`DIO7`: channel 0, `DIO6`: channel 1); error −16 with a complex amplitude on this channel | Any | RP:DIO:PIN7:SIDEP:HBRIDGE ON |
| RP:DIO:Pin#:SideP:HBridge? | pin (6, 7) | Return whether the pin outputs the H-bridge signal | Any | RP:DIO:PIN7:SIDEP:HBRIDGE? |
| RP:DIO:Pin#:SideN:Dir | pin (2, ..., 7), direction (IN, OUT) | As for `SideP` | Any | RP:DIO:PIN2:SIDEN:DIR IN |
| RP:DIO:Pin#:SideN:Dir? | pin (2, ..., 7) | As for `SideP` | Any | RP:DIO:PIN2:SIDEN:DIR? |
| RP:DIO:Pin#:SideN | pin (2, ..., 7), value (ON, OFF) | As for `SideP` | Any | RP:DIO:PIN2:SIDEN ON |
| RP:DIO:Pin#:SideN? | pin (2, ..., 7) | As for `SideP` | Any | RP:DIO:PIN2:SIDEN? |
| RP:DIO:Pin#:SideN:HBridge | pin (6, 7), value (ON, OFF) | As for `SideP` | Any | RP:DIO:PIN7:SIDEN:HBRIDGE ON |
| RP:DIO:Pin#:SideN:HBridge? | pin (6, 7) | As for `SideP` | Any | RP:DIO:PIN7:SIDEN:HBRIDGE? |
| RP:XADC:CHannel#? | channel (0, ..., 3) | Return the voltage at a slow analog input in V | Any | RP:XADC:CH0? |
| RP:COUnter:SAMPlesperstep | samples per step, 0 for off | Set after how many samples the 3-bit counter at `DIO2_N` (LSB) to `DIO4_N` (MSB) advances | C | RP:COU:SAMP 100 |
| RP:COUnter:SAMPlesperstep? | | Return the samples per step of the counter | Any | RP:COU:SAMP? |

## Counter Trigger

The counter trigger delays the start of a measurement relative to a periodic signal at a digital pin. It counts clock cycles of 8 ns from one rising edge at the pin to the next. Once it is armed, it triggers when the count reaches the reference minus the presamples. While it is enabled, a board in the trigger mode `INTERNAL` starts when the counter trigger has fired and its trigger is on; the trigger mode `EXTERNAL` ignores it.

| Command | Arguments | Description | Mode | Example |
| :--- | :--- | :--- | :---: | :--- |
| RP:CounterTrigger:ENable | ON, OFF | Enable or disable the counter trigger | Any | RP:COUNTERTRIGGER:EN ON |
| RP:CounterTrigger:ENable? | | Return whether it is enabled | Any | RP:COUNTERTRIGGER:EN? |
| RP:CounterTrigger:SouRCe:TYPe | DIO | Set the type of the source; DIO is the only one | C | RP:COUNTERTRIGGER:SOURCE:TYP DIO |
| RP:CounterTrigger:SouRCe:TYPe? | | Return the type of the source | Any | RP:COUNTERTRIGGER:SOURCE:TYP? |
| RP:CounterTrigger:SouRCe:CHANnel | name of a pin | Set the pin whose rising edges are counted from | C | RP:COUNTERTRIGGER:SOURCE:CHAN DIO7_P |
| RP:CounterTrigger:SouRCe:CHANnel? | | Return the name of the pin | Any | RP:COUNTERTRIGGER:SOURCE:CHAN? |
| RP:CounterTrigger:COUNTer:REFerence | clock cycles | Set the reference | C | RP:COUNTERTRIGGER:COUNT:REF 125000 |
| RP:CounterTrigger:COUNTer:REFerence? | | Return the reference | Any | RP:COUNTERTRIGGER:COUNT:REF? |
| RP:CounterTrigger:PREsamples | clock cycles | Set how many clock cycles before the reference it triggers | C | RP:COUNTERTRIGGER:PRE 50 |
| RP:CounterTrigger:PREsamples? | | Return the clock cycles before the reference | Any | RP:COUNTERTRIGGER:PRE? |
| RP:CounterTrigger:COUNTer:LAst? | | Return the clock cycles between the last two rising edges, or the running count while the trigger is armed | Any | RP:COUNTERTRIGGER:COUNT:LAST? |
| RP:CounterTrigger:ARM | ON, OFF | Arm the trigger, or withdraw a request to arm it. It is armed as soon as the count is below the trigger point, and stays armed until a reset | Any | RP:COUNTERTRIGGER:ARM ON |
| RP:CounterTrigger:ARM? | | Return whether it is armed | Any | RP:COUNTERTRIGGER:ARM? |
| RP:CounterTrigger:RESet | ON, OFF | With ON, disarm the trigger and hold the count at zero until OFF | Any | RP:COUNTERTRIGGER:RES ON |
| RP:CounterTrigger:RESet? | | Return whether the reset is on | Any | RP:COUNTERTRIGGER:RES? |
