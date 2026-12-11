// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:46:02 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/bd/hbridgewaveform_inst_0/ip/hbridgewaveform_inst_0_hbridge_signalgen_0_upgraded_ipi_0/hbridgewaveform_inst_0_hbridge_signalgen_0_upgraded_ipi_0_sim_netlist.v
// Design      : hbridgewaveform_inst_0_hbridge_signalgen_0_upgraded_ipi_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "hbridgewaveform_inst_0_hbridge_signalgen_0_upgraded_ipi_0,hbridge_signalgen,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "hbridge_signalgen,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module hbridgewaveform_inst_0_hbridge_signalgen_0_upgraded_ipi_0
   (s_axis_tdata_phase,
    s_axis_tvalid_phase,
    cfg_data,
    clk,
    aresetn,
    H1,
    H2);
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis_phase TDATA" *) input [47:0]s_axis_tdata_phase;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis_phase TVALID" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axis_phase, TDATA_NUM_BYTES 6, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {TDATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 48} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} array_type {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value chan} size {attribs {resolve_type generated dependency chan_size format long minimum {} maximum {}} value 1} stride {attribs {resolve_type generated dependency chan_stride format long minimum {} maximum {}} value 48} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 48} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} struct {field_phase_out {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value phase_out} enabled {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency phase_width format long minimum {} maximum {}} value 48} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type generated dependency phase_fractwidth format long minimum {} maximum {}} value 48} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}}}}}}}} TDATA_WIDTH 48 TUSER {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} struct {field_chanid {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value chanid} enabled {attribs {resolve_type generated dependency chanid_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency chanid_width format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} integer {signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}} field_user {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value user} enabled {attribs {resolve_type generated dependency user_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency user_width format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency user_offset format long minimum {} maximum {}} value 0}}}}}} TUSER_WIDTH 0}, INSERT_VIP 0" *) input s_axis_tvalid_phase;
  input [13:0]cfg_data;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF s_axis_phase, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input aresetn;
  output H1;
  output H2;

  wire H1;
  wire H2;
  wire aresetn;
  wire [13:0]cfg_data;
  wire clk;
  wire [47:0]s_axis_tdata_phase;

  hbridgewaveform_inst_0_hbridge_signalgen_0_upgraded_ipi_0_hbridge_signalgen inst
       (.H1(H1),
        .H2(H2),
        .aresetn(aresetn),
        .cfg_data(cfg_data[13:1]),
        .clk(clk),
        .s_axis_tdata_phase(s_axis_tdata_phase[47:34]));
endmodule

