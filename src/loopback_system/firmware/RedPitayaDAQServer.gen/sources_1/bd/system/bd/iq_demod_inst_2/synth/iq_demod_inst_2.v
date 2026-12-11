//Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
//Date        : Tue Nov 24 07:24:15 2026
//Host        : Milu running 64-bit major release  (build 9200)
//Command     : generate_target iq_demod_inst_2.bd
//Design      : iq_demod_inst_2
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "iq_demod_inst_2,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=iq_demod_inst_2,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=5,numReposBlks=5,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=1,numPkgbdBlks=0,bdsource=C_/Vivado/xc7z020/loopback_system/firmware/RedPitayaDAQServer.srcs/sources_1/bd/iq_demod/iq_demod.bd,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "iq_demod_inst_2.hwdef" *) 
module iq_demod_inst_2
   (M_AXIS_DOUT_0_tdata,
    M_AXIS_DOUT_0_tvalid,
    S_AXIS_DATA_0_tdata,
    S_AXIS_DATA_0_tvalid,
    S_AXIS_REF_0_tdata,
    S_AXIS_REF_0_tvalid,
    aclk_0,
    aresetn_0);
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_DOUT_0 TDATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M_AXIS_DOUT_0, CLK_DOMAIN /clk_wiz_0_clk_out1, FREQ_HZ 125000000, HAS_TKEEP 0, HAS_TLAST 0, HAS_TREADY 0, HAS_TSTRB 0, INSERT_VIP 0, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {TDATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 48} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} struct {field_real {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value real} enabled {attribs {resolve_type generated dependency polar_mag_enabled format bool minimum {} maximum {}} value true} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency polar_mag_width format long minimum {} maximum {}} value 24} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type generated dependency polar_mag_fractwidth format long minimum {} maximum {}} value 22} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}} field_phase {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value phase} enabled {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency polar_phase_width format long minimum {} maximum {}} value 24} bitoffset {attribs {resolve_type generated dependency polar_phase_offset format long minimum {} maximum {}} value 24} real {fixed {fractwidth {attribs {resolve_type generated dependency polar_phase_fractwidth format long minimum {} maximum {}} value 21} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}}} TDATA_WIDTH 48 TUSER {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} struct {field_cartesian_tuser {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value cartesian_tuser} enabled {attribs {resolve_type generated dependency cart_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency cart_width format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} integer {signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}} field_phase_tuser {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value phase_tuser} enabled {attribs {resolve_type generated dependency phase_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency phase_width format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency phase_offset format long minimum {} maximum {}} value 0} integer {signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}}}}} TUSER_WIDTH 0}, PHASE 0.0, TDATA_NUM_BYTES 6, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) output [47:0]M_AXIS_DOUT_0_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_DOUT_0 TVALID" *) output M_AXIS_DOUT_0_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_DATA_0 TDATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXIS_DATA_0, CLK_DOMAIN /clk_wiz_0_clk_out1, FREQ_HZ 125000000, HAS_TKEEP 0, HAS_TLAST 0, HAS_TREADY 0, HAS_TSTRB 0, INSERT_VIP 0, LAYERED_METADATA undef, PHASE 0.0, TDATA_NUM_BYTES 3, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) input [23:0]S_AXIS_DATA_0_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_DATA_0 TVALID" *) input S_AXIS_DATA_0_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_REF_0 TDATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXIS_REF_0, CLK_DOMAIN /clk_wiz_0_clk_out1, FREQ_HZ 125000000, HAS_TKEEP 0, HAS_TLAST 0, HAS_TREADY 0, HAS_TSTRB 0, INSERT_VIP 0, LAYERED_METADATA undef, PHASE 0.0, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) input [31:0]S_AXIS_REF_0_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_REF_0 TVALID" *) input S_AXIS_REF_0_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ACLK_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ACLK_0, ASSOCIATED_BUSIF M_AXIS_DOUT_0:S_AXIS_DATA_0:S_AXIS_REF_0, ASSOCIATED_RESET aresetn_0, CLK_DOMAIN /clk_wiz_0_clk_out1, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input aclk_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.ARESETN_0 RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.ARESETN_0, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input aresetn_0;

  wire [23:0]S_AXIS_DATA_0_1_TDATA;
  wire S_AXIS_DATA_0_1_TVALID;
  wire [31:0]S_AXIS_REF_0_1_TDATA;
  wire S_AXIS_REF_0_1_TVALID;
  wire aclk_0_1;
  wire aresetn_0_1;
  wire [47:0]axis_combiner_0_M_AXIS_TDATA;
  wire axis_combiner_0_M_AXIS_TVALID;
  wire [23:0]cic_compiler_1_M_AXIS_DATA_TDATA;
  wire cic_compiler_1_M_AXIS_DATA_TVALID;
  wire [23:0]cic_compiler_2_M_AXIS_DATA_TDATA;
  wire cic_compiler_2_M_AXIS_DATA_TVALID;
  wire [47:0]cordic_0_M_AXIS_DOUT_TDATA;
  wire cordic_0_M_AXIS_DOUT_TVALID;
  wire [23:0]iq_mixer_axis_0_M_AXIS_I_TDATA;
  wire iq_mixer_axis_0_M_AXIS_I_TVALID;
  wire [23:0]iq_mixer_axis_0_M_AXIS_Q_TDATA;
  wire iq_mixer_axis_0_M_AXIS_Q_TVALID;

  assign M_AXIS_DOUT_0_tdata[47:0] = cordic_0_M_AXIS_DOUT_TDATA;
  assign M_AXIS_DOUT_0_tvalid = cordic_0_M_AXIS_DOUT_TVALID;
  assign S_AXIS_DATA_0_1_TDATA = S_AXIS_DATA_0_tdata[23:0];
  assign S_AXIS_DATA_0_1_TVALID = S_AXIS_DATA_0_tvalid;
  assign S_AXIS_REF_0_1_TDATA = S_AXIS_REF_0_tdata[31:0];
  assign S_AXIS_REF_0_1_TVALID = S_AXIS_REF_0_tvalid;
  assign aclk_0_1 = aclk_0;
  assign aresetn_0_1 = aresetn_0;
  iq_demod_inst_2_axis_combiner_0_0 axis_combiner_0
       (.aclk(aclk_0_1),
        .aresetn(aresetn_0_1),
        .m_axis_tdata(axis_combiner_0_M_AXIS_TDATA),
        .m_axis_tready(1'b1),
        .m_axis_tvalid(axis_combiner_0_M_AXIS_TVALID),
        .s_axis_tdata({cic_compiler_2_M_AXIS_DATA_TDATA,cic_compiler_1_M_AXIS_DATA_TDATA}),
        .s_axis_tvalid({cic_compiler_2_M_AXIS_DATA_TVALID,cic_compiler_1_M_AXIS_DATA_TVALID}));
  iq_demod_inst_2_cic_compiler_1_0 cic_compiler_1
       (.aclk(aclk_0_1),
        .aresetn(aresetn_0_1),
        .m_axis_data_tdata(cic_compiler_1_M_AXIS_DATA_TDATA),
        .m_axis_data_tvalid(cic_compiler_1_M_AXIS_DATA_TVALID),
        .s_axis_data_tdata(iq_mixer_axis_0_M_AXIS_I_TDATA),
        .s_axis_data_tvalid(iq_mixer_axis_0_M_AXIS_I_TVALID));
  iq_demod_inst_2_cic_compiler_2_0 cic_compiler_2
       (.aclk(aclk_0_1),
        .aresetn(aresetn_0_1),
        .m_axis_data_tdata(cic_compiler_2_M_AXIS_DATA_TDATA),
        .m_axis_data_tvalid(cic_compiler_2_M_AXIS_DATA_TVALID),
        .s_axis_data_tdata(iq_mixer_axis_0_M_AXIS_Q_TDATA),
        .s_axis_data_tvalid(iq_mixer_axis_0_M_AXIS_Q_TVALID));
  iq_demod_inst_2_cordic_0_0 cordic_0
       (.aclk(aclk_0_1),
        .aresetn(aresetn_0_1),
        .m_axis_dout_tdata(cordic_0_M_AXIS_DOUT_TDATA),
        .m_axis_dout_tvalid(cordic_0_M_AXIS_DOUT_TVALID),
        .s_axis_cartesian_tdata(axis_combiner_0_M_AXIS_TDATA),
        .s_axis_cartesian_tvalid(axis_combiner_0_M_AXIS_TVALID));
  iq_demod_inst_2_iq_mixer_axis_0_0 iq_mixer_axis_0
       (.aclk(aclk_0_1),
        .aresetn(aresetn_0_1),
        .m_axis_i_tdata(iq_mixer_axis_0_M_AXIS_I_TDATA),
        .m_axis_i_tvalid(iq_mixer_axis_0_M_AXIS_I_TVALID),
        .m_axis_q_tdata(iq_mixer_axis_0_M_AXIS_Q_TDATA),
        .m_axis_q_tvalid(iq_mixer_axis_0_M_AXIS_Q_TVALID),
        .s_axis_data_tdata(S_AXIS_DATA_0_1_TDATA),
        .s_axis_data_tvalid(S_AXIS_DATA_0_1_TVALID),
        .s_axis_ref_tdata(S_AXIS_REF_0_1_TDATA),
        .s_axis_ref_tvalid(S_AXIS_REF_0_1_TVALID));
endmodule
