# SCPI Commands

For communication betten the server and the client an [SCPI](https://en.wikipedia.org/wiki/Standard_Commands_for_Programmable_Instruments) interface with custom commands is used. In the following tables an overview of the available commands and their behaviour is given. The Julia [Client](client.md) library encapsulates these commands into function calls, abstracting their communication details and also combining commands to manage a cluster of RedPitayas at the same time.

As a safe guard the server has different communcation modes and certain commands are only available in certain modes. To give an example, during an acquisition changing the sampling rate would result in unclear behaviour. To stop such a scenario the decimation can only be set in the `CONFIGURATION` mode and an acquisition can only be triggered in the `ACQUISITION` mode. The available modes are `CONFIGURATION`, `ACQUISITION` and `TRANSMISSION` (C, A, T, 😺). The former two are set by the client and the latter is set by the server during sample transmission.

After each SCPI command the server replies with `true` or `false` on the command socket depending on whether the given command was successfully excecuted. The exception to this rule are the commands which themselves just query values from the server.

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
| RP:DAC:CHannel#:RAMPing | channel (0, 1), ramping period | Set length of ramping period | C |  |
| RP:DAC:CHannel#:RAMPing? | channel (0, 1) | Get length of ramping period | Any | |
| RP:DAC:CHannel#:RAMPing:ENable | channel (0, 1) ramping status (OFF, ON)| Enable/disable ramping factor on given channel | C |  |
| RP:DAC:CHannel#:RAMPing:ENable? | channel (0, 1) | Return enable ramping status of given channel | Any |  |
| RP:DAC:CHannel#:RAMPing:DoWN | channel (0, 1), ramp down status (OFF, ON) | Enable/disable ramp down flag for given channel | A, T |  |
| RP:DAC:CHannel#:RAMPing:DoWN? | channel (0, 1) | Get ramp down flag for given channel | Any |  |
| RP:DAC:RAMPing:STATus? | | Return the ramping status | Any | |


## Sequence Configuration
The server maintains three acquisition sequences. When the server is in the`CONFIGURATION` mode a client can configure a set of three sequences. If the current configured sequences fits the desired signal, a client can intstruct the server to set the sequences. This moves the configuration sequences to the acquisition sequences and writes the first values to the FPGA buffer.

During an active trigger the buffer is periodically updated by the server. If the server recognizes the end of a sequence, it sets the amplitudes of the waveform components to 0.

| Command | Arguments | Description | Mode | Example |
| :--- | :--- | :--- | :---: | :--- |
| RP:DAC:SEQ:CLocKdivider | divider | Set the clock divider with which the sequence advances | C | |
| RP:DAC:SEQ:CLocKdivider? | | Return the clock divider | Any | |
| RP:DAC:SEQ:SAMPlesperstep | samples per step | Set the clock divider such that the sequence advances every given number of samples. | C | |
| RP:DAC:SEQ:SAMPlesperstep? |  | Return the number of samples per step | Any | |
| RP:DAC:SEQ:CHan | numChan (1, ..., 6) | Set the number of sequence channels: the two fast outputs, then the four slow ones. The LUTs have one value per channel and step, so set it before sending them | C | RP:DAC:SEQ:CH 2 |
| RP:DAC:SEQ:CHan? |  | Return the number of sequence channel |  | |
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
| RP:ADC:WP:CURRent? |  | Return the current writepointer | A, T | RP:ADC:WP? |
| RP:ADC:DATa? | readpointer, number of samples | Transmit number of samples from the buffer component of the readpointer over the data socket. Return true on the command socket if transmission is started. | A | RP:ADC:DATa? 400,1024 |
| RP:ADC:DATa:PIPElined? | readpointer, number of samples, chunksize | Transmit number of samples from the readpointer on in chunks of chunksize over the data socket. After every chunk status and performance data is transmitted over the data socket. Return true if pipeline was started. | A | RP:ADC:DAT:PIPE? 400,1024,128 |
| RP:STATus? |  | Transmit status as one byte with flags from lower bits: overwritten, corrupted, lost steps, master trigger, sequence active, PL clock missing, PL configuration lost, receive channel saturated since the trigger. The same byte follows every chunk of samples | Any | RP:STAT? |
| RP:STATus:OVERwritten? |  | Transmit overwritten flag | Any | RP:STAT:OVER? |
| RP:STATus:CORRupted? |  | Transmit corrupted flag | Any | RP:STAT:CORR? |
| RP:STATus:LOSTSteps? |  | Transmit lost steps flag | Any | RP:STAT:LOSTS? |
| RP:PERF? |  | Transmit ADC and DAC performance data | Any | RP:PERF? |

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
| RP:WatchDog:TIMEout | seconds | Set the watchdog timeout (default 0.1 s) | C | RP:WD:TIME 0.2 |
| RP:WatchDog:TIMEout? | | Return the watchdog timeout | Any | RP:WD:TIME? |
| RP:WatchDog:ALIVE | ON, OFF | Pause the alive signal on DIO4_P while the watchdog is not fed | Any | RP:WD:ALIVE ON |
| RP:WatchDog:STATus? | | Bit 0: the watchdog tripped (latched), bit 1: it is not fed now | Any | RP:WD:STAT? |
| RP:CLOCK:STATus? | | Return the status word of the clock supervisor (bit 0 MMCM locked, 1 SATA MMCM locked, 2 clock running, 3 PL reachable, 4 own ADC clock (primary), 5 DIO0_N high (averaged over 84 ms), 7 standalone, 13 configuration lost, 23:16 relocks) | Any | RP:CLOCK:STAT? |
| RP:CLOCK:COUNTers? | | Return timed-out (bits 31:16) and blocked (15:0) register accesses | Any | RP:CLOCK:COUNT? |
| RP:CLOCK:ROLE | PRIMARY, SECONDARY, STANDALONE | Set the clock source: own ADC clock, SATA clock, or clock of the processor for a board modified as a secondary. A change applies the default configuration. Error −11: DIO0_N is high and forces SECONDARY, −12: no clock in this role | C | RP:CLOCK:ROLE SECONDARY |
| RP:CLOCK:ROLE? | | Return the role of the board | Any | RP:CLOCK:ROLE? |
| RP:InstantReset:FORward | ON, OFF | Pass an instant reset and a stop by the watchdog on to the next board over SATA | Any | RP:IR:FOR ON |
| RP:InstantReset:FORward? | | Return whether the instant reset is passed on | Any | RP:IR:FOR? |
| RP:CLOCK:RESet | | Reset the MMCMs and apply the default configuration | C | RP:CLOCK:RES |
| RP:CLOCK:CLEar | | Clear the sticky clock status; apply the default configuration if it was lost | C | RP:CLOCK:CLE |
| RP:DELay? | | Digital DAC to ADC delay in clock cycles at the current decimation | Any | RP:DEL? |
| RP:DELay:DAC? | | Clock cycles from the trigger to the first DAC sample | Any | RP:DEL:DAC? |
| RP:DELay:ADC? | | ADC delay in clock cycles: a signal at the ADC at cycle t is at sample (t + delay)/decimation | Any | RP:DEL:ADC? |

## DIO

| Command        | Arguments    | Description         | Example         |
| :-------------- | :---------------- | :------------------- | :------------------- |
| RP:DIO:DIR      | identifier of pin, direction (IN/OUT)  | Set the direction of the DIO      |  RP:DIO:DIR DIO7_P,IN  |
| RP:DIO      | identifier of pin, value (0/1)  | Set the output of the DIO      |  RP:DIO DIO7_P,1  |
| RP:DIO?      | identifier of pin  | Get the input of the DIO      |  RP:DIO? DIO7_P  |
