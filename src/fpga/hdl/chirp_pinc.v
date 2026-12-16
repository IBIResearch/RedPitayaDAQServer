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
// The word is sent in every cycle, also while aresetn is low: the DDS keeps
// the last word through its reset, so it starts with pinc0 and poff at the
// first cycle after the reset.
module chirp_pinc (
    input aclk,
    input aresetn,
    input [47:0] pinc0,
    input [47:0] poff,
    input [31:0] rate,
    output [95:0] m_axis_tdata,
    output m_axis_tvalid
);

reg [59:0] acc = 0;
reg [95:0] tdata = 0;

always @(posedge aclk) begin
    if (!aresetn)
        acc <= 0;
    else
        acc <= acc + {{28{rate[31]}}, rate};
    tdata <= {poff, pinc0 + acc[59:12]};
end

assign m_axis_tdata = tdata;
assign m_axis_tvalid = 1'b1;

endmodule
