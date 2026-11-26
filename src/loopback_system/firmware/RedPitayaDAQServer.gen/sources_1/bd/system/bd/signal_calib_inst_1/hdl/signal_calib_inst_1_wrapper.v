//Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
//Date        : Tue Nov 24 07:24:14 2026
//Host        : Milu running 64-bit major release  (build 9200)
//Command     : generate_target signal_calib_inst_1_wrapper.bd
//Design      : signal_calib_inst_1_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module signal_calib_inst_1_wrapper
   (aclk,
    calib_offset,
    limit_lower,
    limit_upper,
    signal_in,
    signal_out);
  input aclk;
  input [15:0]calib_offset;
  input [15:0]limit_lower;
  input [15:0]limit_upper;
  input [18:0]signal_in;
  output [15:0]signal_out;

  wire aclk;
  wire [15:0]calib_offset;
  wire [15:0]limit_lower;
  wire [15:0]limit_upper;
  wire [18:0]signal_in;
  wire [15:0]signal_out;

  signal_calib_inst_1 signal_calib_inst_1_i
       (.aclk(aclk),
        .calib_offset(calib_offset),
        .limit_lower(limit_lower),
        .limit_upper(limit_upper),
        .signal_in(signal_in),
        .signal_out(signal_out));
endmodule
