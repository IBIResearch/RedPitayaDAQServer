//Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
//Date        : Tue Nov 24 07:24:10 2026
//Host        : Milu running 64-bit major release  (build 9200)
//Command     : generate_target new_waveform_gen_inst_1_wrapper.bd
//Design      : new_waveform_gen_inst_1_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module new_waveform_gen_inst_1_wrapper
   (M01_AXIS_0_tdata,
    M01_AXIS_0_tvalid,
    M_AXIS_DOUT_0_tdata,
    aclk_0,
    amplitude,
    aresetn,
    freq,
    m_axis_dout_tvalid_0,
    phase,
    resync);
  output [31:0]M01_AXIS_0_tdata;
  output [0:0]M01_AXIS_0_tvalid;
  output [15:0]M_AXIS_DOUT_0_tdata;
  input aclk_0;
  input [15:0]amplitude;
  input [0:0]aresetn;
  input [47:0]freq;
  output m_axis_dout_tvalid_0;
  input [47:0]phase;
  input [0:0]resync;

  wire [31:0]M01_AXIS_0_tdata;
  wire [0:0]M01_AXIS_0_tvalid;
  wire [15:0]M_AXIS_DOUT_0_tdata;
  wire aclk_0;
  wire [15:0]amplitude;
  wire [0:0]aresetn;
  wire [47:0]freq;
  wire m_axis_dout_tvalid_0;
  wire [47:0]phase;
  wire [0:0]resync;

  new_waveform_gen_inst_1 new_waveform_gen_inst_1_i
       (.M01_AXIS_0_tdata(M01_AXIS_0_tdata),
        .M01_AXIS_0_tvalid(M01_AXIS_0_tvalid),
        .M_AXIS_DOUT_0_tdata(M_AXIS_DOUT_0_tdata),
        .aclk_0(aclk_0),
        .amplitude(amplitude),
        .aresetn(aresetn),
        .freq(freq),
        .m_axis_dout_tvalid_0(m_axis_dout_tvalid_0),
        .phase(phase),
        .resync(resync));
endmodule
