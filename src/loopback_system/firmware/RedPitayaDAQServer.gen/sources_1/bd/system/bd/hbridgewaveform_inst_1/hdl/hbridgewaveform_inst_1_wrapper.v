//Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
//Date        : Tue Nov 24 07:24:11 2026
//Host        : Milu running 64-bit major release  (build 9200)
//Command     : generate_target hbridgewaveform_inst_1_wrapper.bd
//Design      : hbridgewaveform_inst_1_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module hbridgewaveform_inst_1_wrapper
   (H1out,
    H2out,
    aclk,
    aresetn,
    enable_All,
    enable_H1,
    enable_H2,
    freq,
    phase,
    pulswidth,
    resync);
  output [0:0]H1out;
  output [0:0]H2out;
  input aclk;
  input aresetn;
  input enable_All;
  input enable_H1;
  input enable_H2;
  input [47:0]freq;
  input [47:0]phase;
  input [15:0]pulswidth;
  input resync;

  wire [0:0]H1out;
  wire [0:0]H2out;
  wire aclk;
  wire aresetn;
  wire enable_All;
  wire enable_H1;
  wire enable_H2;
  wire [47:0]freq;
  wire [47:0]phase;
  wire [15:0]pulswidth;
  wire resync;

  hbridgewaveform_inst_1 hbridgewaveform_inst_1_i
       (.H1out(H1out),
        .H2out(H2out),
        .aclk(aclk),
        .aresetn(aresetn),
        .enable_All(enable_All),
        .enable_H1(enable_H1),
        .enable_H2(enable_H2),
        .freq(freq),
        .phase(phase),
        .pulswidth(pulswidth),
        .resync(resync));
endmodule
