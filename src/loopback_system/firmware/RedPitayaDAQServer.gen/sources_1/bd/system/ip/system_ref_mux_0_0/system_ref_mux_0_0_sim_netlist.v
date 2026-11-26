// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Tue Nov 24 07:28:12 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Vivado/xc7z020/loopback_system/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_ref_mux_0_0/system_ref_mux_0_0_sim_netlist.v
// Design      : system_ref_mux_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "system_ref_mux_0_0,ref_mux,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "ref_mux,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module system_ref_mux_0_0
   (aclk,
    aresetn,
    sel,
    s00_axis_tdata,
    s00_axis_tvalid,
    s01_axis_tdata,
    s01_axis_tvalid,
    s02_axis_tdata,
    s02_axis_tvalid,
    m_axis_tdata,
    m_axis_tvalid);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 aclk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF s00_axis:s01_axis:s02_axis:m_axis, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input aresetn;
  input [1:0]sel;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s00_axis TDATA" *) input [31:0]s00_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s00_axis TVALID" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s00_axis, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA undef, INSERT_VIP 0" *) input s00_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s01_axis TDATA" *) input [31:0]s01_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s01_axis TVALID" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s01_axis, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA undef, INSERT_VIP 0" *) input s01_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s02_axis TDATA" *) input [31:0]s02_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s02_axis TVALID" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s02_axis, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA undef, INSERT_VIP 0" *) input s02_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TDATA" *) output [31:0]m_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TVALID" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME m_axis, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA undef, INSERT_VIP 0" *) output m_axis_tvalid;

  wire aclk;
  wire aresetn;
  wire [31:0]m_axis_tdata;
  wire m_axis_tvalid;
  wire [31:0]s00_axis_tdata;
  wire s00_axis_tvalid;
  wire [31:0]s01_axis_tdata;
  wire s01_axis_tvalid;
  wire [31:0]s02_axis_tdata;
  wire s02_axis_tvalid;
  wire [1:0]sel;

  system_ref_mux_0_0_ref_mux inst
       (.aclk(aclk),
        .aresetn(aresetn),
        .m_axis_tdata(m_axis_tdata),
        .m_axis_tvalid(m_axis_tvalid),
        .s00_axis_tdata(s00_axis_tdata),
        .s00_axis_tvalid(s00_axis_tvalid),
        .s01_axis_tdata(s01_axis_tdata),
        .s01_axis_tvalid(s01_axis_tvalid),
        .s02_axis_tdata(s02_axis_tdata),
        .s02_axis_tvalid(s02_axis_tvalid),
        .sel(sel));
endmodule

