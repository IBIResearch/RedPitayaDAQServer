//Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
//Date        : Tue Nov 24 07:24:14 2026
//Host        : Milu running 64-bit major release  (build 9200)
//Command     : generate_target waveform_gen_inst_1.bd
//Design      : waveform_gen_inst_1
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "waveform_gen_inst_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=waveform_gen_inst_1,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=7,numReposBlks=7,numNonXlnxBlks=2,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=C_/Vivado/xc7z010clg400-1/firmware/RedPitayaDAQServer.srcs/sources_1/bd/waveform_gen/waveform_gen.bd,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "waveform_gen_inst_1.hwdef" *) 
module waveform_gen_inst_1
   (aclk,
    amplitude,
    aresetn,
    cfg_data,
    freq,
    m_axis_data_tvalid_1,
    phase,
    resync,
    wave);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ACLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ACLK, ASSOCIATED_RESET aresetn, CLK_DOMAIN /clk_wiz_0_clk_out1, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.AMPLITUDE DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.AMPLITUDE, LAYERED_METADATA undef" *) input [15:0]amplitude;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.ARESETN RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.ARESETN, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input aresetn;
  input [47:0]cfg_data;
  input [47:0]freq;
  output m_axis_data_tvalid_1;
  input [47:0]phase;
  input resync;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.WAVE DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.WAVE, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value data} bitwidth {attribs {resolve_type generated dependency bitwidth format long minimum {} maximum {}} value 16} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} integer {signed {attribs {resolve_type generated dependency signed format bool minimum {} maximum {}} value TRUE}}}} DATA_WIDTH 16}" *) output [15:0]wave;

  wire [15:0]amplitude_A_channel_1_slice1_Dout;
  wire aresetn_1;
  wire [95:0]axis_variable_A_channel_1_M_AXIS_TDATA;
  wire axis_variable_A_channel_1_M_AXIS_TVALID;
  wire clk_wiz_0_clk_internal;
  wire [15:0]dds_compiler_A_channel_1_M_AXIS_DATA_TDATA;
  wire dds_compiler_A_channel_1_M_AXIS_DATA_TVALID;
  wire [47:0]dds_compiler_A_channel_1_M_AXIS_PHASE_TDATA;
  wire dds_compiler_A_channel_1_M_AXIS_PHASE_TVALID;
  wire [47:0]freq_1;
  wire [15:0]mult_gen_0_P;
  wire [47:0]phase_1;
  wire [47:0]phase_A_channel_1_slice1_Dout;
  wire resync_1;
  wire [15:0]signal_generator_0_m_axis_tdata;
  wire signal_generator_0_m_axis_tvalid;
  wire [0:0]util_vector_logic_0_Res;
  wire [0:0]util_vector_logic_1_Res;
  wire [95:0]xlconcat_A_channel_1_dout;

  assign amplitude_A_channel_1_slice1_Dout = amplitude[15:0];
  assign aresetn_1 = aresetn;
  assign clk_wiz_0_clk_internal = aclk;
  assign freq_1 = freq[47:0];
  assign m_axis_data_tvalid_1 = signal_generator_0_m_axis_tvalid;
  assign phase_1 = phase[47:0];
  assign phase_A_channel_1_slice1_Dout = cfg_data[47:0];
  assign resync_1 = resync;
  assign wave[15:0] = mult_gen_0_P;
  waveform_gen_inst_1_axis_variable_A_channel_1_0 axis_variable_A_channel_1
       (.aclk(clk_wiz_0_clk_internal),
        .aresetn(aresetn_1),
        .cfg_data(xlconcat_A_channel_1_dout),
        .m_axis_tdata(axis_variable_A_channel_1_M_AXIS_TDATA),
        .m_axis_tready(1'b1),
        .m_axis_tvalid(axis_variable_A_channel_1_M_AXIS_TVALID));
  waveform_gen_inst_1_dds_compiler_A_channel_1_0 dds_compiler_A_channel_1
       (.aclk(clk_wiz_0_clk_internal),
        .aresetn(util_vector_logic_1_Res),
        .m_axis_data_tdata(dds_compiler_A_channel_1_M_AXIS_DATA_TDATA),
        .m_axis_data_tvalid(dds_compiler_A_channel_1_M_AXIS_DATA_TVALID),
        .m_axis_phase_tdata(dds_compiler_A_channel_1_M_AXIS_PHASE_TDATA),
        .m_axis_phase_tvalid(dds_compiler_A_channel_1_M_AXIS_PHASE_TVALID),
        .s_axis_config_tdata(axis_variable_A_channel_1_M_AXIS_TDATA),
        .s_axis_config_tvalid(axis_variable_A_channel_1_M_AXIS_TVALID));
  waveform_gen_inst_1_mult_gen_0_0 mult_gen_0
       (.A(amplitude_A_channel_1_slice1_Dout),
        .B(signal_generator_0_m_axis_tdata),
        .CLK(clk_wiz_0_clk_internal),
        .P(mult_gen_0_P));
  waveform_gen_inst_1_signal_generator_0_0 signal_generator_0
       (.aresetn(aresetn_1),
        .cfg_data(phase_A_channel_1_slice1_Dout),
        .clk(clk_wiz_0_clk_internal),
        .m_axis_tdata(signal_generator_0_m_axis_tdata),
        .m_axis_tvalid(signal_generator_0_m_axis_tvalid),
        .s_axis_tdata(dds_compiler_A_channel_1_M_AXIS_DATA_TDATA),
        .s_axis_tdata_phase(dds_compiler_A_channel_1_M_AXIS_PHASE_TDATA),
        .s_axis_tvalid(dds_compiler_A_channel_1_M_AXIS_DATA_TVALID),
        .s_axis_tvalid_phase(dds_compiler_A_channel_1_M_AXIS_PHASE_TVALID));
  waveform_gen_inst_1_util_vector_logic_0_0 util_vector_logic_0
       (.Op1(resync_1),
        .Res(util_vector_logic_0_Res));
  waveform_gen_inst_1_util_vector_logic_1_0 util_vector_logic_1
       (.Op1(util_vector_logic_0_Res),
        .Op2(aresetn_1),
        .Res(util_vector_logic_1_Res));
  waveform_gen_inst_1_xlconcat_A_channel_1_0 xlconcat_A_channel_1
       (.In0(freq_1),
        .In1(phase_1),
        .dout(xlconcat_A_channel_1_dout));
endmodule
