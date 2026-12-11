`timescale 1ns / 1ps
module Amp_phase_G #(
    parameter CORDIC_LATENCY = 20 // latency according to cordic ip
)(
    input  wire        clk,
    input  wire        aresetn,
    input  wire [15:0] phase,     
    input  wire [15:0] amplitude,  
    output reg  [31:0] G           // {Gi[31:16], Gr[15:0]}
);

    wire signed [15:0] phase_scaled = $signed(phase) >>> 2; // converting the phase for the cordic (scaled radians)
    wire        cordic_valid;
    wire [31:0] cordic_data;

    cordic_0 cordic_i (
        .aclk                (clk),
        .s_axis_phase_tvalid (1'b1),
        .s_axis_phase_tdata  (phase_scaled),
        .m_axis_dout_tvalid  (cordic_valid),
        .m_axis_dout_tdata   (cordic_data)
    );

    wire signed [15:0] cordic_cos = cordic_data[15:0];
    wire signed [15:0] cordic_sin = cordic_data[31:16];

    reg [15:0] amp_delay [0:CORDIC_LATENCY-1];     // amplitude aligned to the CORDIC result
    integer d;
    
    
    always @(posedge clk) begin   // waiting line for amplitude
        amp_delay[0] <= amplitude;
        for (d = 1; d < CORDIC_LATENCY; d = d + 1)
            amp_delay[d] <= amp_delay[d-1];
    end
    
    wire [15:0] amp_aligned = amp_delay[CORDIC_LATENCY-1];
    reg signed [15:0] cos_r, sin_r;
    reg signed [16:0] amp_r;          // unsigned amplitude, sign-extended with 0
    reg               v1;
    reg signed [32:0] gr_m, gi_m;     // 16 x 17 bit signed
    reg               v2;
    reg signed [32:0] gr_s, gi_s;     // round + shift to Q1.15
    reg               v3;

    always @(posedge clk) begin
        // stage 1: register everything
        cos_r <= cordic_cos;
        sin_r <= cordic_sin;
        amp_r <= {1'b0, amp_aligned};
        // stage 2: multiply cos/sin arrow by the amplitude.
        gr_m  <= cos_r * amp_r;
        gi_m  <= sin_r * amp_r;
        // stage 3: round and shift back to normal size, upper bits are kept
        gr_s  <= (gr_m + 33'sd16384) >>> 15;
        gi_s  <= (gi_m + 33'sd16384) >>> 15;
    end

    always @(posedge clk) begin
        if (!aresetn) begin
            v1 <= 1'b0; v2 <= 1'b0; v3 <= 1'b0;
        end else begin
            v1 <= cordic_valid;
            v2 <= v1;
            v3 <= v2;
        end
    end

    
    wire signed [15:0] Gr_sat =                // saturate to signed 16 bit, to handle edge case
        (gr_s >  33'sd32767) ? 16'sd32767  :
        (gr_s < -33'sd32768) ? -16'sd32768 :
        gr_s[15:0];

    wire signed [15:0] Gi_sat =
        (gi_s >  33'sd32767) ? 16'sd32767  :
        (gi_s < -33'sd32768) ? -16'sd32768 :
        gi_s[15:0];
        
    always @(posedge clk) begin
        if (!aresetn)
            G <= 32'd0;
        else if (v3)
            G <= {Gi_sat, Gr_sat};    // cmpy B: [15:0] = real, [31:16] = imaginary
    end

endmodule