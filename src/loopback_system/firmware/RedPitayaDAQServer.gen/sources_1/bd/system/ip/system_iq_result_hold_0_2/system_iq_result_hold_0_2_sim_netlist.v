// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Tue Nov 24 07:28:14 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Vivado/xc7z020/loopback_system/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_iq_result_hold_0_2/system_iq_result_hold_0_2_sim_netlist.v
// Design      : system_iq_result_hold_0_2
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "system_iq_result_hold_0_2,iq_result_hold,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "iq_result_hold,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module system_iq_result_hold_0_2
   (aclk,
    aresetn,
    s_axis_tdata,
    s_axis_tvalid,
    sts_data);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 aclk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF S_AXIS, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS TDATA" *) input [47:0]s_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS TVALID" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXIS, TDATA_NUM_BYTES 6, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {TDATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 48} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} struct {field_real {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value real} enabled {attribs {resolve_type generated dependency polar_mag_enabled format bool minimum {} maximum {}} value true} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency polar_mag_width format long minimum {} maximum {}} value 24} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type generated dependency polar_mag_fractwidth format long minimum {} maximum {}} value 22} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}} field_phase {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value phase} enabled {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency polar_phase_width format long minimum {} maximum {}} value 24} bitoffset {attribs {resolve_type generated dependency polar_phase_offset format long minimum {} maximum {}} value 24} real {fixed {fractwidth {attribs {resolve_type generated dependency polar_phase_fractwidth format long minimum {} maximum {}} value 21} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}}} TDATA_WIDTH 48 TUSER {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} struct {field_cartesian_tuser {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value cartesian_tuser} enabled {attribs {resolve_type generated dependency cart_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency cart_width format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} integer {signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}} field_phase_tuser {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value phase_tuser} enabled {attribs {resolve_type generated dependency phase_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency phase_width format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency phase_offset format long minimum {} maximum {}} value 0} integer {signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}}}}} TUSER_WIDTH 0}, INSERT_VIP 0" *) input s_axis_tvalid;
  output [95:0]sts_data;

  wire aclk;
  wire aresetn;
  wire [47:0]s_axis_tdata;
  wire s_axis_tvalid;
  wire [95:0]\^sts_data ;

  assign sts_data[95:64] = \^sts_data [95:64];
  assign sts_data[63] = \^sts_data [55];
  assign sts_data[62] = \^sts_data [55];
  assign sts_data[61] = \^sts_data [55];
  assign sts_data[60] = \^sts_data [55];
  assign sts_data[59] = \^sts_data [55];
  assign sts_data[58] = \^sts_data [55];
  assign sts_data[57] = \^sts_data [55];
  assign sts_data[56] = \^sts_data [55];
  assign sts_data[55:32] = \^sts_data [55:32];
  assign sts_data[31] = \^sts_data [23];
  assign sts_data[30] = \^sts_data [23];
  assign sts_data[29] = \^sts_data [23];
  assign sts_data[28] = \^sts_data [23];
  assign sts_data[27] = \^sts_data [23];
  assign sts_data[26] = \^sts_data [23];
  assign sts_data[25] = \^sts_data [23];
  assign sts_data[24] = \^sts_data [23];
  assign sts_data[23:0] = \^sts_data [23:0];
  system_iq_result_hold_0_2_iq_result_hold inst
       (.aclk(aclk),
        .aresetn(aresetn),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tvalid(s_axis_tvalid),
        .sts_data({\^sts_data [95:64],\^sts_data [55:32],\^sts_data [23:0]}));
endmodule

