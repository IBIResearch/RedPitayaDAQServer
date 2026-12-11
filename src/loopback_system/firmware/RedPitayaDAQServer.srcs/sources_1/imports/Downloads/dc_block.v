// Removes the DC offset of the ADC data before the IQ mixer.
`timescale 1ns / 1ps

module dc_block #(
    parameter integer W = 24,      // the bus width. It matches the FIR's 24-bit output
    parameter integer K = 16       // averaging time constant = 2^K samples
)(
    input  wire                 aclk,
    input  wire                 aresetn,

    input  wire [W-1:0]         s_axis_tdata,
    input  wire                 s_axis_tvalid,

    output reg  [W-1:0]         m_axis_tdata,
    output reg                  m_axis_tvalid
);

    wire signed [W-1:0]   x   = s_axis_tdata;
    reg  signed [W+K:0]   acc;                       // avg * 2^K, one guard bit
    wire signed [W:0]     avg = acc >>> K;           //exponential moving average (or leaky integrator)
    wire signed [W+1:0]   y   = x - avg;

    always @(posedge aclk) begin
        if (!aresetn) begin
            acc           <= 0;
            m_axis_tdata  <= 0;
            m_axis_tvalid <= 1'b0;
        end else begin
            m_axis_tvalid <= s_axis_tvalid;         //Valid handling and output
            if (s_axis_tvalid) begin
                acc          <= acc + x - avg;
                m_axis_tdata <= y[W-1:0];       
            end
        end
    end

endmodule