(* ORIG_REF_NAME = "ref_mux" *) 
module system_ref_mux_0_0_ref_mux
   (m_axis_tdata,
    m_axis_tvalid,
    sel,
    aclk,
    s01_axis_tvalid,
    s02_axis_tvalid,
    s00_axis_tvalid,
    s01_axis_tdata,
    s02_axis_tdata,
    s00_axis_tdata,
    aresetn);
  output [31:0]m_axis_tdata;
  output m_axis_tvalid;
  input [1:0]sel;
  input aclk;
  input s01_axis_tvalid;
  input s02_axis_tvalid;
  input s00_axis_tvalid;
  input [31:0]s01_axis_tdata;
  input [31:0]s02_axis_tdata;
  input [31:0]s00_axis_tdata;
  input aresetn;

  wire aclk;
  wire aresetn;
  wire [31:0]m_axis_tdata;
  wire m_axis_tvalid;
  wire m_axis_tvalid__0_n_0;
  wire p_0_in;
  wire [31:0]p_1_in;
  wire [31:0]s00_axis_tdata;
  wire s00_axis_tvalid;
  wire [31:0]s01_axis_tdata;
  wire s01_axis_tvalid;
  wire [31:0]s02_axis_tdata;
  wire s02_axis_tvalid;
  wire [1:0]sel;
  wire [1:0]sel_r;

  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[0]_i_1 
       (.I0(s01_axis_tdata[0]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[0]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[0]),
        .O(p_1_in[0]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[10]_i_1 
       (.I0(s01_axis_tdata[10]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[10]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[10]),
        .O(p_1_in[10]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[11]_i_1 
       (.I0(s01_axis_tdata[11]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[11]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[11]),
        .O(p_1_in[11]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[12]_i_1 
       (.I0(s01_axis_tdata[12]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[12]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[12]),
        .O(p_1_in[12]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[13]_i_1 
       (.I0(s01_axis_tdata[13]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[13]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[13]),
        .O(p_1_in[13]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[14]_i_1 
       (.I0(s01_axis_tdata[14]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[14]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[14]),
        .O(p_1_in[14]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[15]_i_1 
       (.I0(s01_axis_tdata[15]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[15]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[15]),
        .O(p_1_in[15]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[16]_i_1 
       (.I0(s01_axis_tdata[16]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[16]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[16]),
        .O(p_1_in[16]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[17]_i_1 
       (.I0(s01_axis_tdata[17]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[17]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[17]),
        .O(p_1_in[17]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[18]_i_1 
       (.I0(s01_axis_tdata[18]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[18]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[18]),
        .O(p_1_in[18]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[19]_i_1 
       (.I0(s01_axis_tdata[19]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[19]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[19]),
        .O(p_1_in[19]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[1]_i_1 
       (.I0(s01_axis_tdata[1]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[1]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[1]),
        .O(p_1_in[1]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[20]_i_1 
       (.I0(s01_axis_tdata[20]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[20]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[20]),
        .O(p_1_in[20]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[21]_i_1 
       (.I0(s01_axis_tdata[21]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[21]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[21]),
        .O(p_1_in[21]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[22]_i_1 
       (.I0(s01_axis_tdata[22]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[22]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[22]),
        .O(p_1_in[22]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[23]_i_1 
       (.I0(s01_axis_tdata[23]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[23]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[23]),
        .O(p_1_in[23]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[24]_i_1 
       (.I0(s01_axis_tdata[24]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[24]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[24]),
        .O(p_1_in[24]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[25]_i_1 
       (.I0(s01_axis_tdata[25]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[25]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[25]),
        .O(p_1_in[25]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[26]_i_1 
       (.I0(s01_axis_tdata[26]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[26]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[26]),
        .O(p_1_in[26]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[27]_i_1 
       (.I0(s01_axis_tdata[27]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[27]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[27]),
        .O(p_1_in[27]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[28]_i_1 
       (.I0(s01_axis_tdata[28]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[28]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[28]),
        .O(p_1_in[28]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[29]_i_1 
       (.I0(s01_axis_tdata[29]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[29]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[29]),
        .O(p_1_in[29]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[2]_i_1 
       (.I0(s01_axis_tdata[2]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[2]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[2]),
        .O(p_1_in[2]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[30]_i_1 
       (.I0(s01_axis_tdata[30]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[30]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[30]),
        .O(p_1_in[30]));
  LUT1 #(
    .INIT(2'h1)) 
    \m_axis_tdata[31]_i_1 
       (.I0(aresetn),
        .O(p_0_in));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[31]_i_2 
       (.I0(s01_axis_tdata[31]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[31]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[31]),
        .O(p_1_in[31]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[3]_i_1 
       (.I0(s01_axis_tdata[3]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[3]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[3]),
        .O(p_1_in[3]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[4]_i_1 
       (.I0(s01_axis_tdata[4]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[4]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[4]),
        .O(p_1_in[4]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[5]_i_1 
       (.I0(s01_axis_tdata[5]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[5]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[5]),
        .O(p_1_in[5]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[6]_i_1 
       (.I0(s01_axis_tdata[6]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[6]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[6]),
        .O(p_1_in[6]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[7]_i_1 
       (.I0(s01_axis_tdata[7]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[7]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[7]),
        .O(p_1_in[7]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[8]_i_1 
       (.I0(s01_axis_tdata[8]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[8]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[8]),
        .O(p_1_in[8]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \m_axis_tdata[9]_i_1 
       (.I0(s01_axis_tdata[9]),
        .I1(sel_r[0]),
        .I2(s02_axis_tdata[9]),
        .I3(sel_r[1]),
        .I4(s00_axis_tdata[9]),
        .O(p_1_in[9]));
  FDRE \m_axis_tdata_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[0]),
        .Q(m_axis_tdata[0]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[10] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[10]),
        .Q(m_axis_tdata[10]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[11] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[11]),
        .Q(m_axis_tdata[11]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[12] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[12]),
        .Q(m_axis_tdata[12]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[13]),
        .Q(m_axis_tdata[13]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[14]),
        .Q(m_axis_tdata[14]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[15]),
        .Q(m_axis_tdata[15]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[16] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[16]),
        .Q(m_axis_tdata[16]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[17] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[17]),
        .Q(m_axis_tdata[17]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[18] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[18]),
        .Q(m_axis_tdata[18]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[19] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[19]),
        .Q(m_axis_tdata[19]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[1]),
        .Q(m_axis_tdata[1]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[20] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[20]),
        .Q(m_axis_tdata[20]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[21] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[21]),
        .Q(m_axis_tdata[21]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[22] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[22]),
        .Q(m_axis_tdata[22]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[23] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[23]),
        .Q(m_axis_tdata[23]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[24] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[24]),
        .Q(m_axis_tdata[24]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[25] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[25]),
        .Q(m_axis_tdata[25]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[26] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[26]),
        .Q(m_axis_tdata[26]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[27] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[27]),
        .Q(m_axis_tdata[27]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[28] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[28]),
        .Q(m_axis_tdata[28]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[29] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[29]),
        .Q(m_axis_tdata[29]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[2]),
        .Q(m_axis_tdata[2]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[30] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[30]),
        .Q(m_axis_tdata[30]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[31] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[31]),
        .Q(m_axis_tdata[31]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[3] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[3]),
        .Q(m_axis_tdata[3]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[4] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[4]),
        .Q(m_axis_tdata[4]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[5] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[5]),
        .Q(m_axis_tdata[5]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[6] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[6]),
        .Q(m_axis_tdata[6]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[7] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[7]),
        .Q(m_axis_tdata[7]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[8] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[8]),
        .Q(m_axis_tdata[8]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[9] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[9]),
        .Q(m_axis_tdata[9]),
        .R(p_0_in));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    m_axis_tvalid__0
       (.I0(s01_axis_tvalid),
        .I1(sel_r[0]),
        .I2(s02_axis_tvalid),
        .I3(sel_r[1]),
        .I4(s00_axis_tvalid),
        .O(m_axis_tvalid__0_n_0));
  FDRE m_axis_tvalid_reg
       (.C(aclk),
        .CE(1'b1),
        .D(m_axis_tvalid__0_n_0),
        .Q(m_axis_tvalid),
        .R(p_0_in));
  FDRE \sel_r_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(sel[0]),
        .Q(sel_r[0]),
        .R(p_0_in));
  FDRE \sel_r_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .D(sel[1]),
        .Q(sel_r[1]),
        .R(p_0_in));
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
