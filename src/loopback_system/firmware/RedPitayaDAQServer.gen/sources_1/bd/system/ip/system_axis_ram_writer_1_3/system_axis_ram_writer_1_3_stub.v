// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:30:43 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub -rename_top system_axis_ram_writer_1_3 -prefix
//               system_axis_ram_writer_1_3_ system_axis_ram_writer_1_0_stub.v
// Design      : system_axis_ram_writer_1_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "axis_ram_writer,Vivado 2021.2" *)
module system_axis_ram_writer_1_3(aclk, aresetn, cfg_data, sts_data, 
  sts_total_data, m_axi_awid, m_axi_awaddr, m_axi_awlen, m_axi_awsize, m_axi_awburst, 
  m_axi_awcache, m_axi_awvalid, m_axi_awready, m_axi_wid, m_axi_wdata, m_axi_wstrb, 
  m_axi_wlast, m_axi_wvalid, m_axi_wready, m_axi_bvalid, m_axi_bready, s_axis_tready, 
  s_axis_tdata, s_axis_tvalid)
/* synthesis syn_black_box black_box_pad_pin="aclk,aresetn,cfg_data[31:0],sts_data[23:0],sts_total_data[63:0],m_axi_awid[5:0],m_axi_awaddr[31:0],m_axi_awlen[3:0],m_axi_awsize[2:0],m_axi_awburst[1:0],m_axi_awcache[3:0],m_axi_awvalid,m_axi_awready,m_axi_wid[5:0],m_axi_wdata[63:0],m_axi_wstrb[7:0],m_axi_wlast,m_axi_wvalid,m_axi_wready,m_axi_bvalid,m_axi_bready,s_axis_tready,s_axis_tdata[63:0],s_axis_tvalid" */;
  input aclk;
  input aresetn;
  input [31:0]cfg_data;
  output [23:0]sts_data;
  output [63:0]sts_total_data;
  output [5:0]m_axi_awid;
  output [31:0]m_axi_awaddr;
  output [3:0]m_axi_awlen;
  output [2:0]m_axi_awsize;
  output [1:0]m_axi_awburst;
  output [3:0]m_axi_awcache;
  output m_axi_awvalid;
  input m_axi_awready;
  output [5:0]m_axi_wid;
  output [63:0]m_axi_wdata;
  output [7:0]m_axi_wstrb;
  output m_axi_wlast;
  output m_axi_wvalid;
  input m_axi_wready;
  input m_axi_bvalid;
  output m_axi_bready;
  output s_axis_tready;
  input [63:0]s_axis_tdata;
  input s_axis_tvalid;
endmodule