(* ORIG_REF_NAME = "hbridge_signalgen" *) 
module hbridgewaveform_inst_0_hbridge_signalgen_0_upgraded_ipi_0_hbridge_signalgen
   (H1,
    H2,
    aresetn,
    cfg_data,
    clk,
    s_axis_tdata_phase);
  output H1;
  output H2;
  input aresetn;
  input [12:0]cfg_data;
  input clk;
  input [13:0]s_axis_tdata_phase;

  wire [12:0]A;
  wire H1;
  wire H2;
  wire \_inferred__1/i__carry__0_n_0 ;
  wire \_inferred__1/i__carry__0_n_1 ;
  wire \_inferred__1/i__carry__0_n_2 ;
  wire \_inferred__1/i__carry__0_n_3 ;
  wire \_inferred__1/i__carry__1_n_0 ;
  wire \_inferred__1/i__carry__1_n_1 ;
  wire \_inferred__1/i__carry__1_n_2 ;
  wire \_inferred__1/i__carry__1_n_3 ;
  wire \_inferred__1/i__carry__2_n_2 ;
  wire \_inferred__1/i__carry__2_n_3 ;
  wire \_inferred__1/i__carry_n_0 ;
  wire \_inferred__1/i__carry_n_1 ;
  wire \_inferred__1/i__carry_n_2 ;
  wire \_inferred__1/i__carry_n_3 ;
  wire \_inferred__4/i__carry__0_n_0 ;
  wire \_inferred__4/i__carry__0_n_1 ;
  wire \_inferred__4/i__carry__0_n_2 ;
  wire \_inferred__4/i__carry__0_n_3 ;
  wire \_inferred__4/i__carry__1_n_0 ;
  wire \_inferred__4/i__carry__1_n_1 ;
  wire \_inferred__4/i__carry__1_n_2 ;
  wire \_inferred__4/i__carry__1_n_3 ;
  wire \_inferred__4/i__carry__2_n_1 ;
  wire \_inferred__4/i__carry__2_n_2 ;
  wire \_inferred__4/i__carry__2_n_3 ;
  wire \_inferred__4/i__carry_n_0 ;
  wire \_inferred__4/i__carry_n_1 ;
  wire \_inferred__4/i__carry_n_2 ;
  wire \_inferred__4/i__carry_n_3 ;
  wire aresetn;
  wire [12:0]cfg_data;
  wire clk;
  wire h10_carry__0_i_1_n_0;
  wire h10_carry__0_i_2_n_0;
  wire h10_carry__0_i_3_n_0;
  wire h10_carry__0_i_4_n_0;
  wire h10_carry__0_i_5_n_0;
  wire h10_carry__0_i_6_n_0;
  wire h10_carry__0_n_1;
  wire h10_carry__0_n_2;
  wire h10_carry__0_n_3;
  wire h10_carry_i_1_n_0;
  wire h10_carry_i_2_n_0;
  wire h10_carry_i_3_n_0;
  wire h10_carry_i_4_n_0;
  wire h10_carry_i_5_n_0;
  wire h10_carry_i_6_n_0;
  wire h10_carry_i_7_n_0;
  wire h10_carry_i_8_n_0;
  wire h10_carry_n_0;
  wire h10_carry_n_1;
  wire h10_carry_n_2;
  wire h10_carry_n_3;
  wire [13:2]h11;
  wire \h11_inferred__0/i__carry__0_n_0 ;
  wire \h11_inferred__0/i__carry__0_n_1 ;
  wire \h11_inferred__0/i__carry__0_n_2 ;
  wire \h11_inferred__0/i__carry__0_n_3 ;
  wire \h11_inferred__0/i__carry__1_n_0 ;
  wire \h11_inferred__0/i__carry__1_n_1 ;
  wire \h11_inferred__0/i__carry__1_n_2 ;
  wire \h11_inferred__0/i__carry__1_n_3 ;
  wire \h11_inferred__0/i__carry__2_n_0 ;
  wire \h11_inferred__0/i__carry__2_n_1 ;
  wire \h11_inferred__0/i__carry__2_n_2 ;
  wire \h11_inferred__0/i__carry__2_n_3 ;
  wire \h11_inferred__0/i__carry__3_n_0 ;
  wire \h11_inferred__0/i__carry__3_n_1 ;
  wire \h11_inferred__0/i__carry__3_n_2 ;
  wire \h11_inferred__0/i__carry__3_n_3 ;
  wire \h11_inferred__0/i__carry__4_n_0 ;
  wire \h11_inferred__0/i__carry__4_n_1 ;
  wire \h11_inferred__0/i__carry__4_n_2 ;
  wire \h11_inferred__0/i__carry__4_n_3 ;
  wire \h11_inferred__0/i__carry_n_0 ;
  wire \h11_inferred__0/i__carry_n_1 ;
  wire \h11_inferred__0/i__carry_n_2 ;
  wire \h11_inferred__0/i__carry_n_3 ;
  wire [13:11]h12;
  wire \h12_inferred__0/i___0_carry__0_n_0 ;
  wire \h12_inferred__0/i___0_carry__0_n_1 ;
  wire \h12_inferred__0/i___0_carry__0_n_2 ;
  wire \h12_inferred__0/i___0_carry__0_n_3 ;
  wire \h12_inferred__0/i___0_carry__1_n_0 ;
  wire \h12_inferred__0/i___0_carry__1_n_1 ;
  wire \h12_inferred__0/i___0_carry__1_n_2 ;
  wire \h12_inferred__0/i___0_carry__1_n_3 ;
  wire \h12_inferred__0/i___0_carry_n_0 ;
  wire \h12_inferred__0/i___0_carry_n_1 ;
  wire \h12_inferred__0/i___0_carry_n_2 ;
  wire \h12_inferred__0/i___0_carry_n_3 ;
  wire \h12_inferred__0/i___0_carry_n_7 ;
  wire \h12_inferred__0/i__carry__0_n_0 ;
  wire \h12_inferred__0/i__carry__0_n_1 ;
  wire \h12_inferred__0/i__carry__0_n_2 ;
  wire \h12_inferred__0/i__carry__0_n_3 ;
  wire \h12_inferred__0/i__carry__0_n_4 ;
  wire \h12_inferred__0/i__carry__0_n_5 ;
  wire \h12_inferred__0/i__carry__0_n_6 ;
  wire \h12_inferred__0/i__carry__0_n_7 ;
  wire \h12_inferred__0/i__carry__1_n_0 ;
  wire \h12_inferred__0/i__carry__1_n_1 ;
  wire \h12_inferred__0/i__carry__1_n_2 ;
  wire \h12_inferred__0/i__carry__1_n_3 ;
  wire \h12_inferred__0/i__carry__1_n_4 ;
  wire \h12_inferred__0/i__carry__1_n_5 ;
  wire \h12_inferred__0/i__carry__1_n_6 ;
  wire \h12_inferred__0/i__carry__1_n_7 ;
  wire \h12_inferred__0/i__carry_n_0 ;
  wire \h12_inferred__0/i__carry_n_1 ;
  wire \h12_inferred__0/i__carry_n_2 ;
  wire \h12_inferred__0/i__carry_n_3 ;
  wire \h12_inferred__0/i__carry_n_4 ;
  wire \h12_inferred__0/i__carry_n_5 ;
  wire \h12_inferred__0/i__carry_n_6 ;
  wire h1_i_1_n_0;
  wire h2_i_1_n_0;
  wire i___0_carry__0_i_1_n_0;
  wire i___0_carry__0_i_2_n_0;
  wire i___0_carry__0_i_3_n_0;
  wire i___0_carry__0_i_4_n_0;
  wire i___0_carry__1_i_1_n_0;
  wire i___0_carry__1_i_2_n_0;
  wire i___0_carry__1_i_3_n_0;
  wire i___0_carry__1_i_4_n_0;
  wire i___0_carry_i_1_n_0;
  wire i___0_carry_i_2_n_0;
  wire i___0_carry_i_3_n_0;
  wire i___0_carry_i_4_n_0;
  wire i___0_carry_i_5_n_0;
  wire i__carry__0_i_1__0_n_0;
  wire i__carry__0_i_1__1_n_0;
  wire i__carry__0_i_1__2_n_0;
  wire i__carry__0_i_1_n_0;
  wire i__carry__0_i_2__0_n_0;
  wire i__carry__0_i_2__1_n_0;
  wire i__carry__0_i_2__2_n_0;
  wire i__carry__0_i_2_n_0;
  wire i__carry__0_i_3__0_n_0;
  wire i__carry__0_i_3__1_n_0;
  wire i__carry__0_i_3__2_n_0;
  wire i__carry__0_i_3_n_0;
  wire i__carry__0_i_4__0_n_0;
  wire i__carry__0_i_4__1_n_0;
  wire i__carry__0_i_4__2_n_0;
  wire i__carry__0_i_4_n_0;
  wire i__carry__0_i_5_n_3;
  wire i__carry__0_i_6_n_0;
  wire i__carry__0_i_7_n_0;
  wire i__carry__0_i_8_n_0;
  wire i__carry__1_i_1__0_n_0;
  wire i__carry__1_i_1__1_n_0;
  wire i__carry__1_i_1__2_n_0;
  wire i__carry__1_i_1_n_0;
  wire i__carry__1_i_2__0_n_0;
  wire i__carry__1_i_2__1_n_0;
  wire i__carry__1_i_2__2_n_0;
  wire i__carry__1_i_2_n_0;
  wire i__carry__1_i_3__0_n_0;
  wire i__carry__1_i_3__1_n_0;
  wire i__carry__1_i_3__2_n_0;
  wire i__carry__1_i_3_n_0;
  wire i__carry__1_i_4__0_n_0;
  wire i__carry__1_i_4__1_n_0;
  wire i__carry__1_i_4__2_n_0;
  wire i__carry__1_i_4_n_0;
  wire i__carry__1_i_5_n_3;
  wire i__carry__1_i_6_n_0;
  wire i__carry__2_i_1__0_n_0;
  wire i__carry__2_i_1__1_n_0;
  wire i__carry__2_i_1_n_0;
  wire i__carry__2_i_2__0_n_0;
  wire i__carry__2_i_2__1_n_0;
  wire i__carry__2_i_2_n_0;
  wire i__carry__2_i_3__0_n_0;
  wire i__carry__2_i_3_n_0;
  wire i__carry__2_i_4__0_n_0;
  wire i__carry__2_i_4_n_1;
  wire i__carry__2_i_4_n_3;
  wire i__carry__2_i_4_n_6;
  wire i__carry__2_i_5_n_0;
  wire i__carry__3_i_1_n_0;
  wire i__carry__3_i_2_n_0;
  wire i__carry__3_i_3_n_0;
  wire i__carry__3_i_4_n_0;
  wire i__carry__4_i_1_n_0;
  wire i__carry__4_i_2_n_0;
  wire i__carry__4_i_3_n_0;
  wire i__carry_i_1__0_n_0;
  wire i__carry_i_1__1_n_0;
  wire i__carry_i_1__2_n_0;
  wire i__carry_i_1_n_0;
  wire i__carry_i_2__0_n_0;
  wire i__carry_i_2__1_n_0;
  wire i__carry_i_2__2_n_0;
  wire i__carry_i_2_n_0;
  wire i__carry_i_3__0_n_0;
  wire i__carry_i_3__1_n_0;
  wire i__carry_i_3__2_n_0;
  wire i__carry_i_3_n_0;
  wire i__carry_i_4__0_n_0;
  wire i__carry_i_4__1_n_0;
  wire i__carry_i_4__2_n_0;
  wire i__carry_i_4_n_0;
  wire i__carry_i_5_n_0;
  wire i__carry_i_6_n_0;
  wire i__carry_i_7_n_0;
  wire i__carry_i_8_n_0;
  wire p_0_in;
  wire [13:0]phase;
  wire [13:0]s_axis_tdata_phase;
  wire [3:0]\NLW__inferred__1/i__carry_O_UNCONNECTED ;
  wire [3:0]\NLW__inferred__1/i__carry__0_O_UNCONNECTED ;
  wire [3:0]\NLW__inferred__1/i__carry__1_O_UNCONNECTED ;
  wire [3:2]\NLW__inferred__1/i__carry__2_CO_UNCONNECTED ;
  wire [3:0]\NLW__inferred__1/i__carry__2_O_UNCONNECTED ;
  wire [3:0]\NLW__inferred__4/i__carry_O_UNCONNECTED ;
  wire [3:0]\NLW__inferred__4/i__carry__0_O_UNCONNECTED ;
  wire [3:0]\NLW__inferred__4/i__carry__1_O_UNCONNECTED ;
  wire [3:3]\NLW__inferred__4/i__carry__2_CO_UNCONNECTED ;
  wire [3:0]\NLW__inferred__4/i__carry__2_O_UNCONNECTED ;
  wire [3:0]NLW_h10_carry_O_UNCONNECTED;
  wire [3:3]NLW_h10_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_h10_carry__0_O_UNCONNECTED;
  wire [3:1]NLW_h10_carry__0_i_7_CO_UNCONNECTED;
  wire [3:0]NLW_h10_carry__0_i_7_O_UNCONNECTED;
  wire [3:0]\NLW_h11_inferred__0/i__carry_O_UNCONNECTED ;
  wire [3:0]\NLW_h11_inferred__0/i__carry__0_O_UNCONNECTED ;
  wire [3:0]\NLW_h11_inferred__0/i__carry__1_O_UNCONNECTED ;
  wire [3:0]\NLW_h11_inferred__0/i__carry__2_O_UNCONNECTED ;
  wire [3:0]\NLW_h11_inferred__0/i__carry__3_O_UNCONNECTED ;
  wire [3:0]\NLW_h11_inferred__0/i__carry__4_O_UNCONNECTED ;
  wire [0:0]\NLW_h12_inferred__0/i__carry_O_UNCONNECTED ;
  wire [3:1]NLW_i__carry__0_i_5_CO_UNCONNECTED;
  wire [3:0]NLW_i__carry__0_i_5_O_UNCONNECTED;
  wire [3:1]NLW_i__carry__1_i_5_CO_UNCONNECTED;
  wire [3:2]NLW_i__carry__1_i_5_O_UNCONNECTED;
  wire [3:1]NLW_i__carry__2_i_4_CO_UNCONNECTED;
  wire [3:0]NLW_i__carry__2_i_4_O_UNCONNECTED;

  FDRE \A_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(cfg_data[0]),
        .Q(A[0]),
        .R(1'b0));
  FDRE \A_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(cfg_data[10]),
        .Q(A[10]),
        .R(1'b0));
  FDRE \A_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(cfg_data[11]),
        .Q(A[11]),
        .R(1'b0));
  FDRE \A_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(cfg_data[12]),
        .Q(A[12]),
        .R(1'b0));
  FDRE \A_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(cfg_data[1]),
        .Q(A[1]),
        .R(1'b0));
  FDRE \A_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(cfg_data[2]),
        .Q(A[2]),
        .R(1'b0));
  FDRE \A_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(cfg_data[3]),
        .Q(A[3]),
        .R(1'b0));
  FDRE \A_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(cfg_data[4]),
        .Q(A[4]),
        .R(1'b0));
  FDRE \A_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(cfg_data[5]),
        .Q(A[5]),
        .R(1'b0));
  FDRE \A_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(cfg_data[6]),
        .Q(A[6]),
        .R(1'b0));
  FDRE \A_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(cfg_data[7]),
        .Q(A[7]),
        .R(1'b0));
  FDRE \A_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(cfg_data[8]),
        .Q(A[8]),
        .R(1'b0));
  FDRE \A_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(cfg_data[9]),
        .Q(A[9]),
        .R(1'b0));
  CARRY4 \_inferred__1/i__carry 
       (.CI(1'b0),
        .CO({\_inferred__1/i__carry_n_0 ,\_inferred__1/i__carry_n_1 ,\_inferred__1/i__carry_n_2 ,\_inferred__1/i__carry_n_3 }),
        .CYINIT(1'b1),
        .DI(phase[3:0]),
        .O(\NLW__inferred__1/i__carry_O_UNCONNECTED [3:0]),
        .S({i__carry_i_1__1_n_0,i__carry_i_2__1_n_0,i__carry_i_3__1_n_0,i__carry_i_4__1_n_0}));
  CARRY4 \_inferred__1/i__carry__0 
       (.CI(\_inferred__1/i__carry_n_0 ),
        .CO({\_inferred__1/i__carry__0_n_0 ,\_inferred__1/i__carry__0_n_1 ,\_inferred__1/i__carry__0_n_2 ,\_inferred__1/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI(phase[7:4]),
        .O(\NLW__inferred__1/i__carry__0_O_UNCONNECTED [3:0]),
        .S({i__carry__0_i_1__1_n_0,i__carry__0_i_2__1_n_0,i__carry__0_i_3__1_n_0,i__carry__0_i_4__1_n_0}));
  CARRY4 \_inferred__1/i__carry__1 
       (.CI(\_inferred__1/i__carry__0_n_0 ),
        .CO({\_inferred__1/i__carry__1_n_0 ,\_inferred__1/i__carry__1_n_1 ,\_inferred__1/i__carry__1_n_2 ,\_inferred__1/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI(phase[11:8]),
        .O(\NLW__inferred__1/i__carry__1_O_UNCONNECTED [3:0]),
        .S({i__carry__1_i_1__1_n_0,i__carry__1_i_2__1_n_0,i__carry__1_i_3__1_n_0,i__carry__1_i_4__1_n_0}));
  CARRY4 \_inferred__1/i__carry__2 
       (.CI(\_inferred__1/i__carry__1_n_0 ),
        .CO({\NLW__inferred__1/i__carry__2_CO_UNCONNECTED [3:2],\_inferred__1/i__carry__2_n_2 ,\_inferred__1/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,phase[13:12]}),
        .O(\NLW__inferred__1/i__carry__2_O_UNCONNECTED [3:0]),
        .S({1'b0,1'b0,i__carry__2_i_1__1_n_0,i__carry__2_i_2__1_n_0}));
  CARRY4 \_inferred__4/i__carry 
       (.CI(1'b0),
        .CO({\_inferred__4/i__carry_n_0 ,\_inferred__4/i__carry_n_1 ,\_inferred__4/i__carry_n_2 ,\_inferred__4/i__carry_n_3 }),
        .CYINIT(1'b1),
        .DI(phase[3:0]),
        .O(\NLW__inferred__4/i__carry_O_UNCONNECTED [3:0]),
        .S({i__carry_i_1__0_n_0,i__carry_i_2__0_n_0,i__carry_i_3__0_n_0,i__carry_i_4__0_n_0}));
  CARRY4 \_inferred__4/i__carry__0 
       (.CI(\_inferred__4/i__carry_n_0 ),
        .CO({\_inferred__4/i__carry__0_n_0 ,\_inferred__4/i__carry__0_n_1 ,\_inferred__4/i__carry__0_n_2 ,\_inferred__4/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI(phase[7:4]),
        .O(\NLW__inferred__4/i__carry__0_O_UNCONNECTED [3:0]),
        .S({i__carry__0_i_1__0_n_0,i__carry__0_i_2__0_n_0,i__carry__0_i_3__0_n_0,i__carry__0_i_4__0_n_0}));
  CARRY4 \_inferred__4/i__carry__1 
       (.CI(\_inferred__4/i__carry__0_n_0 ),
        .CO({\_inferred__4/i__carry__1_n_0 ,\_inferred__4/i__carry__1_n_1 ,\_inferred__4/i__carry__1_n_2 ,\_inferred__4/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI(phase[11:8]),
        .O(\NLW__inferred__4/i__carry__1_O_UNCONNECTED [3:0]),
        .S({i__carry__1_i_1__2_n_0,i__carry__1_i_2__0_n_0,i__carry__1_i_3__0_n_0,i__carry__1_i_4__0_n_0}));
  CARRY4 \_inferred__4/i__carry__2 
       (.CI(\_inferred__4/i__carry__1_n_0 ),
        .CO({\NLW__inferred__4/i__carry__2_CO_UNCONNECTED [3],\_inferred__4/i__carry__2_n_1 ,\_inferred__4/i__carry__2_n_2 ,\_inferred__4/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,phase[13:12]}),
        .O(\NLW__inferred__4/i__carry__2_O_UNCONNECTED [3:0]),
        .S({1'b0,i__carry__2_i_1_n_0,i__carry__2_i_2_n_0,i__carry__2_i_3__0_n_0}));
  CARRY4 h10_carry
       (.CI(1'b0),
        .CO({h10_carry_n_0,h10_carry_n_1,h10_carry_n_2,h10_carry_n_3}),
        .CYINIT(1'b0),
        .DI({h10_carry_i_1_n_0,h10_carry_i_2_n_0,h10_carry_i_3_n_0,h10_carry_i_4_n_0}),
        .O(NLW_h10_carry_O_UNCONNECTED[3:0]),
        .S({h10_carry_i_5_n_0,h10_carry_i_6_n_0,h10_carry_i_7_n_0,h10_carry_i_8_n_0}));
  CARRY4 h10_carry__0
       (.CI(h10_carry_n_0),
        .CO({NLW_h10_carry__0_CO_UNCONNECTED[3],h10_carry__0_n_1,h10_carry__0_n_2,h10_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,h10_carry__0_i_1_n_0,h10_carry__0_i_2_n_0,h10_carry__0_i_3_n_0}),
        .O(NLW_h10_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,h10_carry__0_i_4_n_0,h10_carry__0_i_5_n_0,h10_carry__0_i_6_n_0}));
  LUT4 #(
    .INIT(16'h2F02)) 
    h10_carry__0_i_1
       (.I0(h11[12]),
        .I1(phase[12]),
        .I2(phase[13]),
        .I3(h11[13]),
        .O(h10_carry__0_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    h10_carry__0_i_2
       (.I0(h11[10]),
        .I1(phase[10]),
        .I2(phase[11]),
        .I3(h11[11]),
        .O(h10_carry__0_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    h10_carry__0_i_3
       (.I0(h11[8]),
        .I1(phase[8]),
        .I2(phase[9]),
        .I3(h11[9]),
        .O(h10_carry__0_i_3_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    h10_carry__0_i_4
       (.I0(h11[12]),
        .I1(phase[12]),
        .I2(h11[13]),
        .I3(phase[13]),
        .O(h10_carry__0_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    h10_carry__0_i_5
       (.I0(h11[10]),
        .I1(phase[10]),
        .I2(h11[11]),
        .I3(phase[11]),
        .O(h10_carry__0_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    h10_carry__0_i_6
       (.I0(h11[8]),
        .I1(phase[8]),
        .I2(h11[9]),
        .I3(phase[9]),
        .O(h10_carry__0_i_6_n_0));
  CARRY4 h10_carry__0_i_7
       (.CI(\h12_inferred__0/i___0_carry__1_n_0 ),
        .CO({NLW_h10_carry__0_i_7_CO_UNCONNECTED[3:1],h11[13]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_h10_carry__0_i_7_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,1'b1}));
  LUT4 #(
    .INIT(16'h2F02)) 
    h10_carry_i_1
       (.I0(h11[6]),
        .I1(phase[6]),
        .I2(phase[7]),
        .I3(h11[7]),
        .O(h10_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    h10_carry_i_2
       (.I0(h11[4]),
        .I1(phase[4]),
        .I2(phase[5]),
        .I3(h11[5]),
        .O(h10_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    h10_carry_i_3
       (.I0(h11[2]),
        .I1(phase[2]),
        .I2(phase[3]),
        .I3(h11[3]),
        .O(h10_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h1370)) 
    h10_carry_i_4
       (.I0(phase[0]),
        .I1(phase[1]),
        .I2(A[0]),
        .I3(A[1]),
        .O(h10_carry_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    h10_carry_i_5
       (.I0(h11[6]),
        .I1(phase[6]),
        .I2(h11[7]),
        .I3(phase[7]),
        .O(h10_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    h10_carry_i_6
       (.I0(h11[4]),
        .I1(phase[4]),
        .I2(h11[5]),
        .I3(phase[5]),
        .O(h10_carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    h10_carry_i_7
       (.I0(h11[2]),
        .I1(phase[2]),
        .I2(h11[3]),
        .I3(phase[3]),
        .O(h10_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h1881)) 
    h10_carry_i_8
       (.I0(phase[0]),
        .I1(A[0]),
        .I2(A[1]),
        .I3(phase[1]),
        .O(h10_carry_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \h11_inferred__0/i__carry 
       (.CI(1'b0),
        .CO({\h11_inferred__0/i__carry_n_0 ,\h11_inferred__0/i__carry_n_1 ,\h11_inferred__0/i__carry_n_2 ,\h11_inferred__0/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry_i_1__2_n_0,i__carry_i_2__2_n_0,i__carry_i_3__2_n_0,i__carry_i_4__2_n_0}),
        .O(\NLW_h11_inferred__0/i__carry_O_UNCONNECTED [3:0]),
        .S({i__carry_i_5_n_0,i__carry_i_6_n_0,i__carry_i_7_n_0,i__carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \h11_inferred__0/i__carry__0 
       (.CI(\h11_inferred__0/i__carry_n_0 ),
        .CO({\h11_inferred__0/i__carry__0_n_0 ,\h11_inferred__0/i__carry__0_n_1 ,\h11_inferred__0/i__carry__0_n_2 ,\h11_inferred__0/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry__0_i_1__2_n_0,i__carry__0_i_2__2_n_0,i__carry__0_i_3__2_n_0,i__carry__0_i_4__2_n_0}),
        .O(\NLW_h11_inferred__0/i__carry__0_O_UNCONNECTED [3:0]),
        .S({i__carry__0_i_5_n_3,i__carry__0_i_6_n_0,i__carry__0_i_7_n_0,i__carry__0_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \h11_inferred__0/i__carry__1 
       (.CI(\h11_inferred__0/i__carry__0_n_0 ),
        .CO({\h11_inferred__0/i__carry__1_n_0 ,\h11_inferred__0/i__carry__1_n_1 ,\h11_inferred__0/i__carry__1_n_2 ,\h11_inferred__0/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry__1_i_1__0_n_0,i__carry__1_i_2__2_n_0,i__carry__1_i_3__2_n_0,i__carry__1_i_4__2_n_0}),
        .O(\NLW_h11_inferred__0/i__carry__1_O_UNCONNECTED [3:0]),
        .S({i__carry__0_i_5_n_3,i__carry__0_i_5_n_3,i__carry__0_i_5_n_3,i__carry__0_i_5_n_3}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \h11_inferred__0/i__carry__2 
       (.CI(\h11_inferred__0/i__carry__1_n_0 ),
        .CO({\h11_inferred__0/i__carry__2_n_0 ,\h11_inferred__0/i__carry__2_n_1 ,\h11_inferred__0/i__carry__2_n_2 ,\h11_inferred__0/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry__2_i_1__0_n_0,i__carry__2_i_2__0_n_0,i__carry__2_i_3_n_0,i__carry__2_i_4__0_n_0}),
        .O(\NLW_h11_inferred__0/i__carry__2_O_UNCONNECTED [3:0]),
        .S({i__carry__0_i_5_n_3,i__carry__0_i_5_n_3,i__carry__0_i_5_n_3,i__carry__0_i_5_n_3}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \h11_inferred__0/i__carry__3 
       (.CI(\h11_inferred__0/i__carry__2_n_0 ),
        .CO({\h11_inferred__0/i__carry__3_n_0 ,\h11_inferred__0/i__carry__3_n_1 ,\h11_inferred__0/i__carry__3_n_2 ,\h11_inferred__0/i__carry__3_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry__3_i_1_n_0,i__carry__3_i_2_n_0,i__carry__3_i_3_n_0,i__carry__3_i_4_n_0}),
        .O(\NLW_h11_inferred__0/i__carry__3_O_UNCONNECTED [3:0]),
        .S({i__carry__0_i_5_n_3,i__carry__0_i_5_n_3,i__carry__0_i_5_n_3,i__carry__0_i_5_n_3}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \h11_inferred__0/i__carry__4 
       (.CI(\h11_inferred__0/i__carry__3_n_0 ),
        .CO({\h11_inferred__0/i__carry__4_n_0 ,\h11_inferred__0/i__carry__4_n_1 ,\h11_inferred__0/i__carry__4_n_2 ,\h11_inferred__0/i__carry__4_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,i__carry__4_i_1_n_0,i__carry__4_i_2_n_0,i__carry__4_i_3_n_0}),
        .O(\NLW_h11_inferred__0/i__carry__4_O_UNCONNECTED [3:0]),
        .S({i__carry__0_i_5_n_3,i__carry__0_i_5_n_3,i__carry__0_i_5_n_3,i__carry__0_i_5_n_3}));
  CARRY4 \h12_inferred__0/i___0_carry 
       (.CI(1'b0),
        .CO({\h12_inferred__0/i___0_carry_n_0 ,\h12_inferred__0/i___0_carry_n_1 ,\h12_inferred__0/i___0_carry_n_2 ,\h12_inferred__0/i___0_carry_n_3 }),
        .CYINIT(i___0_carry_i_1_n_0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({h11[4:2],\h12_inferred__0/i___0_carry_n_7 }),
        .S({i___0_carry_i_2_n_0,i___0_carry_i_3_n_0,i___0_carry_i_4_n_0,i___0_carry_i_5_n_0}));
  CARRY4 \h12_inferred__0/i___0_carry__0 
       (.CI(\h12_inferred__0/i___0_carry_n_0 ),
        .CO({\h12_inferred__0/i___0_carry__0_n_0 ,\h12_inferred__0/i___0_carry__0_n_1 ,\h12_inferred__0/i___0_carry__0_n_2 ,\h12_inferred__0/i___0_carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(h11[8:5]),
        .S({i___0_carry__0_i_1_n_0,i___0_carry__0_i_2_n_0,i___0_carry__0_i_3_n_0,i___0_carry__0_i_4_n_0}));
  CARRY4 \h12_inferred__0/i___0_carry__1 
       (.CI(\h12_inferred__0/i___0_carry__0_n_0 ),
        .CO({\h12_inferred__0/i___0_carry__1_n_0 ,\h12_inferred__0/i___0_carry__1_n_1 ,\h12_inferred__0/i___0_carry__1_n_2 ,\h12_inferred__0/i___0_carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI({i___0_carry__1_i_1_n_0,1'b0,1'b0,1'b0}),
        .O(h11[12:9]),
        .S({A[12],i___0_carry__1_i_2_n_0,i___0_carry__1_i_3_n_0,i___0_carry__1_i_4_n_0}));
  CARRY4 \h12_inferred__0/i__carry 
       (.CI(1'b0),
        .CO({\h12_inferred__0/i__carry_n_0 ,\h12_inferred__0/i__carry_n_1 ,\h12_inferred__0/i__carry_n_2 ,\h12_inferred__0/i__carry_n_3 }),
        .CYINIT(i___0_carry_i_1_n_0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\h12_inferred__0/i__carry_n_4 ,\h12_inferred__0/i__carry_n_5 ,\h12_inferred__0/i__carry_n_6 ,\NLW_h12_inferred__0/i__carry_O_UNCONNECTED [0]}),
        .S({i__carry_i_1_n_0,i__carry_i_2_n_0,i__carry_i_3_n_0,i__carry_i_4_n_0}));
  CARRY4 \h12_inferred__0/i__carry__0 
       (.CI(\h12_inferred__0/i__carry_n_0 ),
        .CO({\h12_inferred__0/i__carry__0_n_0 ,\h12_inferred__0/i__carry__0_n_1 ,\h12_inferred__0/i__carry__0_n_2 ,\h12_inferred__0/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\h12_inferred__0/i__carry__0_n_4 ,\h12_inferred__0/i__carry__0_n_5 ,\h12_inferred__0/i__carry__0_n_6 ,\h12_inferred__0/i__carry__0_n_7 }),
        .S({i__carry__0_i_1_n_0,i__carry__0_i_2_n_0,i__carry__0_i_3_n_0,i__carry__0_i_4_n_0}));
  CARRY4 \h12_inferred__0/i__carry__1 
       (.CI(\h12_inferred__0/i__carry__0_n_0 ),
        .CO({\h12_inferred__0/i__carry__1_n_0 ,\h12_inferred__0/i__carry__1_n_1 ,\h12_inferred__0/i__carry__1_n_2 ,\h12_inferred__0/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry__1_i_1_n_0,1'b0,1'b0,1'b0}),
        .O({\h12_inferred__0/i__carry__1_n_4 ,\h12_inferred__0/i__carry__1_n_5 ,\h12_inferred__0/i__carry__1_n_6 ,\h12_inferred__0/i__carry__1_n_7 }),
        .S({A[12],i__carry__1_i_2_n_0,i__carry__1_i_3_n_0,i__carry__1_i_4_n_0}));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h00000020)) 
    h1_i_1
       (.I0(aresetn),
        .I1(\h11_inferred__0/i__carry__4_n_0 ),
        .I2(\_inferred__1/i__carry__2_n_2 ),
        .I3(h10_carry__0_n_1),
        .I4(\_inferred__4/i__carry__2_n_1 ),
        .O(h1_i_1_n_0));
  FDRE h1_reg
       (.C(clk),
        .CE(1'b1),
        .D(h1_i_1_n_0),
        .Q(H1),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h02)) 
    h2_i_1
       (.I0(aresetn),
        .I1(\h11_inferred__0/i__carry__4_n_0 ),
        .I2(\_inferred__1/i__carry__2_n_2 ),
        .O(h2_i_1_n_0));
  FDRE h2_reg
       (.C(clk),
        .CE(1'b1),
        .D(h2_i_1_n_0),
        .Q(H2),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    i___0_carry__0_i_1
       (.I0(A[8]),
        .O(i___0_carry__0_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___0_carry__0_i_2
       (.I0(A[7]),
        .O(i___0_carry__0_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___0_carry__0_i_3
       (.I0(A[6]),
        .O(i___0_carry__0_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___0_carry__0_i_4
       (.I0(A[5]),
        .O(i___0_carry__0_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___0_carry__1_i_1
       (.I0(A[12]),
        .O(i___0_carry__1_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___0_carry__1_i_2
       (.I0(A[11]),
        .O(i___0_carry__1_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___0_carry__1_i_3
       (.I0(A[10]),
        .O(i___0_carry__1_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___0_carry__1_i_4
       (.I0(A[9]),
        .O(i___0_carry__1_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___0_carry_i_1
       (.I0(A[0]),
        .O(i___0_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___0_carry_i_2
       (.I0(A[4]),
        .O(i___0_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___0_carry_i_3
       (.I0(A[3]),
        .O(i___0_carry_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___0_carry_i_4
       (.I0(A[2]),
        .O(i___0_carry_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___0_carry_i_5
       (.I0(A[1]),
        .O(i___0_carry_i_5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__0_i_1
       (.I0(A[8]),
        .O(i__carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__0_i_1__0
       (.I0(phase[7]),
        .I1(A[7]),
        .O(i__carry__0_i_1__0_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__0_i_1__1
       (.I0(phase[7]),
        .I1(A[7]),
        .O(i__carry__0_i_1__1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__0_i_1__2
       (.I0(i__carry__0_i_5_n_3),
        .O(i__carry__0_i_1__2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__0_i_2
       (.I0(A[7]),
        .O(i__carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__0_i_2__0
       (.I0(phase[6]),
        .I1(A[6]),
        .O(i__carry__0_i_2__0_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__0_i_2__1
       (.I0(phase[6]),
        .I1(A[6]),
        .O(i__carry__0_i_2__1_n_0));
  LUT4 #(
    .INIT(16'h022F)) 
    i__carry__0_i_2__2
       (.I0(\h12_inferred__0/i__carry__1_n_4 ),
        .I1(phase[12]),
        .I2(i__carry__0_i_5_n_3),
        .I3(phase[13]),
        .O(i__carry__0_i_2__2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__0_i_3
       (.I0(A[6]),
        .O(i__carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__0_i_3__0
       (.I0(phase[5]),
        .I1(A[5]),
        .O(i__carry__0_i_3__0_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__0_i_3__1
       (.I0(phase[5]),
        .I1(A[5]),
        .O(i__carry__0_i_3__1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    i__carry__0_i_3__2
       (.I0(\h12_inferred__0/i__carry__1_n_6 ),
        .I1(phase[10]),
        .I2(phase[11]),
        .I3(\h12_inferred__0/i__carry__1_n_5 ),
        .O(i__carry__0_i_3__2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__0_i_4
       (.I0(A[5]),
        .O(i__carry__0_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__0_i_4__0
       (.I0(phase[4]),
        .I1(A[4]),
        .O(i__carry__0_i_4__0_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__0_i_4__1
       (.I0(phase[4]),
        .I1(A[4]),
        .O(i__carry__0_i_4__1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    i__carry__0_i_4__2
       (.I0(\h12_inferred__0/i__carry__0_n_4 ),
        .I1(phase[8]),
        .I2(phase[9]),
        .I3(\h12_inferred__0/i__carry__1_n_7 ),
        .O(i__carry__0_i_4__2_n_0));
  CARRY4 i__carry__0_i_5
       (.CI(\h12_inferred__0/i__carry__1_n_0 ),
        .CO({NLW_i__carry__0_i_5_CO_UNCONNECTED[3:1],i__carry__0_i_5_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_i__carry__0_i_5_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,1'b1}));
  LUT4 #(
    .INIT(16'h0990)) 
    i__carry__0_i_6
       (.I0(\h12_inferred__0/i__carry__1_n_4 ),
        .I1(phase[12]),
        .I2(i__carry__0_i_5_n_3),
        .I3(phase[13]),
        .O(i__carry__0_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry__0_i_7
       (.I0(\h12_inferred__0/i__carry__1_n_6 ),
        .I1(phase[10]),
        .I2(\h12_inferred__0/i__carry__1_n_5 ),
        .I3(phase[11]),
        .O(i__carry__0_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry__0_i_8
       (.I0(\h12_inferred__0/i__carry__0_n_4 ),
        .I1(phase[8]),
        .I2(\h12_inferred__0/i__carry__1_n_7 ),
        .I3(phase[9]),
        .O(i__carry__0_i_8_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__1_i_1
       (.I0(A[12]),
        .O(i__carry__1_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__1_i_1__0
       (.I0(i__carry__0_i_5_n_3),
        .O(i__carry__1_i_1__0_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__1_i_1__1
       (.I0(phase[11]),
        .I1(h12[11]),
        .O(i__carry__1_i_1__1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__1_i_1__2
       (.I0(phase[11]),
        .I1(A[11]),
        .O(i__carry__1_i_1__2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__1_i_2
       (.I0(A[11]),
        .O(i__carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__1_i_2__0
       (.I0(phase[10]),
        .I1(A[10]),
        .O(i__carry__1_i_2__0_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__1_i_2__1
       (.I0(phase[10]),
        .I1(A[10]),
        .O(i__carry__1_i_2__1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__1_i_2__2
       (.I0(i__carry__0_i_5_n_3),
        .O(i__carry__1_i_2__2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__1_i_3
       (.I0(A[10]),
        .O(i__carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__1_i_3__0
       (.I0(phase[9]),
        .I1(A[9]),
        .O(i__carry__1_i_3__0_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__1_i_3__1
       (.I0(phase[9]),
        .I1(A[9]),
        .O(i__carry__1_i_3__1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__1_i_3__2
       (.I0(i__carry__0_i_5_n_3),
        .O(i__carry__1_i_3__2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__1_i_4
       (.I0(A[9]),
        .O(i__carry__1_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__1_i_4__0
       (.I0(phase[8]),
        .I1(A[8]),
        .O(i__carry__1_i_4__0_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__1_i_4__1
       (.I0(phase[8]),
        .I1(A[8]),
        .O(i__carry__1_i_4__1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__1_i_4__2
       (.I0(i__carry__0_i_5_n_3),
        .O(i__carry__1_i_4__2_n_0));
  CARRY4 i__carry__1_i_5
       (.CI(1'b0),
        .CO({NLW_i__carry__1_i_5_CO_UNCONNECTED[3],h12[13],NLW_i__carry__1_i_5_CO_UNCONNECTED[1],i__carry__1_i_5_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,A[12],1'b0}),
        .O({NLW_i__carry__1_i_5_O_UNCONNECTED[3:2],h12[12:11]}),
        .S({1'b0,1'b1,i__carry__1_i_6_n_0,A[11]}));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__1_i_6
       (.I0(A[12]),
        .O(i__carry__1_i_6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__2_i_1
       (.I0(i__carry__2_i_4_n_1),
        .O(i__carry__2_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__2_i_1__0
       (.I0(i__carry__0_i_5_n_3),
        .O(i__carry__2_i_1__0_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__2_i_1__1
       (.I0(phase[13]),
        .I1(h12[13]),
        .O(i__carry__2_i_1__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_2
       (.I0(phase[13]),
        .I1(i__carry__2_i_4_n_1),
        .O(i__carry__2_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__2_i_2__0
       (.I0(i__carry__0_i_5_n_3),
        .O(i__carry__2_i_2__0_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__2_i_2__1
       (.I0(phase[12]),
        .I1(h12[12]),
        .O(i__carry__2_i_2__1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__2_i_3
       (.I0(i__carry__0_i_5_n_3),
        .O(i__carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__2_i_3__0
       (.I0(phase[12]),
        .I1(i__carry__2_i_4_n_6),
        .O(i__carry__2_i_3__0_n_0));
  CARRY4 i__carry__2_i_4
       (.CI(1'b0),
        .CO({NLW_i__carry__2_i_4_CO_UNCONNECTED[3],i__carry__2_i_4_n_1,NLW_i__carry__2_i_4_CO_UNCONNECTED[1],i__carry__2_i_4_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,A[12],1'b0}),
        .O({NLW_i__carry__2_i_4_O_UNCONNECTED[3:2],i__carry__2_i_4_n_6,NLW_i__carry__2_i_4_O_UNCONNECTED[0]}),
        .S({1'b0,1'b1,i__carry__2_i_5_n_0,A[11]}));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__2_i_4__0
       (.I0(i__carry__0_i_5_n_3),
        .O(i__carry__2_i_4__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__2_i_5
       (.I0(A[12]),
        .O(i__carry__2_i_5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__3_i_1
       (.I0(i__carry__0_i_5_n_3),
        .O(i__carry__3_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__3_i_2
       (.I0(i__carry__0_i_5_n_3),
        .O(i__carry__3_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__3_i_3
       (.I0(i__carry__0_i_5_n_3),
        .O(i__carry__3_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__3_i_4
       (.I0(i__carry__0_i_5_n_3),
        .O(i__carry__3_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__4_i_1
       (.I0(i__carry__0_i_5_n_3),
        .O(i__carry__4_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__4_i_2
       (.I0(i__carry__0_i_5_n_3),
        .O(i__carry__4_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__4_i_3
       (.I0(i__carry__0_i_5_n_3),
        .O(i__carry__4_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_1
       (.I0(A[4]),
        .O(i__carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry_i_1__0
       (.I0(phase[3]),
        .I1(A[3]),
        .O(i__carry_i_1__0_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry_i_1__1
       (.I0(phase[3]),
        .I1(A[3]),
        .O(i__carry_i_1__1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    i__carry_i_1__2
       (.I0(\h12_inferred__0/i__carry__0_n_6 ),
        .I1(phase[6]),
        .I2(phase[7]),
        .I3(\h12_inferred__0/i__carry__0_n_5 ),
        .O(i__carry_i_1__2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_2
       (.I0(A[3]),
        .O(i__carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry_i_2__0
       (.I0(phase[2]),
        .I1(A[2]),
        .O(i__carry_i_2__0_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry_i_2__1
       (.I0(phase[2]),
        .I1(A[2]),
        .O(i__carry_i_2__1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    i__carry_i_2__2
       (.I0(\h12_inferred__0/i__carry_n_4 ),
        .I1(phase[4]),
        .I2(phase[5]),
        .I3(\h12_inferred__0/i__carry__0_n_7 ),
        .O(i__carry_i_2__2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_3
       (.I0(A[2]),
        .O(i__carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry_i_3__0
       (.I0(phase[1]),
        .I1(A[1]),
        .O(i__carry_i_3__0_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry_i_3__1
       (.I0(phase[1]),
        .I1(A[1]),
        .O(i__carry_i_3__1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    i__carry_i_3__2
       (.I0(\h12_inferred__0/i__carry_n_6 ),
        .I1(phase[2]),
        .I2(phase[3]),
        .I3(\h12_inferred__0/i__carry_n_5 ),
        .O(i__carry_i_3__2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_4
       (.I0(A[1]),
        .O(i__carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry_i_4__0
       (.I0(phase[0]),
        .I1(A[0]),
        .O(i__carry_i_4__0_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry_i_4__1
       (.I0(phase[0]),
        .I1(A[0]),
        .O(i__carry_i_4__1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    i__carry_i_4__2
       (.I0(A[0]),
        .I1(phase[0]),
        .I2(phase[1]),
        .I3(\h12_inferred__0/i___0_carry_n_7 ),
        .O(i__carry_i_4__2_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry_i_5
       (.I0(\h12_inferred__0/i__carry__0_n_6 ),
        .I1(phase[6]),
        .I2(\h12_inferred__0/i__carry__0_n_5 ),
        .I3(phase[7]),
        .O(i__carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry_i_6
       (.I0(\h12_inferred__0/i__carry_n_4 ),
        .I1(phase[4]),
        .I2(\h12_inferred__0/i__carry__0_n_7 ),
        .I3(phase[5]),
        .O(i__carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry_i_7
       (.I0(\h12_inferred__0/i__carry_n_6 ),
        .I1(phase[2]),
        .I2(\h12_inferred__0/i__carry_n_5 ),
        .I3(phase[3]),
        .O(i__carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry_i_8
       (.I0(A[0]),
        .I1(phase[0]),
        .I2(\h12_inferred__0/i___0_carry_n_7 ),
        .I3(phase[1]),
        .O(i__carry_i_8_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    \phase[13]_i_1 
       (.I0(aresetn),
        .O(p_0_in));
  FDRE \phase_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(s_axis_tdata_phase[0]),
        .Q(phase[0]),
        .R(p_0_in));
  FDRE \phase_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(s_axis_tdata_phase[10]),
        .Q(phase[10]),
        .R(p_0_in));
  FDRE \phase_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(s_axis_tdata_phase[11]),
        .Q(phase[11]),
        .R(p_0_in));
  FDRE \phase_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(s_axis_tdata_phase[12]),
        .Q(phase[12]),
        .R(p_0_in));
  FDRE \phase_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(s_axis_tdata_phase[13]),
        .Q(phase[13]),
        .R(p_0_in));
  FDRE \phase_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(s_axis_tdata_phase[1]),
        .Q(phase[1]),
        .R(p_0_in));
  FDRE \phase_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(s_axis_tdata_phase[2]),
        .Q(phase[2]),
        .R(p_0_in));
  FDRE \phase_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(s_axis_tdata_phase[3]),
        .Q(phase[3]),
        .R(p_0_in));
  FDRE \phase_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(s_axis_tdata_phase[4]),
        .Q(phase[4]),
        .R(p_0_in));
  FDRE \phase_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(s_axis_tdata_phase[5]),
        .Q(phase[5]),
        .R(p_0_in));
  FDRE \phase_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(s_axis_tdata_phase[6]),
        .Q(phase[6]),
        .R(p_0_in));
  FDRE \phase_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(s_axis_tdata_phase[7]),
        .Q(phase[7]),
        .R(p_0_in));
  FDRE \phase_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(s_axis_tdata_phase[8]),
        .Q(phase[8]),
        .R(p_0_in));
  FDRE \phase_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(s_axis_tdata_phase[9]),
        .Q(phase[9]),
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
