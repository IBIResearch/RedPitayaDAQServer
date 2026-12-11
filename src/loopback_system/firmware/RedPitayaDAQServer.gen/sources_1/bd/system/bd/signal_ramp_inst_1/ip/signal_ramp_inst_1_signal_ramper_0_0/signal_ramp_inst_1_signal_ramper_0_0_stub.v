// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:37:44 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/bd/signal_ramp_inst_1/ip/signal_ramp_inst_1_signal_ramper_0_0/signal_ramp_inst_1_signal_ramper_0_0_stub.v
// Design      : signal_ramp_inst_1_signal_ramper_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "signal_ramper,Vivado 2021.2" *)
module signal_ramp_inst_1_signal_ramper_0_0(s_axis_tdata_phase, s_axis_tvalid_phase, clk, 
  aresetn, enableRamping, startRampDown, ramp, rampState)
/* synthesis syn_black_box black_box_pad_pin="s_axis_tdata_phase[47:0],s_axis_tvalid_phase,clk,aresetn,enableRamping,startRampDown,ramp[15:0],rampState[1:0]" */;
  input [47:0]s_axis_tdata_phase;
  input s_axis_tvalid_phase;
  input clk;
  input aresetn;
  input enableRamping;
  input startRampDown;
  output [15:0]ramp;
  output [1:0]rampState;
endmodule
