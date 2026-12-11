// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Tue Nov 24 07:28:57 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Vivado/xc7z020/loopback_system/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_dc_block_0_0/system_dc_block_0_0_sim_netlist.v
// Design      : system_dc_block_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "system_dc_block_0_0,dc_block,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "dc_block,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module system_dc_block_0_0
   (aclk,
    aresetn,
    s_axis_tdata,
    s_axis_tvalid,
    m_axis_tdata,
    m_axis_tvalid);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 aclk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF m_axis:s_axis, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TDATA" *) input [23:0]s_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TVALID" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axis, TDATA_NUM_BYTES 3, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA undef, INSERT_VIP 0" *) input s_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TDATA" *) output [23:0]m_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TVALID" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME m_axis, TDATA_NUM_BYTES 3, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA undef, INSERT_VIP 0" *) output m_axis_tvalid;

  wire aclk;
  wire aresetn;
  wire [23:0]m_axis_tdata;
  wire m_axis_tvalid;
  wire [23:0]s_axis_tdata;
  wire s_axis_tvalid;

  system_dc_block_0_0_dc_block inst
       (.aclk(aclk),
        .aresetn(aresetn),
        .m_axis_tdata(m_axis_tdata),
        .m_axis_tvalid(m_axis_tvalid),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tvalid(s_axis_tvalid));
endmodule

