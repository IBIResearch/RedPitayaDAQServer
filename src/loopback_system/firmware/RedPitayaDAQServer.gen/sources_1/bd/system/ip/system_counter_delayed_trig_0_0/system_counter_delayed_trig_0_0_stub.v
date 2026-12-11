// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:44:57 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_counter_delayed_trig_0_0/system_counter_delayed_trig_0_0_stub.v
// Design      : system_counter_delayed_trig_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "counter_delayed_trigger,Vivado 2021.2" *)
module system_counter_delayed_trig_0_0(clk, enable, trigger_arm, trigger_reset, dios, 
  adc0, adc1, source_select, trigger_presamples, reference_counter, trigger, trigger_armed, 
  last_counter)
/* synthesis syn_black_box black_box_pad_pin="clk,enable,trigger_arm,trigger_reset,dios[7:0],adc0[15:0],adc1[15:0],source_select[4:0],trigger_presamples[31:0],reference_counter[31:0],trigger,trigger_armed,last_counter[31:0]" */;
  input clk;
  input enable;
  input trigger_arm;
  input trigger_reset;
  input [7:0]dios;
  input [15:0]adc0;
  input [15:0]adc1;
  input [4:0]source_select;
  input [31:0]trigger_presamples;
  input [31:0]reference_counter;
  output trigger;
  output trigger_armed;
  output [31:0]last_counter;
endmodule
