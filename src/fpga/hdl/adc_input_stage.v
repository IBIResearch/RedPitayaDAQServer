`timescale 1ns / 1ps

// ADC input stage of both channels, between the ADC and the CIC filters:
// correction filter for the analog input stage (red_pitaya_dfilt1), limit of
// the ADC code, and saturation pulses.
//
// The filter is bypassed while its enable bit is 0, which is the state after
// reset. The bypass path is delayed by the filter latency, so switching the
// filter changes the frequency response but not the delay.
//
// The output has 16 bits per channel, the ADC code times 4; the filter fills the
// two fraction bits. Both paths are limited to +-32764 (ADC code -8192 becomes
// -8191): the CIC filters truncate, which can turn a constant -32768 into a value
// below the range of their 16-bit output, where it wraps around.
//
// ctrl_cfg (configuration register at 0x40002000), 32-bit words:
//   0..3  channel A: AA (18 bit), BB, KK, PP (25 bit each)
//   4..7  channel B: same
//   8     bit 0: filter enable channel A, bit 1: filter enable channel B
//   9, 10 used by reset_manager
//   11..22 chirp rate and end of the sine components 1..3 of channel A, then B
module adc_input_stage (
    input clk,
    input aresetn,
    input [735:0] ctrl_cfg,
    input [31:0] adc_in,         // channel A in [13:0], channel B in [29:16]
    output [31:0] adc_out,       // channel A in [15:0], channel B in [31:16]
    output [1:0] adc_overload,   // ADC code at -8192 or 8191, per channel
    output [1:0] filter_saturated // filter output at -32764 or 32764, per channel
);

// Register stages of red_pitaya_dfilt1 from input to output.
localparam integer FILTER_LATENCY = 8;

genvar ch;
generate
for (ch = 0; ch < 2; ch = ch + 1) begin : channel
    wire [13:0] raw = adc_in[16*ch +: 14];
    wire [15:0] filtered;
    wire enable = ctrl_cfg[256 + ch];

    red_pitaya_dfilt1 filter (
        .adc_clk_i(clk),
        .adc_rstn_i(aresetn),
        .adc_dat_i(raw),
        .adc_dat_o(filtered),
        .cfg_aa_i(ctrl_cfg[128*ch +: 18]),
        .cfg_bb_i(ctrl_cfg[128*ch + 32 +: 25]),
        .cfg_kk_i(ctrl_cfg[128*ch + 64 +: 25]),
        .cfg_pp_i(ctrl_cfg[128*ch + 96 +: 25])
    );

    reg [13:0] delayed [0:FILTER_LATENCY-1];
    integer i;
    always @(posedge clk) begin
        delayed[0] <= raw;
        for (i = 1; i < FILTER_LATENCY; i = i + 1)
            delayed[i] <= delayed[i-1];
    end

    wire [13:0] bypassed = delayed[FILTER_LATENCY-1];
    reg [15:0] out = 0;
    reg overload = 0;
    reg saturated = 0;
    always @(posedge clk) begin
        out <= enable ? filtered : {(bypassed == 14'h2000) ? 14'h2001 : bypassed, 2'b00};
        overload <= (raw == 14'h2000) || (raw == 14'h1FFF);
        saturated <= enable && ((filtered == -16'sd32764) || (filtered == 16'sd32764));
    end

    assign adc_out[16*ch +: 16] = out;
    assign adc_overload[ch] = overload;
    assign filter_saturated[ch] = saturated;
end
endgenerate

endmodule
