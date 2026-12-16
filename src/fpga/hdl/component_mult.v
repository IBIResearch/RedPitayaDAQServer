`timescale 1ns / 1ps

// Output of one sine component: amplitude times the signal of the signal
// generator, or in I/Q mode the weighted sum of the signal (sine) and the
// cosine of the same DDS.
//
//   iq_mode = 0: wave = (amplitude * x)[30:15]           amplitude unsigned
//   iq_mode = 1: wave = (2*i * x + 2*q * cos_in)[30:15]  i, q signed
//
// i is the amplitude field read as signed, so i = amplitude/2 gives the same
// wave as mode 0. Latency 3 cycles from x to wave; cos_in is delayed by the
// latency of the signal generator (COS_DELAY) to stay aligned with x.
module component_mult #
(
    parameter integer COS_DELAY = 2
)
(
    input clk,
    input [15:0] amplitude,
    input [15:0] q,
    input iq_mode,
    input [15:0] x,
    input [15:0] cos_in,
    output [15:0] wave
);

reg signed [15:0] cos_d [0:COS_DELAY-1];
integer k;
always @(posedge clk) begin
    cos_d[0] <= cos_in;
    for (k = 1; k < COS_DELAY; k = k + 1)
        cos_d[k] <= cos_d[k-1];
end

reg signed [16:0] m1 = 0, m2 = 0;
reg signed [15:0] x_r = 0, c_r = 0;
reg signed [32:0] p1 = 0, p2 = 0;
reg signed [33:0] sum = 0;
always @(posedge clk) begin
    m1 <= iq_mode ? {amplitude, 1'b0} : {1'b0, amplitude};
    m2 <= iq_mode ? {q, 1'b0} : 17'sd0;
    x_r <= x;
    c_r <= cos_d[COS_DELAY-1];
    p1 <= m1 * x_r;
    p2 <= m2 * c_r;
    sum <= p1 + p2;
end

assign wave = sum[30:15];

endmodule
