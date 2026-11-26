// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Tue Nov 24 07:28:30 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Vivado/xc7z020/loopback_system/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/bd/new_waveform_gen_inst_8/ip/new_waveform_gen_inst_8_Amp_phase_G_0_0/new_waveform_gen_inst_8_Amp_phase_G_0_0_stub.v
// Design      : new_waveform_gen_inst_8_Amp_phase_G_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "Amp_phase_G,Vivado 2021.2" *)
module new_waveform_gen_inst_8_Amp_phase_G_0_0(clk, aresetn, phase, amplitude, G)
/* synthesis syn_black_box black_box_pad_pin="clk,aresetn,phase[15:0],amplitude[15:0],G[31:0]" */;
  input clk;
  input aresetn;
  input [15:0]phase;
  input [15:0]amplitude;
  output [31:0]G;
endmodule
