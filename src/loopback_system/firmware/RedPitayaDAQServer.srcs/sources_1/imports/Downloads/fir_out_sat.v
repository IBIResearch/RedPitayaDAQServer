module fir_out_sat (
    input  wire [47:0] fir_tdata,     
    output wire [31:0] dout,         
    output wire        sat_a,         // 1 while channel A is clipping
    output wire        sat_b          // 1 while channel B is clipping
);

    wire signed [17:0] a = fir_tdata[17:0];
    wire signed [17:0] b = fir_tdata[41:24];

    // A 18-bit value fits in 16 bits only if bits [17:15] are all equal.
    assign sat_a = ~((a[17:15] == 3'b000) | (a[17:15] == 3'b111));
    assign sat_b = ~((b[17:15] == 3'b000) | (b[17:15] == 3'b111));

    wire [15:0] a16 = sat_a ? (a[17] ? 16'h8000 : 16'h7FFF) : a[15:0];
    wire [15:0] b16 = sat_b ? (b[17] ? 16'h8000 : 16'h7FFF) : b[15:0];

    assign dout = {b16, a16};

endmodule
