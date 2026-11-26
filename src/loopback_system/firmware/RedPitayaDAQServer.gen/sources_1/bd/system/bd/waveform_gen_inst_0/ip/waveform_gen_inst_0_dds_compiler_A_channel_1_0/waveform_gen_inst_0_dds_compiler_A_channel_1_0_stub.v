// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:47:12 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/bd/waveform_gen_inst_0/ip/waveform_gen_inst_0_dds_compiler_A_channel_1_0/waveform_gen_inst_0_dds_compiler_A_channel_1_0_stub.v
// Design      : waveform_gen_inst_0_dds_compiler_A_channel_1_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* x_core_info = "dds_compiler_v6_0_21,Vivado 2021.2" *)
module waveform_gen_inst_0_dds_compiler_A_channel_1_0(aclk, aresetn, s_axis_config_tvalid, 
  s_axis_config_tdata, m_axis_data_tvalid, m_axis_data_tdata, m_axis_phase_tvalid, 
  m_axis_phase_tdata)
/* synthesis syn_black_box black_box_pad_pin="aclk,aresetn,s_axis_config_tvalid,s_axis_config_tdata[95:0],m_axis_data_tvalid,m_axis_data_tdata[15:0],m_axis_phase_tvalid,m_axis_phase_tdata[47:0]" */;
  input aclk;
  input aresetn;
  input s_axis_config_tvalid;
  input [95:0]s_axis_config_tdata;
  output m_axis_data_tvalid;
  output [15:0]m_axis_data_tdata;
  output m_axis_phase_tvalid;
  output [47:0]m_axis_phase_tdata;
endmodule
