// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:47:06 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/bd/waveform_gen_inst_0/ip/waveform_gen_inst_0_signal_generator_0_0/waveform_gen_inst_0_signal_generator_0_0_stub.v
// Design      : waveform_gen_inst_0_signal_generator_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "signal_generator,Vivado 2021.2" *)
module waveform_gen_inst_0_signal_generator_0_0(s_axis_tdata, s_axis_tvalid, 
  s_axis_tdata_phase, s_axis_tvalid_phase, cfg_data, m_axis_tvalid, m_axis_tdata, clk, aresetn)
/* synthesis syn_black_box black_box_pad_pin="s_axis_tdata[15:0],s_axis_tvalid,s_axis_tdata_phase[47:0],s_axis_tvalid_phase,cfg_data[47:0],m_axis_tvalid,m_axis_tdata[15:0],clk,aresetn" */;
  input [15:0]s_axis_tdata;
  input s_axis_tvalid;
  input [47:0]s_axis_tdata_phase;
  input s_axis_tvalid_phase;
  input [47:0]cfg_data;
  output m_axis_tvalid;
  output [15:0]m_axis_tdata;
  input clk;
  input aresetn;
endmodule
