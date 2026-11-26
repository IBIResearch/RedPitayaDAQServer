`timescale 1ns / 1ps
// ---------------------------------------------------------------------------
// ref_mux
//   sel = 0 -> tone 0 (new_waveform_gen_0)
//   sel = 1 -> tone 1 (new_waveform_gen_1)
//   sel = 2 -> tone 2 (new_waveform_gen_2)
//   sel = 3 -> zero output, tvalid low
// ---------------------------------------------------------------------------
module ref_mux #(
    parameter TDATA_WIDTH = 32
)(
    (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 aclk CLK" *)
    (* X_INTERFACE_PARAMETER = "ASSOCIATED_BUSIF s00_axis:s01_axis:s02_axis:m_axis, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000" *)
    input  wire                   aclk,
    (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *)
    (* X_INTERFACE_PARAMETER = "POLARITY ACTIVE_LOW" *)
    input  wire                   aresetn,

    input  wire [1:0]             sel,

    input  wire [TDATA_WIDTH-1:0] s00_axis_tdata,
    input  wire                   s00_axis_tvalid,
    input  wire [TDATA_WIDTH-1:0] s01_axis_tdata,
    input  wire                   s01_axis_tvalid,
    input  wire [TDATA_WIDTH-1:0] s02_axis_tdata,
    input  wire                   s02_axis_tvalid,

    // Selected reference to the demodulator
    output reg  [TDATA_WIDTH-1:0] m_axis_tdata,
    output reg                    m_axis_tvalid
);

    reg [1:0] sel_r;

    always @(posedge aclk) begin
        if (!aresetn) begin
            sel_r         <= 2'd0;
            m_axis_tdata  <= {TDATA_WIDTH{1'b0}};
            m_axis_tvalid <= 1'b0;
        end else begin
            sel_r <= sel;
            case (sel_r)
                2'd0: begin
                    m_axis_tdata  <= s00_axis_tdata;
                    m_axis_tvalid <= s00_axis_tvalid;
                end
                2'd1: begin
                    m_axis_tdata  <= s01_axis_tdata;
                    m_axis_tvalid <= s01_axis_tvalid;
                end
                2'd2: begin
                    m_axis_tdata  <= s02_axis_tdata;
                    m_axis_tvalid <= s02_axis_tvalid;
                end
                default: begin
                    m_axis_tdata  <= {TDATA_WIDTH{1'b0}};
                    m_axis_tvalid <= 1'b0;
                end
            endcase
        end
    end

endmodule
