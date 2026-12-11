// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:27:25 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub -rename_top system_bypass_multiplexer_0_3 -prefix
//               system_bypass_multiplexer_0_3_ system_bypass_multiplexer_0_0_stub.v
// Design      : system_bypass_multiplexer_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "bypass_multiplexer,Vivado 2021.2" *)
module system_bypass_multiplexer_0_3(insignal0, insignal1, outsignal, idx, clk, aresetn)
/* synthesis syn_black_box black_box_pad_pin="insignal0[31:0],insignal1[31:0],outsignal[31:0],idx,clk,aresetn" */;
  input [31:0]insignal0;
  input [31:0]insignal1;
  output [31:0]outsignal;
  input idx;
  input clk;
  input aresetn;
endmodule
