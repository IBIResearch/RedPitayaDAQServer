// Stage 3: closed-loop amplitude/phase controller

`timescale 1ns / 1ps

module amp_phase_ctrl #(
    parameter integer FRAC = 16           // fractional bits of the integrators
)(
    input  wire        clk,
    input  wire        aresetn,
    input  wire [15:0] amp_set,
    input  wire [47:0] phase_set,
    input  wire [47:0] ctrl_cfg,
    input  wire [47:0] target_cfg,
    output reg  [15:0] amp_out,
    output reg  [47:0] phase_out,

    output wire signed [15:0] corr_amp_dbg,
    output wire signed [21:0] corr_phase_dbg,
    output reg  [31:0] update_count,

    input  wire [95:0] meas_sts
);

    localparam integer AW = 18 + FRAC;      // amplitude integrator width
    localparam integer PW = 22 + FRAC;      // phase integrator width

    reg [15:0] amp_set_r   = 16'd0;
    reg [47:0] phase_set_r = 48'd0;
    reg [47:0] ctrl_r      = 48'd0;         // registering the configuration
    reg [47:0] target_r    = 48'd0;
    
    always @(posedge clk) begin
        amp_set_r   <= amp_set;
        phase_set_r <= phase_set;
        ctrl_r      <= ctrl_cfg;
        target_r    <= target_cfg;
    end

    wire        amp_en    = ctrl_r[0];
    wire        phase_en  = ctrl_r[1];
    wire        clr       = ctrl_r[2];
    wire        phase_inv = ctrl_r[3];
    wire        test_half = ctrl_r[4];
    wire        test_beat = ctrl_r[5];
    wire [4:0]  shift_a   = ctrl_r[12:8];
    wire [4:0]  shift_p   = ctrl_r[20:16];
    wire [15:0] amp_max   = (ctrl_r[47:32] == 16'd0) ? 16'hFFFF : ctrl_r[47:32];

    wire        [23:0] amp_target   = target_r[23:0];
    wire signed [23:0] phase_target = target_r[47:24];

    reg signed [AW+8:0] lo_lim = 0, hi_lim = 0;
    
    always @(posedge clk) begin           // Limit the amplitude error
        lo_lim <= -$signed({1'b0, amp_set_r, {FRAC{1'b0}}});
        hi_lim <=  $signed({1'b0, amp_max,   {FRAC{1'b0}}})
                 - $signed({1'b0, amp_set_r, {FRAC{1'b0}}});
    end

    (* ASYNC_REG = "TRUE" *) reg [2:0] tog_sync = 3'b000;  // synchronizer (toggle handshake)
    reg        new_meas = 1'b0;
    reg [47:0] meas     = 48'd0;            // {phase[23:0], amplitude[23:0]}
    
    always @(posedge clk) begin
        tog_sync <= {tog_sync[1:0], meas_sts[64]};// tog_sync is a chain of 3 flip-flop
        new_meas <= tog_sync[2] ^ tog_sync[1];    // XOR compares the last two copies
        if (tog_sync[2] ^ tog_sync[1])
            meas <= {meas_sts[55:32], meas_sts[23:0]};
    end

    wire        [23:0] meas_amp   = meas[23:0];
    wire signed [23:0] meas_phase = meas[47:24];

    localparam signed [24:0] HALF = 25'sd2097152;          // 2^21 = 180 deg
    localparam signed [24:0] FULL = 25'sd4194304;          // 2^22 = 360 deg

    wire signed [24:0] e_amp_w  = $signed({1'b0, amp_target}) - $signed({1'b0, meas_amp});
    wire signed [24:0] e_ph_raw = {phase_target[23], phase_target} - {meas_phase[23], meas_phase};
    
    wire signed [24:0] e_ph_w   = (e_ph_raw >  HALF) ? e_ph_raw - FULL :  //wrap rule
                                  (e_ph_raw < -HALF) ? e_ph_raw + FULL : e_ph_raw;
                                  
    wire phase_valid_w = (meas_amp >= (amp_target >> 3)) && (meas_amp != 24'd0); //phase loop only runs if amplitude is 1/8 target.

    reg signed [24:0] e_amp = 25'sd0, e_ph = 25'sd0;
    reg               phase_ok = 1'b0;
    reg               s1 = 1'b0, s2 = 1'b0, s3 = 1'b0;   // flag
    
    always @(posedge clk) begin
        s1 <= new_meas;
        s2 <= s1;
        s3 <= s2;
        if (new_meas) begin
            e_amp    <= e_amp_w;
            e_ph     <= e_ph_w;
            phase_ok <= phase_valid_w;
        end
    end

    reg signed [AW+8:0] inc_a = 0;
    reg signed [PW-1:0] inc_p = 0;
    wire signed [AW+8:0] inc_a_w     = ($signed(e_amp) <<< FRAC) >>> shift_a; // amplitude error update
    wire signed [PW+8:0] inc_p_mag_w = ($signed(e_ph)  <<< FRAC) >>> shift_p; // phase error update
    
    always @(posedge clk)   //Double check and rectify the signed errors
        if (s1) begin
            inc_a <= inc_a_w;
            inc_p <= phase_inv ? inc_p_mag_w[PW-1:0] : -inc_p_mag_w[PW-1:0]; 
        end

    reg  signed [AW-1:0]  acc_a = 0;
    reg  signed [PW-1:0]  acc_p = 0;
    reg  signed [AW+8:0]  acc_a_next = 0;


// Amplitude two clock; add first, limit second. (to avoid timing errors)
    always @(posedge clk) begin
        if (!aresetn)
            update_count <= 32'd0;
        else if (s1)
            update_count <= update_count + 1;

        if (s2)
            acc_a_next <= acc_a + inc_a;                      

        if (!aresetn || clr) begin
            acc_a <= 0;
            acc_p <= 0;
        end else begin
            if (s3 && amp_en)                                  
                acc_a <= (acc_a_next < lo_lim) ? lo_lim[AW-1:0] :
                         (acc_a_next > hi_lim) ? hi_lim[AW-1:0] :
                                                 acc_a_next[AW-1:0];
            if (s2 && phase_en && phase_ok)                    
                acc_p <= acc_p + inc_p;
        end
    end

    // amplitude: sum -> clip
    reg signed [AW+8:0] amp_sum = 0;
    always @(posedge clk)
        amp_sum <= $signed({1'b0, amp_set_r, {FRAC{1'b0}}}) + acc_a;  // add, in integrator format
    wire signed [AW+8-FRAC:0] amp_int = amp_sum >>> FRAC;             // drop the 16 fraction bits
    wire [15:0] amp_clip = (amp_int < 0)                        ? 16'd0   :
                           (amp_int > $signed({1'b0, amp_max})) ? amp_max :
                                                                  amp_int[15:0];

    // phase: unit conversion
    wire signed [47:0] acc_p48      = acc_p;                   // sign-extended
    wire        [47:0] phase_corr48 = acc_p48 <<< (26 - FRAC);
    localparam  [47:0] DEG45 = 48'h2000_0000_0000;             // 2^45 = 45 deg
    reg  [47:0] phase_sum = 48'd0;
    reg         beat_on   = 1'b0;
    always @(posedge clk) begin
        phase_sum <= phase_set_r + phase_corr48;
        beat_on   <= test_beat && update_count[12];
    end

    always @(posedge clk) begin
        amp_out   <= test_half ? {1'b0, amp_clip[15:1]} : amp_clip;
        phase_out <= phase_sum + (beat_on ? DEG45 : 48'd0);
    end

    assign corr_amp_dbg   = acc_a >>> FRAC;
    assign corr_phase_dbg = acc_p >>> FRAC;

endmodule