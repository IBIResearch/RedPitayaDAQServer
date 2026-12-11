// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Tue Nov 24 07:28:18 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Vivado/xc7z020/loopback_system/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/bd/iq_demod_inst_2/ip/iq_demod_inst_2_iq_mixer_axis_0_0/iq_demod_inst_2_iq_mixer_axis_0_0_stub.v
// Design      : iq_demod_inst_2_iq_mixer_axis_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "iq_mixer_axis,Vivado 2021.2" *)
module iq_demod_inst_2_iq_mixer_axis_0_0(aclk, aresetn, s_axis_data_tdata, 
  s_axis_data_tvalid, s_axis_ref_tdata, s_axis_ref_tvalid, m_axis_i_tdata, m_axis_i_tvalid, 
  m_axis_q_tdata, m_axis_q_tvalid)
/* synthesis syn_black_box black_box_pad_pin="aclk,aresetn,s_axis_data_tdata[23:0],s_axis_data_tvalid,s_axis_ref_tdata[31:0],s_axis_ref_tvalid,m_axis_i_tdata[23:0],m_axis_i_tvalid,m_axis_q_tdata[23:0],m_axis_q_tvalid" */;
  input aclk;
  input aresetn;
  input [23:0]s_axis_data_tdata;
  input s_axis_data_tvalid;
  input [31:0]s_axis_ref_tdata;
  input s_axis_ref_tvalid;
  output [23:0]m_axis_i_tdata;
  output m_axis_i_tvalid;
  output [23:0]m_axis_q_tdata;
  output m_axis_q_tvalid;
endmodule
