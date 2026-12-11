// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:37:44 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/bd/signal_ramp_inst_1/ip/signal_ramp_inst_1_signal_ramper_0_0/signal_ramp_inst_1_signal_ramper_0_0_sim_netlist.v
// Design      : signal_ramp_inst_1_signal_ramper_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "signal_ramp_inst_1_signal_ramper_0_0,signal_ramper,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "signal_ramper,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module signal_ramp_inst_1_signal_ramper_0_0
   (s_axis_tdata_phase,
    s_axis_tvalid_phase,
    clk,
    aresetn,
    enableRamping,
    startRampDown,
    ramp,
    rampState);
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis_phase TDATA" *) input [47:0]s_axis_tdata_phase;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis_phase TVALID" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axis_phase, TDATA_NUM_BYTES 6, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {TDATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 48} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} array_type {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value chan} size {attribs {resolve_type generated dependency chan_size format long minimum {} maximum {}} value 1} stride {attribs {resolve_type generated dependency chan_stride format long minimum {} maximum {}} value 48} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 48} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} struct {field_phase_out {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value phase_out} enabled {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency phase_width format long minimum {} maximum {}} value 48} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type generated dependency phase_fractwidth format long minimum {} maximum {}} value 48} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}}}}}}}} TDATA_WIDTH 48 TUSER {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} struct {field_chanid {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value chanid} enabled {attribs {resolve_type generated dependency chanid_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency chanid_width format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} integer {signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}} field_user {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value user} enabled {attribs {resolve_type generated dependency user_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency user_width format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency user_offset format long minimum {} maximum {}} value 0}}}}}} TUSER_WIDTH 0}, INSERT_VIP 0" *) input s_axis_tvalid_phase;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF s_axis_phase, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input aresetn;
  input enableRamping;
  input startRampDown;
  output [15:0]ramp;
  output [1:0]rampState;

  wire \<const0> ;
  wire aresetn;
  wire clk;
  wire enableRamping;
  wire [13:0]\^ramp ;
  wire [1:0]rampState;
  wire [47:0]s_axis_tdata_phase;
  wire startRampDown;

  assign ramp[15] = \<const0> ;
  assign ramp[14] = \<const0> ;
  assign ramp[13:0] = \^ramp [13:0];
  GND GND
       (.G(\<const0> ));
  signal_ramp_inst_1_signal_ramper_0_0_signal_ramper inst
       (.\FSM_sequential_state_reg[1]_0 (rampState[0]),
        .aresetn(aresetn),
        .clk(clk),
        .enableRamping(enableRamping),
        .ramp(\^ramp ),
        .rampState(rampState[1]),
        .s_axis_tdata_phase(s_axis_tdata_phase[47:35]),
        .startRampDown(startRampDown));
endmodule

