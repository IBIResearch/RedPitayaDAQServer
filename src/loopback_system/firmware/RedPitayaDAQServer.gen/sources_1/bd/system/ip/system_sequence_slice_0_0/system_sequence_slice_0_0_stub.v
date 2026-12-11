// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:39:24 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_sequence_slice_0_0/system_sequence_slice_0_0_stub.v
// Design      : system_sequence_slice_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "sequence_slice,Vivado 2021.2" *)
module system_sequence_slice_0_0(clk, aresetn, seq_data, dac_value_0, dac_value_1, 
  pdm_value_0, pdm_value_1, pdm_value_2, pdm_value_3, enable_dac, resync_dac, enable_pdm, 
  enable_dac_ramp_down)
/* synthesis syn_black_box black_box_pad_pin="clk,aresetn,seq_data[127:0],dac_value_0[15:0],dac_value_1[15:0],pdm_value_0[10:0],pdm_value_1[10:0],pdm_value_2[10:0],pdm_value_3[10:0],enable_dac[1:0],resync_dac[1:0],enable_pdm[3:0],enable_dac_ramp_down[1:0]" */;
  input clk;
  input aresetn;
  input [127:0]seq_data;
  output [15:0]dac_value_0;
  output [15:0]dac_value_1;
  output [10:0]pdm_value_0;
  output [10:0]pdm_value_1;
  output [10:0]pdm_value_2;
  output [10:0]pdm_value_3;
  output [1:0]enable_dac;
  output [1:0]resync_dac;
  output [3:0]enable_pdm;
  output [1:0]enable_dac_ramp_down;
endmodule
