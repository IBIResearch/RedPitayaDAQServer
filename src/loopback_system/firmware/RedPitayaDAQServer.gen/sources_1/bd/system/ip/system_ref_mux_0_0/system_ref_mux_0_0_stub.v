// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Tue Nov 24 07:28:12 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Vivado/xc7z020/loopback_system/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_ref_mux_0_0/system_ref_mux_0_0_stub.v
// Design      : system_ref_mux_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "ref_mux,Vivado 2021.2" *)
module system_ref_mux_0_0(aclk, aresetn, sel, s00_axis_tdata, 
  s00_axis_tvalid, s01_axis_tdata, s01_axis_tvalid, s02_axis_tdata, s02_axis_tvalid, 
  m_axis_tdata, m_axis_tvalid)
/* synthesis syn_black_box black_box_pad_pin="aclk,aresetn,sel[1:0],s00_axis_tdata[31:0],s00_axis_tvalid,s01_axis_tdata[31:0],s01_axis_tvalid,s02_axis_tdata[31:0],s02_axis_tvalid,m_axis_tdata[31:0],m_axis_tvalid" */;
  input aclk;
  input aresetn;
  input [1:0]sel;
  input [31:0]s00_axis_tdata;
  input s00_axis_tvalid;
  input [31:0]s01_axis_tdata;
  input s01_axis_tvalid;
  input [31:0]s02_axis_tdata;
  input s02_axis_tvalid;
  output [31:0]m_axis_tdata;
  output m_axis_tvalid;
endmodule
