// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Mon Nov  9 20:19:41 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub -rename_top iq_demod_inst_2_axis_combiner_0_0 -prefix
//               iq_demod_inst_2_axis_combiner_0_0_ iq_demod_inst_2_axis_combiner_0_0_stub.v
// Design      : iq_demod_inst_2_axis_combiner_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "axis_combiner_v1_1_23_top,Vivado 2021.2" *)
module iq_demod_inst_2_axis_combiner_0_0(aclk, aresetn, s_axis_tvalid, s_axis_tready, 
  s_axis_tdata, m_axis_tvalid, m_axis_tready, m_axis_tdata)
/* synthesis syn_black_box black_box_pad_pin="aclk,aresetn,s_axis_tvalid[1:0],s_axis_tready[1:0],s_axis_tdata[47:0],m_axis_tvalid,m_axis_tready,m_axis_tdata[47:0]" */;
  input aclk;
  input aresetn;
  input [1:0]s_axis_tvalid;
  output [1:0]s_axis_tready;
  input [47:0]s_axis_tdata;
  output m_axis_tvalid;
  input m_axis_tready;
  output [47:0]m_axis_tdata;
endmodule
