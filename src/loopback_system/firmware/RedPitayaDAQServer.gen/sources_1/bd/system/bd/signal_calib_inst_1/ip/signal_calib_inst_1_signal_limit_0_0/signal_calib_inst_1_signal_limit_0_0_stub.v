// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:48:43 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/bd/signal_calib_inst_1/ip/signal_calib_inst_1_signal_limit_0_0/signal_calib_inst_1_signal_limit_0_0_stub.v
// Design      : signal_calib_inst_1_signal_limit_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "signal_limit,Vivado 2021.2" *)
module signal_calib_inst_1_signal_limit_0_0(clk, signal_in, limit_upper, limit_lower, 
  limited_signal)
/* synthesis syn_black_box black_box_pad_pin="clk,signal_in[18:0],limit_upper[15:0],limit_lower[15:0],limited_signal[15:0]" */;
  input clk;
  input [18:0]signal_in;
  input [15:0]limit_upper;
  input [15:0]limit_lower;
  output [15:0]limited_signal;
endmodule
