// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:45:35 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/bd/signal_ramp_inst_0/ip/signal_ramp_inst_0_axis_variable_0_0/signal_ramp_inst_0_axis_variable_0_0_sim_netlist.v
// Design      : signal_ramp_inst_0_axis_variable_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "signal_ramp_inst_0_axis_variable_0_0,axis_variable,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "package_project" *) 
(* X_CORE_INFO = "axis_variable,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module signal_ramp_inst_0_axis_variable_0_0
   (aclk,
    aresetn,
    cfg_data,
    m_axis_tready,
    m_axis_tdata,
    m_axis_tvalid);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 aclk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF M_AXIS, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input aresetn;
  input [47:0]cfg_data;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS TREADY" *) input m_axis_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS TDATA" *) output [47:0]m_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS TVALID" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M_AXIS, TDATA_NUM_BYTES 6, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA undef, INSERT_VIP 0" *) output m_axis_tvalid;

  wire aclk;
  wire aresetn;
  wire [47:0]cfg_data;
  wire [47:0]m_axis_tdata;
  wire m_axis_tready;
  wire m_axis_tvalid;

  signal_ramp_inst_0_axis_variable_0_0_axis_variable inst
       (.aclk(aclk),
        .aresetn(aresetn),
        .cfg_data(cfg_data),
        .m_axis_tdata(m_axis_tdata),
        .m_axis_tready(m_axis_tready),
        .m_axis_tvalid(m_axis_tvalid));
endmodule

