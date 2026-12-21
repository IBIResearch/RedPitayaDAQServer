`timescale 1ns / 1ps

// Component 4: a sample of the waveform table times the amplitude, scaled like the sine
// components (component_mult with the complex amplitude off):
//
//   wave = (amplitude * x)[30:15]     amplitude unsigned, x signed
//
// The table holds the waveform with a peak of 2^14, like the sine of the DDS of the other
// components. wave_in arrives one cycle after the address it was read from (block memory read
// latency 1); odd is delayed to match. The sample then waits DELAY cycles before the
// multiplication: the sine components need that much longer from their phase to their sample,
// so all four components of a channel start at their phase in the same cycle.
module wave_awg_composer #
(
    parameter integer DELAY = 5
)
(
    input odd,
    input aclk,
    input aresetn,
    input [31:0] wave_in,
    input [15:0] amplitude,
    output [15:0] wave_out
);

reg odd_d;
reg signed [15:0] x [0:DELAY];
integer k;
always @(posedge aclk)
begin
    odd_d <= odd;
    if (~aresetn)
    begin
        for (k = 0; k <= DELAY; k = k + 1)
            x[k] <= 0;
    end
    else
    begin
        x[0] <= odd_d ? wave_in[31:16] : wave_in[15:0];
        for (k = 1; k <= DELAY; k = k + 1)
            x[k] <= x[k-1];
    end
end

reg signed [16:0] m = 0;
reg signed [15:0] x_r = 0;
reg signed [32:0] p = 0;
reg signed [32:0] product = 0;
always @(posedge aclk)
begin
    m <= {1'b0, amplitude};
    x_r <= x[DELAY];
    p <= m * x_r;
    product <= p;
end

assign wave_out = product[30:15];

endmodule
