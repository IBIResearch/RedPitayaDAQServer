// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Tue Nov 24 07:28:18 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Vivado/xc7z020/loopback_system/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/bd/iq_demod_inst_2/ip/iq_demod_inst_2_iq_mixer_axis_0_0/iq_demod_inst_2_iq_mixer_axis_0_0_sim_netlist.v
// Design      : iq_demod_inst_2_iq_mixer_axis_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "iq_demod_inst_2_iq_mixer_axis_0_0,iq_mixer_axis,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "iq_mixer_axis,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module iq_demod_inst_2_iq_mixer_axis_0_0
   (aclk,
    aresetn,
    s_axis_data_tdata,
    s_axis_data_tvalid,
    s_axis_ref_tdata,
    s_axis_ref_tvalid,
    m_axis_i_tdata,
    m_axis_i_tvalid,
    m_axis_q_tdata,
    m_axis_q_tvalid);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 aclk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF S_AXIS_DATA:S_AXIS_REF:M_AXIS_I:M_AXIS_Q, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_DATA TDATA" *) input [23:0]s_axis_data_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_DATA TVALID" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXIS_DATA, TDATA_NUM_BYTES 3, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA undef, INSERT_VIP 0" *) input s_axis_data_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_REF TDATA" *) input [31:0]s_axis_ref_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS_REF TVALID" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXIS_REF, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA undef, INSERT_VIP 0" *) input s_axis_ref_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_I TDATA" *) output [23:0]m_axis_i_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_I TVALID" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M_AXIS_I, TDATA_NUM_BYTES 3, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA undef, INSERT_VIP 0" *) output m_axis_i_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_Q TDATA" *) output [23:0]m_axis_q_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS_Q TVALID" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M_AXIS_Q, TDATA_NUM_BYTES 3, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA undef, INSERT_VIP 0" *) output m_axis_q_tvalid;

  wire aclk;
  wire aresetn;
  wire [23:0]\^m_axis_i_tdata ;
  wire [23:0]\^m_axis_q_tdata ;
  wire m_axis_q_tvalid;
  wire [23:0]s_axis_data_tdata;
  wire s_axis_data_tvalid;
  wire [31:0]s_axis_ref_tdata;

  assign m_axis_i_tdata[23] = \^m_axis_i_tdata [23];
  assign m_axis_i_tdata[22] = \^m_axis_i_tdata [23];
  assign m_axis_i_tdata[21] = \^m_axis_i_tdata [23];
  assign m_axis_i_tdata[20] = \^m_axis_i_tdata [23];
  assign m_axis_i_tdata[19] = \^m_axis_i_tdata [23];
  assign m_axis_i_tdata[18] = \^m_axis_i_tdata [23];
  assign m_axis_i_tdata[17] = \^m_axis_i_tdata [23];
  assign m_axis_i_tdata[16] = \^m_axis_i_tdata [23];
  assign m_axis_i_tdata[15:0] = \^m_axis_i_tdata [15:0];
  assign m_axis_i_tvalid = m_axis_q_tvalid;
  assign m_axis_q_tdata[23] = \^m_axis_q_tdata [23];
  assign m_axis_q_tdata[22] = \^m_axis_q_tdata [23];
  assign m_axis_q_tdata[21] = \^m_axis_q_tdata [23];
  assign m_axis_q_tdata[20] = \^m_axis_q_tdata [23];
  assign m_axis_q_tdata[19] = \^m_axis_q_tdata [23];
  assign m_axis_q_tdata[18] = \^m_axis_q_tdata [23];
  assign m_axis_q_tdata[17] = \^m_axis_q_tdata [23];
  assign m_axis_q_tdata[16] = \^m_axis_q_tdata [23];
  assign m_axis_q_tdata[15:0] = \^m_axis_q_tdata [15:0];
  iq_demod_inst_2_iq_mixer_axis_0_0_iq_mixer_axis inst
       (.aclk(aclk),
        .aresetn(aresetn),
        .m_axis_i_tdata({\^m_axis_i_tdata [23],\^m_axis_i_tdata [15:0]}),
        .m_axis_q_tdata({\^m_axis_q_tdata [23],\^m_axis_q_tdata [15:0]}),
        .m_axis_q_tvalid(m_axis_q_tvalid),
        .s_axis_data_tdata(s_axis_data_tdata[15:0]),
        .s_axis_data_tvalid(s_axis_data_tvalid),
        .s_axis_ref_tdata(s_axis_ref_tdata));
endmodule

