`timescale 1ns / 1ps

module wave_awg_composer(
    input odd,
    input aclk,
    input aresetn,
    input [31:0] wave_in,
    output [15:0] wave_out
);

reg [15:0] wave_int;
// wave_in arrives one cycle after the address it was read from (block memory
// read latency 1); odd is delayed to match.
reg odd_d;

always @(posedge aclk)
begin
    odd_d <= odd;
    if (~aresetn)
    begin
        wave_int <= 0;
    end 
    else
    begin
        if (odd_d)
        begin
            wave_int <= wave_in[31:16];
        end else begin
            wave_int <= wave_in[15:0];
        end
    end
end

assign wave_out = wave_int;

endmodule