// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:46:02 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/bd/hbridgewaveform_inst_0/ip/hbridgewaveform_inst_0_hbridge_signalgen_0_upgraded_ipi_0/hbridgewaveform_inst_0_hbridge_signalgen_0_upgraded_ipi_0_stub.v
// Design      : hbridgewaveform_inst_0_hbridge_signalgen_0_upgraded_ipi_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "hbridge_signalgen,Vivado 2021.2" *)
module hbridgewaveform_inst_0_hbridge_signalgen_0_upgraded_ipi_0(s_axis_tdata_phase, s_axis_tvalid_phase, 
  cfg_data, clk, aresetn, H1, H2)
/* synthesis syn_black_box black_box_pad_pin="s_axis_tdata_phase[47:0],s_axis_tvalid_phase,cfg_data[13:0],clk,aresetn,H1,H2" */;
  input [47:0]s_axis_tdata_phase;
  input s_axis_tvalid_phase;
  input [13:0]cfg_data;
  input clk;
  input aresetn;
  output H1;
  output H2;
endmodule
