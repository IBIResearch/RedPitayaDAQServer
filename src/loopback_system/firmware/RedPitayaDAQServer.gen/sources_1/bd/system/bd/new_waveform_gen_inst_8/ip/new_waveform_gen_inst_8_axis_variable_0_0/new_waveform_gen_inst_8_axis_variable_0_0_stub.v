// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:47:04 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub -rename_top new_waveform_gen_inst_8_axis_variable_0_0 -prefix
//               new_waveform_gen_inst_8_axis_variable_0_0_ new_waveform_gen_inst_8_axis_variable_0_0_stub.v
// Design      : new_waveform_gen_inst_8_axis_variable_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "axis_variable,Vivado 2021.2" *)
module new_waveform_gen_inst_8_axis_variable_0_0(aclk, aresetn, cfg_data, m_axis_tready, 
  m_axis_tdata, m_axis_tvalid)
/* synthesis syn_black_box black_box_pad_pin="aclk,aresetn,cfg_data[31:0],m_axis_tready,m_axis_tdata[31:0],m_axis_tvalid" */;
  input aclk;
  input aresetn;
  input [31:0]cfg_data;
  input m_axis_tready;
  output [31:0]m_axis_tdata;
  output m_axis_tvalid;
endmodule
