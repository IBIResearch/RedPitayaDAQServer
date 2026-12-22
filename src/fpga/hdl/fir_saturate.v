`timescale 1ns / 1ps

// Converts the two 18-bit output paths of the FIR compensation filter to
// 16 bit. The lower 16 bits hold the value at unity gain; values beyond the
// 16-bit range are limited to -32768 or 32767 instead of wrapping around.
// saturated[ch] is high for every valid output that was limited while the
// FIR path is selected (enable).
module fir_saturate (
    input [47:0] din,           // path A in [17:0], path B in [41:24]
    input din_valid,
    input enable,
    output [31:0] dout,         // path A in [15:0], path B in [31:16]
    output [1:0] saturated
);

genvar ch;
generate
for (ch = 0; ch < 2; ch = ch + 1) begin : path
    wire signed [17:0] x = din[24*ch +: 18];
    wire high = (x > 18'sd32767);
    wire low = (x < -18'sd32768);
    assign dout[16*ch +: 16] = high ? 16'h7FFF : low ? 16'h8000 : x[15:0];
    assign saturated[ch] = enable && din_valid && (high || low);
end
endgenerate

endmodule
