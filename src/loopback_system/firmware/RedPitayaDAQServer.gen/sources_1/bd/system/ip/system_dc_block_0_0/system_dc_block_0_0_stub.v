// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Tue Nov 24 07:28:57 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Vivado/xc7z020/loopback_system/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_dc_block_0_0/system_dc_block_0_0_stub.v
// Design      : system_dc_block_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "dc_block,Vivado 2021.2" *)
module system_dc_block_0_0(aclk, aresetn, s_axis_tdata, s_axis_tvalid, 
  m_axis_tdata, m_axis_tvalid)
/* synthesis syn_black_box black_box_pad_pin="aclk,aresetn,s_axis_tdata[23:0],s_axis_tvalid,m_axis_tdata[23:0],m_axis_tvalid" */;
  input aclk;
  input aresetn;
  input [23:0]s_axis_tdata;
  input s_axis_tvalid;
  output [23:0]m_axis_tdata;
  output m_axis_tvalid;
endmodule
