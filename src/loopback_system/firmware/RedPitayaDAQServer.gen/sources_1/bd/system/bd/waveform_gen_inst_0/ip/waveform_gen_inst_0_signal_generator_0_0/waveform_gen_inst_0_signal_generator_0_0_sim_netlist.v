// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:47:06 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/bd/waveform_gen_inst_0/ip/waveform_gen_inst_0_signal_generator_0_0/waveform_gen_inst_0_signal_generator_0_0_sim_netlist.v
// Design      : waveform_gen_inst_0_signal_generator_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "waveform_gen_inst_0_signal_generator_0_0,signal_generator,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "package_project" *) 
(* X_CORE_INFO = "signal_generator,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module waveform_gen_inst_0_signal_generator_0_0
   (s_axis_tdata,
    s_axis_tvalid,
    s_axis_tdata_phase,
    s_axis_tvalid_phase,
    cfg_data,
    m_axis_tvalid,
    m_axis_tdata,
    clk,
    aresetn);
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TDATA" *) input [15:0]s_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TVALID" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axis, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {TDATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 16} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} array_type {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value chan} size {attribs {resolve_type generated dependency chan_size format long minimum {} maximum {}} value 1} stride {attribs {resolve_type generated dependency chan_stride format long minimum {} maximum {}} value 16} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 16} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} struct {field_cosine {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value cosine} enabled {attribs {resolve_type generated dependency cosine_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency cosine_width format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type generated dependency cosine_fractwidth format long minimum {} maximum {}} value 14} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}} field_sine {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value sine} enabled {attribs {resolve_type generated dependency sine_enabled format bool minimum {} maximum {}} value true} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency sine_width format long minimum {} maximum {}} value 16} bitoffset {attribs {resolve_type generated dependency sine_offset format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type generated dependency sine_fractwidth format long minimum {} maximum {}} value 14} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}}}}} TDATA_WIDTH 16 TUSER {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} struct {field_chanid {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value chanid} enabled {attribs {resolve_type generated dependency chanid_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency chanid_width format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} integer {signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}} field_user {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value user} enabled {attribs {resolve_type generated dependency user_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency user_width format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency user_offset format long minimum {} maximum {}} value 0}}}}}} TUSER_WIDTH 0}, INSERT_VIP 0" *) input s_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis_phase TDATA" *) input [47:0]s_axis_tdata_phase;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis_phase TVALID" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axis_phase, TDATA_NUM_BYTES 6, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {TDATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 48} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} array_type {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value chan} size {attribs {resolve_type generated dependency chan_size format long minimum {} maximum {}} value 1} stride {attribs {resolve_type generated dependency chan_stride format long minimum {} maximum {}} value 48} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 48} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} struct {field_phase_out {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value phase_out} enabled {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency phase_width format long minimum {} maximum {}} value 48} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type generated dependency phase_fractwidth format long minimum {} maximum {}} value 48} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}}}}}}}} TDATA_WIDTH 48 TUSER {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} struct {field_chanid {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value chanid} enabled {attribs {resolve_type generated dependency chanid_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency chanid_width format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} integer {signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}} field_user {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value user} enabled {attribs {resolve_type generated dependency user_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency user_width format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency user_offset format long minimum {} maximum {}} value 0}}}}}} TUSER_WIDTH 0}, INSERT_VIP 0" *) input s_axis_tvalid_phase;
  input [47:0]cfg_data;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TVALID" *) output m_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TDATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME m_axis, FREQ_HZ 125000000, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA undef, INSERT_VIP 0" *) output [15:0]m_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF m_axis:s_axis:s_axis_phase, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input aresetn;

  wire \<const1> ;
  wire aresetn;
  wire [47:0]cfg_data;
  wire clk;
  wire [15:0]m_axis_tdata;
  wire [15:0]s_axis_tdata;
  wire [47:0]s_axis_tdata_phase;

  assign m_axis_tvalid = \<const1> ;
  VCC VCC
       (.P(\<const1> ));
  waveform_gen_inst_0_signal_generator_0_0_signal_generator inst
       (.aresetn(aresetn),
        .cfg_data(cfg_data[3:0]),
        .clk(clk),
        .m_axis_tdata(m_axis_tdata),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tdata_phase(s_axis_tdata_phase[47:33]));
endmodule

