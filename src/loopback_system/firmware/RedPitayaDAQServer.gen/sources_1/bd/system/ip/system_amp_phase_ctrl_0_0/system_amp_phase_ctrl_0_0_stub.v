// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Tue Nov 24 07:28:19 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Vivado/xc7z020/loopback_system/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_amp_phase_ctrl_0_0/system_amp_phase_ctrl_0_0_stub.v
// Design      : system_amp_phase_ctrl_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "amp_phase_ctrl,Vivado 2021.2" *)
module system_amp_phase_ctrl_0_0(clk, aresetn, amp_set, phase_set, ctrl_cfg, 
  target_cfg, amp_out, phase_out, corr_amp_dbg, corr_phase_dbg, update_count, meas_sts)
/* synthesis syn_black_box black_box_pad_pin="clk,aresetn,amp_set[15:0],phase_set[47:0],ctrl_cfg[47:0],target_cfg[47:0],amp_out[15:0],phase_out[47:0],corr_amp_dbg[15:0],corr_phase_dbg[21:0],update_count[31:0],meas_sts[95:0]" */;
  input clk;
  input aresetn;
  input [15:0]amp_set;
  input [47:0]phase_set;
  input [47:0]ctrl_cfg;
  input [47:0]target_cfg;
  output [15:0]amp_out;
  output [47:0]phase_out;
  output [15:0]corr_amp_dbg;
  output [21:0]corr_phase_dbg;
  output [31:0]update_count;
  input [95:0]meas_sts;
endmodule
