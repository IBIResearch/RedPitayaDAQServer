// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:37:56 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_reset_manager_0_0/system_reset_manager_0_0_stub.v
// Design      : system_reset_manager_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "reset_manager,Vivado 2021.2" *)
module system_reset_manager_0_0(clk, isMaster, peripheral_aresetn, reset_cfg, 
  sata_trigger, sata_out, trigger, watchdog, instant_reset, write_to_ram_aresetn, 
  keep_alive_aresetn, xadc_aresetn, fourier_synth_aresetn_1, fourier_synth_aresetn_2, 
  pdm_aresetn, bram_aresetn, reset_sts, led, counter_trigger, ramping_cfg, ramp_state_0, 
  ramp_state_1, ramping_enable, start_ramp_down, pdm_output_on, reset_ack, alive_signal, 
  master_trigger)
/* synthesis syn_black_box black_box_pad_pin="clk,isMaster,peripheral_aresetn,reset_cfg[7:0],sata_trigger,sata_out,trigger,watchdog,instant_reset,write_to_ram_aresetn,keep_alive_aresetn,xadc_aresetn,fourier_synth_aresetn_1,fourier_synth_aresetn_2,pdm_aresetn,bram_aresetn,reset_sts[31:0],led[7:0],counter_trigger,ramping_cfg[7:0],ramp_state_0[1:0],ramp_state_1[1:0],ramping_enable[1:0],start_ramp_down[1:0],pdm_output_on[3:0],reset_ack,alive_signal,master_trigger" */;
  input clk;
  input isMaster;
  input peripheral_aresetn;
  input [7:0]reset_cfg;
  input sata_trigger;
  output sata_out;
  inout trigger;
  inout watchdog;
  inout instant_reset;
  output write_to_ram_aresetn;
  output keep_alive_aresetn;
  output xadc_aresetn;
  output fourier_synth_aresetn_1;
  output fourier_synth_aresetn_2;
  output pdm_aresetn;
  output bram_aresetn;
  output [31:0]reset_sts;
  output [7:0]led;
  input counter_trigger;
  input [7:0]ramping_cfg;
  input [1:0]ramp_state_0;
  input [1:0]ramp_state_1;
  output [1:0]ramping_enable;
  output [1:0]start_ramp_down;
  output [3:0]pdm_output_on;
  inout reset_ack;
  inout alive_signal;
  inout master_trigger;
endmodule
