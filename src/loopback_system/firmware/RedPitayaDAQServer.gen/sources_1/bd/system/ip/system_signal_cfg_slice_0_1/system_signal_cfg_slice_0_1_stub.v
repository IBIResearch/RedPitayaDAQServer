// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:43:28 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_signal_cfg_slice_0_1/system_signal_cfg_slice_0_1_stub.v
// Design      : system_signal_cfg_slice_0_1
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "signal_cfg_slice,Vivado 2021.2" *)
module system_signal_cfg_slice_0_1(cfg_data, ramp_freq, offset, calib_scale, 
  calib_offset, calib_limit_lower, calib_limit_upper, comp_0_cfg, comp_0_amp, comp_0_freq, 
  comp_0_phase, comp_1_cfg, comp_1_amp, comp_1_freq, comp_1_phase, comp_2_cfg, comp_2_amp, 
  comp_2_freq, comp_2_phase, comp_3_cfg, comp_3_amp, comp_3_freq, comp_3_phase)
/* synthesis syn_black_box black_box_pad_pin="cfg_data[831:0],ramp_freq[47:0],offset[15:0],calib_scale[15:0],calib_offset[15:0],calib_limit_lower[15:0],calib_limit_upper[15:0],comp_0_cfg[47:0],comp_0_amp[15:0],comp_0_freq[47:0],comp_0_phase[47:0],comp_1_cfg[47:0],comp_1_amp[15:0],comp_1_freq[47:0],comp_1_phase[47:0],comp_2_cfg[47:0],comp_2_amp[15:0],comp_2_freq[47:0],comp_2_phase[47:0],comp_3_cfg[47:0],comp_3_amp[15:0],comp_3_freq[47:0],comp_3_phase[47:0]" */;
  input [831:0]cfg_data;
  output [47:0]ramp_freq;
  output [15:0]offset;
  output [15:0]calib_scale;
  output [15:0]calib_offset;
  output [15:0]calib_limit_lower;
  output [15:0]calib_limit_upper;
  output [47:0]comp_0_cfg;
  output [15:0]comp_0_amp;
  output [47:0]comp_0_freq;
  output [47:0]comp_0_phase;
  output [47:0]comp_1_cfg;
  output [15:0]comp_1_amp;
  output [47:0]comp_1_freq;
  output [47:0]comp_1_phase;
  output [47:0]comp_2_cfg;
  output [15:0]comp_2_amp;
  output [47:0]comp_2_freq;
  output [47:0]comp_2_phase;
  output [47:0]comp_3_cfg;
  output [15:0]comp_3_amp;
  output [47:0]comp_3_freq;
  output [47:0]comp_3_phase;
endmodule
