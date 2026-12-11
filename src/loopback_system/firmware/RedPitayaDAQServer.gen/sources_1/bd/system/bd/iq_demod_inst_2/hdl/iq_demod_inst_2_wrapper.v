//Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
//Date        : Tue Nov 24 07:24:15 2026
//Host        : Milu running 64-bit major release  (build 9200)
//Command     : generate_target iq_demod_inst_2_wrapper.bd
//Design      : iq_demod_inst_2_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module iq_demod_inst_2_wrapper
   (M_AXIS_DOUT_0_tdata,
    M_AXIS_DOUT_0_tvalid,
    S_AXIS_DATA_0_tdata,
    S_AXIS_DATA_0_tvalid,
    S_AXIS_REF_0_tdata,
    S_AXIS_REF_0_tvalid,
    aclk_0,
    aresetn_0);
  output [47:0]M_AXIS_DOUT_0_tdata;
  output M_AXIS_DOUT_0_tvalid;
  input [23:0]S_AXIS_DATA_0_tdata;
  input S_AXIS_DATA_0_tvalid;
  input [31:0]S_AXIS_REF_0_tdata;
  input S_AXIS_REF_0_tvalid;
  input aclk_0;
  input aresetn_0;

  wire [47:0]M_AXIS_DOUT_0_tdata;
  wire M_AXIS_DOUT_0_tvalid;
  wire [23:0]S_AXIS_DATA_0_tdata;
  wire S_AXIS_DATA_0_tvalid;
  wire [31:0]S_AXIS_REF_0_tdata;
  wire S_AXIS_REF_0_tvalid;
  wire aclk_0;
  wire aresetn_0;

  iq_demod_inst_2 iq_demod_inst_2_i
       (.M_AXIS_DOUT_0_tdata(M_AXIS_DOUT_0_tdata),
        .M_AXIS_DOUT_0_tvalid(M_AXIS_DOUT_0_tvalid),
        .S_AXIS_DATA_0_tdata(S_AXIS_DATA_0_tdata),
        .S_AXIS_DATA_0_tvalid(S_AXIS_DATA_0_tvalid),
        .S_AXIS_REF_0_tdata(S_AXIS_REF_0_tdata),
        .S_AXIS_REF_0_tvalid(S_AXIS_REF_0_tvalid),
        .aclk_0(aclk_0),
        .aresetn_0(aresetn_0));
endmodule
