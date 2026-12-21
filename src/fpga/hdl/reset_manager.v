`timescale 1ns / 1ps

module reset_manager #
(
    parameter integer ALIVE_SIGNAL_LOW_TIME = 50, // in milliseconds
    parameter integer ALIVE_SIGNAL_HIGH_TIME = 50, // in milliseconds
    parameter integer RAMWRITER_DELAY = 1 // in milliseconds
)
(
    input clk,
    input isMaster,
    input peripheral_aresetn,
    input [7:0] reset_cfg,
    input sata_trigger,
    output sata_out,
    inout trigger,
    inout watchdog,
    inout instant_reset,
    output write_to_ram_aresetn,
    output keep_alive_aresetn,
    output xadc_aresetn,
    output fourier_synth_aresetn_1,
    output fourier_synth_aresetn_2,
    output pdm_aresetn,
    output bram_aresetn,
    output [31:0] reset_sts,
    output [7:0] led,
    input counter_trigger,
    input [7:0] ramping_cfg,
    input [1:0] ramp_state_0,
    input [1:0] ramp_state_1,
    input [5:0] saturation,
    input [735:0] ctrl_cfg,
    output [1:0] ramping_enable,
    output [1:0] start_ramp_down,
    output [3:0] pdm_output_on,
    output [1:0] dac_interval,
    inout reset_ack,
    inout alive_signal,
    inout master_trigger
);

/*
reset_cfg:
Bit 0 => 0: continuous mode; 1: trigger mode
Bit 1 => 0: no watchdog; 1: watchdog mode
Bit 2 => Sata Trigger Propagation
Bit 3 => instant reset mode: 0: disabled; 1: enabled
Bit 4 => 0: internal trigger 1: external trigger
Bit 5 => internal trigger enable/disable, output over DIO5_P
Bit 6 => keep alive reset
Bit 7 => not used here (the register bit enables the FIR filter)

reset_ack: high if reset active (either watchdog failed or instant reset)
*/

/*
saturation (one pulse per event; latched in reset_sts[14:9]):
Bit 0, 1 => ADC code at its limit, channel A, B
Bit 2, 3 => input filter output at its limit, channel A, B
Bit 4, 5 => receive chain output limited to 16 bit, channel A, B

ctrl_cfg (configuration register at 0x40002000):
Word 8, bit 2 => clear the latched status flags (saturation, watchdog) while high; they are
also cleared when the trigger of this board rises, so they refer to the time since the trigger
Word 8, bit 3 => software stop: acts like an instant reset while high, also with the instant reset
mode off. The server sets it for a few cycles; the output then stays off until the trigger is off
Word 8, bits 4-5 => update interval of the DAC: 1, 2, 4 or 8 clock cycles
Word 9 => watchdog timeout in clock cycles
Word 10, bit 0 => watchdog heartbeat: every change feeds the watchdog
Word 10, bit 1 => the alive signal pauses while the watchdog is not fed
Word 10, bit 2 => forward the instant reset over SATA
Word 10, bits 8-14 => trigger wait in clock cycles

Trigger wait: this board acts on its trigger that many cycles later, but passes it on over
SATA at once. The trigger state of the next board follows 3 cycles plus the signal run time
after this one, so waits that decrease along the chain let all boards start together.

Word 10, bits 16-29 => lead-in in units of 32 clock cycles, 0: none

Lead-in: the recording starts with the trigger, the generators, the sequence and the PDM
outputs that many cycles later. The receive filters start from zero at the trigger and have
settled when the output starts.

Watchdog (enabled by reset_cfg bit 1): when it is not fed within the timeout
while the trigger is on, it acts like an instant reset until the trigger goes
off: channels with ramping enabled ramp down, the others and the PDM outputs
stop at once.
*/

/*
Forwarding of the instant reset over SATA: the only data lane carries the trigger level.
After an instant reset (from DIO3_P or received over SATA), or when the watchdog of this
board is not fed, the lane goes low for 2 of every 8 cycles until the trigger goes off. The
glitch filter of the next board keeps its trigger on, and its detector sees the pulses and
acts like on an instant reset of its own.
If one of the two is already active when the trigger rises, the trigger is not forwarded:
the next board would otherwise start its output before it detects the pulses.
*/

/*
ramping_cfg:
Bit 0 => enable ramping channel 0
Bit 1 => enable ramping channel 1
Bit 2 => start ramp down channel 0
Bit 3 => Start ramp down channel 1
Bit 4-7 => unused
*/

localparam integer ALIVE_SIGNAL_LOW_TIME_CYCLES = 6250000;//(125000000/ALIVE_SIGNAL_LOW_TIME)*1000;
localparam integer ALIVE_SIGNAL_HIGH_TIME_CYCLES = 6250000;//(125000000/ALIVE_SIGNAL_HIGH_TIME)*1000;

reg triggerState = 0;
reg masterTriggerState_pre = 0;
reg masterTriggerState = 0;

reg write_to_ram_aresetn_int = 0;
reg xadc_aresetn_int = 0;
reg fourier_synth_aresetn_1_int = 0;
reg fourier_synth_aresetn_2_int = 0;
reg pdm_aresetn_int = 0;
reg bram_aresetn_int = 0;
reg keep_alive_aresetn_int = 0;

wire trigger_in;
wire watchdog_in;
wire instant_reset_in;
wire reset_ack_in;
wire alive_signal_in;
wire master_trigger_in;

wire trigger_out;
wire watchdog_out;
wire instant_reset_out;
wire reset_ack_out;
wire alive_signal_out;
wire master_trigger_out;

reg stateOutputOn, stateOutputOnNext;
reg rampingDown = 0;


// Buffer Tristate inputs
IOBUF #(
.DRIVE(8),
.IOSTANDARD("LVCMOS33"),
.SLEW("FAST")
) IOBUF_trigger (
.I(trigger_out),
.IO(trigger),
.O(trigger_in),
.T(1'b1) // 3-state enable input, high=input, low=output
);

IOBUF #(
.DRIVE(8),
.IOSTANDARD("LVCMOS33"),
.SLEW("FAST")
) IOBUF_watchdog (
.I(watchdog_out),
.IO(watchdog),
.O(watchdog_in),
.T(1'b1) // 3-state enable input, high=input, low=output
);

IOBUF #(
.DRIVE(8),
.IOSTANDARD("LVCMOS33"),
.SLEW("FAST")
) IOBUF_instant_reset (
.I(instant_reset_out),
.IO(instant_reset),
.O(instant_reset_in),
.T(1'b1) // 3-state enable input, high=input, low=output
);

// Buffer Tristate outputs
IOBUF #(
.DRIVE(8),
.IOSTANDARD("LVCMOS33"),
.SLEW("FAST")
) IOBUF_reset_ack (
.I(reset_ack_out),
.IO(reset_ack),
.O(reset_ack_in),
.T(1'b0) // 3-state enable input, high=input, low=output
);

IOBUF #(
.DRIVE(8),
.IOSTANDARD("LVCMOS33"),
.SLEW("FAST")
) IOBUF_alive_signal (
.I(alive_signal_out),
.IO(alive_signal),
.O(alive_signal_in),
.T(1'b0) // 3-state enable input, high=input, low=output
);

IOBUF #(
.DRIVE(8),
.IOSTANDARD("LVCMOS33"),
.SLEW("FAST")
) IOBUF_master_trigger (
.I(master_trigger_out),
.IO(master_trigger),
.O(master_trigger_in),
.T(1'b0) // 3-state enable input, high=input, low=output
);

// Double-register inputs
reg trigger_in_int_pre = 0;
reg trigger_in_int = 0;
reg sata_trigger_int = 0;
reg watchdog_in_int_pre = 0;
reg watchdog_in_int = 0;
reg instant_reset_in_int_pre = 0;
reg instant_reset_in_int = 0;
reg peripheral_aresetn_int_pre = 0;
reg peripheral_aresetn_int = 0;
always @(posedge clk)
begin
    trigger_in_int_pre <= trigger_in;
    trigger_in_int <= trigger_in_int_pre;
    sata_trigger_int <= sata_trigger;
    watchdog_in_int_pre <= watchdog_in;
    watchdog_in_int <= watchdog_in_int_pre;
    instant_reset_in_int_pre <= instant_reset_in;
    instant_reset_in_int <= instant_reset_in_int_pre;
    peripheral_aresetn_int_pre <= peripheral_aresetn;
    peripheral_aresetn_int <= peripheral_aresetn_int_pre;
end

// Latched status flags, cleared by the register bit and at the rising edge of the trigger
reg [5:0] saturation_sts = 0;
reg triggerStatePrev = 0;
always @(posedge clk)
    triggerStatePrev <= triggerState;
wire clear_sts = ctrl_cfg[258] || (triggerState && !triggerStatePrev);
always @(posedge clk)
begin
    if (clear_sts)
        saturation_sts <= 0;
    else
        saturation_sts <= saturation_sts | saturation;
end

// Create alive signal
reg alive_signal_int = 0;
reg [27:0] alive_signal_counter = 0;
always @(posedge clk)
begin
    if (alive_signal_counter < (ALIVE_SIGNAL_LOW_TIME_CYCLES + ALIVE_SIGNAL_HIGH_TIME_CYCLES))
    begin
        alive_signal_counter <= alive_signal_counter + 1;
    end
    else
    begin
        alive_signal_counter <= 0;
    end

    if (alive_signal_counter < ALIVE_SIGNAL_LOW_TIME_CYCLES)
    begin
        alive_signal_int <= 0;
    end
    else
    begin
        alive_signal_int <= 1;
    end
end

// Glitch filter for the external and the SATA trigger: a high level passes at
// once, so the start of a cluster stays aligned; a low level passes only once
// it has lasted TRIG_LOW_CYCLES consecutive cycles, so shorter low glitches do
// not stop the output.
localparam integer TRIG_LOW_CYCLES = 8;
reg [TRIG_LOW_CYCLES-2:0] sata_trigger_hist = 0;
reg [TRIG_LOW_CYCLES-2:0] trigger_in_hist = 0;
always @(posedge clk)
begin
    sata_trigger_hist <= {sata_trigger_hist[TRIG_LOW_CYCLES-3:0], sata_trigger_int};
    trigger_in_hist <= {trigger_in_hist[TRIG_LOW_CYCLES-3:0], trigger_in_int};
end
wire sata_trigger_filt = sata_trigger_int | (|sata_trigger_hist);
wire trigger_in_filt = trigger_in_int | (|trigger_in_hist);

// Detector for a forwarded instant reset: PULSE_COUNT low pulses of at most 4 cycles whose
// falling edges are 6 to 10 cycles apart. The lane is sampled with an unknown phase, so a
// pulse can look one cycle shorter or longer. The trigger path above does not use the
// second synchronizer stage, which would delay the trigger.
localparam integer PULSE_COUNT = 8;
reg sata_lane = 0;
reg sata_lane_prev = 0;
reg [4:0] pulse_period = 0; // cycles since the last falling edge, saturating
reg [2:0] pulse_low = 0;    // length of the last low pulse, saturating
reg [3:0] pulse_cnt = 0;
reg sata_instant_reset = 0;
wire sata_lane_fall = sata_lane_prev & ~sata_lane;
always @(posedge clk)
begin
    sata_lane <= sata_trigger_int;
    sata_lane_prev <= sata_lane;

    if (sata_lane_fall)
        pulse_low <= 1;
    else if (!sata_lane && pulse_low != 7)
        pulse_low <= pulse_low + 1;

    if (sata_lane_fall)
        pulse_period <= 1;
    else if (pulse_period != 31)
        pulse_period <= pulse_period + 1;

    if (pulse_period > 20 || isMaster) // more than two periods without a pulse
        pulse_cnt <= 0;
    else if (sata_lane_fall)
    begin
        if (pulse_period < 6 || pulse_period > 10 || pulse_low > 4)
            pulse_cnt <= 0;
        else if (pulse_cnt != PULSE_COUNT)
            pulse_cnt <= pulse_cnt + 1;
    end

    // A corrupted pulse does not end a detected instant reset.
    if (pulse_period > 20 || isMaster)
        sata_instant_reset <= 0;
    else if (pulse_cnt == PULSE_COUNT)
        sata_instant_reset <= 1;
end

// Master Trigger State
// counter_trigger must always be high if not enabled
wire trigger_selected = reset_cfg[4] ? trigger_in_filt // external trigger mode
                                     : (reset_cfg[5] & counter_trigger) || (!isMaster & sata_trigger_filt);

// triggerForward is the undelayed trigger for the next board, triggerState the one this
// board acts on. The history has no reset, so it fits into shift register LUTs.
reg triggerForward = 0;
reg [126:0] trigger_hist = 0;
reg [6:0] trigger_wait = 0;
reg [6:0] trigger_hist_idx = 0;
always @(posedge clk)
begin
    trigger_wait <= ctrl_cfg[334:328];
    trigger_hist_idx <= trigger_wait - 1;
    trigger_hist <= {trigger_hist[125:0], trigger_selected};
    triggerForward <= trigger_selected;
    triggerState <= (trigger_wait == 0) ? trigger_selected : trigger_hist[trigger_hist_idx];

    masterTriggerState_pre <= reset_cfg[5] & counter_trigger; // counter_trigger must always be high if not enabled
    masterTriggerState <= masterTriggerState_pre;
end

// Lead-in: outputTrigger is the trigger for everything that generates an output
reg [13:0] lead_in = 0;
reg [18:0] lead_in_cnt = 0;
reg [13:0] lead_in_last = 0;
reg lead_in_done = 1;
always @(posedge clk)
begin
    lead_in <= ctrl_cfg[349:336];
    lead_in_last <= lead_in - 1;
    if (!triggerState)
    begin
        lead_in_cnt <= 0;
        lead_in_done <= (lead_in == 0);
    end
    else
    begin
        lead_in_cnt <= lead_in_cnt + 1;
        if (lead_in_cnt == {lead_in_last, 5'd31})
            lead_in_done <= 1;
    end
end
wire outputTrigger = triggerState && lead_in_done;

// Watchdog
wire [31:0] wd_timeout = ctrl_cfg[319:288];
wire wd_heartbeat = ctrl_cfg[320];
wire alive_follows_wd = ctrl_cfg[321];
reg wd_heartbeat_prev = 0;
reg [31:0] wd_counter = 0;
reg wd_expired = 0;     // not fed within the timeout
reg wd_tripped = 0;     // expired while the trigger was on; holds until trigger off
reg wd_tripped_sts = 0; // latched for the status register
always @(posedge clk)
begin
    wd_heartbeat_prev <= wd_heartbeat;
    if (!reset_cfg[1] || wd_heartbeat != wd_heartbeat_prev) begin
        wd_counter <= 0;
        wd_expired <= 0;
    end else if (wd_counter >= wd_timeout) begin
        wd_expired <= 1;
    end else begin
        wd_counter <= wd_counter + 1;
    end

    if (!triggerState)
        wd_tripped <= 0;
    else if (wd_expired)
        wd_tripped <= 1;

    if (clear_sts)
        wd_tripped_sts <= 0;
    else if (wd_tripped)
        wd_tripped_sts <= 1;
end

wire softwareStop = ctrl_cfg[259];
wire instantResetRequest = ((instant_reset_in_int || sata_instant_reset) && reset_cfg[3]) || softwareStop;

// Forwarding of the instant reset over SATA
wire forward_instant_reset = ctrl_cfg[322];
wire forwardRequest = forward_instant_reset && (instantResetRequest || wd_expired);
reg forward_pulses = 0; // request while the trigger was on
reg forward_block = 0;  // request active when the trigger rose
reg [2:0] forward_phase = 0;
reg forward_low = 0;
always @(posedge clk)
begin
    if (!triggerForward)
    begin
        forward_pulses <= 0;
        forward_block <= forwardRequest;
        forward_phase <= 0;
        forward_low <= 0;
    end
    else
    begin
        if (forwardRequest)
            forward_pulses <= 1;
        forward_phase <= forward_phase + 1;
        forward_low <= forward_pulses && forward_phase[2:1] == 0;
    end
end
// A trigger that is blocked for the next boards does not start this one either, also when the
// instant reset ends during the trigger wait.
wire instantResetActive = instantResetRequest || wd_tripped || (triggerForward && forward_block);
// The generators keep running after an instant reset only to ramp down an output that was
// running when it arrived, and only while the trigger is on.
wire rampDownRunning = outputTrigger && (stateOutputOn || rampingDown);

always @(posedge clk)
begin
    if (~peripheral_aresetn)
    begin
        write_to_ram_aresetn_int <= peripheral_aresetn_int;
        xadc_aresetn_int <= peripheral_aresetn_int;
        fourier_synth_aresetn_1_int <= peripheral_aresetn_int;
        fourier_synth_aresetn_2_int <= peripheral_aresetn_int;
        pdm_aresetn_int <= peripheral_aresetn_int;
        bram_aresetn_int <= peripheral_aresetn_int;
        stateOutputOn <= 1;
        stateOutputOnNext <= 1;
        rampingDown <= 0;
    end
    else
    begin
        stateOutputOn <= stateOutputOnNext;
        
        // Write to RAM
        if (reset_cfg[0] == 0) // continuous mode
        begin
            write_to_ram_aresetn_int <= peripheral_aresetn_int;
            fourier_synth_aresetn_1_int <= peripheral_aresetn_int;
            fourier_synth_aresetn_2_int <= peripheral_aresetn_int;
            pdm_aresetn_int <= peripheral_aresetn_int;
        end
        else // trigger mode
        begin
            // ADC
            write_to_ram_aresetn_int <= triggerState;
            // DAC. An instant reset stops the output: channels with ramping enabled keep
            // running to ramp down until the trigger goes off, the others stop at once. The
            // output stays off until the trigger is off and the instant reset is released, so
            // a trigger that rises during an instant reset does not start it.
            // stateOutputOnNext holds an instant reset of a single cycle until stateOutputOn follows.
            if (instantResetActive || stateOutputOn == 0 || stateOutputOnNext == 0)
            begin
                fourier_synth_aresetn_1_int <= ramping_cfg[0] && rampDownRunning;
                fourier_synth_aresetn_2_int <= ramping_cfg[1] && rampDownRunning;
                pdm_aresetn_int <= (ramping_cfg[0] || ramping_cfg[1]) && rampDownRunning;
                rampingDown <= rampDownRunning;
                stateOutputOnNext <= !triggerState && !instantResetActive;
            end
            else
            begin
                fourier_synth_aresetn_1_int <= outputTrigger;
                fourier_synth_aresetn_2_int <= outputTrigger;
                pdm_aresetn_int <= outputTrigger;
                stateOutputOnNext <= 1;
            end
        end

        // XADC is always running
        xadc_aresetn_int <= peripheral_aresetn_int;
        bram_aresetn_int <= peripheral_aresetn_int;
        keep_alive_aresetn_int <= reset_cfg[6];
    end
end

assign write_to_ram_aresetn = write_to_ram_aresetn_int;
assign xadc_aresetn = xadc_aresetn_int;
assign fourier_synth_aresetn_1 = fourier_synth_aresetn_1_int;
assign fourier_synth_aresetn_2 = fourier_synth_aresetn_2_int;
assign pdm_aresetn = pdm_aresetn_int;
assign bram_aresetn = bram_aresetn_int;
assign keep_alive_aresetn = keep_alive_aresetn_int;

assign reset_sts[0] = peripheral_aresetn_int;
assign reset_sts[1] = stateOutputOn;
assign reset_sts[2] = pdm_aresetn_int;
assign reset_sts[3] = write_to_ram_aresetn_int;
assign reset_sts[4] = xadc_aresetn_int;
assign reset_sts[5] = trigger_in_int;
assign reset_sts[6] = watchdog_in_int;
assign reset_sts[7] = instant_reset_in_int;
assign reset_sts[8] = triggerState;
assign reset_sts[14:9] = saturation_sts;
assign reset_sts[15] = wd_tripped_sts;
assign reset_sts[16] = ramping_cfg[0];
assign reset_sts[18:17] = ramp_state_0[1:0];
assign reset_sts[19] = wd_expired;
assign reset_sts[20] = ramping_cfg[1];
assign reset_sts[22:21] = ramp_state_1[1:0];
assign reset_sts[23] = sata_instant_reset;
assign reset_sts[31:24] = 8'b0;

assign led[7:0] = reset_sts[7:0];

assign reset_ack_out = watchdog_in; // Acknowledge received watchdog signal

assign alive_signal_out = alive_signal_int && !(alive_follows_wd && wd_expired);
assign master_trigger_out = masterTriggerState;
assign sata_out = triggerForward & reset_cfg[2] & ~forward_low & ~forward_block;

assign dac_interval = ctrl_cfg[261:260];
assign ramping_enable[0] = ramping_cfg[0];
assign ramping_enable[1] = ramping_cfg[1];
assign start_ramp_down[0] = ramping_cfg[2] || ~stateOutputOn;
assign start_ramp_down[1] = ramping_cfg[3] || ~stateOutputOn;
assign pdm_output_on[0] = stateOutputOn;
assign pdm_output_on[1] = stateOutputOn;
assign pdm_output_on[2] = stateOutputOn;
assign pdm_output_on[3] = stateOutputOn;


endmodule
