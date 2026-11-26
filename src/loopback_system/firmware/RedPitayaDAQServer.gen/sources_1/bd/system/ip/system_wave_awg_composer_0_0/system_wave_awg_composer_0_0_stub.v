// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:37:56 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_wave_awg_composer_0_0/system_wave_awg_composer_0_0_stub.v
// Design      : system_wave_awg_composer_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "wave_awg_composer,Vivado 2021.2" *)
module system_wave_awg_composer_0_0(odd, aclk, aresetn, wave_in, wave_out)
/* synthesis syn_black_box black_box_pad_pin="odd,aclk,aresetn,wave_in[31:0],wave_out[15:0]" */;
  input odd;
  input aclk;
  input aresetn;
  input [31:0]wave_in;
  output [15:0]wave_out;
endmodule
