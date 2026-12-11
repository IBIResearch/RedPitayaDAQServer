//Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
//Date        : Tue Nov 24 07:24:14 2026
//Host        : Milu running 64-bit major release  (build 9200)
//Command     : generate_target waveform_gen_inst_0_wrapper.bd
//Design      : waveform_gen_inst_0_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module waveform_gen_inst_0_wrapper
   (aclk,
    amplitude,
    aresetn,
    cfg_data,
    freq,
    m_axis_data_tvalid_1,
    phase,
    resync,
    wave);
  input aclk;
  input [15:0]amplitude;
  input aresetn;
  input [47:0]cfg_data;
  input [47:0]freq;
  output m_axis_data_tvalid_1;
  input [47:0]phase;
  input resync;
  output [15:0]wave;

  wire aclk;
  wire [15:0]amplitude;
  wire aresetn;
  wire [47:0]cfg_data;
  wire [47:0]freq;
  wire m_axis_data_tvalid_1;
  wire [47:0]phase;
  wire resync;
  wire [15:0]wave;

  waveform_gen_inst_0 waveform_gen_inst_0_i
       (.aclk(aclk),
        .amplitude(amplitude),
        .aresetn(aresetn),
        .cfg_data(cfg_data),
        .freq(freq),
        .m_axis_data_tvalid_1(m_axis_data_tvalid_1),
        .phase(phase),
        .resync(resync),
        .wave(wave));
endmodule
