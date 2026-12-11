// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Tue Nov 24 07:28:14 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Vivado/xc7z020/loopback_system/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_iq_result_hold_0_2/system_iq_result_hold_0_2_stub.v
// Design      : system_iq_result_hold_0_2
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "iq_result_hold,Vivado 2021.2" *)
module system_iq_result_hold_0_2(aclk, aresetn, s_axis_tdata, s_axis_tvalid, 
  sts_data)
/* synthesis syn_black_box black_box_pad_pin="aclk,aresetn,s_axis_tdata[47:0],s_axis_tvalid,sts_data[95:0]" */;
  input aclk;
  input aresetn;
  input [47:0]s_axis_tdata;
  input s_axis_tvalid;
  output [95:0]sts_data;
endmodule
