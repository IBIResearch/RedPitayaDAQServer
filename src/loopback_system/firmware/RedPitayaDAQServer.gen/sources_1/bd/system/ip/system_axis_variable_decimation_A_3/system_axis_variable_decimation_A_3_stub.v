// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:30:44 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub -rename_top system_axis_variable_decimation_A_3 -prefix
//               system_axis_variable_decimation_A_3_ system_axis_variable_decimation_B_0_stub.v
// Design      : system_axis_variable_decimation_B_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "axis_variable,Vivado 2021.2" *)
module system_axis_variable_decimation_A_3(aclk, aresetn, cfg_data, m_axis_tready, 
  m_axis_tdata, m_axis_tvalid)
/* synthesis syn_black_box black_box_pad_pin="aclk,aresetn,cfg_data[15:0],m_axis_tready,m_axis_tdata[15:0],m_axis_tvalid" */;
  input aclk;
  input aresetn;
  input [15:0]cfg_data;
  input m_axis_tready;
  output [15:0]m_axis_tdata;
  output m_axis_tvalid;
endmodule