(* ORIG_REF_NAME = "axis_variable" *) 
module signal_ramp_inst_0_axis_variable_0_0_axis_variable
   (m_axis_tdata,
    m_axis_tvalid,
    cfg_data,
    aclk,
    aresetn,
    m_axis_tready);
  output [47:0]m_axis_tdata;
  output m_axis_tvalid;
  input [47:0]cfg_data;
  input aclk;
  input aresetn;
  input m_axis_tready;

  wire aclk;
  wire aresetn;
  wire [47:0]cfg_data;
  wire int_tvalid_reg_i_10_n_0;
  wire int_tvalid_reg_i_11_n_0;
  wire int_tvalid_reg_i_12_n_0;
  wire int_tvalid_reg_i_14_n_0;
  wire int_tvalid_reg_i_15_n_0;
  wire int_tvalid_reg_i_16_n_0;
  wire int_tvalid_reg_i_17_n_0;
  wire int_tvalid_reg_i_18_n_0;
  wire int_tvalid_reg_i_19_n_0;
  wire int_tvalid_reg_i_1_n_0;
  wire int_tvalid_reg_i_20_n_0;
  wire int_tvalid_reg_i_21_n_0;
  wire int_tvalid_reg_i_4_n_0;
  wire int_tvalid_reg_i_5_n_0;
  wire int_tvalid_reg_i_6_n_0;
  wire int_tvalid_reg_i_7_n_0;
  wire int_tvalid_reg_i_9_n_0;
  wire int_tvalid_reg_reg_i_13_n_0;
  wire int_tvalid_reg_reg_i_13_n_1;
  wire int_tvalid_reg_reg_i_13_n_2;
  wire int_tvalid_reg_reg_i_13_n_3;
  wire int_tvalid_reg_reg_i_2_n_0;
  wire int_tvalid_reg_reg_i_2_n_1;
  wire int_tvalid_reg_reg_i_2_n_2;
  wire int_tvalid_reg_reg_i_2_n_3;
  wire int_tvalid_reg_reg_i_3_n_0;
  wire int_tvalid_reg_reg_i_3_n_1;
  wire int_tvalid_reg_reg_i_3_n_2;
  wire int_tvalid_reg_reg_i_3_n_3;
  wire int_tvalid_reg_reg_i_8_n_0;
  wire int_tvalid_reg_reg_i_8_n_1;
  wire int_tvalid_reg_reg_i_8_n_2;
  wire int_tvalid_reg_reg_i_8_n_3;
  wire [47:0]m_axis_tdata;
  wire m_axis_tready;
  wire m_axis_tvalid;
  wire p_0_in;
  wire [3:0]NLW_int_tvalid_reg_reg_i_13_O_UNCONNECTED;
  wire [3:0]NLW_int_tvalid_reg_reg_i_2_O_UNCONNECTED;
  wire [3:0]NLW_int_tvalid_reg_reg_i_3_O_UNCONNECTED;
  wire [3:0]NLW_int_tvalid_reg_reg_i_8_O_UNCONNECTED;

  LUT1 #(
    .INIT(2'h1)) 
    \int_tdata_reg[47]_i_1 
       (.I0(aresetn),
        .O(p_0_in));
  FDRE \int_tdata_reg_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[0]),
        .Q(m_axis_tdata[0]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[10] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[10]),
        .Q(m_axis_tdata[10]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[11] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[11]),
        .Q(m_axis_tdata[11]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[12] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[12]),
        .Q(m_axis_tdata[12]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[13]),
        .Q(m_axis_tdata[13]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[14]),
        .Q(m_axis_tdata[14]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[15]),
        .Q(m_axis_tdata[15]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[16] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[16]),
        .Q(m_axis_tdata[16]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[17] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[17]),
        .Q(m_axis_tdata[17]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[18] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[18]),
        .Q(m_axis_tdata[18]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[19] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[19]),
        .Q(m_axis_tdata[19]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[1]),
        .Q(m_axis_tdata[1]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[20] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[20]),
        .Q(m_axis_tdata[20]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[21] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[21]),
        .Q(m_axis_tdata[21]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[22] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[22]),
        .Q(m_axis_tdata[22]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[23] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[23]),
        .Q(m_axis_tdata[23]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[24] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[24]),
        .Q(m_axis_tdata[24]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[25] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[25]),
        .Q(m_axis_tdata[25]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[26] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[26]),
        .Q(m_axis_tdata[26]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[27] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[27]),
        .Q(m_axis_tdata[27]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[28] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[28]),
        .Q(m_axis_tdata[28]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[29] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[29]),
        .Q(m_axis_tdata[29]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[2]),
        .Q(m_axis_tdata[2]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[30] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[30]),
        .Q(m_axis_tdata[30]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[31] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[31]),
        .Q(m_axis_tdata[31]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[32] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[32]),
        .Q(m_axis_tdata[32]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[33] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[33]),
        .Q(m_axis_tdata[33]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[34] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[34]),
        .Q(m_axis_tdata[34]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[35] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[35]),
        .Q(m_axis_tdata[35]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[36] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[36]),
        .Q(m_axis_tdata[36]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[37] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[37]),
        .Q(m_axis_tdata[37]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[38] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[38]),
        .Q(m_axis_tdata[38]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[39] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[39]),
        .Q(m_axis_tdata[39]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[3] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[3]),
        .Q(m_axis_tdata[3]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[40] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[40]),
        .Q(m_axis_tdata[40]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[41] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[41]),
        .Q(m_axis_tdata[41]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[42] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[42]),
        .Q(m_axis_tdata[42]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[43] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[43]),
        .Q(m_axis_tdata[43]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[44] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[44]),
        .Q(m_axis_tdata[44]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[45] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[45]),
        .Q(m_axis_tdata[45]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[46] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[46]),
        .Q(m_axis_tdata[46]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[47] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[47]),
        .Q(m_axis_tdata[47]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[4] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[4]),
        .Q(m_axis_tdata[4]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[5] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[5]),
        .Q(m_axis_tdata[5]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[6] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[6]),
        .Q(m_axis_tdata[6]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[7] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[7]),
        .Q(m_axis_tdata[7]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[8] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[8]),
        .Q(m_axis_tdata[8]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[9] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[9]),
        .Q(m_axis_tdata[9]),
        .R(p_0_in));
  LUT4 #(
    .INIT(16'h0C88)) 
    int_tvalid_reg_i_1
       (.I0(int_tvalid_reg_reg_i_2_n_0),
        .I1(aresetn),
        .I2(m_axis_tready),
        .I3(m_axis_tvalid),
        .O(int_tvalid_reg_i_1_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    int_tvalid_reg_i_10
       (.I0(m_axis_tdata[30]),
        .I1(cfg_data[30]),
        .I2(cfg_data[32]),
        .I3(m_axis_tdata[32]),
        .I4(cfg_data[31]),
        .I5(m_axis_tdata[31]),
        .O(int_tvalid_reg_i_10_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    int_tvalid_reg_i_11
       (.I0(m_axis_tdata[27]),
        .I1(cfg_data[27]),
        .I2(cfg_data[29]),
        .I3(m_axis_tdata[29]),
        .I4(cfg_data[28]),
        .I5(m_axis_tdata[28]),
        .O(int_tvalid_reg_i_11_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    int_tvalid_reg_i_12
       (.I0(m_axis_tdata[24]),
        .I1(cfg_data[24]),
        .I2(cfg_data[26]),
        .I3(m_axis_tdata[26]),
        .I4(cfg_data[25]),
        .I5(m_axis_tdata[25]),
        .O(int_tvalid_reg_i_12_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    int_tvalid_reg_i_14
       (.I0(m_axis_tdata[21]),
        .I1(cfg_data[21]),
        .I2(cfg_data[23]),
        .I3(m_axis_tdata[23]),
        .I4(cfg_data[22]),
        .I5(m_axis_tdata[22]),
        .O(int_tvalid_reg_i_14_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    int_tvalid_reg_i_15
       (.I0(m_axis_tdata[18]),
        .I1(cfg_data[18]),
        .I2(cfg_data[20]),
        .I3(m_axis_tdata[20]),
        .I4(cfg_data[19]),
        .I5(m_axis_tdata[19]),
        .O(int_tvalid_reg_i_15_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    int_tvalid_reg_i_16
       (.I0(m_axis_tdata[15]),
        .I1(cfg_data[15]),
        .I2(cfg_data[17]),
        .I3(m_axis_tdata[17]),
        .I4(cfg_data[16]),
        .I5(m_axis_tdata[16]),
        .O(int_tvalid_reg_i_16_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    int_tvalid_reg_i_17
       (.I0(m_axis_tdata[12]),
        .I1(cfg_data[12]),
        .I2(cfg_data[14]),
        .I3(m_axis_tdata[14]),
        .I4(cfg_data[13]),
        .I5(m_axis_tdata[13]),
        .O(int_tvalid_reg_i_17_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    int_tvalid_reg_i_18
       (.I0(m_axis_tdata[9]),
        .I1(cfg_data[9]),
        .I2(cfg_data[11]),
        .I3(m_axis_tdata[11]),
        .I4(cfg_data[10]),
        .I5(m_axis_tdata[10]),
        .O(int_tvalid_reg_i_18_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    int_tvalid_reg_i_19
       (.I0(m_axis_tdata[6]),
        .I1(cfg_data[6]),
        .I2(cfg_data[8]),
        .I3(m_axis_tdata[8]),
        .I4(cfg_data[7]),
        .I5(m_axis_tdata[7]),
        .O(int_tvalid_reg_i_19_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    int_tvalid_reg_i_20
       (.I0(m_axis_tdata[3]),
        .I1(cfg_data[3]),
        .I2(cfg_data[5]),
        .I3(m_axis_tdata[5]),
        .I4(cfg_data[4]),
        .I5(m_axis_tdata[4]),
        .O(int_tvalid_reg_i_20_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    int_tvalid_reg_i_21
       (.I0(m_axis_tdata[0]),
        .I1(cfg_data[0]),
        .I2(cfg_data[2]),
        .I3(m_axis_tdata[2]),
        .I4(cfg_data[1]),
        .I5(m_axis_tdata[1]),
        .O(int_tvalid_reg_i_21_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    int_tvalid_reg_i_4
       (.I0(m_axis_tdata[45]),
        .I1(cfg_data[45]),
        .I2(cfg_data[47]),
        .I3(m_axis_tdata[47]),
        .I4(cfg_data[46]),
        .I5(m_axis_tdata[46]),
        .O(int_tvalid_reg_i_4_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    int_tvalid_reg_i_5
       (.I0(m_axis_tdata[42]),
        .I1(cfg_data[42]),
        .I2(cfg_data[44]),
        .I3(m_axis_tdata[44]),
        .I4(cfg_data[43]),
        .I5(m_axis_tdata[43]),
        .O(int_tvalid_reg_i_5_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    int_tvalid_reg_i_6
       (.I0(m_axis_tdata[39]),
        .I1(cfg_data[39]),
        .I2(cfg_data[41]),
        .I3(m_axis_tdata[41]),
        .I4(cfg_data[40]),
        .I5(m_axis_tdata[40]),
        .O(int_tvalid_reg_i_6_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    int_tvalid_reg_i_7
       (.I0(m_axis_tdata[36]),
        .I1(cfg_data[36]),
        .I2(cfg_data[38]),
        .I3(m_axis_tdata[38]),
        .I4(cfg_data[37]),
        .I5(m_axis_tdata[37]),
        .O(int_tvalid_reg_i_7_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    int_tvalid_reg_i_9
       (.I0(m_axis_tdata[33]),
        .I1(cfg_data[33]),
        .I2(cfg_data[35]),
        .I3(m_axis_tdata[35]),
        .I4(cfg_data[34]),
        .I5(m_axis_tdata[34]),
        .O(int_tvalid_reg_i_9_n_0));
  FDRE int_tvalid_reg_reg
       (.C(aclk),
        .CE(1'b1),
        .D(int_tvalid_reg_i_1_n_0),
        .Q(m_axis_tvalid),
        .R(1'b0));
  CARRY4 int_tvalid_reg_reg_i_13
       (.CI(1'b0),
        .CO({int_tvalid_reg_reg_i_13_n_0,int_tvalid_reg_reg_i_13_n_1,int_tvalid_reg_reg_i_13_n_2,int_tvalid_reg_reg_i_13_n_3}),
        .CYINIT(1'b0),
        .DI({1'b1,1'b1,1'b1,1'b1}),
        .O(NLW_int_tvalid_reg_reg_i_13_O_UNCONNECTED[3:0]),
        .S({int_tvalid_reg_i_18_n_0,int_tvalid_reg_i_19_n_0,int_tvalid_reg_i_20_n_0,int_tvalid_reg_i_21_n_0}));
  CARRY4 int_tvalid_reg_reg_i_2
       (.CI(int_tvalid_reg_reg_i_3_n_0),
        .CO({int_tvalid_reg_reg_i_2_n_0,int_tvalid_reg_reg_i_2_n_1,int_tvalid_reg_reg_i_2_n_2,int_tvalid_reg_reg_i_2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b1,1'b1,1'b1,1'b1}),
        .O(NLW_int_tvalid_reg_reg_i_2_O_UNCONNECTED[3:0]),
        .S({int_tvalid_reg_i_4_n_0,int_tvalid_reg_i_5_n_0,int_tvalid_reg_i_6_n_0,int_tvalid_reg_i_7_n_0}));
  CARRY4 int_tvalid_reg_reg_i_3
       (.CI(int_tvalid_reg_reg_i_8_n_0),
        .CO({int_tvalid_reg_reg_i_3_n_0,int_tvalid_reg_reg_i_3_n_1,int_tvalid_reg_reg_i_3_n_2,int_tvalid_reg_reg_i_3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b1,1'b1,1'b1,1'b1}),
        .O(NLW_int_tvalid_reg_reg_i_3_O_UNCONNECTED[3:0]),
        .S({int_tvalid_reg_i_9_n_0,int_tvalid_reg_i_10_n_0,int_tvalid_reg_i_11_n_0,int_tvalid_reg_i_12_n_0}));
  CARRY4 int_tvalid_reg_reg_i_8
       (.CI(int_tvalid_reg_reg_i_13_n_0),
        .CO({int_tvalid_reg_reg_i_8_n_0,int_tvalid_reg_reg_i_8_n_1,int_tvalid_reg_reg_i_8_n_2,int_tvalid_reg_reg_i_8_n_3}),
        .CYINIT(1'b0),
        .DI({1'b1,1'b1,1'b1,1'b1}),
        .O(NLW_int_tvalid_reg_reg_i_8_O_UNCONNECTED[3:0]),
        .S({int_tvalid_reg_i_14_n_0,int_tvalid_reg_i_15_n_0,int_tvalid_reg_i_16_n_0,int_tvalid_reg_i_17_n_0}));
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