(* ORIG_REF_NAME = "iq_mixer" *) 
module iq_demod_inst_2_iq_mixer_axis_0_0_iq_mixer
   (m_axis_i_tdata,
    m_axis_q_tdata,
    m_axis_q_tvalid,
    s_axis_data_tvalid,
    aclk,
    s_axis_ref_tdata,
    s_axis_data_tdata,
    aresetn);
  output [16:0]m_axis_i_tdata;
  output [16:0]m_axis_q_tdata;
  output m_axis_q_tvalid;
  input s_axis_data_tvalid;
  input aclk;
  input [31:0]s_axis_ref_tdata;
  input [15:0]s_axis_data_tdata;
  input aresetn;

  wire aclk;
  wire aresetn;
  wire i_rounded_n_100;
  wire i_rounded_n_101;
  wire i_rounded_n_102;
  wire i_rounded_n_103;
  wire i_rounded_n_104;
  wire i_rounded_n_105;
  wire i_rounded_n_91;
  wire i_rounded_n_92;
  wire i_rounded_n_93;
  wire i_rounded_n_94;
  wire i_rounded_n_95;
  wire i_rounded_n_96;
  wire i_rounded_n_97;
  wire i_rounded_n_98;
  wire i_rounded_n_99;
  wire [16:0]m_axis_i_tdata;
  wire [16:0]m_axis_q_tdata;
  wire m_axis_q_tvalid;
  wire mix_valid_i_1_n_0;
  wire p_0_in;
  wire q_rounded_n_100;
  wire q_rounded_n_101;
  wire q_rounded_n_102;
  wire q_rounded_n_103;
  wire q_rounded_n_104;
  wire q_rounded_n_105;
  wire q_rounded_n_91;
  wire q_rounded_n_92;
  wire q_rounded_n_93;
  wire q_rounded_n_94;
  wire q_rounded_n_95;
  wire q_rounded_n_96;
  wire q_rounded_n_97;
  wire q_rounded_n_98;
  wire q_rounded_n_99;
  wire [15:0]s_axis_data_tdata;
  wire s_axis_data_tvalid;
  wire [31:0]s_axis_ref_tdata;
  wire NLW_i_rounded_CARRYCASCOUT_UNCONNECTED;
  wire NLW_i_rounded_MULTSIGNOUT_UNCONNECTED;
  wire NLW_i_rounded_OVERFLOW_UNCONNECTED;
  wire NLW_i_rounded_PATTERNBDETECT_UNCONNECTED;
  wire NLW_i_rounded_PATTERNDETECT_UNCONNECTED;
  wire NLW_i_rounded_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_i_rounded_ACOUT_UNCONNECTED;
  wire [17:0]NLW_i_rounded_BCOUT_UNCONNECTED;
  wire [3:0]NLW_i_rounded_CARRYOUT_UNCONNECTED;
  wire [47:32]NLW_i_rounded_P_UNCONNECTED;
  wire [47:0]NLW_i_rounded_PCOUT_UNCONNECTED;
  wire NLW_q_rounded_CARRYCASCOUT_UNCONNECTED;
  wire NLW_q_rounded_MULTSIGNOUT_UNCONNECTED;
  wire NLW_q_rounded_OVERFLOW_UNCONNECTED;
  wire NLW_q_rounded_PATTERNBDETECT_UNCONNECTED;
  wire NLW_q_rounded_PATTERNDETECT_UNCONNECTED;
  wire NLW_q_rounded_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_q_rounded_ACOUT_UNCONNECTED;
  wire [17:0]NLW_q_rounded_BCOUT_UNCONNECTED;
  wire [3:0]NLW_q_rounded_CARRYOUT_UNCONNECTED;
  wire [47:32]NLW_q_rounded_P_UNCONNECTED;
  wire [47:0]NLW_q_rounded_PCOUT_UNCONNECTED;

  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(0),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    i_rounded
       (.A({s_axis_data_tdata[15],s_axis_data_tdata[15],s_axis_data_tdata[15],s_axis_data_tdata[15],s_axis_data_tdata[15],s_axis_data_tdata[15],s_axis_data_tdata[15],s_axis_data_tdata[15],s_axis_data_tdata[15],s_axis_data_tdata[15],s_axis_data_tdata[15],s_axis_data_tdata[15],s_axis_data_tdata[15],s_axis_data_tdata[15],s_axis_data_tdata}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_i_rounded_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({s_axis_ref_tdata[15],s_axis_ref_tdata[15],s_axis_ref_tdata[15:0]}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_i_rounded_BCOUT_UNCONNECTED[17:0]),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_i_rounded_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_i_rounded_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(s_axis_data_tvalid),
        .CLK(aclk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_i_rounded_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_i_rounded_OVERFLOW_UNCONNECTED),
        .P({NLW_i_rounded_P_UNCONNECTED[47:32],m_axis_i_tdata,i_rounded_n_91,i_rounded_n_92,i_rounded_n_93,i_rounded_n_94,i_rounded_n_95,i_rounded_n_96,i_rounded_n_97,i_rounded_n_98,i_rounded_n_99,i_rounded_n_100,i_rounded_n_101,i_rounded_n_102,i_rounded_n_103,i_rounded_n_104,i_rounded_n_105}),
        .PATTERNBDETECT(NLW_i_rounded_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_i_rounded_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_i_rounded_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(p_0_in),
        .UNDERFLOW(NLW_i_rounded_UNDERFLOW_UNCONNECTED));
  LUT1 #(
    .INIT(2'h1)) 
    i_rounded_i_1
       (.I0(aresetn),
        .O(p_0_in));
  LUT2 #(
    .INIT(4'h8)) 
    mix_valid_i_1
       (.I0(s_axis_data_tvalid),
        .I1(aresetn),
        .O(mix_valid_i_1_n_0));
  FDRE mix_valid_reg
       (.C(aclk),
        .CE(1'b1),
        .D(mix_valid_i_1_n_0),
        .Q(m_axis_q_tvalid),
        .R(1'b0));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(0),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    q_rounded
       (.A({s_axis_data_tdata[15],s_axis_data_tdata[15],s_axis_data_tdata[15],s_axis_data_tdata[15],s_axis_data_tdata[15],s_axis_data_tdata[15],s_axis_data_tdata[15],s_axis_data_tdata[15],s_axis_data_tdata[15],s_axis_data_tdata[15],s_axis_data_tdata[15],s_axis_data_tdata[15],s_axis_data_tdata[15],s_axis_data_tdata[15],s_axis_data_tdata}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_q_rounded_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({s_axis_ref_tdata[31],s_axis_ref_tdata[31],s_axis_ref_tdata[31:16]}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_q_rounded_BCOUT_UNCONNECTED[17:0]),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_q_rounded_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_q_rounded_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(s_axis_data_tvalid),
        .CLK(aclk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_q_rounded_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_q_rounded_OVERFLOW_UNCONNECTED),
        .P({NLW_q_rounded_P_UNCONNECTED[47:32],m_axis_q_tdata,q_rounded_n_91,q_rounded_n_92,q_rounded_n_93,q_rounded_n_94,q_rounded_n_95,q_rounded_n_96,q_rounded_n_97,q_rounded_n_98,q_rounded_n_99,q_rounded_n_100,q_rounded_n_101,q_rounded_n_102,q_rounded_n_103,q_rounded_n_104,q_rounded_n_105}),
        .PATTERNBDETECT(NLW_q_rounded_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_q_rounded_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_q_rounded_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(p_0_in),
        .UNDERFLOW(NLW_q_rounded_UNDERFLOW_UNCONNECTED));
endmodule

(* ORIG_REF_NAME = "iq_mixer_axis" *) 
module iq_demod_inst_2_iq_mixer_axis_0_0_iq_mixer_axis
   (m_axis_i_tdata,
    m_axis_q_tdata,
    m_axis_q_tvalid,
    s_axis_data_tvalid,
    aclk,
    s_axis_ref_tdata,
    s_axis_data_tdata,
    aresetn);
  output [16:0]m_axis_i_tdata;
  output [16:0]m_axis_q_tdata;
  output m_axis_q_tvalid;
  input s_axis_data_tvalid;
  input aclk;
  input [31:0]s_axis_ref_tdata;
  input [15:0]s_axis_data_tdata;
  input aresetn;

  wire aclk;
  wire aresetn;
  wire [16:0]m_axis_i_tdata;
  wire [16:0]m_axis_q_tdata;
  wire m_axis_q_tvalid;
  wire [15:0]s_axis_data_tdata;
  wire s_axis_data_tvalid;
  wire [31:0]s_axis_ref_tdata;

  iq_demod_inst_2_iq_mixer_axis_0_0_iq_mixer mixer
       (.aclk(aclk),
        .aresetn(aresetn),
        .m_axis_i_tdata(m_axis_i_tdata),
        .m_axis_q_tdata(m_axis_q_tdata),
        .m_axis_q_tvalid(m_axis_q_tvalid),
        .s_axis_data_tdata(s_axis_data_tdata),
        .s_axis_data_tvalid(s_axis_data_tvalid),
        .s_axis_ref_tdata(s_axis_ref_tdata));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