(* ORIG_REF_NAME = "iq_result_hold" *) 
module system_iq_result_hold_0_2_iq_result_hold
   (sts_data,
    s_axis_tvalid,
    s_axis_tdata,
    aclk,
    aresetn);
  output [79:0]sts_data;
  input s_axis_tvalid;
  input [47:0]s_axis_tdata;
  input aclk;
  input aresetn;

  wire aclk;
  wire aresetn;
  wire clear;
  wire \count[3]_i_2_n_0 ;
  wire \count_reg[11]_i_1_n_0 ;
  wire \count_reg[11]_i_1_n_1 ;
  wire \count_reg[11]_i_1_n_2 ;
  wire \count_reg[11]_i_1_n_3 ;
  wire \count_reg[11]_i_1_n_4 ;
  wire \count_reg[11]_i_1_n_5 ;
  wire \count_reg[11]_i_1_n_6 ;
  wire \count_reg[11]_i_1_n_7 ;
  wire \count_reg[15]_i_1_n_0 ;
  wire \count_reg[15]_i_1_n_1 ;
  wire \count_reg[15]_i_1_n_2 ;
  wire \count_reg[15]_i_1_n_3 ;
  wire \count_reg[15]_i_1_n_4 ;
  wire \count_reg[15]_i_1_n_5 ;
  wire \count_reg[15]_i_1_n_6 ;
  wire \count_reg[15]_i_1_n_7 ;
  wire \count_reg[19]_i_1_n_0 ;
  wire \count_reg[19]_i_1_n_1 ;
  wire \count_reg[19]_i_1_n_2 ;
  wire \count_reg[19]_i_1_n_3 ;
  wire \count_reg[19]_i_1_n_4 ;
  wire \count_reg[19]_i_1_n_5 ;
  wire \count_reg[19]_i_1_n_6 ;
  wire \count_reg[19]_i_1_n_7 ;
  wire \count_reg[23]_i_1_n_0 ;
  wire \count_reg[23]_i_1_n_1 ;
  wire \count_reg[23]_i_1_n_2 ;
  wire \count_reg[23]_i_1_n_3 ;
  wire \count_reg[23]_i_1_n_4 ;
  wire \count_reg[23]_i_1_n_5 ;
  wire \count_reg[23]_i_1_n_6 ;
  wire \count_reg[23]_i_1_n_7 ;
  wire \count_reg[27]_i_1_n_0 ;
  wire \count_reg[27]_i_1_n_1 ;
  wire \count_reg[27]_i_1_n_2 ;
  wire \count_reg[27]_i_1_n_3 ;
  wire \count_reg[27]_i_1_n_4 ;
  wire \count_reg[27]_i_1_n_5 ;
  wire \count_reg[27]_i_1_n_6 ;
  wire \count_reg[27]_i_1_n_7 ;
  wire \count_reg[31]_i_2_n_1 ;
  wire \count_reg[31]_i_2_n_2 ;
  wire \count_reg[31]_i_2_n_3 ;
  wire \count_reg[31]_i_2_n_4 ;
  wire \count_reg[31]_i_2_n_5 ;
  wire \count_reg[31]_i_2_n_6 ;
  wire \count_reg[31]_i_2_n_7 ;
  wire \count_reg[3]_i_1_n_0 ;
  wire \count_reg[3]_i_1_n_1 ;
  wire \count_reg[3]_i_1_n_2 ;
  wire \count_reg[3]_i_1_n_3 ;
  wire \count_reg[3]_i_1_n_4 ;
  wire \count_reg[3]_i_1_n_5 ;
  wire \count_reg[3]_i_1_n_6 ;
  wire \count_reg[3]_i_1_n_7 ;
  wire \count_reg[7]_i_1_n_0 ;
  wire \count_reg[7]_i_1_n_1 ;
  wire \count_reg[7]_i_1_n_2 ;
  wire \count_reg[7]_i_1_n_3 ;
  wire \count_reg[7]_i_1_n_4 ;
  wire \count_reg[7]_i_1_n_5 ;
  wire \count_reg[7]_i_1_n_6 ;
  wire \count_reg[7]_i_1_n_7 ;
  wire [47:0]s_axis_tdata;
  wire s_axis_tvalid;
  wire [79:0]sts_data;
  wire [3:3]\NLW_count_reg[31]_i_2_CO_UNCONNECTED ;

  FDRE #(
    .INIT(1'b0)) 
    \amplitude_reg[0] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[0]),
        .Q(sts_data[0]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \amplitude_reg[10] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[10]),
        .Q(sts_data[10]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \amplitude_reg[11] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[11]),
        .Q(sts_data[11]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \amplitude_reg[12] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[12]),
        .Q(sts_data[12]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \amplitude_reg[13] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[13]),
        .Q(sts_data[13]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \amplitude_reg[14] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[14]),
        .Q(sts_data[14]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \amplitude_reg[15] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[15]),
        .Q(sts_data[15]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \amplitude_reg[16] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[16]),
        .Q(sts_data[16]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \amplitude_reg[17] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[17]),
        .Q(sts_data[17]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \amplitude_reg[18] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[18]),
        .Q(sts_data[18]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \amplitude_reg[19] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[19]),
        .Q(sts_data[19]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \amplitude_reg[1] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[1]),
        .Q(sts_data[1]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \amplitude_reg[20] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[20]),
        .Q(sts_data[20]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \amplitude_reg[21] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[21]),
        .Q(sts_data[21]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \amplitude_reg[22] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[22]),
        .Q(sts_data[22]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \amplitude_reg[23] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[23]),
        .Q(sts_data[23]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \amplitude_reg[2] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[2]),
        .Q(sts_data[2]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \amplitude_reg[3] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[3]),
        .Q(sts_data[3]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \amplitude_reg[4] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[4]),
        .Q(sts_data[4]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \amplitude_reg[5] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[5]),
        .Q(sts_data[5]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \amplitude_reg[6] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[6]),
        .Q(sts_data[6]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \amplitude_reg[7] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[7]),
        .Q(sts_data[7]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \amplitude_reg[8] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[8]),
        .Q(sts_data[8]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \amplitude_reg[9] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[9]),
        .Q(sts_data[9]),
        .R(clear));
  LUT1 #(
    .INIT(2'h1)) 
    \count[31]_i_1 
       (.I0(aresetn),
        .O(clear));
  LUT1 #(
    .INIT(2'h1)) 
    \count[3]_i_2 
       (.I0(sts_data[48]),
        .O(\count[3]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[0] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[3]_i_1_n_7 ),
        .Q(sts_data[48]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[10] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[11]_i_1_n_5 ),
        .Q(sts_data[58]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[11] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[11]_i_1_n_4 ),
        .Q(sts_data[59]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \count_reg[11]_i_1 
       (.CI(\count_reg[7]_i_1_n_0 ),
        .CO({\count_reg[11]_i_1_n_0 ,\count_reg[11]_i_1_n_1 ,\count_reg[11]_i_1_n_2 ,\count_reg[11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\count_reg[11]_i_1_n_4 ,\count_reg[11]_i_1_n_5 ,\count_reg[11]_i_1_n_6 ,\count_reg[11]_i_1_n_7 }),
        .S(sts_data[59:56]));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[12] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[15]_i_1_n_7 ),
        .Q(sts_data[60]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[13] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[15]_i_1_n_6 ),
        .Q(sts_data[61]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[14] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[15]_i_1_n_5 ),
        .Q(sts_data[62]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[15] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[15]_i_1_n_4 ),
        .Q(sts_data[63]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \count_reg[15]_i_1 
       (.CI(\count_reg[11]_i_1_n_0 ),
        .CO({\count_reg[15]_i_1_n_0 ,\count_reg[15]_i_1_n_1 ,\count_reg[15]_i_1_n_2 ,\count_reg[15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\count_reg[15]_i_1_n_4 ,\count_reg[15]_i_1_n_5 ,\count_reg[15]_i_1_n_6 ,\count_reg[15]_i_1_n_7 }),
        .S(sts_data[63:60]));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[16] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[19]_i_1_n_7 ),
        .Q(sts_data[64]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[17] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[19]_i_1_n_6 ),
        .Q(sts_data[65]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[18] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[19]_i_1_n_5 ),
        .Q(sts_data[66]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[19] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[19]_i_1_n_4 ),
        .Q(sts_data[67]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \count_reg[19]_i_1 
       (.CI(\count_reg[15]_i_1_n_0 ),
        .CO({\count_reg[19]_i_1_n_0 ,\count_reg[19]_i_1_n_1 ,\count_reg[19]_i_1_n_2 ,\count_reg[19]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\count_reg[19]_i_1_n_4 ,\count_reg[19]_i_1_n_5 ,\count_reg[19]_i_1_n_6 ,\count_reg[19]_i_1_n_7 }),
        .S(sts_data[67:64]));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[1] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[3]_i_1_n_6 ),
        .Q(sts_data[49]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[20] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[23]_i_1_n_7 ),
        .Q(sts_data[68]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[21] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[23]_i_1_n_6 ),
        .Q(sts_data[69]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[22] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[23]_i_1_n_5 ),
        .Q(sts_data[70]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[23] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[23]_i_1_n_4 ),
        .Q(sts_data[71]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \count_reg[23]_i_1 
       (.CI(\count_reg[19]_i_1_n_0 ),
        .CO({\count_reg[23]_i_1_n_0 ,\count_reg[23]_i_1_n_1 ,\count_reg[23]_i_1_n_2 ,\count_reg[23]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\count_reg[23]_i_1_n_4 ,\count_reg[23]_i_1_n_5 ,\count_reg[23]_i_1_n_6 ,\count_reg[23]_i_1_n_7 }),
        .S(sts_data[71:68]));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[24] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[27]_i_1_n_7 ),
        .Q(sts_data[72]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[25] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[27]_i_1_n_6 ),
        .Q(sts_data[73]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[26] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[27]_i_1_n_5 ),
        .Q(sts_data[74]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[27] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[27]_i_1_n_4 ),
        .Q(sts_data[75]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \count_reg[27]_i_1 
       (.CI(\count_reg[23]_i_1_n_0 ),
        .CO({\count_reg[27]_i_1_n_0 ,\count_reg[27]_i_1_n_1 ,\count_reg[27]_i_1_n_2 ,\count_reg[27]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\count_reg[27]_i_1_n_4 ,\count_reg[27]_i_1_n_5 ,\count_reg[27]_i_1_n_6 ,\count_reg[27]_i_1_n_7 }),
        .S(sts_data[75:72]));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[28] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[31]_i_2_n_7 ),
        .Q(sts_data[76]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[29] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[31]_i_2_n_6 ),
        .Q(sts_data[77]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[2] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[3]_i_1_n_5 ),
        .Q(sts_data[50]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[30] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[31]_i_2_n_5 ),
        .Q(sts_data[78]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[31] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[31]_i_2_n_4 ),
        .Q(sts_data[79]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \count_reg[31]_i_2 
       (.CI(\count_reg[27]_i_1_n_0 ),
        .CO({\NLW_count_reg[31]_i_2_CO_UNCONNECTED [3],\count_reg[31]_i_2_n_1 ,\count_reg[31]_i_2_n_2 ,\count_reg[31]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\count_reg[31]_i_2_n_4 ,\count_reg[31]_i_2_n_5 ,\count_reg[31]_i_2_n_6 ,\count_reg[31]_i_2_n_7 }),
        .S(sts_data[79:76]));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[3] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[3]_i_1_n_4 ),
        .Q(sts_data[51]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \count_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\count_reg[3]_i_1_n_0 ,\count_reg[3]_i_1_n_1 ,\count_reg[3]_i_1_n_2 ,\count_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\count_reg[3]_i_1_n_4 ,\count_reg[3]_i_1_n_5 ,\count_reg[3]_i_1_n_6 ,\count_reg[3]_i_1_n_7 }),
        .S({sts_data[51:49],\count[3]_i_2_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[4] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[7]_i_1_n_7 ),
        .Q(sts_data[52]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[5] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[7]_i_1_n_6 ),
        .Q(sts_data[53]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[6] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[7]_i_1_n_5 ),
        .Q(sts_data[54]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[7] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[7]_i_1_n_4 ),
        .Q(sts_data[55]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \count_reg[7]_i_1 
       (.CI(\count_reg[3]_i_1_n_0 ),
        .CO({\count_reg[7]_i_1_n_0 ,\count_reg[7]_i_1_n_1 ,\count_reg[7]_i_1_n_2 ,\count_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\count_reg[7]_i_1_n_4 ,\count_reg[7]_i_1_n_5 ,\count_reg[7]_i_1_n_6 ,\count_reg[7]_i_1_n_7 }),
        .S(sts_data[55:52]));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[8] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[11]_i_1_n_7 ),
        .Q(sts_data[56]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[9] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(\count_reg[11]_i_1_n_6 ),
        .Q(sts_data[57]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \phase_reg[0] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[24]),
        .Q(sts_data[24]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \phase_reg[10] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[34]),
        .Q(sts_data[34]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \phase_reg[11] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[35]),
        .Q(sts_data[35]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \phase_reg[12] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[36]),
        .Q(sts_data[36]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \phase_reg[13] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[37]),
        .Q(sts_data[37]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \phase_reg[14] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[38]),
        .Q(sts_data[38]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \phase_reg[15] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[39]),
        .Q(sts_data[39]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \phase_reg[16] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[40]),
        .Q(sts_data[40]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \phase_reg[17] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[41]),
        .Q(sts_data[41]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \phase_reg[18] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[42]),
        .Q(sts_data[42]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \phase_reg[19] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[43]),
        .Q(sts_data[43]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \phase_reg[1] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[25]),
        .Q(sts_data[25]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \phase_reg[20] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[44]),
        .Q(sts_data[44]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \phase_reg[21] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[45]),
        .Q(sts_data[45]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \phase_reg[22] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[46]),
        .Q(sts_data[46]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \phase_reg[23] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[47]),
        .Q(sts_data[47]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \phase_reg[2] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[26]),
        .Q(sts_data[26]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \phase_reg[3] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[27]),
        .Q(sts_data[27]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \phase_reg[4] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[28]),
        .Q(sts_data[28]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \phase_reg[5] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[29]),
        .Q(sts_data[29]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \phase_reg[6] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[30]),
        .Q(sts_data[30]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \phase_reg[7] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[31]),
        .Q(sts_data[31]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \phase_reg[8] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[32]),
        .Q(sts_data[32]),
        .R(clear));
  FDRE #(
    .INIT(1'b0)) 
    \phase_reg[9] 
       (.C(aclk),
        .CE(s_axis_tvalid),
        .D(s_axis_tdata[33]),
        .Q(sts_data[33]),
        .R(clear));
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