(* ORIG_REF_NAME = "signal_ramper" *) 
module signal_ramp_inst_1_signal_ramper_0_0_signal_ramper
   (\FSM_sequential_state_reg[1]_0 ,
    ramp,
    rampState,
    startRampDown,
    aresetn,
    clk,
    s_axis_tdata_phase,
    enableRamping);
  output \FSM_sequential_state_reg[1]_0 ;
  output [13:0]ramp;
  output [0:0]rampState;
  input startRampDown;
  input aresetn;
  input clk;
  input [12:0]s_axis_tdata_phase;
  input enableRamping;

  wire \FSM_sequential_state[0]_i_1_n_0 ;
  wire \FSM_sequential_state[1]_i_1_n_0 ;
  wire \FSM_sequential_state_reg[1]_0 ;
  wire aresetn;
  wire clk;
  wire enableRamping;
  wire [12:0]phase;
  wire [12:0]phasePrev;
  wire phaseRising;
  wire phaseRising0_carry__0_i_1_n_0;
  wire phaseRising0_carry__0_i_2_n_0;
  wire phaseRising0_carry__0_i_3_n_0;
  wire phaseRising0_carry__0_i_4_n_0;
  wire phaseRising0_carry__0_i_5_n_0;
  wire phaseRising0_carry__0_i_6_n_0;
  wire phaseRising0_carry__0_n_1;
  wire phaseRising0_carry__0_n_2;
  wire phaseRising0_carry__0_n_3;
  wire phaseRising0_carry_i_1_n_0;
  wire phaseRising0_carry_i_2_n_0;
  wire phaseRising0_carry_i_3_n_0;
  wire phaseRising0_carry_i_4_n_0;
  wire phaseRising0_carry_i_5_n_0;
  wire phaseRising0_carry_i_6_n_0;
  wire phaseRising0_carry_i_7_n_0;
  wire phaseRising0_carry_i_8_n_0;
  wire phaseRising0_carry_n_0;
  wire phaseRising0_carry_n_1;
  wire phaseRising0_carry_n_2;
  wire phaseRising0_carry_n_3;
  wire [13:0]ramp;
  wire [0:0]rampState;
  wire [12:0]s_axis_tdata_phase;
  wire startRampDown;
  wire [0:0]state;
  wire [3:0]NLW_phaseRising0_carry_O_UNCONNECTED;
  wire [3:3]NLW_phaseRising0_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_phaseRising0_carry__0_O_UNCONNECTED;

  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hC4F70000)) 
    \FSM_sequential_state[0]_i_1 
       (.I0(startRampDown),
        .I1(state),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(phaseRising),
        .I4(aresetn),
        .O(\FSM_sequential_state[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'hF800)) 
    \FSM_sequential_state[1]_i_1 
       (.I0(state),
        .I1(startRampDown),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(aresetn),
        .O(\FSM_sequential_state[1]_i_1_n_0 ));
  (* FSM_ENCODED_STATES = "stateRampUp:00,stateNormal:01,stateRampDown:10,stateDone:11" *) 
  FDRE \FSM_sequential_state_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_state[0]_i_1_n_0 ),
        .Q(state),
        .R(1'b0));
  (* FSM_ENCODED_STATES = "stateRampUp:00,stateNormal:01,stateRampDown:10,stateDone:11" *) 
  FDRE \FSM_sequential_state_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_state[1]_i_1_n_0 ),
        .Q(\FSM_sequential_state_reg[1]_0 ),
        .R(1'b0));
  FDRE \phasePrev_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(phase[0]),
        .Q(phasePrev[0]),
        .R(1'b0));
  FDRE \phasePrev_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(phase[10]),
        .Q(phasePrev[10]),
        .R(1'b0));
  FDRE \phasePrev_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(phase[11]),
        .Q(phasePrev[11]),
        .R(1'b0));
  FDRE \phasePrev_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(phase[12]),
        .Q(phasePrev[12]),
        .R(1'b0));
  FDRE \phasePrev_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(phase[1]),
        .Q(phasePrev[1]),
        .R(1'b0));
  FDRE \phasePrev_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(phase[2]),
        .Q(phasePrev[2]),
        .R(1'b0));
  FDRE \phasePrev_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(phase[3]),
        .Q(phasePrev[3]),
        .R(1'b0));
  FDRE \phasePrev_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(phase[4]),
        .Q(phasePrev[4]),
        .R(1'b0));
  FDRE \phasePrev_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(phase[5]),
        .Q(phasePrev[5]),
        .R(1'b0));
  FDRE \phasePrev_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(phase[6]),
        .Q(phasePrev[6]),
        .R(1'b0));
  FDRE \phasePrev_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(phase[7]),
        .Q(phasePrev[7]),
        .R(1'b0));
  FDRE \phasePrev_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(phase[8]),
        .Q(phasePrev[8]),
        .R(1'b0));
  FDRE \phasePrev_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(phase[9]),
        .Q(phasePrev[9]),
        .R(1'b0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 phaseRising0_carry
       (.CI(1'b0),
        .CO({phaseRising0_carry_n_0,phaseRising0_carry_n_1,phaseRising0_carry_n_2,phaseRising0_carry_n_3}),
        .CYINIT(1'b1),
        .DI({phaseRising0_carry_i_1_n_0,phaseRising0_carry_i_2_n_0,phaseRising0_carry_i_3_n_0,phaseRising0_carry_i_4_n_0}),
        .O(NLW_phaseRising0_carry_O_UNCONNECTED[3:0]),
        .S({phaseRising0_carry_i_5_n_0,phaseRising0_carry_i_6_n_0,phaseRising0_carry_i_7_n_0,phaseRising0_carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 phaseRising0_carry__0
       (.CI(phaseRising0_carry_n_0),
        .CO({NLW_phaseRising0_carry__0_CO_UNCONNECTED[3],phaseRising0_carry__0_n_1,phaseRising0_carry__0_n_2,phaseRising0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,phaseRising0_carry__0_i_1_n_0,phaseRising0_carry__0_i_2_n_0,phaseRising0_carry__0_i_3_n_0}),
        .O(NLW_phaseRising0_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,phaseRising0_carry__0_i_4_n_0,phaseRising0_carry__0_i_5_n_0,phaseRising0_carry__0_i_6_n_0}));
  LUT2 #(
    .INIT(4'h2)) 
    phaseRising0_carry__0_i_1
       (.I0(phase[12]),
        .I1(phasePrev[12]),
        .O(phaseRising0_carry__0_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    phaseRising0_carry__0_i_2
       (.I0(phase[10]),
        .I1(phasePrev[10]),
        .I2(phasePrev[11]),
        .I3(phase[11]),
        .O(phaseRising0_carry__0_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    phaseRising0_carry__0_i_3
       (.I0(phase[8]),
        .I1(phasePrev[8]),
        .I2(phasePrev[9]),
        .I3(phase[9]),
        .O(phaseRising0_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    phaseRising0_carry__0_i_4
       (.I0(phasePrev[12]),
        .I1(phase[12]),
        .O(phaseRising0_carry__0_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    phaseRising0_carry__0_i_5
       (.I0(phase[10]),
        .I1(phasePrev[10]),
        .I2(phase[11]),
        .I3(phasePrev[11]),
        .O(phaseRising0_carry__0_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    phaseRising0_carry__0_i_6
       (.I0(phase[8]),
        .I1(phasePrev[8]),
        .I2(phase[9]),
        .I3(phasePrev[9]),
        .O(phaseRising0_carry__0_i_6_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    phaseRising0_carry_i_1
       (.I0(phase[6]),
        .I1(phasePrev[6]),
        .I2(phasePrev[7]),
        .I3(phase[7]),
        .O(phaseRising0_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    phaseRising0_carry_i_2
       (.I0(phase[4]),
        .I1(phasePrev[4]),
        .I2(phasePrev[5]),
        .I3(phase[5]),
        .O(phaseRising0_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    phaseRising0_carry_i_3
       (.I0(phase[2]),
        .I1(phasePrev[2]),
        .I2(phasePrev[3]),
        .I3(phase[3]),
        .O(phaseRising0_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    phaseRising0_carry_i_4
       (.I0(phase[0]),
        .I1(phasePrev[0]),
        .I2(phasePrev[1]),
        .I3(phase[1]),
        .O(phaseRising0_carry_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    phaseRising0_carry_i_5
       (.I0(phase[6]),
        .I1(phasePrev[6]),
        .I2(phase[7]),
        .I3(phasePrev[7]),
        .O(phaseRising0_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    phaseRising0_carry_i_6
       (.I0(phase[4]),
        .I1(phasePrev[4]),
        .I2(phase[5]),
        .I3(phasePrev[5]),
        .O(phaseRising0_carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    phaseRising0_carry_i_7
       (.I0(phase[2]),
        .I1(phasePrev[2]),
        .I2(phase[3]),
        .I3(phasePrev[3]),
        .O(phaseRising0_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    phaseRising0_carry_i_8
       (.I0(phase[0]),
        .I1(phasePrev[0]),
        .I2(phase[1]),
        .I3(phasePrev[1]),
        .O(phaseRising0_carry_i_8_n_0));
  FDRE phaseRising_reg
       (.C(clk),
        .CE(1'b1),
        .D(phaseRising0_carry__0_n_1),
        .Q(phaseRising),
        .R(1'b0));
  FDRE \phase_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(s_axis_tdata_phase[0]),
        .Q(phase[0]),
        .R(1'b0));
  FDRE \phase_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(s_axis_tdata_phase[10]),
        .Q(phase[10]),
        .R(1'b0));
  FDRE \phase_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(s_axis_tdata_phase[11]),
        .Q(phase[11]),
        .R(1'b0));
  FDRE \phase_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(s_axis_tdata_phase[12]),
        .Q(phase[12]),
        .R(1'b0));
  FDRE \phase_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(s_axis_tdata_phase[1]),
        .Q(phase[1]),
        .R(1'b0));
  FDRE \phase_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(s_axis_tdata_phase[2]),
        .Q(phase[2]),
        .R(1'b0));
  FDRE \phase_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(s_axis_tdata_phase[3]),
        .Q(phase[3]),
        .R(1'b0));
  FDRE \phase_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(s_axis_tdata_phase[4]),
        .Q(phase[4]),
        .R(1'b0));
  FDRE \phase_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(s_axis_tdata_phase[5]),
        .Q(phase[5]),
        .R(1'b0));
  FDRE \phase_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(s_axis_tdata_phase[6]),
        .Q(phase[6]),
        .R(1'b0));
  FDRE \phase_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(s_axis_tdata_phase[7]),
        .Q(phase[7]),
        .R(1'b0));
  FDRE \phase_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(s_axis_tdata_phase[8]),
        .Q(phase[8]),
        .R(1'b0));
  FDRE \phase_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(s_axis_tdata_phase[9]),
        .Q(phase[9]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \rampState[1]_INST_0 
       (.I0(state),
        .O(rampState));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h02002000)) 
    \ramp[0]_INST_0 
       (.I0(enableRamping),
        .I1(state),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(phaseRising),
        .I4(phase[0]),
        .O(ramp[0]));
  LUT5 #(
    .INIT(32'h02002000)) 
    \ramp[10]_INST_0 
       (.I0(enableRamping),
        .I1(state),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(phaseRising),
        .I4(phase[10]),
        .O(ramp[10]));
  LUT5 #(
    .INIT(32'h02002000)) 
    \ramp[11]_INST_0 
       (.I0(enableRamping),
        .I1(state),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(phaseRising),
        .I4(phase[11]),
        .O(ramp[11]));
  LUT5 #(
    .INIT(32'h02002000)) 
    \ramp[12]_INST_0 
       (.I0(enableRamping),
        .I1(state),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(phaseRising),
        .I4(phase[12]),
        .O(ramp[12]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h0DFF)) 
    \ramp[13]_INST_0 
       (.I0(phaseRising),
        .I1(state),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(enableRamping),
        .O(ramp[13]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h02002000)) 
    \ramp[1]_INST_0 
       (.I0(enableRamping),
        .I1(state),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(phaseRising),
        .I4(phase[1]),
        .O(ramp[1]));
  LUT5 #(
    .INIT(32'h02002000)) 
    \ramp[2]_INST_0 
       (.I0(enableRamping),
        .I1(state),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(phaseRising),
        .I4(phase[2]),
        .O(ramp[2]));
  LUT5 #(
    .INIT(32'h02002000)) 
    \ramp[3]_INST_0 
       (.I0(enableRamping),
        .I1(state),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(phaseRising),
        .I4(phase[3]),
        .O(ramp[3]));
  LUT5 #(
    .INIT(32'h02002000)) 
    \ramp[4]_INST_0 
       (.I0(enableRamping),
        .I1(state),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(phaseRising),
        .I4(phase[4]),
        .O(ramp[4]));
  LUT5 #(
    .INIT(32'h02002000)) 
    \ramp[5]_INST_0 
       (.I0(enableRamping),
        .I1(state),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(phaseRising),
        .I4(phase[5]),
        .O(ramp[5]));
  LUT5 #(
    .INIT(32'h02002000)) 
    \ramp[6]_INST_0 
       (.I0(enableRamping),
        .I1(state),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(phaseRising),
        .I4(phase[6]),
        .O(ramp[6]));
  LUT5 #(
    .INIT(32'h02002000)) 
    \ramp[7]_INST_0 
       (.I0(enableRamping),
        .I1(state),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(phaseRising),
        .I4(phase[7]),
        .O(ramp[7]));
  LUT5 #(
    .INIT(32'h02002000)) 
    \ramp[8]_INST_0 
       (.I0(enableRamping),
        .I1(state),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(phaseRising),
        .I4(phase[8]),
        .O(ramp[8]));
  LUT5 #(
    .INIT(32'h02002000)) 
    \ramp[9]_INST_0 
       (.I0(enableRamping),
        .I1(state),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(phaseRising),
        .I4(phase[9]),
        .O(ramp[9]));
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