(* ORIG_REF_NAME = "dc_block" *) 
module system_dc_block_0_0_dc_block
   (m_axis_tdata,
    m_axis_tvalid,
    s_axis_tdata,
    s_axis_tvalid,
    aclk,
    aresetn);
  output [23:0]m_axis_tdata;
  output m_axis_tvalid;
  input [23:0]s_axis_tdata;
  input s_axis_tvalid;
  input aclk;
  input aresetn;

  wire [40:0]acc;
  wire acc0__0_carry__0_i_1_n_0;
  wire acc0__0_carry__0_i_2_n_0;
  wire acc0__0_carry__0_i_3_n_0;
  wire acc0__0_carry__0_i_4_n_0;
  wire acc0__0_carry__0_i_5_n_0;
  wire acc0__0_carry__0_i_6_n_0;
  wire acc0__0_carry__0_i_7_n_0;
  wire acc0__0_carry__0_i_8_n_0;
  wire acc0__0_carry__0_n_0;
  wire acc0__0_carry__0_n_1;
  wire acc0__0_carry__0_n_2;
  wire acc0__0_carry__0_n_3;
  wire acc0__0_carry__0_n_4;
  wire acc0__0_carry__0_n_5;
  wire acc0__0_carry__0_n_6;
  wire acc0__0_carry__0_n_7;
  wire acc0__0_carry__1_i_1_n_0;
  wire acc0__0_carry__1_i_2_n_0;
  wire acc0__0_carry__1_i_3_n_0;
  wire acc0__0_carry__1_i_4_n_0;
  wire acc0__0_carry__1_i_5_n_0;
  wire acc0__0_carry__1_i_6_n_0;
  wire acc0__0_carry__1_i_7_n_0;
  wire acc0__0_carry__1_i_8_n_0;
  wire acc0__0_carry__1_n_0;
  wire acc0__0_carry__1_n_1;
  wire acc0__0_carry__1_n_2;
  wire acc0__0_carry__1_n_3;
  wire acc0__0_carry__1_n_4;
  wire acc0__0_carry__1_n_5;
  wire acc0__0_carry__1_n_6;
  wire acc0__0_carry__1_n_7;
  wire acc0__0_carry__2_i_1_n_0;
  wire acc0__0_carry__2_i_2_n_0;
  wire acc0__0_carry__2_i_3_n_0;
  wire acc0__0_carry__2_i_4_n_0;
  wire acc0__0_carry__2_i_5_n_0;
  wire acc0__0_carry__2_i_6_n_0;
  wire acc0__0_carry__2_i_7_n_0;
  wire acc0__0_carry__2_i_8_n_0;
  wire acc0__0_carry__2_n_0;
  wire acc0__0_carry__2_n_1;
  wire acc0__0_carry__2_n_2;
  wire acc0__0_carry__2_n_3;
  wire acc0__0_carry__2_n_4;
  wire acc0__0_carry__2_n_5;
  wire acc0__0_carry__2_n_6;
  wire acc0__0_carry__2_n_7;
  wire acc0__0_carry__3_i_1_n_0;
  wire acc0__0_carry__3_i_2_n_0;
  wire acc0__0_carry__3_i_3_n_0;
  wire acc0__0_carry__3_i_4_n_0;
  wire acc0__0_carry__3_i_5_n_0;
  wire acc0__0_carry__3_i_6_n_0;
  wire acc0__0_carry__3_i_7_n_0;
  wire acc0__0_carry__3_i_8_n_0;
  wire acc0__0_carry__3_n_0;
  wire acc0__0_carry__3_n_1;
  wire acc0__0_carry__3_n_2;
  wire acc0__0_carry__3_n_3;
  wire acc0__0_carry__3_n_4;
  wire acc0__0_carry__3_n_5;
  wire acc0__0_carry__3_n_6;
  wire acc0__0_carry__3_n_7;
  wire acc0__0_carry__4_i_1_n_0;
  wire acc0__0_carry__4_i_2_n_0;
  wire acc0__0_carry__4_i_3_n_0;
  wire acc0__0_carry__4_i_4_n_0;
  wire acc0__0_carry__4_i_5_n_0;
  wire acc0__0_carry__4_i_6_n_0;
  wire acc0__0_carry__4_i_7_n_0;
  wire acc0__0_carry__4_i_8_n_0;
  wire acc0__0_carry__4_n_0;
  wire acc0__0_carry__4_n_1;
  wire acc0__0_carry__4_n_2;
  wire acc0__0_carry__4_n_3;
  wire acc0__0_carry__4_n_4;
  wire acc0__0_carry__4_n_5;
  wire acc0__0_carry__4_n_6;
  wire acc0__0_carry__4_n_7;
  wire acc0__0_carry__5_i_1_n_0;
  wire acc0__0_carry__5_i_2_n_0;
  wire acc0__0_carry__5_i_3_n_0;
  wire acc0__0_carry__5_i_4_n_0;
  wire acc0__0_carry__5_i_5_n_0;
  wire acc0__0_carry__5_i_6_n_0;
  wire acc0__0_carry__5_n_0;
  wire acc0__0_carry__5_n_1;
  wire acc0__0_carry__5_n_2;
  wire acc0__0_carry__5_n_3;
  wire acc0__0_carry__5_n_4;
  wire acc0__0_carry__5_n_5;
  wire acc0__0_carry__5_n_6;
  wire acc0__0_carry__5_n_7;
  wire acc0__0_carry__6_i_1_n_0;
  wire acc0__0_carry__6_i_2_n_0;
  wire acc0__0_carry__6_i_3_n_0;
  wire acc0__0_carry__6_i_4_n_0;
  wire acc0__0_carry__6_n_0;
  wire acc0__0_carry__6_n_1;
  wire acc0__0_carry__6_n_2;
  wire acc0__0_carry__6_n_3;
  wire acc0__0_carry__6_n_4;
  wire acc0__0_carry__6_n_5;
  wire acc0__0_carry__6_n_6;
  wire acc0__0_carry__6_n_7;
  wire acc0__0_carry__7_i_1_n_0;
  wire acc0__0_carry__7_i_2_n_0;
  wire acc0__0_carry__7_i_3_n_0;
  wire acc0__0_carry__7_i_4_n_0;
  wire acc0__0_carry__7_n_0;
  wire acc0__0_carry__7_n_1;
  wire acc0__0_carry__7_n_2;
  wire acc0__0_carry__7_n_3;
  wire acc0__0_carry__7_n_4;
  wire acc0__0_carry__7_n_5;
  wire acc0__0_carry__7_n_6;
  wire acc0__0_carry__7_n_7;
  wire acc0__0_carry__8_i_1_n_0;
  wire acc0__0_carry__8_i_2_n_0;
  wire acc0__0_carry__8_i_3_n_0;
  wire acc0__0_carry__8_i_4_n_0;
  wire acc0__0_carry__8_n_0;
  wire acc0__0_carry__8_n_1;
  wire acc0__0_carry__8_n_2;
  wire acc0__0_carry__8_n_3;
  wire acc0__0_carry__8_n_4;
  wire acc0__0_carry__8_n_5;
  wire acc0__0_carry__8_n_6;
  wire acc0__0_carry__8_n_7;
  wire acc0__0_carry__9_i_1_n_0;
  wire acc0__0_carry__9_n_7;
  wire acc0__0_carry_i_1_n_0;
  wire acc0__0_carry_i_2_n_0;
  wire acc0__0_carry_i_3_n_0;
  wire acc0__0_carry_i_4_n_0;
  wire acc0__0_carry_i_5_n_0;
  wire acc0__0_carry_i_6_n_0;
  wire acc0__0_carry_i_7_n_0;
  wire acc0__0_carry_i_8_n_0;
  wire acc0__0_carry_n_0;
  wire acc0__0_carry_n_1;
  wire acc0__0_carry_n_2;
  wire acc0__0_carry_n_3;
  wire acc0__0_carry_n_4;
  wire acc0__0_carry_n_5;
  wire acc0__0_carry_n_6;
  wire acc0__0_carry_n_7;
  wire aclk;
  wire aresetn;
  wire [23:0]m_axis_tdata;
  wire m_axis_tvalid;
  wire m_axis_tvalid_i_1_n_0;
  wire p_0_in;
  wire [23:0]s_axis_tdata;
  wire s_axis_tvalid;
  wire [23:0]y;
  wire y_carry__0_i_1_n_0;
  wire y_carry__0_i_2_n_0;
  wire y_carry__0_i_3_n_0;
  wire y_carry__0_i_4_n_0;
  wire y_carry__0_n_0;
  wire y_carry__0_n_1;
  wire y_carry__0_n_2;
  wire y_carry__0_n_3;
  wire y_carry__1_i_1_n_0;
  wire y_carry__1_i_2_n_0;
  wire y_carry__1_i_3_n_0;
  wire y_carry__1_i_4_n_0;
  wire y_carry__1_n_0;
  wire y_carry__1_n_1;
  wire y_carry__1_n_2;
  wire y_carry__1_n_3;
  wire y_carry__2_i_1_n_0;
  wire y_carry__2_i_2_n_0;
  wire y_carry__2_i_3_n_0;
  wire y_carry__2_i_4_n_0;
  wire y_carry__2_n_0;
  wire y_carry__2_n_1;
  wire y_carry__2_n_2;
  wire y_carry__2_n_3;
  wire y_carry__3_i_1_n_0;
  wire y_carry__3_i_2_n_0;
  wire y_carry__3_i_3_n_0;
  wire y_carry__3_i_4_n_0;
  wire y_carry__3_n_0;
  wire y_carry__3_n_1;
  wire y_carry__3_n_2;
  wire y_carry__3_n_3;
  wire y_carry__4_i_1_n_0;
  wire y_carry__4_i_2_n_0;
  wire y_carry__4_i_3_n_0;
  wire y_carry__4_i_4_n_0;
  wire y_carry__4_n_1;
  wire y_carry__4_n_2;
  wire y_carry__4_n_3;
  wire y_carry_i_1_n_0;
  wire y_carry_i_2_n_0;
  wire y_carry_i_3_n_0;
  wire y_carry_i_4_n_0;
  wire y_carry_n_0;
  wire y_carry_n_1;
  wire y_carry_n_2;
  wire y_carry_n_3;
  wire [3:0]NLW_acc0__0_carry__9_CO_UNCONNECTED;
  wire [3:1]NLW_acc0__0_carry__9_O_UNCONNECTED;
  wire [3:3]NLW_y_carry__4_CO_UNCONNECTED;

  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc0__0_carry
       (.CI(1'b0),
        .CO({acc0__0_carry_n_0,acc0__0_carry_n_1,acc0__0_carry_n_2,acc0__0_carry_n_3}),
        .CYINIT(1'b0),
        .DI({acc0__0_carry_i_1_n_0,acc0__0_carry_i_2_n_0,acc0__0_carry_i_3_n_0,acc0__0_carry_i_4_n_0}),
        .O({acc0__0_carry_n_4,acc0__0_carry_n_5,acc0__0_carry_n_6,acc0__0_carry_n_7}),
        .S({acc0__0_carry_i_5_n_0,acc0__0_carry_i_6_n_0,acc0__0_carry_i_7_n_0,acc0__0_carry_i_8_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc0__0_carry__0
       (.CI(acc0__0_carry_n_0),
        .CO({acc0__0_carry__0_n_0,acc0__0_carry__0_n_1,acc0__0_carry__0_n_2,acc0__0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({acc0__0_carry__0_i_1_n_0,acc0__0_carry__0_i_2_n_0,acc0__0_carry__0_i_3_n_0,acc0__0_carry__0_i_4_n_0}),
        .O({acc0__0_carry__0_n_4,acc0__0_carry__0_n_5,acc0__0_carry__0_n_6,acc0__0_carry__0_n_7}),
        .S({acc0__0_carry__0_i_5_n_0,acc0__0_carry__0_i_6_n_0,acc0__0_carry__0_i_7_n_0,acc0__0_carry__0_i_8_n_0}));
  (* HLUTNM = "lutpair5" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    acc0__0_carry__0_i_1
       (.I0(acc[6]),
        .I1(s_axis_tdata[6]),
        .I2(acc[22]),
        .O(acc0__0_carry__0_i_1_n_0));
  (* HLUTNM = "lutpair4" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    acc0__0_carry__0_i_2
       (.I0(acc[5]),
        .I1(s_axis_tdata[5]),
        .I2(acc[21]),
        .O(acc0__0_carry__0_i_2_n_0));
  (* HLUTNM = "lutpair3" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    acc0__0_carry__0_i_3
       (.I0(acc[4]),
        .I1(s_axis_tdata[4]),
        .I2(acc[20]),
        .O(acc0__0_carry__0_i_3_n_0));
  (* HLUTNM = "lutpair2" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    acc0__0_carry__0_i_4
       (.I0(acc[3]),
        .I1(s_axis_tdata[3]),
        .I2(acc[19]),
        .O(acc0__0_carry__0_i_4_n_0));
  (* HLUTNM = "lutpair6" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    acc0__0_carry__0_i_5
       (.I0(acc[7]),
        .I1(s_axis_tdata[7]),
        .I2(acc[23]),
        .I3(acc0__0_carry__0_i_1_n_0),
        .O(acc0__0_carry__0_i_5_n_0));
  (* HLUTNM = "lutpair5" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    acc0__0_carry__0_i_6
       (.I0(acc[6]),
        .I1(s_axis_tdata[6]),
        .I2(acc[22]),
        .I3(acc0__0_carry__0_i_2_n_0),
        .O(acc0__0_carry__0_i_6_n_0));
  (* HLUTNM = "lutpair4" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    acc0__0_carry__0_i_7
       (.I0(acc[5]),
        .I1(s_axis_tdata[5]),
        .I2(acc[21]),
        .I3(acc0__0_carry__0_i_3_n_0),
        .O(acc0__0_carry__0_i_7_n_0));
  (* HLUTNM = "lutpair3" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    acc0__0_carry__0_i_8
       (.I0(acc[4]),
        .I1(s_axis_tdata[4]),
        .I2(acc[20]),
        .I3(acc0__0_carry__0_i_4_n_0),
        .O(acc0__0_carry__0_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc0__0_carry__1
       (.CI(acc0__0_carry__0_n_0),
        .CO({acc0__0_carry__1_n_0,acc0__0_carry__1_n_1,acc0__0_carry__1_n_2,acc0__0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({acc0__0_carry__1_i_1_n_0,acc0__0_carry__1_i_2_n_0,acc0__0_carry__1_i_3_n_0,acc0__0_carry__1_i_4_n_0}),
        .O({acc0__0_carry__1_n_4,acc0__0_carry__1_n_5,acc0__0_carry__1_n_6,acc0__0_carry__1_n_7}),
        .S({acc0__0_carry__1_i_5_n_0,acc0__0_carry__1_i_6_n_0,acc0__0_carry__1_i_7_n_0,acc0__0_carry__1_i_8_n_0}));
  (* HLUTNM = "lutpair9" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    acc0__0_carry__1_i_1
       (.I0(acc[10]),
        .I1(s_axis_tdata[10]),
        .I2(acc[26]),
        .O(acc0__0_carry__1_i_1_n_0));
  (* HLUTNM = "lutpair8" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    acc0__0_carry__1_i_2
       (.I0(acc[9]),
        .I1(s_axis_tdata[9]),
        .I2(acc[25]),
        .O(acc0__0_carry__1_i_2_n_0));
  (* HLUTNM = "lutpair7" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    acc0__0_carry__1_i_3
       (.I0(acc[8]),
        .I1(s_axis_tdata[8]),
        .I2(acc[24]),
        .O(acc0__0_carry__1_i_3_n_0));
  (* HLUTNM = "lutpair6" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    acc0__0_carry__1_i_4
       (.I0(acc[7]),
        .I1(s_axis_tdata[7]),
        .I2(acc[23]),
        .O(acc0__0_carry__1_i_4_n_0));
  (* HLUTNM = "lutpair10" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    acc0__0_carry__1_i_5
       (.I0(acc[11]),
        .I1(s_axis_tdata[11]),
        .I2(acc[27]),
        .I3(acc0__0_carry__1_i_1_n_0),
        .O(acc0__0_carry__1_i_5_n_0));
  (* HLUTNM = "lutpair9" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    acc0__0_carry__1_i_6
       (.I0(acc[10]),
        .I1(s_axis_tdata[10]),
        .I2(acc[26]),
        .I3(acc0__0_carry__1_i_2_n_0),
        .O(acc0__0_carry__1_i_6_n_0));
  (* HLUTNM = "lutpair8" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    acc0__0_carry__1_i_7
       (.I0(acc[9]),
        .I1(s_axis_tdata[9]),
        .I2(acc[25]),
        .I3(acc0__0_carry__1_i_3_n_0),
        .O(acc0__0_carry__1_i_7_n_0));
  (* HLUTNM = "lutpair7" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    acc0__0_carry__1_i_8
       (.I0(acc[8]),
        .I1(s_axis_tdata[8]),
        .I2(acc[24]),
        .I3(acc0__0_carry__1_i_4_n_0),
        .O(acc0__0_carry__1_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc0__0_carry__2
       (.CI(acc0__0_carry__1_n_0),
        .CO({acc0__0_carry__2_n_0,acc0__0_carry__2_n_1,acc0__0_carry__2_n_2,acc0__0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({acc0__0_carry__2_i_1_n_0,acc0__0_carry__2_i_2_n_0,acc0__0_carry__2_i_3_n_0,acc0__0_carry__2_i_4_n_0}),
        .O({acc0__0_carry__2_n_4,acc0__0_carry__2_n_5,acc0__0_carry__2_n_6,acc0__0_carry__2_n_7}),
        .S({acc0__0_carry__2_i_5_n_0,acc0__0_carry__2_i_6_n_0,acc0__0_carry__2_i_7_n_0,acc0__0_carry__2_i_8_n_0}));
  (* HLUTNM = "lutpair13" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    acc0__0_carry__2_i_1
       (.I0(acc[14]),
        .I1(s_axis_tdata[14]),
        .I2(acc[30]),
        .O(acc0__0_carry__2_i_1_n_0));
  (* HLUTNM = "lutpair12" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    acc0__0_carry__2_i_2
       (.I0(acc[13]),
        .I1(s_axis_tdata[13]),
        .I2(acc[29]),
        .O(acc0__0_carry__2_i_2_n_0));
  (* HLUTNM = "lutpair11" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    acc0__0_carry__2_i_3
       (.I0(acc[12]),
        .I1(s_axis_tdata[12]),
        .I2(acc[28]),
        .O(acc0__0_carry__2_i_3_n_0));
  (* HLUTNM = "lutpair10" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    acc0__0_carry__2_i_4
       (.I0(acc[11]),
        .I1(s_axis_tdata[11]),
        .I2(acc[27]),
        .O(acc0__0_carry__2_i_4_n_0));
  (* HLUTNM = "lutpair14" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    acc0__0_carry__2_i_5
       (.I0(acc[15]),
        .I1(s_axis_tdata[15]),
        .I2(acc[31]),
        .I3(acc0__0_carry__2_i_1_n_0),
        .O(acc0__0_carry__2_i_5_n_0));
  (* HLUTNM = "lutpair13" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    acc0__0_carry__2_i_6
       (.I0(acc[14]),
        .I1(s_axis_tdata[14]),
        .I2(acc[30]),
        .I3(acc0__0_carry__2_i_2_n_0),
        .O(acc0__0_carry__2_i_6_n_0));
  (* HLUTNM = "lutpair12" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    acc0__0_carry__2_i_7
       (.I0(acc[13]),
        .I1(s_axis_tdata[13]),
        .I2(acc[29]),
        .I3(acc0__0_carry__2_i_3_n_0),
        .O(acc0__0_carry__2_i_7_n_0));
  (* HLUTNM = "lutpair11" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    acc0__0_carry__2_i_8
       (.I0(acc[12]),
        .I1(s_axis_tdata[12]),
        .I2(acc[28]),
        .I3(acc0__0_carry__2_i_4_n_0),
        .O(acc0__0_carry__2_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc0__0_carry__3
       (.CI(acc0__0_carry__2_n_0),
        .CO({acc0__0_carry__3_n_0,acc0__0_carry__3_n_1,acc0__0_carry__3_n_2,acc0__0_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({acc0__0_carry__3_i_1_n_0,acc0__0_carry__3_i_2_n_0,acc0__0_carry__3_i_3_n_0,acc0__0_carry__3_i_4_n_0}),
        .O({acc0__0_carry__3_n_4,acc0__0_carry__3_n_5,acc0__0_carry__3_n_6,acc0__0_carry__3_n_7}),
        .S({acc0__0_carry__3_i_5_n_0,acc0__0_carry__3_i_6_n_0,acc0__0_carry__3_i_7_n_0,acc0__0_carry__3_i_8_n_0}));
  (* HLUTNM = "lutpair17" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    acc0__0_carry__3_i_1
       (.I0(acc[18]),
        .I1(s_axis_tdata[18]),
        .I2(acc[34]),
        .O(acc0__0_carry__3_i_1_n_0));
  (* HLUTNM = "lutpair16" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    acc0__0_carry__3_i_2
       (.I0(acc[17]),
        .I1(s_axis_tdata[17]),
        .I2(acc[33]),
        .O(acc0__0_carry__3_i_2_n_0));
  (* HLUTNM = "lutpair15" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    acc0__0_carry__3_i_3
       (.I0(acc[16]),
        .I1(s_axis_tdata[16]),
        .I2(acc[32]),
        .O(acc0__0_carry__3_i_3_n_0));
  (* HLUTNM = "lutpair14" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    acc0__0_carry__3_i_4
       (.I0(acc[15]),
        .I1(s_axis_tdata[15]),
        .I2(acc[31]),
        .O(acc0__0_carry__3_i_4_n_0));
  (* HLUTNM = "lutpair18" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    acc0__0_carry__3_i_5
       (.I0(acc[19]),
        .I1(s_axis_tdata[19]),
        .I2(acc[35]),
        .I3(acc0__0_carry__3_i_1_n_0),
        .O(acc0__0_carry__3_i_5_n_0));
  (* HLUTNM = "lutpair17" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    acc0__0_carry__3_i_6
       (.I0(acc[18]),
        .I1(s_axis_tdata[18]),
        .I2(acc[34]),
        .I3(acc0__0_carry__3_i_2_n_0),
        .O(acc0__0_carry__3_i_6_n_0));
  (* HLUTNM = "lutpair16" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    acc0__0_carry__3_i_7
       (.I0(acc[17]),
        .I1(s_axis_tdata[17]),
        .I2(acc[33]),
        .I3(acc0__0_carry__3_i_3_n_0),
        .O(acc0__0_carry__3_i_7_n_0));
  (* HLUTNM = "lutpair15" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    acc0__0_carry__3_i_8
       (.I0(acc[16]),
        .I1(s_axis_tdata[16]),
        .I2(acc[32]),
        .I3(acc0__0_carry__3_i_4_n_0),
        .O(acc0__0_carry__3_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc0__0_carry__4
       (.CI(acc0__0_carry__3_n_0),
        .CO({acc0__0_carry__4_n_0,acc0__0_carry__4_n_1,acc0__0_carry__4_n_2,acc0__0_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({acc0__0_carry__4_i_1_n_0,acc0__0_carry__4_i_2_n_0,acc0__0_carry__4_i_3_n_0,acc0__0_carry__4_i_4_n_0}),
        .O({acc0__0_carry__4_n_4,acc0__0_carry__4_n_5,acc0__0_carry__4_n_6,acc0__0_carry__4_n_7}),
        .S({acc0__0_carry__4_i_5_n_0,acc0__0_carry__4_i_6_n_0,acc0__0_carry__4_i_7_n_0,acc0__0_carry__4_i_8_n_0}));
  LUT3 #(
    .INIT(8'h69)) 
    acc0__0_carry__4_i_1
       (.I0(acc[23]),
        .I1(s_axis_tdata[23]),
        .I2(acc[39]),
        .O(acc0__0_carry__4_i_1_n_0));
  (* HLUTNM = "lutpair20" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    acc0__0_carry__4_i_2
       (.I0(acc[21]),
        .I1(s_axis_tdata[21]),
        .I2(acc[37]),
        .O(acc0__0_carry__4_i_2_n_0));
  (* HLUTNM = "lutpair19" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    acc0__0_carry__4_i_3
       (.I0(acc[20]),
        .I1(s_axis_tdata[20]),
        .I2(acc[36]),
        .O(acc0__0_carry__4_i_3_n_0));
  (* HLUTNM = "lutpair18" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    acc0__0_carry__4_i_4
       (.I0(acc[19]),
        .I1(s_axis_tdata[19]),
        .I2(acc[35]),
        .O(acc0__0_carry__4_i_4_n_0));
  LUT6 #(
    .INIT(64'h9696699669966969)) 
    acc0__0_carry__4_i_5
       (.I0(acc[39]),
        .I1(s_axis_tdata[23]),
        .I2(acc[23]),
        .I3(acc[38]),
        .I4(s_axis_tdata[22]),
        .I5(acc[22]),
        .O(acc0__0_carry__4_i_5_n_0));
  LUT4 #(
    .INIT(16'h9669)) 
    acc0__0_carry__4_i_6
       (.I0(acc0__0_carry__4_i_2_n_0),
        .I1(s_axis_tdata[22]),
        .I2(acc[22]),
        .I3(acc[38]),
        .O(acc0__0_carry__4_i_6_n_0));
  (* HLUTNM = "lutpair20" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    acc0__0_carry__4_i_7
       (.I0(acc[21]),
        .I1(s_axis_tdata[21]),
        .I2(acc[37]),
        .I3(acc0__0_carry__4_i_3_n_0),
        .O(acc0__0_carry__4_i_7_n_0));
  (* HLUTNM = "lutpair19" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    acc0__0_carry__4_i_8
       (.I0(acc[20]),
        .I1(s_axis_tdata[20]),
        .I2(acc[36]),
        .I3(acc0__0_carry__4_i_4_n_0),
        .O(acc0__0_carry__4_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc0__0_carry__5
       (.CI(acc0__0_carry__4_n_0),
        .CO({acc0__0_carry__5_n_0,acc0__0_carry__5_n_1,acc0__0_carry__5_n_2,acc0__0_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI({acc[26:25],acc0__0_carry__5_i_1_n_0,acc0__0_carry__5_i_2_n_0}),
        .O({acc0__0_carry__5_n_4,acc0__0_carry__5_n_5,acc0__0_carry__5_n_6,acc0__0_carry__5_n_7}),
        .S({acc0__0_carry__5_i_3_n_0,acc0__0_carry__5_i_4_n_0,acc0__0_carry__5_i_5_n_0,acc0__0_carry__5_i_6_n_0}));
  LUT4 #(
    .INIT(16'hEE8E)) 
    acc0__0_carry__5_i_1
       (.I0(acc[40]),
        .I1(acc[24]),
        .I2(s_axis_tdata[23]),
        .I3(acc[23]),
        .O(acc0__0_carry__5_i_1_n_0));
  LUT3 #(
    .INIT(8'h06)) 
    acc0__0_carry__5_i_2
       (.I0(acc[23]),
        .I1(s_axis_tdata[23]),
        .I2(acc[39]),
        .O(acc0__0_carry__5_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    acc0__0_carry__5_i_3
       (.I0(acc[26]),
        .I1(acc[27]),
        .O(acc0__0_carry__5_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    acc0__0_carry__5_i_4
       (.I0(acc[25]),
        .I1(acc[26]),
        .O(acc0__0_carry__5_i_4_n_0));
  LUT5 #(
    .INIT(32'hFBB0044F)) 
    acc0__0_carry__5_i_5
       (.I0(acc[23]),
        .I1(s_axis_tdata[23]),
        .I2(acc[24]),
        .I3(acc[40]),
        .I4(acc[25]),
        .O(acc0__0_carry__5_i_5_n_0));
  LUT5 #(
    .INIT(32'hC36996C3)) 
    acc0__0_carry__5_i_6
       (.I0(acc[39]),
        .I1(acc[40]),
        .I2(acc[24]),
        .I3(acc[23]),
        .I4(s_axis_tdata[23]),
        .O(acc0__0_carry__5_i_6_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc0__0_carry__6
       (.CI(acc0__0_carry__5_n_0),
        .CO({acc0__0_carry__6_n_0,acc0__0_carry__6_n_1,acc0__0_carry__6_n_2,acc0__0_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI(acc[30:27]),
        .O({acc0__0_carry__6_n_4,acc0__0_carry__6_n_5,acc0__0_carry__6_n_6,acc0__0_carry__6_n_7}),
        .S({acc0__0_carry__6_i_1_n_0,acc0__0_carry__6_i_2_n_0,acc0__0_carry__6_i_3_n_0,acc0__0_carry__6_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    acc0__0_carry__6_i_1
       (.I0(acc[30]),
        .I1(acc[31]),
        .O(acc0__0_carry__6_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    acc0__0_carry__6_i_2
       (.I0(acc[29]),
        .I1(acc[30]),
        .O(acc0__0_carry__6_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    acc0__0_carry__6_i_3
       (.I0(acc[28]),
        .I1(acc[29]),
        .O(acc0__0_carry__6_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    acc0__0_carry__6_i_4
       (.I0(acc[27]),
        .I1(acc[28]),
        .O(acc0__0_carry__6_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc0__0_carry__7
       (.CI(acc0__0_carry__6_n_0),
        .CO({acc0__0_carry__7_n_0,acc0__0_carry__7_n_1,acc0__0_carry__7_n_2,acc0__0_carry__7_n_3}),
        .CYINIT(1'b0),
        .DI(acc[34:31]),
        .O({acc0__0_carry__7_n_4,acc0__0_carry__7_n_5,acc0__0_carry__7_n_6,acc0__0_carry__7_n_7}),
        .S({acc0__0_carry__7_i_1_n_0,acc0__0_carry__7_i_2_n_0,acc0__0_carry__7_i_3_n_0,acc0__0_carry__7_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    acc0__0_carry__7_i_1
       (.I0(acc[34]),
        .I1(acc[35]),
        .O(acc0__0_carry__7_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    acc0__0_carry__7_i_2
       (.I0(acc[33]),
        .I1(acc[34]),
        .O(acc0__0_carry__7_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    acc0__0_carry__7_i_3
       (.I0(acc[32]),
        .I1(acc[33]),
        .O(acc0__0_carry__7_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    acc0__0_carry__7_i_4
       (.I0(acc[31]),
        .I1(acc[32]),
        .O(acc0__0_carry__7_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc0__0_carry__8
       (.CI(acc0__0_carry__7_n_0),
        .CO({acc0__0_carry__8_n_0,acc0__0_carry__8_n_1,acc0__0_carry__8_n_2,acc0__0_carry__8_n_3}),
        .CYINIT(1'b0),
        .DI(acc[38:35]),
        .O({acc0__0_carry__8_n_4,acc0__0_carry__8_n_5,acc0__0_carry__8_n_6,acc0__0_carry__8_n_7}),
        .S({acc0__0_carry__8_i_1_n_0,acc0__0_carry__8_i_2_n_0,acc0__0_carry__8_i_3_n_0,acc0__0_carry__8_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    acc0__0_carry__8_i_1
       (.I0(acc[38]),
        .I1(acc[39]),
        .O(acc0__0_carry__8_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    acc0__0_carry__8_i_2
       (.I0(acc[37]),
        .I1(acc[38]),
        .O(acc0__0_carry__8_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    acc0__0_carry__8_i_3
       (.I0(acc[36]),
        .I1(acc[37]),
        .O(acc0__0_carry__8_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    acc0__0_carry__8_i_4
       (.I0(acc[35]),
        .I1(acc[36]),
        .O(acc0__0_carry__8_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc0__0_carry__9
       (.CI(acc0__0_carry__8_n_0),
        .CO(NLW_acc0__0_carry__9_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_acc0__0_carry__9_O_UNCONNECTED[3:1],acc0__0_carry__9_n_7}),
        .S({1'b0,1'b0,1'b0,acc0__0_carry__9_i_1_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    acc0__0_carry__9_i_1
       (.I0(acc[39]),
        .I1(acc[40]),
        .O(acc0__0_carry__9_i_1_n_0));
  (* HLUTNM = "lutpair1" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    acc0__0_carry_i_1
       (.I0(acc[2]),
        .I1(s_axis_tdata[2]),
        .I2(acc[18]),
        .O(acc0__0_carry_i_1_n_0));
  (* HLUTNM = "lutpair0" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    acc0__0_carry_i_2
       (.I0(acc[1]),
        .I1(s_axis_tdata[1]),
        .I2(acc[17]),
        .O(acc0__0_carry_i_2_n_0));
  (* HLUTNM = "lutpair21" *) 
  LUT2 #(
    .INIT(4'hE)) 
    acc0__0_carry_i_3
       (.I0(s_axis_tdata[0]),
        .I1(acc[0]),
        .O(acc0__0_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    acc0__0_carry_i_4
       (.I0(acc[0]),
        .I1(s_axis_tdata[0]),
        .O(acc0__0_carry_i_4_n_0));
  (* HLUTNM = "lutpair2" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    acc0__0_carry_i_5
       (.I0(acc[3]),
        .I1(s_axis_tdata[3]),
        .I2(acc[19]),
        .I3(acc0__0_carry_i_1_n_0),
        .O(acc0__0_carry_i_5_n_0));
  (* HLUTNM = "lutpair1" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    acc0__0_carry_i_6
       (.I0(acc[2]),
        .I1(s_axis_tdata[2]),
        .I2(acc[18]),
        .I3(acc0__0_carry_i_2_n_0),
        .O(acc0__0_carry_i_6_n_0));
  (* HLUTNM = "lutpair0" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    acc0__0_carry_i_7
       (.I0(acc[1]),
        .I1(s_axis_tdata[1]),
        .I2(acc[17]),
        .I3(acc0__0_carry_i_3_n_0),
        .O(acc0__0_carry_i_7_n_0));
  (* HLUTNM = "lutpair21" *) 
  LUT3 #(
    .INIT(8'h96)) 
    acc0__0_carry_i_8
       (.I0(s_axis_tdata[0]),
        .I1(acc[0]),
        .I2(acc[16]),
        .O(acc0__0_carry_i_8_n_0));
  FDRE \acc_reg[0] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry_n_7),
        .Q(acc[0]),
        .R(p_0_in));
  FDRE \acc_reg[10] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__1_n_5),
        .Q(acc[10]),
        .R(p_0_in));
  FDRE \acc_reg[11] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__1_n_4),
        .Q(acc[11]),
        .R(p_0_in));
  FDRE \acc_reg[12] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__2_n_7),
        .Q(acc[12]),
        .R(p_0_in));
  FDRE \acc_reg[13] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__2_n_6),
        .Q(acc[13]),
        .R(p_0_in));
  FDRE \acc_reg[14] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__2_n_5),
        .Q(acc[14]),
        .R(p_0_in));
  FDRE \acc_reg[15] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__2_n_4),
        .Q(acc[15]),
        .R(p_0_in));
  FDRE \acc_reg[16] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__3_n_7),
        .Q(acc[16]),
        .R(p_0_in));
  FDRE \acc_reg[17] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__3_n_6),
        .Q(acc[17]),
        .R(p_0_in));
  FDRE \acc_reg[18] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__3_n_5),
        .Q(acc[18]),
        .R(p_0_in));
  FDRE \acc_reg[19] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__3_n_4),
        .Q(acc[19]),
        .R(p_0_in));
  FDRE \acc_reg[1] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry_n_6),
        .Q(acc[1]),
        .R(p_0_in));
  FDRE \acc_reg[20] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__4_n_7),
        .Q(acc[20]),
        .R(p_0_in));
  FDRE \acc_reg[21] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__4_n_6),
        .Q(acc[21]),
        .R(p_0_in));
  FDRE \acc_reg[22] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__4_n_5),
        .Q(acc[22]),
        .R(p_0_in));
  FDRE \acc_reg[23] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__4_n_4),
        .Q(acc[23]),
        .R(p_0_in));
  FDRE \acc_reg[24] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__5_n_7),
        .Q(acc[24]),
        .R(p_0_in));
  FDRE \acc_reg[25] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__5_n_6),
        .Q(acc[25]),
        .R(p_0_in));
  FDRE \acc_reg[26] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__5_n_5),
        .Q(acc[26]),
        .R(p_0_in));
  FDRE \acc_reg[27] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__5_n_4),
        .Q(acc[27]),
        .R(p_0_in));
  FDRE \acc_reg[28] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__6_n_7),
        .Q(acc[28]),
        .R(p_0_in));
  FDRE \acc_reg[29] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__6_n_6),
        .Q(acc[29]),
        .R(p_0_in));
  FDRE \acc_reg[2] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry_n_5),
        .Q(acc[2]),
        .R(p_0_in));
  FDRE \acc_reg[30] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__6_n_5),
        .Q(acc[30]),
        .R(p_0_in));
  FDRE \acc_reg[31] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__6_n_4),
        .Q(acc[31]),
        .R(p_0_in));
  FDRE \acc_reg[32] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__7_n_7),
        .Q(acc[32]),
        .R(p_0_in));
  FDRE \acc_reg[33] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__7_n_6),
        .Q(acc[33]),
        .R(p_0_in));
  FDRE \acc_reg[34] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__7_n_5),
        .Q(acc[34]),
        .R(p_0_in));
  FDRE \acc_reg[35] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__7_n_4),
        .Q(acc[35]),
        .R(p_0_in));
  FDRE \acc_reg[36] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__8_n_7),
        .Q(acc[36]),
        .R(p_0_in));
  FDRE \acc_reg[37] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__8_n_6),
        .Q(acc[37]),
        .R(p_0_in));
  FDRE \acc_reg[38] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__8_n_5),
        .Q(acc[38]),
        .R(p_0_in));
  FDRE \acc_reg[39] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__8_n_4),
        .Q(acc[39]),
        .R(p_0_in));
  FDRE \acc_reg[3] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry_n_4),
        .Q(acc[3]),
        .R(p_0_in));
  FDRE \acc_reg[40] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__9_n_7),
        .Q(acc[40]),
        .R(p_0_in));
  FDRE \acc_reg[4] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__0_n_7),
        .Q(acc[4]),
        .R(p_0_in));
  FDRE \acc_reg[5] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__0_n_6),
        .Q(acc[5]),
        .R(p_0_in));
  FDRE \acc_reg[6] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__0_n_5),
        .Q(acc[6]),
        .R(p_0_in));
  FDRE \acc_reg[7] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__0_n_4),
        .Q(acc[7]),
        .R(p_0_in));
  FDRE \acc_reg[8] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__1_n_7),
        .Q(acc[8]),
        .R(p_0_in));
  FDRE \acc_reg[9] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(acc0__0_carry__1_n_6),
        .Q(acc[9]),
        .R(p_0_in));
  LUT1 #(
    .INIT(2'h1)) 
    \m_axis_tdata[23]_i_1 
       (.I0(aresetn),
        .O(p_0_in));
  FDRE \m_axis_tdata_reg[0] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(y[0]),
        .Q(m_axis_tdata[0]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[10] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(y[10]),
        .Q(m_axis_tdata[10]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[11] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(y[11]),
        .Q(m_axis_tdata[11]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[12] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(y[12]),
        .Q(m_axis_tdata[12]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[13] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(y[13]),
        .Q(m_axis_tdata[13]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[14] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(y[14]),
        .Q(m_axis_tdata[14]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[15] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(y[15]),
        .Q(m_axis_tdata[15]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[16] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(y[16]),
        .Q(m_axis_tdata[16]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[17] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(y[17]),
        .Q(m_axis_tdata[17]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[18] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(y[18]),
        .Q(m_axis_tdata[18]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[19] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(y[19]),
        .Q(m_axis_tdata[19]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[1] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(y[1]),
        .Q(m_axis_tdata[1]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[20] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(y[20]),
        .Q(m_axis_tdata[20]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[21] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(y[21]),
        .Q(m_axis_tdata[21]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[22] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(y[22]),
        .Q(m_axis_tdata[22]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[23] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(y[23]),
        .Q(m_axis_tdata[23]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[2] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(y[2]),
        .Q(m_axis_tdata[2]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[3] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(y[3]),
        .Q(m_axis_tdata[3]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[4] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(y[4]),
        .Q(m_axis_tdata[4]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[5] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(y[5]),
        .Q(m_axis_tdata[5]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[6] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(y[6]),
        .Q(m_axis_tdata[6]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[7] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(y[7]),
        .Q(m_axis_tdata[7]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[8] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(y[8]),
        .Q(m_axis_tdata[8]),
        .R(p_0_in));
  FDRE \m_axis_tdata_reg[9] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(y[9]),
        .Q(m_axis_tdata[9]),
        .R(p_0_in));
  LUT2 #(
    .INIT(4'h8)) 
    m_axis_tvalid_i_1
       (.I0(s_axis_tvalid),
        .I1(aresetn),
        .O(m_axis_tvalid_i_1_n_0));
  FDRE m_axis_tvalid_reg
       (.C(aclk),
        .CE(1'b1),
        .D(m_axis_tvalid_i_1_n_0),
        .Q(m_axis_tvalid),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 y_carry
       (.CI(1'b0),
        .CO({y_carry_n_0,y_carry_n_1,y_carry_n_2,y_carry_n_3}),
        .CYINIT(1'b1),
        .DI(s_axis_tdata[3:0]),
        .O(y[3:0]),
        .S({y_carry_i_1_n_0,y_carry_i_2_n_0,y_carry_i_3_n_0,y_carry_i_4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 y_carry__0
       (.CI(y_carry_n_0),
        .CO({y_carry__0_n_0,y_carry__0_n_1,y_carry__0_n_2,y_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(s_axis_tdata[7:4]),
        .O(y[7:4]),
        .S({y_carry__0_i_1_n_0,y_carry__0_i_2_n_0,y_carry__0_i_3_n_0,y_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    y_carry__0_i_1
       (.I0(s_axis_tdata[7]),
        .I1(acc[23]),
        .O(y_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    y_carry__0_i_2
       (.I0(s_axis_tdata[6]),
        .I1(acc[22]),
        .O(y_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    y_carry__0_i_3
       (.I0(s_axis_tdata[5]),
        .I1(acc[21]),
        .O(y_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    y_carry__0_i_4
       (.I0(s_axis_tdata[4]),
        .I1(acc[20]),
        .O(y_carry__0_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 y_carry__1
       (.CI(y_carry__0_n_0),
        .CO({y_carry__1_n_0,y_carry__1_n_1,y_carry__1_n_2,y_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(s_axis_tdata[11:8]),
        .O(y[11:8]),
        .S({y_carry__1_i_1_n_0,y_carry__1_i_2_n_0,y_carry__1_i_3_n_0,y_carry__1_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    y_carry__1_i_1
       (.I0(s_axis_tdata[11]),
        .I1(acc[27]),
        .O(y_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    y_carry__1_i_2
       (.I0(s_axis_tdata[10]),
        .I1(acc[26]),
        .O(y_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    y_carry__1_i_3
       (.I0(s_axis_tdata[9]),
        .I1(acc[25]),
        .O(y_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    y_carry__1_i_4
       (.I0(s_axis_tdata[8]),
        .I1(acc[24]),
        .O(y_carry__1_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 y_carry__2
       (.CI(y_carry__1_n_0),
        .CO({y_carry__2_n_0,y_carry__2_n_1,y_carry__2_n_2,y_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI(s_axis_tdata[15:12]),
        .O(y[15:12]),
        .S({y_carry__2_i_1_n_0,y_carry__2_i_2_n_0,y_carry__2_i_3_n_0,y_carry__2_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    y_carry__2_i_1
       (.I0(s_axis_tdata[15]),
        .I1(acc[31]),
        .O(y_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    y_carry__2_i_2
       (.I0(s_axis_tdata[14]),
        .I1(acc[30]),
        .O(y_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    y_carry__2_i_3
       (.I0(s_axis_tdata[13]),
        .I1(acc[29]),
        .O(y_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    y_carry__2_i_4
       (.I0(s_axis_tdata[12]),
        .I1(acc[28]),
        .O(y_carry__2_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 y_carry__3
       (.CI(y_carry__2_n_0),
        .CO({y_carry__3_n_0,y_carry__3_n_1,y_carry__3_n_2,y_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI(s_axis_tdata[19:16]),
        .O(y[19:16]),
        .S({y_carry__3_i_1_n_0,y_carry__3_i_2_n_0,y_carry__3_i_3_n_0,y_carry__3_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    y_carry__3_i_1
       (.I0(s_axis_tdata[19]),
        .I1(acc[35]),
        .O(y_carry__3_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    y_carry__3_i_2
       (.I0(s_axis_tdata[18]),
        .I1(acc[34]),
        .O(y_carry__3_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    y_carry__3_i_3
       (.I0(s_axis_tdata[17]),
        .I1(acc[33]),
        .O(y_carry__3_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    y_carry__3_i_4
       (.I0(s_axis_tdata[16]),
        .I1(acc[32]),
        .O(y_carry__3_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 y_carry__4
       (.CI(y_carry__3_n_0),
        .CO({NLW_y_carry__4_CO_UNCONNECTED[3],y_carry__4_n_1,y_carry__4_n_2,y_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,s_axis_tdata[22:20]}),
        .O(y[23:20]),
        .S({y_carry__4_i_1_n_0,y_carry__4_i_2_n_0,y_carry__4_i_3_n_0,y_carry__4_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    y_carry__4_i_1
       (.I0(s_axis_tdata[23]),
        .I1(acc[39]),
        .O(y_carry__4_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    y_carry__4_i_2
       (.I0(s_axis_tdata[22]),
        .I1(acc[38]),
        .O(y_carry__4_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    y_carry__4_i_3
       (.I0(s_axis_tdata[21]),
        .I1(acc[37]),
        .O(y_carry__4_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    y_carry__4_i_4
       (.I0(s_axis_tdata[20]),
        .I1(acc[36]),
        .O(y_carry__4_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    y_carry_i_1
       (.I0(s_axis_tdata[3]),
        .I1(acc[19]),
        .O(y_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    y_carry_i_2
       (.I0(s_axis_tdata[2]),
        .I1(acc[18]),
        .O(y_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    y_carry_i_3
       (.I0(s_axis_tdata[1]),
        .I1(acc[17]),
        .O(y_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    y_carry_i_4
       (.I0(s_axis_tdata[0]),
        .I1(acc[16]),
        .O(y_carry_i_4_n_0));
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
