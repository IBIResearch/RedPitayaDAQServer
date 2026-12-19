`timescale 1ns / 1ps
// Clock for input 2 of clk_wiz_0: the SATA clock from clk_wiz_1 or FCLK_CLK1 of the PS.
// Takes the place of the output buffer of clk_wiz_1, so the SATA clock passes one global
// buffer as without the multiplexer. IGNORE makes the switch work while the deselected
// clock is stopped; it may glitch, so sel_sata changes only while clk_wiz_0 is in reset.
// Without its output buffer clk_wiz_1 has no feedback buffer either; it is here. Both
// buffers have the same delay, which keeps the SATA clock aligned.
module clk_source_mux
(
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 sata_clk CLK" *)
  input  wire sata_clk,
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 ps_clk CLK" *)
  input  wire ps_clk,
  input  wire sel_sata,
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk_out CLK", X_INTERFACE_PARAMETER = "FREQ_HZ 125000000" *)
  output wire clk_out,
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 fb_in CLK" *)
  input  wire fb_in,
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 fb_out CLK", X_INTERFACE_PARAMETER = "FREQ_HZ 125000000" *)
  output wire fb_out
);

  BUFG feedback (.I(fb_in), .O(fb_out));

  BUFGCTRL #(.INIT_OUT(0), .PRESELECT_I0("TRUE"), .PRESELECT_I1("FALSE")) mux
  (
    .I0(sata_clk), .S0(sel_sata),  .CE0(1'b1), .IGNORE0(1'b1),
    .I1(ps_clk),   .S1(~sel_sata), .CE1(1'b1), .IGNORE1(1'b1),
    .O(clk_out)
  );

endmodule
