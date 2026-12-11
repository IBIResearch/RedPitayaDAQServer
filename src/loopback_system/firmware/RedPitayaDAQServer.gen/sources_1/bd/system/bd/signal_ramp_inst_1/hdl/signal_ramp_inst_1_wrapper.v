//Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
//Date        : Tue Nov 24 07:24:12 2026
//Host        : Milu running 64-bit major release  (build 9200)
//Command     : generate_target signal_ramp_inst_1_wrapper.bd
//Design      : signal_ramp_inst_1_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module signal_ramp_inst_1_wrapper
   (aclk,
    aresetn,
    enableRamping,
    freq,
    ramp_state,
    signal_in,
    signal_out,
    startRampDown);
  input aclk;
  input aresetn;
  input enableRamping;
  input [47:0]freq;
  output [1:0]ramp_state;
  input [18:0]signal_in;
  output [18:0]signal_out;
  input startRampDown;

  wire aclk;
  wire aresetn;
  wire enableRamping;
  wire [47:0]freq;
  wire [1:0]ramp_state;
  wire [18:0]signal_in;
  wire [18:0]signal_out;
  wire startRampDown;

  signal_ramp_inst_1 signal_ramp_inst_1_i
       (.aclk(aclk),
        .aresetn(aresetn),
        .enableRamping(enableRamping),
        .freq(freq),
        .ramp_state(ramp_state),
        .signal_in(signal_in),
        .signal_out(signal_out),
        .startRampDown(startRampDown));
endmodule
