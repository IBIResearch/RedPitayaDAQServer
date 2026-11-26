// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:42:09 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/bd/signal_calib_inst_0/ip/signal_calib_inst_0_c_addsub_1_0/signal_calib_inst_0_c_addsub_1_0_stub.v
// Design      : signal_calib_inst_0_c_addsub_1_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* x_core_info = "c_addsub_v12_0_14,Vivado 2021.2" *)
module signal_calib_inst_0_c_addsub_1_0(A, B, CLK, S)
/* synthesis syn_black_box black_box_pad_pin="A[18:0],B[15:0],CLK,S[18:0]" */;
  input [18:0]A;
  input [15:0]B;
  input CLK;
  output [18:0]S;
endmodule
