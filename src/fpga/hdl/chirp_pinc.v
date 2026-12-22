`timescale 1ns / 1ps

// Configuration word (phase offset and phase increment) for the DDS of one
// sine component, with a linear frequency chirp:
//
//   pinc(t) = pinc0 + floor(rate * t / 2^12)   (mod 2^48)
//
// t counts clock cycles since aresetn went high; aresetn is the reset of the
// DDS, i.e. the generator reset or the resync bit of the sequence step. rate is
// a signed fixed-point number with 12 fractional bits, in phase-increment LSB
// per clock cycle. With rate = 0 the phase increment is pinc0.
//
// pinc_end holds the upper 32 bits of the phase increment at which the chirp ends, 0: no
// end. The increment stops changing at most 2 cycles after it has reached this value (rate >= 0) or
// is below it (rate < 0), and stays there until aresetn goes low.
//
// The word is sent in every cycle, also while aresetn is low: the DDS keeps
// the last word through its reset, so it starts with pinc0 and poff at the
// first cycle after the reset.
module chirp_pinc (
    input aclk,
    input aresetn,
    input [47:0] pinc0,
    input [47:0] poff,
    input [63:0] chirp_cfg, // pinc_end in [63:32], rate in [31:0]
    output [95:0] m_axis_tdata,
    output m_axis_tvalid
);

wire [31:0] rate = chirp_cfg[31:0];
wire [31:0] pinc_end = chirp_cfg[63:32];

reg [59:0] acc = 0;
reg [95:0] tdata = 0;
reg at_end = 0;

always @(posedge aclk) begin
    at_end <= aresetn && (pinc_end != 0) && (rate[31] ^ (tdata[47:16] >= pinc_end));
    if (!aresetn)
        acc <= 0;
    else if (!at_end)
        acc <= acc + {{28{rate[31]}}, rate};
    tdata <= {poff, pinc0 + acc[59:12]};
end

assign m_axis_tdata = tdata;
assign m_axis_tvalid = 1'b1;

endmodule
