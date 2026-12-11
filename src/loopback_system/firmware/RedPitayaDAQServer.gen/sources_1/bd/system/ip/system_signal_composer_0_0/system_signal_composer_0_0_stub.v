// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:33:45 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_signal_composer_0_0/system_signal_composer_0_0_stub.v
// Design      : system_signal_composer_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "signal_composer,Vivado 2021.2" *)
module system_signal_composer_0_0(clk, wave0, wave1, wave2, wave3, valid0, valid1, 
  valid2, valid3, offset, seq, disable_dac, signal_valid, signal_out)
/* synthesis syn_black_box black_box_pad_pin="clk,wave0[15:0],wave1[15:0],wave2[15:0],wave3[15:0],valid0,valid1,valid2,valid3,offset[15:0],seq[15:0],disable_dac,signal_valid,signal_out[18:0]" */;
  input clk;
  input [15:0]wave0;
  input [15:0]wave1;
  input [15:0]wave2;
  input [15:0]wave3;
  input valid0;
  input valid1;
  input valid2;
  input valid3;
  input [15:0]offset;
  input [15:0]seq;
  input disable_dac;
  output signal_valid;
  output [18:0]signal_out;
endmodule
