// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:44:21 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_enable_ramping_slice_0_0/system_enable_ramping_slice_0_0_stub.v
// Design      : system_enable_ramping_slice_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "enable_ramping_slice,Vivado 2021.2" *)
module system_enable_ramping_slice_0_0(enable_ramping, start_ramp_down, 
  seq_ramp_down, enable_ramping_0, enable_ramping_1, start_ramp_down_0, start_ramp_down_1)
/* synthesis syn_black_box black_box_pad_pin="enable_ramping[1:0],start_ramp_down[1:0],seq_ramp_down[1:0],enable_ramping_0,enable_ramping_1,start_ramp_down_0,start_ramp_down_1" */;
  input [1:0]enable_ramping;
  input [1:0]start_ramp_down;
  input [1:0]seq_ramp_down;
  output enable_ramping_0;
  output enable_ramping_1;
  output start_ramp_down_0;
  output start_ramp_down_1;
endmodule
