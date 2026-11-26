module iq_mixer #(
    parameter ADC_WIDTH  = 16,  
    parameter REF_WIDTH  = 16,  // reference sin/cos width from DDS Compiler
    parameter FRAC_BITS  = REF_WIDTH - 1, // fractional bits in ref_cos/ref_sin (Q1.15 default)
    parameter OUT_WIDTH  = ADC_WIDTH + 1  // output width after rescaling (1 guard bit)
)(
    input  wire                          clk,
    input  wire                          rst_n,
    input  wire                          ce,      

    input  wire signed [ADC_WIDTH-1:0]   adc_sample,
    input  wire signed [REF_WIDTH-1:0]   ref_cos,
    input  wire signed [REF_WIDTH-1:0]   ref_sin,

    output reg  signed [OUT_WIDTH-1:0]   i_mix,
    output reg  signed [OUT_WIDTH-1:0]   q_mix,
    output reg                           mix_valid
);

    // Full-precision products before rescaling.
    wire signed [ADC_WIDTH+REF_WIDTH-1:0] i_full;
    wire signed [ADC_WIDTH+REF_WIDTH-1:0] q_full;

    assign i_full = adc_sample * ref_cos;
    assign q_full = adc_sample * ref_sin;

    // Round-to-nearest
    wire signed [ADC_WIDTH+REF_WIDTH-1:0] i_rounded;
    wire signed [ADC_WIDTH+REF_WIDTH-1:0] q_rounded;

    assign i_rounded = i_full + (1 <<< (FRAC_BITS - 1));
    assign q_rounded = q_full + (1 <<< (FRAC_BITS - 1));

    always @(posedge clk) begin
        if (!rst_n) begin
            i_mix     <= {OUT_WIDTH{1'b0}};
            q_mix     <= {OUT_WIDTH{1'b0}};
            mix_valid <= 1'b0;
        end else if (ce) begin
            i_mix     <= i_rounded[FRAC_BITS +: OUT_WIDTH];
            q_mix     <= q_rounded[FRAC_BITS +: OUT_WIDTH];
            mix_valid <= 1'b1;
        end else begin
            mix_valid <= 1'b0;
        end
    end

endmodule