(* ORIG_REF_NAME = "signal_generator" *) 
module waveform_gen_inst_0_signal_generator_0_0_signal_generator
   (m_axis_tdata,
    cfg_data,
    clk,
    s_axis_tdata_phase,
    s_axis_tdata,
    aresetn);
  output [15:0]m_axis_tdata;
  input [3:0]cfg_data;
  input clk;
  input [14:0]s_axis_tdata_phase;
  input [15:0]s_axis_tdata;
  input aresetn;

  wire _carry__0_i_1_n_0;
  wire _carry__0_i_2_n_0;
  wire _carry__0_i_3_n_0;
  wire _carry__0_i_4_n_0;
  wire _carry__0_n_0;
  wire _carry__0_n_1;
  wire _carry__0_n_2;
  wire _carry__0_n_3;
  wire _carry__1_i_1_n_0;
  wire _carry__1_i_2_n_0;
  wire _carry__1_i_3_n_0;
  wire _carry__1_i_4_n_0;
  wire _carry__1_n_0;
  wire _carry__1_n_1;
  wire _carry__1_n_2;
  wire _carry__1_n_3;
  wire _carry__2_i_1_n_0;
  wire _carry__2_i_2_n_0;
  wire _carry__2_n_2;
  wire _carry__2_n_3;
  wire _carry_i_1_n_0;
  wire _carry_i_2_n_0;
  wire _carry_i_3_n_0;
  wire _carry_i_4_n_0;
  wire _carry_i_5_n_0;
  wire _carry_n_0;
  wire _carry_n_1;
  wire _carry_n_2;
  wire _carry_n_3;
  wire aresetn;
  wire [3:0]cfg_data;
  wire clk;
  wire [15:1]dac_out0;
  wire dac_out1;
  wire dac_out10_in;
  wire dac_out1__7_carry__0_i_1_n_0;
  wire dac_out1__7_carry__0_i_2_n_0;
  wire dac_out1__7_carry__0_i_3_n_0;
  wire dac_out1__7_carry__0_i_4_n_0;
  wire dac_out1__7_carry__0_n_2;
  wire dac_out1__7_carry__0_n_3;
  wire dac_out1__7_carry_i_1_n_0;
  wire dac_out1__7_carry_i_2_n_0;
  wire dac_out1__7_carry_i_3_n_0;
  wire dac_out1__7_carry_i_4_n_0;
  wire dac_out1__7_carry_i_5_n_0;
  wire dac_out1__7_carry_n_0;
  wire dac_out1__7_carry_n_1;
  wire dac_out1__7_carry_n_2;
  wire dac_out1__7_carry_n_3;
  wire dac_out1_carry__0_i_1_n_0;
  wire dac_out1_carry__0_i_2_n_0;
  wire dac_out1_carry__0_i_3_n_0;
  wire dac_out1_carry__0_i_4_n_0;
  wire dac_out1_carry__0_i_5_n_0;
  wire dac_out1_carry__0_i_6_n_0;
  wire dac_out1_carry__0_i_7_n_0;
  wire dac_out1_carry__0_n_1;
  wire dac_out1_carry__0_n_2;
  wire dac_out1_carry__0_n_3;
  wire dac_out1_carry_i_1_n_0;
  wire dac_out1_carry_i_2_n_0;
  wire dac_out1_carry_i_3_n_0;
  wire dac_out1_carry_i_4_n_0;
  wire dac_out1_carry_i_5_n_0;
  wire dac_out1_carry_i_6_n_0;
  wire dac_out1_carry_i_7_n_0;
  wire dac_out1_carry_i_8_n_0;
  wire dac_out1_carry_n_0;
  wire dac_out1_carry_n_1;
  wire dac_out1_carry_n_2;
  wire dac_out1_carry_n_3;
  wire \dac_out[10]_i_1_n_0 ;
  wire \dac_out[11]_i_1_n_0 ;
  wire \dac_out[12]_i_1_n_0 ;
  wire \dac_out[12]_i_3_n_0 ;
  wire \dac_out[12]_i_4_n_0 ;
  wire \dac_out[12]_i_5_n_0 ;
  wire \dac_out[12]_i_6_n_0 ;
  wire \dac_out[13]_i_1_n_0 ;
  wire \dac_out[14]_i_1_n_0 ;
  wire \dac_out[15]_i_2_n_0 ;
  wire \dac_out[15]_i_3_n_0 ;
  wire \dac_out[15]_i_5_n_0 ;
  wire \dac_out[15]_i_6_n_0 ;
  wire \dac_out[1]_i_1_n_0 ;
  wire \dac_out[2]_i_1_n_0 ;
  wire \dac_out[3]_i_1_n_0 ;
  wire \dac_out[4]_i_1_n_0 ;
  wire \dac_out[4]_i_3_n_0 ;
  wire \dac_out[4]_i_4_n_0 ;
  wire \dac_out[4]_i_5_n_0 ;
  wire \dac_out[4]_i_6_n_0 ;
  wire \dac_out[4]_i_7_n_0 ;
  wire \dac_out[5]_i_1_n_0 ;
  wire \dac_out[6]_i_1_n_0 ;
  wire \dac_out[7]_i_1_n_0 ;
  wire \dac_out[8]_i_1_n_0 ;
  wire \dac_out[8]_i_3_n_0 ;
  wire \dac_out[8]_i_4_n_0 ;
  wire \dac_out[8]_i_5_n_0 ;
  wire \dac_out[8]_i_6_n_0 ;
  wire \dac_out[9]_i_1_n_0 ;
  wire \dac_out_reg[12]_i_2_n_0 ;
  wire \dac_out_reg[12]_i_2_n_1 ;
  wire \dac_out_reg[12]_i_2_n_2 ;
  wire \dac_out_reg[12]_i_2_n_3 ;
  wire \dac_out_reg[15]_i_4_n_2 ;
  wire \dac_out_reg[15]_i_4_n_3 ;
  wire \dac_out_reg[4]_i_2_n_0 ;
  wire \dac_out_reg[4]_i_2_n_1 ;
  wire \dac_out_reg[4]_i_2_n_2 ;
  wire \dac_out_reg[4]_i_2_n_3 ;
  wire \dac_out_reg[8]_i_2_n_0 ;
  wire \dac_out_reg[8]_i_2_n_1 ;
  wire \dac_out_reg[8]_i_2_n_2 ;
  wire \dac_out_reg[8]_i_2_n_3 ;
  wire [15:0]dac_out_temp_0;
  wire [14:1]dac_out_temp_000_in;
  wire [15:15]dac_out_temp_000_in__0;
  wire [15:0]m_axis_tdata;
  wire p_0_in;
  wire p_0_in0;
  wire [15:0]p_2_in;
  wire [14:0]phase;
  wire [15:0]s_axis_tdata;
  wire [14:0]s_axis_tdata_phase;
  wire [1:0]signal_type;
  wire \signal_type_reg_n_0_[3] ;
  wire [3:2]NLW__carry__2_CO_UNCONNECTED;
  wire [3:3]NLW__carry__2_O_UNCONNECTED;
  wire [3:0]NLW_dac_out1__7_carry_O_UNCONNECTED;
  wire [3:3]NLW_dac_out1__7_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_dac_out1__7_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_dac_out1_carry_O_UNCONNECTED;
  wire [3:0]NLW_dac_out1_carry__0_O_UNCONNECTED;
  wire [3:2]\NLW_dac_out_reg[15]_i_4_CO_UNCONNECTED ;
  wire [3:3]\NLW_dac_out_reg[15]_i_4_O_UNCONNECTED ;

  CARRY4 _carry
       (.CI(1'b0),
        .CO({_carry_n_0,_carry_n_1,_carry_n_2,_carry_n_3}),
        .CYINIT(_carry_i_1_n_0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(dac_out_temp_000_in[4:1]),
        .S({_carry_i_2_n_0,_carry_i_3_n_0,_carry_i_4_n_0,_carry_i_5_n_0}));
  CARRY4 _carry__0
       (.CI(_carry_n_0),
        .CO({_carry__0_n_0,_carry__0_n_1,_carry__0_n_2,_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(dac_out_temp_000_in[8:5]),
        .S({_carry__0_i_1_n_0,_carry__0_i_2_n_0,_carry__0_i_3_n_0,_carry__0_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    _carry__0_i_1
       (.I0(phase[8]),
        .O(_carry__0_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    _carry__0_i_2
       (.I0(phase[7]),
        .O(_carry__0_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    _carry__0_i_3
       (.I0(phase[6]),
        .O(_carry__0_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    _carry__0_i_4
       (.I0(phase[5]),
        .O(_carry__0_i_4_n_0));
  CARRY4 _carry__1
       (.CI(_carry__0_n_0),
        .CO({_carry__1_n_0,_carry__1_n_1,_carry__1_n_2,_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(dac_out_temp_000_in[12:9]),
        .S({_carry__1_i_1_n_0,_carry__1_i_2_n_0,_carry__1_i_3_n_0,_carry__1_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    _carry__1_i_1
       (.I0(phase[12]),
        .O(_carry__1_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    _carry__1_i_2
       (.I0(phase[11]),
        .O(_carry__1_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    _carry__1_i_3
       (.I0(phase[10]),
        .O(_carry__1_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    _carry__1_i_4
       (.I0(phase[9]),
        .O(_carry__1_i_4_n_0));
  CARRY4 _carry__2
       (.CI(_carry__1_n_0),
        .CO({NLW__carry__2_CO_UNCONNECTED[3:2],_carry__2_n_2,_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b1,1'b0}),
        .O({NLW__carry__2_O_UNCONNECTED[3],dac_out_temp_000_in__0,dac_out_temp_000_in[14:13]}),
        .S({1'b0,1'b1,_carry__2_i_1_n_0,_carry__2_i_2_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    _carry__2_i_1
       (.I0(phase[14]),
        .O(_carry__2_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    _carry__2_i_2
       (.I0(phase[13]),
        .O(_carry__2_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    _carry_i_1
       (.I0(phase[0]),
        .O(_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    _carry_i_2
       (.I0(phase[4]),
        .O(_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    _carry_i_3
       (.I0(phase[3]),
        .O(_carry_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    _carry_i_4
       (.I0(phase[2]),
        .O(_carry_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    _carry_i_5
       (.I0(phase[1]),
        .O(_carry_i_5_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 dac_out1__7_carry
       (.CI(1'b0),
        .CO({dac_out1__7_carry_n_0,dac_out1__7_carry_n_1,dac_out1__7_carry_n_2,dac_out1__7_carry_n_3}),
        .CYINIT(dac_out1__7_carry_i_1_n_0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_dac_out1__7_carry_O_UNCONNECTED[3:0]),
        .S({dac_out1__7_carry_i_2_n_0,dac_out1__7_carry_i_3_n_0,dac_out1__7_carry_i_4_n_0,dac_out1__7_carry_i_5_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 dac_out1__7_carry__0
       (.CI(dac_out1__7_carry_n_0),
        .CO({NLW_dac_out1__7_carry__0_CO_UNCONNECTED[3],dac_out10_in,dac_out1__7_carry__0_n_2,dac_out1__7_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,dac_out1__7_carry__0_i_1_n_0,1'b0,1'b0}),
        .O(NLW_dac_out1__7_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,dac_out1__7_carry__0_i_2_n_0,dac_out1__7_carry__0_i_3_n_0,dac_out1__7_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h2)) 
    dac_out1__7_carry__0_i_1
       (.I0(dac_out_temp_0[15]),
        .I1(dac_out_temp_0[14]),
        .O(dac_out1__7_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    dac_out1__7_carry__0_i_2
       (.I0(dac_out_temp_0[14]),
        .I1(dac_out_temp_0[15]),
        .O(dac_out1__7_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    dac_out1__7_carry__0_i_3
       (.I0(dac_out_temp_0[12]),
        .I1(dac_out_temp_0[13]),
        .O(dac_out1__7_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    dac_out1__7_carry__0_i_4
       (.I0(dac_out_temp_0[10]),
        .I1(dac_out_temp_0[11]),
        .O(dac_out1__7_carry__0_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    dac_out1__7_carry_i_1
       (.I0(dac_out_temp_0[0]),
        .I1(dac_out_temp_0[1]),
        .O(dac_out1__7_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    dac_out1__7_carry_i_2
       (.I0(dac_out_temp_0[8]),
        .I1(dac_out_temp_0[9]),
        .O(dac_out1__7_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    dac_out1__7_carry_i_3
       (.I0(dac_out_temp_0[6]),
        .I1(dac_out_temp_0[7]),
        .O(dac_out1__7_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    dac_out1__7_carry_i_4
       (.I0(dac_out_temp_0[4]),
        .I1(dac_out_temp_0[5]),
        .O(dac_out1__7_carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    dac_out1__7_carry_i_5
       (.I0(dac_out_temp_0[2]),
        .I1(dac_out_temp_0[3]),
        .O(dac_out1__7_carry_i_5_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 dac_out1_carry
       (.CI(1'b0),
        .CO({dac_out1_carry_n_0,dac_out1_carry_n_1,dac_out1_carry_n_2,dac_out1_carry_n_3}),
        .CYINIT(1'b1),
        .DI({dac_out1_carry_i_1_n_0,dac_out1_carry_i_2_n_0,dac_out1_carry_i_3_n_0,dac_out1_carry_i_4_n_0}),
        .O(NLW_dac_out1_carry_O_UNCONNECTED[3:0]),
        .S({dac_out1_carry_i_5_n_0,dac_out1_carry_i_6_n_0,dac_out1_carry_i_7_n_0,dac_out1_carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 dac_out1_carry__0
       (.CI(dac_out1_carry_n_0),
        .CO({dac_out1,dac_out1_carry__0_n_1,dac_out1_carry__0_n_2,dac_out1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,dac_out1_carry__0_i_1_n_0,dac_out1_carry__0_i_2_n_0,dac_out1_carry__0_i_3_n_0}),
        .O(NLW_dac_out1_carry__0_O_UNCONNECTED[3:0]),
        .S({dac_out1_carry__0_i_4_n_0,dac_out1_carry__0_i_5_n_0,dac_out1_carry__0_i_6_n_0,dac_out1_carry__0_i_7_n_0}));
  LUT2 #(
    .INIT(4'hE)) 
    dac_out1_carry__0_i_1
       (.I0(dac_out_temp_0[12]),
        .I1(dac_out_temp_0[13]),
        .O(dac_out1_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    dac_out1_carry__0_i_2
       (.I0(dac_out_temp_0[10]),
        .I1(dac_out_temp_0[11]),
        .O(dac_out1_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    dac_out1_carry__0_i_3
       (.I0(dac_out_temp_0[8]),
        .I1(dac_out_temp_0[9]),
        .O(dac_out1_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    dac_out1_carry__0_i_4
       (.I0(dac_out_temp_0[14]),
        .I1(dac_out_temp_0[15]),
        .O(dac_out1_carry__0_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    dac_out1_carry__0_i_5
       (.I0(dac_out_temp_0[12]),
        .I1(dac_out_temp_0[13]),
        .O(dac_out1_carry__0_i_5_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    dac_out1_carry__0_i_6
       (.I0(dac_out_temp_0[10]),
        .I1(dac_out_temp_0[11]),
        .O(dac_out1_carry__0_i_6_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    dac_out1_carry__0_i_7
       (.I0(dac_out_temp_0[8]),
        .I1(dac_out_temp_0[9]),
        .O(dac_out1_carry__0_i_7_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    dac_out1_carry_i_1
       (.I0(dac_out_temp_0[6]),
        .I1(dac_out_temp_0[7]),
        .O(dac_out1_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    dac_out1_carry_i_2
       (.I0(dac_out_temp_0[4]),
        .I1(dac_out_temp_0[5]),
        .O(dac_out1_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    dac_out1_carry_i_3
       (.I0(dac_out_temp_0[2]),
        .I1(dac_out_temp_0[3]),
        .O(dac_out1_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    dac_out1_carry_i_4
       (.I0(dac_out_temp_0[0]),
        .I1(dac_out_temp_0[1]),
        .O(dac_out1_carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    dac_out1_carry_i_5
       (.I0(dac_out_temp_0[6]),
        .I1(dac_out_temp_0[7]),
        .O(dac_out1_carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    dac_out1_carry_i_6
       (.I0(dac_out_temp_0[4]),
        .I1(dac_out_temp_0[5]),
        .O(dac_out1_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    dac_out1_carry_i_7
       (.I0(dac_out_temp_0[2]),
        .I1(dac_out_temp_0[3]),
        .O(dac_out1_carry_i_7_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    dac_out1_carry_i_8
       (.I0(dac_out_temp_0[0]),
        .I1(dac_out_temp_0[1]),
        .O(dac_out1_carry_i_8_n_0));
  LUT6 #(
    .INIT(64'hAEAEA2A2AEAAA2AA)) 
    \dac_out[10]_i_1 
       (.I0(dac_out_temp_0[10]),
        .I1(signal_type[1]),
        .I2(signal_type[0]),
        .I3(dac_out1),
        .I4(dac_out0[10]),
        .I5(dac_out10_in),
        .O(\dac_out[10]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAEAEA2A2AEAAA2AA)) 
    \dac_out[11]_i_1 
       (.I0(dac_out_temp_0[11]),
        .I1(signal_type[1]),
        .I2(signal_type[0]),
        .I3(dac_out1),
        .I4(dac_out0[11]),
        .I5(dac_out10_in),
        .O(\dac_out[11]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAEAEA2A2AEAAA2AA)) 
    \dac_out[12]_i_1 
       (.I0(dac_out_temp_0[12]),
        .I1(signal_type[1]),
        .I2(signal_type[0]),
        .I3(dac_out1),
        .I4(dac_out0[12]),
        .I5(dac_out10_in),
        .O(\dac_out[12]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \dac_out[12]_i_3 
       (.I0(dac_out_temp_0[12]),
        .O(\dac_out[12]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \dac_out[12]_i_4 
       (.I0(dac_out_temp_0[11]),
        .O(\dac_out[12]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \dac_out[12]_i_5 
       (.I0(dac_out_temp_0[10]),
        .O(\dac_out[12]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \dac_out[12]_i_6 
       (.I0(dac_out_temp_0[9]),
        .O(\dac_out[12]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAEAEA2A2AEAAA2AA)) 
    \dac_out[13]_i_1 
       (.I0(dac_out_temp_0[13]),
        .I1(signal_type[1]),
        .I2(signal_type[0]),
        .I3(dac_out1),
        .I4(dac_out0[13]),
        .I5(dac_out10_in),
        .O(\dac_out[13]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAEAEA2A2AEAAA2AA)) 
    \dac_out[14]_i_1 
       (.I0(dac_out_temp_0[14]),
        .I1(signal_type[1]),
        .I2(signal_type[0]),
        .I3(dac_out1),
        .I4(dac_out0[14]),
        .I5(dac_out10_in),
        .O(\dac_out[14]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \dac_out[15]_i_1 
       (.I0(aresetn),
        .O(p_0_in));
  LUT2 #(
    .INIT(4'h1)) 
    \dac_out[15]_i_2 
       (.I0(\signal_type_reg_n_0_[3] ),
        .I1(p_0_in0),
        .O(\dac_out[15]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAEAEA2A2AEAAA2AA)) 
    \dac_out[15]_i_3 
       (.I0(dac_out_temp_0[15]),
        .I1(signal_type[1]),
        .I2(signal_type[0]),
        .I3(dac_out1),
        .I4(dac_out0[15]),
        .I5(dac_out10_in),
        .O(\dac_out[15]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \dac_out[15]_i_5 
       (.I0(dac_out_temp_0[14]),
        .O(\dac_out[15]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \dac_out[15]_i_6 
       (.I0(dac_out_temp_0[13]),
        .O(\dac_out[15]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAEAEA2A2AEAAA2AA)) 
    \dac_out[1]_i_1 
       (.I0(dac_out_temp_0[1]),
        .I1(signal_type[1]),
        .I2(signal_type[0]),
        .I3(dac_out1),
        .I4(dac_out0[1]),
        .I5(dac_out10_in),
        .O(\dac_out[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAEAEA2A2AEAAA2AA)) 
    \dac_out[2]_i_1 
       (.I0(dac_out_temp_0[2]),
        .I1(signal_type[1]),
        .I2(signal_type[0]),
        .I3(dac_out1),
        .I4(dac_out0[2]),
        .I5(dac_out10_in),
        .O(\dac_out[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAEAEA2A2AEAAA2AA)) 
    \dac_out[3]_i_1 
       (.I0(dac_out_temp_0[3]),
        .I1(signal_type[1]),
        .I2(signal_type[0]),
        .I3(dac_out1),
        .I4(dac_out0[3]),
        .I5(dac_out10_in),
        .O(\dac_out[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAEAEA2A2AEAAA2AA)) 
    \dac_out[4]_i_1 
       (.I0(dac_out_temp_0[4]),
        .I1(signal_type[1]),
        .I2(signal_type[0]),
        .I3(dac_out1),
        .I4(dac_out0[4]),
        .I5(dac_out10_in),
        .O(\dac_out[4]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \dac_out[4]_i_3 
       (.I0(dac_out_temp_0[0]),
        .O(\dac_out[4]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \dac_out[4]_i_4 
       (.I0(dac_out_temp_0[4]),
        .O(\dac_out[4]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \dac_out[4]_i_5 
       (.I0(dac_out_temp_0[3]),
        .O(\dac_out[4]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \dac_out[4]_i_6 
       (.I0(dac_out_temp_0[2]),
        .O(\dac_out[4]_i_6_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \dac_out[4]_i_7 
       (.I0(dac_out_temp_0[1]),
        .O(\dac_out[4]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hAEAEA2A2AEAAA2AA)) 
    \dac_out[5]_i_1 
       (.I0(dac_out_temp_0[5]),
        .I1(signal_type[1]),
        .I2(signal_type[0]),
        .I3(dac_out1),
        .I4(dac_out0[5]),
        .I5(dac_out10_in),
        .O(\dac_out[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAEAEA2A2AEAAA2AA)) 
    \dac_out[6]_i_1 
       (.I0(dac_out_temp_0[6]),
        .I1(signal_type[1]),
        .I2(signal_type[0]),
        .I3(dac_out1),
        .I4(dac_out0[6]),
        .I5(dac_out10_in),
        .O(\dac_out[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAEAEA2A2AEAAA2AA)) 
    \dac_out[7]_i_1 
       (.I0(dac_out_temp_0[7]),
        .I1(signal_type[1]),
        .I2(signal_type[0]),
        .I3(dac_out1),
        .I4(dac_out0[7]),
        .I5(dac_out10_in),
        .O(\dac_out[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAEAEA2A2AEAAA2AA)) 
    \dac_out[8]_i_1 
       (.I0(dac_out_temp_0[8]),
        .I1(signal_type[1]),
        .I2(signal_type[0]),
        .I3(dac_out1),
        .I4(dac_out0[8]),
        .I5(dac_out10_in),
        .O(\dac_out[8]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \dac_out[8]_i_3 
       (.I0(dac_out_temp_0[8]),
        .O(\dac_out[8]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \dac_out[8]_i_4 
       (.I0(dac_out_temp_0[7]),
        .O(\dac_out[8]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \dac_out[8]_i_5 
       (.I0(dac_out_temp_0[6]),
        .O(\dac_out[8]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \dac_out[8]_i_6 
       (.I0(dac_out_temp_0[5]),
        .O(\dac_out[8]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAEAEA2A2AEAAA2AA)) 
    \dac_out[9]_i_1 
       (.I0(dac_out_temp_0[9]),
        .I1(signal_type[1]),
        .I2(signal_type[0]),
        .I3(dac_out1),
        .I4(dac_out0[9]),
        .I5(dac_out10_in),
        .O(\dac_out[9]_i_1_n_0 ));
  FDRE \dac_out_reg[0] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(dac_out_temp_0[0]),
        .Q(m_axis_tdata[0]),
        .R(p_0_in));
  FDRE \dac_out_reg[10] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(\dac_out[10]_i_1_n_0 ),
        .Q(m_axis_tdata[10]),
        .R(p_0_in));
  FDRE \dac_out_reg[11] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(\dac_out[11]_i_1_n_0 ),
        .Q(m_axis_tdata[11]),
        .R(p_0_in));
  FDRE \dac_out_reg[12] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(\dac_out[12]_i_1_n_0 ),
        .Q(m_axis_tdata[12]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \dac_out_reg[12]_i_2 
       (.CI(\dac_out_reg[8]_i_2_n_0 ),
        .CO({\dac_out_reg[12]_i_2_n_0 ,\dac_out_reg[12]_i_2_n_1 ,\dac_out_reg[12]_i_2_n_2 ,\dac_out_reg[12]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(dac_out0[12:9]),
        .S({\dac_out[12]_i_3_n_0 ,\dac_out[12]_i_4_n_0 ,\dac_out[12]_i_5_n_0 ,\dac_out[12]_i_6_n_0 }));
  FDRE \dac_out_reg[13] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(\dac_out[13]_i_1_n_0 ),
        .Q(m_axis_tdata[13]),
        .R(p_0_in));
  FDRE \dac_out_reg[14] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(\dac_out[14]_i_1_n_0 ),
        .Q(m_axis_tdata[14]),
        .R(p_0_in));
  FDRE \dac_out_reg[15] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(\dac_out[15]_i_3_n_0 ),
        .Q(m_axis_tdata[15]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \dac_out_reg[15]_i_4 
       (.CI(\dac_out_reg[12]_i_2_n_0 ),
        .CO({\NLW_dac_out_reg[15]_i_4_CO_UNCONNECTED [3:2],\dac_out_reg[15]_i_4_n_2 ,\dac_out_reg[15]_i_4_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_dac_out_reg[15]_i_4_O_UNCONNECTED [3],dac_out0[15:13]}),
        .S({1'b0,dac_out_temp_0[15],\dac_out[15]_i_5_n_0 ,\dac_out[15]_i_6_n_0 }));
  FDRE \dac_out_reg[1] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(\dac_out[1]_i_1_n_0 ),
        .Q(m_axis_tdata[1]),
        .R(p_0_in));
  FDRE \dac_out_reg[2] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(\dac_out[2]_i_1_n_0 ),
        .Q(m_axis_tdata[2]),
        .R(p_0_in));
  FDRE \dac_out_reg[3] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(\dac_out[3]_i_1_n_0 ),
        .Q(m_axis_tdata[3]),
        .R(p_0_in));
  FDRE \dac_out_reg[4] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(\dac_out[4]_i_1_n_0 ),
        .Q(m_axis_tdata[4]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \dac_out_reg[4]_i_2 
       (.CI(1'b0),
        .CO({\dac_out_reg[4]_i_2_n_0 ,\dac_out_reg[4]_i_2_n_1 ,\dac_out_reg[4]_i_2_n_2 ,\dac_out_reg[4]_i_2_n_3 }),
        .CYINIT(\dac_out[4]_i_3_n_0 ),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(dac_out0[4:1]),
        .S({\dac_out[4]_i_4_n_0 ,\dac_out[4]_i_5_n_0 ,\dac_out[4]_i_6_n_0 ,\dac_out[4]_i_7_n_0 }));
  FDRE \dac_out_reg[5] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(\dac_out[5]_i_1_n_0 ),
        .Q(m_axis_tdata[5]),
        .R(p_0_in));
  FDRE \dac_out_reg[6] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(\dac_out[6]_i_1_n_0 ),
        .Q(m_axis_tdata[6]),
        .R(p_0_in));
  FDRE \dac_out_reg[7] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(\dac_out[7]_i_1_n_0 ),
        .Q(m_axis_tdata[7]),
        .R(p_0_in));
  FDRE \dac_out_reg[8] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(\dac_out[8]_i_1_n_0 ),
        .Q(m_axis_tdata[8]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \dac_out_reg[8]_i_2 
       (.CI(\dac_out_reg[4]_i_2_n_0 ),
        .CO({\dac_out_reg[8]_i_2_n_0 ,\dac_out_reg[8]_i_2_n_1 ,\dac_out_reg[8]_i_2_n_2 ,\dac_out_reg[8]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(dac_out0[8:5]),
        .S({\dac_out[8]_i_3_n_0 ,\dac_out[8]_i_4_n_0 ,\dac_out[8]_i_5_n_0 ,\dac_out[8]_i_6_n_0 }));
  FDRE \dac_out_reg[9] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(\dac_out[9]_i_1_n_0 ),
        .Q(m_axis_tdata[9]),
        .R(p_0_in));
  LUT4 #(
    .INIT(16'h88B8)) 
    \dac_out_temp_0[0]_i_1 
       (.I0(phase[0]),
        .I1(signal_type[0]),
        .I2(s_axis_tdata[0]),
        .I3(signal_type[1]),
        .O(p_2_in[0]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \dac_out_temp_0[10]_i_1 
       (.I0(phase[10]),
        .I1(dac_out_temp_000_in[10]),
        .I2(signal_type[0]),
        .I3(phase[9]),
        .I4(signal_type[1]),
        .I5(s_axis_tdata[10]),
        .O(p_2_in[10]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \dac_out_temp_0[11]_i_1 
       (.I0(phase[11]),
        .I1(dac_out_temp_000_in[11]),
        .I2(signal_type[0]),
        .I3(phase[10]),
        .I4(signal_type[1]),
        .I5(s_axis_tdata[11]),
        .O(p_2_in[11]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \dac_out_temp_0[12]_i_1 
       (.I0(phase[12]),
        .I1(dac_out_temp_000_in[12]),
        .I2(signal_type[0]),
        .I3(phase[11]),
        .I4(signal_type[1]),
        .I5(s_axis_tdata[12]),
        .O(p_2_in[12]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \dac_out_temp_0[13]_i_1 
       (.I0(phase[13]),
        .I1(dac_out_temp_000_in[13]),
        .I2(signal_type[0]),
        .I3(phase[12]),
        .I4(signal_type[1]),
        .I5(s_axis_tdata[13]),
        .O(p_2_in[13]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \dac_out_temp_0[14]_i_1 
       (.I0(phase[14]),
        .I1(dac_out_temp_000_in[14]),
        .I2(signal_type[0]),
        .I3(phase[13]),
        .I4(signal_type[1]),
        .I5(s_axis_tdata[14]),
        .O(p_2_in[14]));
  LUT5 #(
    .INIT(32'hF0BBF088)) 
    \dac_out_temp_0[15]_i_1 
       (.I0(dac_out_temp_000_in__0),
        .I1(signal_type[0]),
        .I2(phase[14]),
        .I3(signal_type[1]),
        .I4(s_axis_tdata[15]),
        .O(p_2_in[15]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \dac_out_temp_0[1]_i_1 
       (.I0(phase[1]),
        .I1(dac_out_temp_000_in[1]),
        .I2(signal_type[0]),
        .I3(phase[0]),
        .I4(signal_type[1]),
        .I5(s_axis_tdata[1]),
        .O(p_2_in[1]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \dac_out_temp_0[2]_i_1 
       (.I0(phase[2]),
        .I1(dac_out_temp_000_in[2]),
        .I2(signal_type[0]),
        .I3(phase[1]),
        .I4(signal_type[1]),
        .I5(s_axis_tdata[2]),
        .O(p_2_in[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \dac_out_temp_0[3]_i_1 
       (.I0(phase[3]),
        .I1(dac_out_temp_000_in[3]),
        .I2(signal_type[0]),
        .I3(phase[2]),
        .I4(signal_type[1]),
        .I5(s_axis_tdata[3]),
        .O(p_2_in[3]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \dac_out_temp_0[4]_i_1 
       (.I0(phase[4]),
        .I1(dac_out_temp_000_in[4]),
        .I2(signal_type[0]),
        .I3(phase[3]),
        .I4(signal_type[1]),
        .I5(s_axis_tdata[4]),
        .O(p_2_in[4]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \dac_out_temp_0[5]_i_1 
       (.I0(phase[5]),
        .I1(dac_out_temp_000_in[5]),
        .I2(signal_type[0]),
        .I3(phase[4]),
        .I4(signal_type[1]),
        .I5(s_axis_tdata[5]),
        .O(p_2_in[5]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \dac_out_temp_0[6]_i_1 
       (.I0(phase[6]),
        .I1(dac_out_temp_000_in[6]),
        .I2(signal_type[0]),
        .I3(phase[5]),
        .I4(signal_type[1]),
        .I5(s_axis_tdata[6]),
        .O(p_2_in[6]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \dac_out_temp_0[7]_i_1 
       (.I0(phase[7]),
        .I1(dac_out_temp_000_in[7]),
        .I2(signal_type[0]),
        .I3(phase[6]),
        .I4(signal_type[1]),
        .I5(s_axis_tdata[7]),
        .O(p_2_in[7]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \dac_out_temp_0[8]_i_1 
       (.I0(phase[8]),
        .I1(dac_out_temp_000_in[8]),
        .I2(signal_type[0]),
        .I3(phase[7]),
        .I4(signal_type[1]),
        .I5(s_axis_tdata[8]),
        .O(p_2_in[8]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \dac_out_temp_0[9]_i_1 
       (.I0(phase[9]),
        .I1(dac_out_temp_000_in[9]),
        .I2(signal_type[0]),
        .I3(phase[8]),
        .I4(signal_type[1]),
        .I5(s_axis_tdata[9]),
        .O(p_2_in[9]));
  FDRE \dac_out_temp_0_reg[0] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(p_2_in[0]),
        .Q(dac_out_temp_0[0]),
        .R(p_0_in));
  FDRE \dac_out_temp_0_reg[10] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(p_2_in[10]),
        .Q(dac_out_temp_0[10]),
        .R(p_0_in));
  FDRE \dac_out_temp_0_reg[11] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(p_2_in[11]),
        .Q(dac_out_temp_0[11]),
        .R(p_0_in));
  FDRE \dac_out_temp_0_reg[12] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(p_2_in[12]),
        .Q(dac_out_temp_0[12]),
        .R(p_0_in));
  FDRE \dac_out_temp_0_reg[13] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(p_2_in[13]),
        .Q(dac_out_temp_0[13]),
        .R(p_0_in));
  FDRE \dac_out_temp_0_reg[14] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(p_2_in[14]),
        .Q(dac_out_temp_0[14]),
        .R(p_0_in));
  FDRE \dac_out_temp_0_reg[15] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(p_2_in[15]),
        .Q(dac_out_temp_0[15]),
        .R(p_0_in));
  FDRE \dac_out_temp_0_reg[1] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(p_2_in[1]),
        .Q(dac_out_temp_0[1]),
        .R(p_0_in));
  FDRE \dac_out_temp_0_reg[2] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(p_2_in[2]),
        .Q(dac_out_temp_0[2]),
        .R(p_0_in));
  FDRE \dac_out_temp_0_reg[3] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(p_2_in[3]),
        .Q(dac_out_temp_0[3]),
        .R(p_0_in));
  FDRE \dac_out_temp_0_reg[4] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(p_2_in[4]),
        .Q(dac_out_temp_0[4]),
        .R(p_0_in));
  FDRE \dac_out_temp_0_reg[5] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(p_2_in[5]),
        .Q(dac_out_temp_0[5]),
        .R(p_0_in));
  FDRE \dac_out_temp_0_reg[6] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(p_2_in[6]),
        .Q(dac_out_temp_0[6]),
        .R(p_0_in));
  FDRE \dac_out_temp_0_reg[7] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(p_2_in[7]),
        .Q(dac_out_temp_0[7]),
        .R(p_0_in));
  FDRE \dac_out_temp_0_reg[8] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(p_2_in[8]),
        .Q(dac_out_temp_0[8]),
        .R(p_0_in));
  FDRE \dac_out_temp_0_reg[9] 
       (.C(clk),
        .CE(\dac_out[15]_i_2_n_0 ),
        .D(p_2_in[9]),
        .Q(dac_out_temp_0[9]),
        .R(p_0_in));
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
  FDRE \phase_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(s_axis_tdata_phase[14]),
        .Q(phase[14]),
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
  FDRE \signal_type_reg[0] 
       (.C(clk),
        .CE(p_0_in),
        .D(cfg_data[0]),
        .Q(signal_type[0]),
        .R(1'b0));
  FDRE \signal_type_reg[1] 
       (.C(clk),
        .CE(p_0_in),
        .D(cfg_data[1]),
        .Q(signal_type[1]),
        .R(1'b0));
  FDRE \signal_type_reg[2] 
       (.C(clk),
        .CE(p_0_in),
        .D(cfg_data[2]),
        .Q(p_0_in0),
        .R(1'b0));
  FDRE \signal_type_reg[3] 
       (.C(clk),
        .CE(p_0_in),
        .D(cfg_data[3]),
        .Q(\signal_type_reg_n_0_[3] ),
        .R(1'b0));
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
