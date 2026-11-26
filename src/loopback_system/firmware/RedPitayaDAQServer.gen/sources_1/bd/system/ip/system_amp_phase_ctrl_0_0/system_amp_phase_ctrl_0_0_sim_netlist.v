// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Tue Nov 24 07:28:19 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Vivado/xc7z020/loopback_system/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_amp_phase_ctrl_0_0/system_amp_phase_ctrl_0_0_sim_netlist.v
// Design      : system_amp_phase_ctrl_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "system_amp_phase_ctrl_0_0,amp_phase_ctrl,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "amp_phase_ctrl,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module system_amp_phase_ctrl_0_0
   (clk,
    aresetn,
    amp_set,
    phase_set,
    ctrl_cfg,
    target_cfg,
    amp_out,
    phase_out,
    corr_amp_dbg,
    corr_phase_dbg,
    update_count,
    meas_sts);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input aresetn;
  input [15:0]amp_set;
  input [47:0]phase_set;
  input [47:0]ctrl_cfg;
  input [47:0]target_cfg;
  output [15:0]amp_out;
  output [47:0]phase_out;
  output [15:0]corr_amp_dbg;
  output [21:0]corr_phase_dbg;
  output [31:0]update_count;
  input [95:0]meas_sts;

  wire [15:0]amp_out;
  wire [15:0]amp_set;
  wire aresetn;
  wire clk;
  wire [15:0]corr_amp_dbg;
  wire [21:0]corr_phase_dbg;
  wire [47:0]ctrl_cfg;
  wire [95:0]meas_sts;
  wire [47:0]phase_out;
  wire [47:0]phase_set;
  wire [47:0]target_cfg;
  wire [31:0]update_count;

  system_amp_phase_ctrl_0_0_amp_phase_ctrl inst
       (.amp_out(amp_out),
        .amp_set(amp_set),
        .aresetn(aresetn),
        .clk(clk),
        .corr_amp_dbg(corr_amp_dbg),
        .corr_phase_dbg(corr_phase_dbg),
        .ctrl_cfg({ctrl_cfg[47:32],ctrl_cfg[20:16],ctrl_cfg[12:8],ctrl_cfg[5:0]}),
        .meas_sts({meas_sts[64],meas_sts[55:32],meas_sts[23:0]}),
        .phase_out(phase_out),
        .phase_set(phase_set),
        .target_cfg(target_cfg),
        .update_count(update_count));
endmodule

(* ORIG_REF_NAME = "amp_phase_ctrl" *) 
module system_amp_phase_ctrl_0_0_amp_phase_ctrl
   (corr_amp_dbg,
    amp_out,
    phase_out,
    update_count,
    corr_phase_dbg,
    ctrl_cfg,
    clk,
    meas_sts,
    target_cfg,
    amp_set,
    phase_set,
    aresetn);
  output [15:0]corr_amp_dbg;
  output [15:0]amp_out;
  output [47:0]phase_out;
  output [31:0]update_count;
  output [21:0]corr_phase_dbg;
  input [31:0]ctrl_cfg;
  input clk;
  input [48:0]meas_sts;
  input [47:0]target_cfg;
  input [15:0]amp_set;
  input [47:0]phase_set;
  input aresetn;

  wire [33:0]acc_a;
  wire acc_a0;
  wire acc_a2;
  wire acc_a2_carry__0_i_1_n_0;
  wire acc_a2_carry__0_i_2_n_0;
  wire acc_a2_carry__0_i_3_n_0;
  wire acc_a2_carry__0_i_4_n_0;
  wire acc_a2_carry__0_i_5_n_0;
  wire acc_a2_carry__0_i_6_n_0;
  wire acc_a2_carry__0_i_7_n_0;
  wire acc_a2_carry__0_i_8_n_0;
  wire acc_a2_carry__0_n_0;
  wire acc_a2_carry__0_n_1;
  wire acc_a2_carry__0_n_2;
  wire acc_a2_carry__0_n_3;
  wire acc_a2_carry__1_i_1_n_0;
  wire acc_a2_carry__1_i_2_n_0;
  wire acc_a2_carry__1_i_3_n_0;
  wire acc_a2_carry__1_i_4_n_0;
  wire acc_a2_carry__1_i_5_n_0;
  wire acc_a2_carry__1_i_6_n_0;
  wire acc_a2_carry__1_i_7_n_0;
  wire acc_a2_carry__1_i_8_n_0;
  wire acc_a2_carry__1_n_0;
  wire acc_a2_carry__1_n_1;
  wire acc_a2_carry__1_n_2;
  wire acc_a2_carry__1_n_3;
  wire acc_a2_carry__2_i_1_n_0;
  wire acc_a2_carry__2_i_2_n_0;
  wire acc_a2_carry__2_i_3_n_0;
  wire acc_a2_carry__2_i_4_n_0;
  wire acc_a2_carry__2_n_3;
  wire acc_a2_carry_i_1_n_0;
  wire acc_a2_carry_i_2_n_0;
  wire acc_a2_carry_i_3_n_0;
  wire acc_a2_carry_i_4_n_0;
  wire acc_a2_carry_i_5_n_0;
  wire acc_a2_carry_i_6_n_0;
  wire acc_a2_carry_i_7_n_0;
  wire acc_a2_carry_i_8_n_0;
  wire acc_a2_carry_n_0;
  wire acc_a2_carry_n_1;
  wire acc_a2_carry_n_2;
  wire acc_a2_carry_n_3;
  wire acc_a3;
  wire acc_a3_carry__0_i_1_n_0;
  wire acc_a3_carry__0_i_2_n_0;
  wire acc_a3_carry__0_i_3_n_0;
  wire acc_a3_carry__0_i_4_n_0;
  wire acc_a3_carry__0_i_5_n_0;
  wire acc_a3_carry__0_i_6_n_0;
  wire acc_a3_carry__0_i_7_n_0;
  wire acc_a3_carry__0_i_8_n_0;
  wire acc_a3_carry__0_n_0;
  wire acc_a3_carry__0_n_1;
  wire acc_a3_carry__0_n_2;
  wire acc_a3_carry__0_n_3;
  wire acc_a3_carry__1_i_1_n_0;
  wire acc_a3_carry__1_i_2_n_0;
  wire acc_a3_carry__1_i_3_n_0;
  wire acc_a3_carry__1_i_4_n_0;
  wire acc_a3_carry__1_i_5_n_0;
  wire acc_a3_carry__1_i_6_n_0;
  wire acc_a3_carry__1_i_7_n_0;
  wire acc_a3_carry__1_i_8_n_0;
  wire acc_a3_carry__1_n_0;
  wire acc_a3_carry__1_n_1;
  wire acc_a3_carry__1_n_2;
  wire acc_a3_carry__1_n_3;
  wire acc_a3_carry__2_i_1_n_0;
  wire acc_a3_carry__2_i_2_n_0;
  wire acc_a3_carry__2_i_3_n_0;
  wire acc_a3_carry__2_i_4_n_0;
  wire acc_a3_carry__2_i_5_n_0;
  wire acc_a3_carry__2_i_6_n_0;
  wire acc_a3_carry__2_i_7_n_0;
  wire acc_a3_carry__2_i_8_n_0;
  wire acc_a3_carry__2_n_0;
  wire acc_a3_carry__2_n_1;
  wire acc_a3_carry__2_n_2;
  wire acc_a3_carry__2_n_3;
  wire acc_a3_carry__3_i_1_n_0;
  wire acc_a3_carry__3_i_2_n_0;
  wire acc_a3_carry__3_i_3_n_0;
  wire acc_a3_carry__3_i_4_n_0;
  wire acc_a3_carry__3_i_5_n_0;
  wire acc_a3_carry__3_i_6_n_0;
  wire acc_a3_carry__3_i_7_n_0;
  wire acc_a3_carry__3_i_8_n_0;
  wire acc_a3_carry__3_n_0;
  wire acc_a3_carry__3_n_1;
  wire acc_a3_carry__3_n_2;
  wire acc_a3_carry__3_n_3;
  wire acc_a3_carry__4_i_1_n_0;
  wire acc_a3_carry__4_i_2_n_0;
  wire acc_a3_carry__4_i_3_n_0;
  wire acc_a3_carry__4_i_4_n_0;
  wire acc_a3_carry__4_n_3;
  wire acc_a3_carry_i_1_n_0;
  wire acc_a3_carry_i_2_n_0;
  wire acc_a3_carry_i_3_n_0;
  wire acc_a3_carry_i_4_n_0;
  wire acc_a3_carry_i_5_n_0;
  wire acc_a3_carry_i_6_n_0;
  wire acc_a3_carry_i_7_n_0;
  wire acc_a3_carry_i_8_n_0;
  wire acc_a3_carry_n_0;
  wire acc_a3_carry_n_1;
  wire acc_a3_carry_n_2;
  wire acc_a3_carry_n_3;
  wire \acc_a[0]_i_1_n_0 ;
  wire \acc_a[10]_i_1_n_0 ;
  wire \acc_a[11]_i_1_n_0 ;
  wire \acc_a[12]_i_1_n_0 ;
  wire \acc_a[13]_i_1_n_0 ;
  wire \acc_a[14]_i_1_n_0 ;
  wire \acc_a[15]_i_1_n_0 ;
  wire \acc_a[1]_i_1_n_0 ;
  wire \acc_a[2]_i_1_n_0 ;
  wire \acc_a[31]_i_1_n_0 ;
  wire \acc_a[3]_i_1_n_0 ;
  wire \acc_a[4]_i_1_n_0 ;
  wire \acc_a[5]_i_1_n_0 ;
  wire \acc_a[6]_i_1_n_0 ;
  wire \acc_a[7]_i_1_n_0 ;
  wire \acc_a[8]_i_1_n_0 ;
  wire \acc_a[9]_i_1_n_0 ;
  wire [42:0]acc_a_next;
  wire acc_a_next0_carry__0_i_1_n_0;
  wire acc_a_next0_carry__0_i_2_n_0;
  wire acc_a_next0_carry__0_i_3_n_0;
  wire acc_a_next0_carry__0_i_4_n_0;
  wire acc_a_next0_carry__0_n_0;
  wire acc_a_next0_carry__0_n_1;
  wire acc_a_next0_carry__0_n_2;
  wire acc_a_next0_carry__0_n_3;
  wire acc_a_next0_carry__0_n_4;
  wire acc_a_next0_carry__0_n_5;
  wire acc_a_next0_carry__0_n_6;
  wire acc_a_next0_carry__0_n_7;
  wire acc_a_next0_carry__1_i_1_n_0;
  wire acc_a_next0_carry__1_i_2_n_0;
  wire acc_a_next0_carry__1_i_3_n_0;
  wire acc_a_next0_carry__1_i_4_n_0;
  wire acc_a_next0_carry__1_n_0;
  wire acc_a_next0_carry__1_n_1;
  wire acc_a_next0_carry__1_n_2;
  wire acc_a_next0_carry__1_n_3;
  wire acc_a_next0_carry__1_n_4;
  wire acc_a_next0_carry__1_n_5;
  wire acc_a_next0_carry__1_n_6;
  wire acc_a_next0_carry__1_n_7;
  wire acc_a_next0_carry__2_i_1_n_0;
  wire acc_a_next0_carry__2_i_2_n_0;
  wire acc_a_next0_carry__2_i_3_n_0;
  wire acc_a_next0_carry__2_i_4_n_0;
  wire acc_a_next0_carry__2_n_0;
  wire acc_a_next0_carry__2_n_1;
  wire acc_a_next0_carry__2_n_2;
  wire acc_a_next0_carry__2_n_3;
  wire acc_a_next0_carry__2_n_4;
  wire acc_a_next0_carry__2_n_5;
  wire acc_a_next0_carry__2_n_6;
  wire acc_a_next0_carry__2_n_7;
  wire acc_a_next0_carry__3_i_1_n_0;
  wire acc_a_next0_carry__3_i_2_n_0;
  wire acc_a_next0_carry__3_i_3_n_0;
  wire acc_a_next0_carry__3_i_4_n_0;
  wire acc_a_next0_carry__3_n_0;
  wire acc_a_next0_carry__3_n_1;
  wire acc_a_next0_carry__3_n_2;
  wire acc_a_next0_carry__3_n_3;
  wire acc_a_next0_carry__3_n_4;
  wire acc_a_next0_carry__3_n_5;
  wire acc_a_next0_carry__3_n_6;
  wire acc_a_next0_carry__3_n_7;
  wire acc_a_next0_carry__4_i_1_n_0;
  wire acc_a_next0_carry__4_i_2_n_0;
  wire acc_a_next0_carry__4_i_3_n_0;
  wire acc_a_next0_carry__4_i_4_n_0;
  wire acc_a_next0_carry__4_n_0;
  wire acc_a_next0_carry__4_n_1;
  wire acc_a_next0_carry__4_n_2;
  wire acc_a_next0_carry__4_n_3;
  wire acc_a_next0_carry__4_n_4;
  wire acc_a_next0_carry__4_n_5;
  wire acc_a_next0_carry__4_n_6;
  wire acc_a_next0_carry__4_n_7;
  wire acc_a_next0_carry__5_i_1_n_0;
  wire acc_a_next0_carry__5_i_2_n_0;
  wire acc_a_next0_carry__5_i_3_n_0;
  wire acc_a_next0_carry__5_i_4_n_0;
  wire acc_a_next0_carry__5_n_0;
  wire acc_a_next0_carry__5_n_1;
  wire acc_a_next0_carry__5_n_2;
  wire acc_a_next0_carry__5_n_3;
  wire acc_a_next0_carry__5_n_4;
  wire acc_a_next0_carry__5_n_5;
  wire acc_a_next0_carry__5_n_6;
  wire acc_a_next0_carry__5_n_7;
  wire acc_a_next0_carry__6_i_1_n_0;
  wire acc_a_next0_carry__6_i_2_n_0;
  wire acc_a_next0_carry__6_i_3_n_0;
  wire acc_a_next0_carry__6_i_4_n_0;
  wire acc_a_next0_carry__6_n_0;
  wire acc_a_next0_carry__6_n_1;
  wire acc_a_next0_carry__6_n_2;
  wire acc_a_next0_carry__6_n_3;
  wire acc_a_next0_carry__6_n_4;
  wire acc_a_next0_carry__6_n_5;
  wire acc_a_next0_carry__6_n_6;
  wire acc_a_next0_carry__6_n_7;
  wire acc_a_next0_carry__7_i_1_n_0;
  wire acc_a_next0_carry__7_i_2_n_0;
  wire acc_a_next0_carry__7_i_3_n_0;
  wire acc_a_next0_carry__7_i_4_n_0;
  wire acc_a_next0_carry__7_i_5_n_0;
  wire acc_a_next0_carry__7_n_0;
  wire acc_a_next0_carry__7_n_1;
  wire acc_a_next0_carry__7_n_2;
  wire acc_a_next0_carry__7_n_3;
  wire acc_a_next0_carry__7_n_4;
  wire acc_a_next0_carry__7_n_5;
  wire acc_a_next0_carry__7_n_6;
  wire acc_a_next0_carry__7_n_7;
  wire acc_a_next0_carry__8_i_1_n_0;
  wire acc_a_next0_carry__8_i_2_n_0;
  wire acc_a_next0_carry__8_i_3_n_0;
  wire acc_a_next0_carry__8_i_4_n_0;
  wire acc_a_next0_carry__8_n_0;
  wire acc_a_next0_carry__8_n_1;
  wire acc_a_next0_carry__8_n_2;
  wire acc_a_next0_carry__8_n_3;
  wire acc_a_next0_carry__8_n_4;
  wire acc_a_next0_carry__8_n_5;
  wire acc_a_next0_carry__8_n_6;
  wire acc_a_next0_carry__8_n_7;
  wire acc_a_next0_carry__9_i_1_n_0;
  wire acc_a_next0_carry__9_n_3;
  wire acc_a_next0_carry__9_n_6;
  wire acc_a_next0_carry__9_n_7;
  wire acc_a_next0_carry_i_1_n_0;
  wire acc_a_next0_carry_i_2_n_0;
  wire acc_a_next0_carry_i_3_n_0;
  wire acc_a_next0_carry_i_4_n_0;
  wire acc_a_next0_carry_n_0;
  wire acc_a_next0_carry_n_1;
  wire acc_a_next0_carry_n_2;
  wire acc_a_next0_carry_n_3;
  wire acc_a_next0_carry_n_4;
  wire acc_a_next0_carry_n_5;
  wire acc_a_next0_carry_n_6;
  wire acc_a_next0_carry_n_7;
  wire acc_p0__0;
  wire \acc_p[0]_i_2_n_0 ;
  wire \acc_p[0]_i_3_n_0 ;
  wire \acc_p[0]_i_4_n_0 ;
  wire \acc_p[0]_i_5_n_0 ;
  wire \acc_p[12]_i_2_n_0 ;
  wire \acc_p[12]_i_3_n_0 ;
  wire \acc_p[12]_i_4_n_0 ;
  wire \acc_p[12]_i_5_n_0 ;
  wire \acc_p[19]_i_2_n_0 ;
  wire \acc_p[19]_i_3_n_0 ;
  wire \acc_p[19]_i_4_n_0 ;
  wire \acc_p[19]_i_5_n_0 ;
  wire \acc_p[23]_i_2_n_0 ;
  wire \acc_p[23]_i_3_n_0 ;
  wire \acc_p[23]_i_4_n_0 ;
  wire \acc_p[23]_i_5_n_0 ;
  wire \acc_p[27]_i_2_n_0 ;
  wire \acc_p[27]_i_3_n_0 ;
  wire \acc_p[27]_i_4_n_0 ;
  wire \acc_p[27]_i_5_n_0 ;
  wire \acc_p[31]_i_2_n_0 ;
  wire \acc_p[31]_i_3_n_0 ;
  wire \acc_p[31]_i_4_n_0 ;
  wire \acc_p[31]_i_5_n_0 ;
  wire \acc_p[35]_i_2_n_0 ;
  wire \acc_p[35]_i_3_n_0 ;
  wire \acc_p[35]_i_4_n_0 ;
  wire \acc_p[35]_i_5_n_0 ;
  wire \acc_p[37]_i_2_n_0 ;
  wire \acc_p[37]_i_3_n_0 ;
  wire \acc_p[4]_i_2_n_0 ;
  wire \acc_p[4]_i_3_n_0 ;
  wire \acc_p[4]_i_4_n_0 ;
  wire \acc_p[4]_i_5_n_0 ;
  wire \acc_p[8]_i_2_n_0 ;
  wire \acc_p[8]_i_3_n_0 ;
  wire \acc_p[8]_i_4_n_0 ;
  wire \acc_p[8]_i_5_n_0 ;
  wire [15:0]acc_p_reg;
  wire \acc_p_reg[0]_i_1_n_0 ;
  wire \acc_p_reg[0]_i_1_n_1 ;
  wire \acc_p_reg[0]_i_1_n_2 ;
  wire \acc_p_reg[0]_i_1_n_3 ;
  wire \acc_p_reg[0]_i_1_n_4 ;
  wire \acc_p_reg[0]_i_1_n_5 ;
  wire \acc_p_reg[0]_i_1_n_6 ;
  wire \acc_p_reg[0]_i_1_n_7 ;
  wire \acc_p_reg[12]_i_1_n_0 ;
  wire \acc_p_reg[12]_i_1_n_1 ;
  wire \acc_p_reg[12]_i_1_n_2 ;
  wire \acc_p_reg[12]_i_1_n_3 ;
  wire \acc_p_reg[12]_i_1_n_4 ;
  wire \acc_p_reg[12]_i_1_n_5 ;
  wire \acc_p_reg[12]_i_1_n_6 ;
  wire \acc_p_reg[12]_i_1_n_7 ;
  wire \acc_p_reg[19]_i_1_n_0 ;
  wire \acc_p_reg[19]_i_1_n_1 ;
  wire \acc_p_reg[19]_i_1_n_2 ;
  wire \acc_p_reg[19]_i_1_n_3 ;
  wire \acc_p_reg[19]_i_1_n_4 ;
  wire \acc_p_reg[19]_i_1_n_5 ;
  wire \acc_p_reg[19]_i_1_n_6 ;
  wire \acc_p_reg[19]_i_1_n_7 ;
  wire \acc_p_reg[23]_i_1_n_0 ;
  wire \acc_p_reg[23]_i_1_n_1 ;
  wire \acc_p_reg[23]_i_1_n_2 ;
  wire \acc_p_reg[23]_i_1_n_3 ;
  wire \acc_p_reg[23]_i_1_n_4 ;
  wire \acc_p_reg[23]_i_1_n_5 ;
  wire \acc_p_reg[23]_i_1_n_6 ;
  wire \acc_p_reg[23]_i_1_n_7 ;
  wire \acc_p_reg[27]_i_1_n_0 ;
  wire \acc_p_reg[27]_i_1_n_1 ;
  wire \acc_p_reg[27]_i_1_n_2 ;
  wire \acc_p_reg[27]_i_1_n_3 ;
  wire \acc_p_reg[27]_i_1_n_4 ;
  wire \acc_p_reg[27]_i_1_n_5 ;
  wire \acc_p_reg[27]_i_1_n_6 ;
  wire \acc_p_reg[27]_i_1_n_7 ;
  wire \acc_p_reg[31]_i_1_n_0 ;
  wire \acc_p_reg[31]_i_1_n_1 ;
  wire \acc_p_reg[31]_i_1_n_2 ;
  wire \acc_p_reg[31]_i_1_n_3 ;
  wire \acc_p_reg[31]_i_1_n_4 ;
  wire \acc_p_reg[31]_i_1_n_5 ;
  wire \acc_p_reg[31]_i_1_n_6 ;
  wire \acc_p_reg[31]_i_1_n_7 ;
  wire \acc_p_reg[35]_i_1_n_0 ;
  wire \acc_p_reg[35]_i_1_n_1 ;
  wire \acc_p_reg[35]_i_1_n_2 ;
  wire \acc_p_reg[35]_i_1_n_3 ;
  wire \acc_p_reg[35]_i_1_n_4 ;
  wire \acc_p_reg[35]_i_1_n_5 ;
  wire \acc_p_reg[35]_i_1_n_6 ;
  wire \acc_p_reg[35]_i_1_n_7 ;
  wire \acc_p_reg[37]_i_1_n_3 ;
  wire \acc_p_reg[37]_i_1_n_6 ;
  wire \acc_p_reg[37]_i_1_n_7 ;
  wire \acc_p_reg[4]_i_1_n_0 ;
  wire \acc_p_reg[4]_i_1_n_1 ;
  wire \acc_p_reg[4]_i_1_n_2 ;
  wire \acc_p_reg[4]_i_1_n_3 ;
  wire \acc_p_reg[4]_i_1_n_4 ;
  wire \acc_p_reg[4]_i_1_n_5 ;
  wire \acc_p_reg[4]_i_1_n_6 ;
  wire \acc_p_reg[4]_i_1_n_7 ;
  wire \acc_p_reg[8]_i_1_n_0 ;
  wire \acc_p_reg[8]_i_1_n_1 ;
  wire \acc_p_reg[8]_i_1_n_2 ;
  wire \acc_p_reg[8]_i_1_n_3 ;
  wire \acc_p_reg[8]_i_1_n_4 ;
  wire \acc_p_reg[8]_i_1_n_5 ;
  wire \acc_p_reg[8]_i_1_n_6 ;
  wire \acc_p_reg[8]_i_1_n_7 ;
  wire amp_clip2;
  wire amp_clip2_carry__0_i_1_n_0;
  wire amp_clip2_carry__0_i_2_n_0;
  wire amp_clip2_carry__0_i_3_n_0;
  wire amp_clip2_carry__0_i_4_n_0;
  wire amp_clip2_carry__0_i_5_n_0;
  wire amp_clip2_carry__0_i_6_n_0;
  wire amp_clip2_carry__0_i_7_n_0;
  wire amp_clip2_carry__0_i_8_n_0;
  wire amp_clip2_carry__0_n_0;
  wire amp_clip2_carry__0_n_1;
  wire amp_clip2_carry__0_n_2;
  wire amp_clip2_carry__0_n_3;
  wire amp_clip2_carry__1_i_1_n_0;
  wire amp_clip2_carry__1_i_2_n_0;
  wire amp_clip2_carry__1_i_3_n_0;
  wire amp_clip2_carry__1_i_4_n_0;
  wire amp_clip2_carry__1_i_5_n_0;
  wire amp_clip2_carry__1_n_0;
  wire amp_clip2_carry__1_n_1;
  wire amp_clip2_carry__1_n_2;
  wire amp_clip2_carry__1_n_3;
  wire amp_clip2_carry__2_i_1_n_0;
  wire amp_clip2_carry__2_i_2_n_0;
  wire amp_clip2_carry__2_n_3;
  wire amp_clip2_carry_i_1_n_0;
  wire amp_clip2_carry_i_2_n_0;
  wire amp_clip2_carry_i_3_n_0;
  wire amp_clip2_carry_i_4_n_0;
  wire amp_clip2_carry_i_5_n_0;
  wire amp_clip2_carry_i_6_n_0;
  wire amp_clip2_carry_i_7_n_0;
  wire amp_clip2_carry_i_8_n_0;
  wire amp_clip2_carry_n_0;
  wire amp_clip2_carry_n_1;
  wire amp_clip2_carry_n_2;
  wire amp_clip2_carry_n_3;
  wire [26:0]amp_int;
  wire [15:0]amp_out;
  wire \amp_out[0]_i_1_n_0 ;
  wire \amp_out[0]_i_2_n_0 ;
  wire \amp_out[10]_i_1_n_0 ;
  wire \amp_out[10]_i_2_n_0 ;
  wire \amp_out[11]_i_1_n_0 ;
  wire \amp_out[11]_i_2_n_0 ;
  wire \amp_out[12]_i_1_n_0 ;
  wire \amp_out[12]_i_2_n_0 ;
  wire \amp_out[13]_i_1_n_0 ;
  wire \amp_out[13]_i_2_n_0 ;
  wire \amp_out[14]_i_1_n_0 ;
  wire \amp_out[14]_i_2_n_0 ;
  wire \amp_out[14]_i_3_n_0 ;
  wire \amp_out[14]_i_4_n_0 ;
  wire \amp_out[14]_i_5_n_0 ;
  wire \amp_out[14]_i_6_n_0 ;
  wire \amp_out[15]_i_1_n_0 ;
  wire \amp_out[15]_i_2_n_0 ;
  wire \amp_out[15]_i_3_n_0 ;
  wire \amp_out[15]_i_4_n_0 ;
  wire \amp_out[1]_i_1_n_0 ;
  wire \amp_out[1]_i_2_n_0 ;
  wire \amp_out[2]_i_1_n_0 ;
  wire \amp_out[2]_i_2_n_0 ;
  wire \amp_out[3]_i_1_n_0 ;
  wire \amp_out[3]_i_2_n_0 ;
  wire \amp_out[4]_i_1_n_0 ;
  wire \amp_out[4]_i_2_n_0 ;
  wire \amp_out[5]_i_1_n_0 ;
  wire \amp_out[5]_i_2_n_0 ;
  wire \amp_out[6]_i_1_n_0 ;
  wire \amp_out[6]_i_2_n_0 ;
  wire \amp_out[7]_i_1_n_0 ;
  wire \amp_out[7]_i_2_n_0 ;
  wire \amp_out[8]_i_1_n_0 ;
  wire \amp_out[8]_i_2_n_0 ;
  wire \amp_out[9]_i_1_n_0 ;
  wire \amp_out[9]_i_2_n_0 ;
  wire [15:0]amp_set;
  wire amp_sum0_carry__0_i_1_n_0;
  wire amp_sum0_carry__0_i_2_n_0;
  wire amp_sum0_carry__0_i_3_n_0;
  wire amp_sum0_carry__0_i_4_n_0;
  wire amp_sum0_carry__0_n_0;
  wire amp_sum0_carry__0_n_1;
  wire amp_sum0_carry__0_n_2;
  wire amp_sum0_carry__0_n_3;
  wire amp_sum0_carry__0_n_4;
  wire amp_sum0_carry__0_n_5;
  wire amp_sum0_carry__0_n_6;
  wire amp_sum0_carry__0_n_7;
  wire amp_sum0_carry__1_i_1_n_0;
  wire amp_sum0_carry__1_i_2_n_0;
  wire amp_sum0_carry__1_i_3_n_0;
  wire amp_sum0_carry__1_i_4_n_0;
  wire amp_sum0_carry__1_n_0;
  wire amp_sum0_carry__1_n_1;
  wire amp_sum0_carry__1_n_2;
  wire amp_sum0_carry__1_n_3;
  wire amp_sum0_carry__1_n_4;
  wire amp_sum0_carry__1_n_5;
  wire amp_sum0_carry__1_n_6;
  wire amp_sum0_carry__1_n_7;
  wire amp_sum0_carry__2_i_1_n_0;
  wire amp_sum0_carry__2_i_2_n_0;
  wire amp_sum0_carry__2_i_3_n_0;
  wire amp_sum0_carry__2_i_4_n_0;
  wire amp_sum0_carry__2_n_0;
  wire amp_sum0_carry__2_n_1;
  wire amp_sum0_carry__2_n_2;
  wire amp_sum0_carry__2_n_3;
  wire amp_sum0_carry__2_n_4;
  wire amp_sum0_carry__2_n_5;
  wire amp_sum0_carry__2_n_6;
  wire amp_sum0_carry__2_n_7;
  wire amp_sum0_carry__3_i_1_n_0;
  wire amp_sum0_carry__3_n_1;
  wire amp_sum0_carry__3_n_2;
  wire amp_sum0_carry__3_n_3;
  wire amp_sum0_carry__3_n_4;
  wire amp_sum0_carry__3_n_5;
  wire amp_sum0_carry__3_n_6;
  wire amp_sum0_carry__3_n_7;
  wire amp_sum0_carry_i_1_n_0;
  wire amp_sum0_carry_i_2_n_0;
  wire amp_sum0_carry_i_3_n_0;
  wire amp_sum0_carry_n_0;
  wire amp_sum0_carry_n_1;
  wire amp_sum0_carry_n_2;
  wire amp_sum0_carry_n_3;
  wire amp_sum0_carry_n_4;
  wire amp_sum0_carry_n_5;
  wire amp_sum0_carry_n_6;
  wire aresetn;
  wire beat_on0;
  wire clear;
  wire clk;
  wire clr;
  wire [15:0]corr_amp_dbg;
  wire [21:0]corr_phase_dbg;
  wire [31:0]ctrl_cfg;
  wire \ctrl_r_reg_n_0_[0] ;
  wire \ctrl_r_reg_n_0_[4] ;
  wire [24:0]e_amp;
  wire [24:0]e_amp_w;
  wire e_amp_w_carry__0_i_1_n_0;
  wire e_amp_w_carry__0_i_2_n_0;
  wire e_amp_w_carry__0_i_3_n_0;
  wire e_amp_w_carry__0_i_4_n_0;
  wire e_amp_w_carry__0_n_0;
  wire e_amp_w_carry__0_n_1;
  wire e_amp_w_carry__0_n_2;
  wire e_amp_w_carry__0_n_3;
  wire e_amp_w_carry__1_i_1_n_0;
  wire e_amp_w_carry__1_i_2_n_0;
  wire e_amp_w_carry__1_i_3_n_0;
  wire e_amp_w_carry__1_i_4_n_0;
  wire e_amp_w_carry__1_n_0;
  wire e_amp_w_carry__1_n_1;
  wire e_amp_w_carry__1_n_2;
  wire e_amp_w_carry__1_n_3;
  wire e_amp_w_carry__2_i_1_n_0;
  wire e_amp_w_carry__2_i_2_n_0;
  wire e_amp_w_carry__2_i_3_n_0;
  wire e_amp_w_carry__2_i_4_n_0;
  wire e_amp_w_carry__2_n_0;
  wire e_amp_w_carry__2_n_1;
  wire e_amp_w_carry__2_n_2;
  wire e_amp_w_carry__2_n_3;
  wire e_amp_w_carry__3_i_1_n_0;
  wire e_amp_w_carry__3_i_2_n_0;
  wire e_amp_w_carry__3_i_3_n_0;
  wire e_amp_w_carry__3_i_4_n_0;
  wire e_amp_w_carry__3_n_0;
  wire e_amp_w_carry__3_n_1;
  wire e_amp_w_carry__3_n_2;
  wire e_amp_w_carry__3_n_3;
  wire e_amp_w_carry__4_i_1_n_0;
  wire e_amp_w_carry__4_i_2_n_0;
  wire e_amp_w_carry__4_i_3_n_0;
  wire e_amp_w_carry__4_i_4_n_0;
  wire e_amp_w_carry__4_n_0;
  wire e_amp_w_carry__4_n_1;
  wire e_amp_w_carry__4_n_2;
  wire e_amp_w_carry__4_n_3;
  wire e_amp_w_carry_i_1_n_0;
  wire e_amp_w_carry_i_2_n_0;
  wire e_amp_w_carry_i_3_n_0;
  wire e_amp_w_carry_i_4_n_0;
  wire e_amp_w_carry_n_0;
  wire e_amp_w_carry_n_1;
  wire e_amp_w_carry_n_2;
  wire e_amp_w_carry_n_3;
  wire [24:0]e_ph;
  wire [24:0]e_ph_raw;
  wire e_ph_raw_carry__0_i_1_n_0;
  wire e_ph_raw_carry__0_i_2_n_0;
  wire e_ph_raw_carry__0_i_3_n_0;
  wire e_ph_raw_carry__0_i_4_n_0;
  wire e_ph_raw_carry__0_n_0;
  wire e_ph_raw_carry__0_n_1;
  wire e_ph_raw_carry__0_n_2;
  wire e_ph_raw_carry__0_n_3;
  wire e_ph_raw_carry__1_i_1_n_0;
  wire e_ph_raw_carry__1_i_2_n_0;
  wire e_ph_raw_carry__1_i_3_n_0;
  wire e_ph_raw_carry__1_i_4_n_0;
  wire e_ph_raw_carry__1_n_0;
  wire e_ph_raw_carry__1_n_1;
  wire e_ph_raw_carry__1_n_2;
  wire e_ph_raw_carry__1_n_3;
  wire e_ph_raw_carry__2_i_1_n_0;
  wire e_ph_raw_carry__2_i_2_n_0;
  wire e_ph_raw_carry__2_i_3_n_0;
  wire e_ph_raw_carry__2_i_4_n_0;
  wire e_ph_raw_carry__2_n_0;
  wire e_ph_raw_carry__2_n_1;
  wire e_ph_raw_carry__2_n_2;
  wire e_ph_raw_carry__2_n_3;
  wire e_ph_raw_carry__3_i_1_n_0;
  wire e_ph_raw_carry__3_i_2_n_0;
  wire e_ph_raw_carry__3_i_3_n_0;
  wire e_ph_raw_carry__3_i_4_n_0;
  wire e_ph_raw_carry__3_n_0;
  wire e_ph_raw_carry__3_n_1;
  wire e_ph_raw_carry__3_n_2;
  wire e_ph_raw_carry__3_n_3;
  wire e_ph_raw_carry__4_i_1_n_0;
  wire e_ph_raw_carry__4_i_2_n_0;
  wire e_ph_raw_carry__4_i_3_n_0;
  wire e_ph_raw_carry__4_i_4_n_0;
  wire e_ph_raw_carry__4_n_0;
  wire e_ph_raw_carry__4_n_1;
  wire e_ph_raw_carry__4_n_2;
  wire e_ph_raw_carry__4_n_3;
  wire e_ph_raw_carry_i_1_n_0;
  wire e_ph_raw_carry_i_2_n_0;
  wire e_ph_raw_carry_i_3_n_0;
  wire e_ph_raw_carry_i_4_n_0;
  wire e_ph_raw_carry_n_0;
  wire e_ph_raw_carry_n_1;
  wire e_ph_raw_carry_n_2;
  wire e_ph_raw_carry_n_3;
  wire [24:0]e_ph_w;
  wire [24:1]e_ph_w0;
  wire e_ph_w0_carry__0_i_1_n_0;
  wire e_ph_w0_carry__0_i_2_n_0;
  wire e_ph_w0_carry__0_i_3_n_0;
  wire e_ph_w0_carry__0_i_4_n_0;
  wire e_ph_w0_carry__0_n_0;
  wire e_ph_w0_carry__0_n_1;
  wire e_ph_w0_carry__0_n_2;
  wire e_ph_w0_carry__0_n_3;
  wire e_ph_w0_carry__1_i_1_n_0;
  wire e_ph_w0_carry__1_i_2_n_0;
  wire e_ph_w0_carry__1_i_3_n_0;
  wire e_ph_w0_carry__1_i_4_n_0;
  wire e_ph_w0_carry__1_n_0;
  wire e_ph_w0_carry__1_n_1;
  wire e_ph_w0_carry__1_n_2;
  wire e_ph_w0_carry__1_n_3;
  wire e_ph_w0_carry__2_i_1_n_0;
  wire e_ph_w0_carry__2_i_2_n_0;
  wire e_ph_w0_carry__2_i_3_n_0;
  wire e_ph_w0_carry__2_i_4_n_0;
  wire e_ph_w0_carry__2_n_0;
  wire e_ph_w0_carry__2_n_1;
  wire e_ph_w0_carry__2_n_2;
  wire e_ph_w0_carry__2_n_3;
  wire e_ph_w0_carry__3_i_1_n_0;
  wire e_ph_w0_carry__3_i_2_n_0;
  wire e_ph_w0_carry__3_i_3_n_0;
  wire e_ph_w0_carry__3_i_4_n_0;
  wire e_ph_w0_carry__3_n_0;
  wire e_ph_w0_carry__3_n_1;
  wire e_ph_w0_carry__3_n_2;
  wire e_ph_w0_carry__3_n_3;
  wire e_ph_w0_carry__4_i_1_n_0;
  wire e_ph_w0_carry__4_i_2_n_0;
  wire e_ph_w0_carry__4_i_3_n_0;
  wire e_ph_w0_carry__4_i_4_n_0;
  wire e_ph_w0_carry__4_i_5_n_0;
  wire e_ph_w0_carry__4_n_0;
  wire e_ph_w0_carry__4_n_1;
  wire e_ph_w0_carry__4_n_2;
  wire e_ph_w0_carry__4_n_3;
  wire e_ph_w0_carry__5_i_1_n_0;
  wire e_ph_w0_carry_i_1_n_0;
  wire e_ph_w0_carry_i_2_n_0;
  wire e_ph_w0_carry_i_3_n_0;
  wire e_ph_w0_carry_i_4_n_0;
  wire e_ph_w0_carry_n_0;
  wire e_ph_w0_carry_n_1;
  wire e_ph_w0_carry_n_2;
  wire e_ph_w0_carry_n_3;
  wire [24:1]e_ph_w1;
  wire e_ph_w10_in;
  wire e_ph_w1_carry__0_i_1_n_0;
  wire e_ph_w1_carry__0_i_2_n_0;
  wire e_ph_w1_carry__0_i_3_n_0;
  wire e_ph_w1_carry__0_i_4_n_0;
  wire e_ph_w1_carry__0_n_0;
  wire e_ph_w1_carry__0_n_1;
  wire e_ph_w1_carry__0_n_2;
  wire e_ph_w1_carry__0_n_3;
  wire e_ph_w1_carry__1_i_1_n_0;
  wire e_ph_w1_carry__1_i_2_n_0;
  wire e_ph_w1_carry__1_i_3_n_0;
  wire e_ph_w1_carry__1_i_4_n_0;
  wire e_ph_w1_carry__1_n_0;
  wire e_ph_w1_carry__1_n_1;
  wire e_ph_w1_carry__1_n_2;
  wire e_ph_w1_carry__1_n_3;
  wire e_ph_w1_carry__2_i_1_n_0;
  wire e_ph_w1_carry__2_i_2_n_0;
  wire e_ph_w1_carry__2_i_3_n_0;
  wire e_ph_w1_carry__2_i_4_n_0;
  wire e_ph_w1_carry__2_n_0;
  wire e_ph_w1_carry__2_n_1;
  wire e_ph_w1_carry__2_n_2;
  wire e_ph_w1_carry__2_n_3;
  wire e_ph_w1_carry__3_i_1_n_0;
  wire e_ph_w1_carry__3_i_2_n_0;
  wire e_ph_w1_carry__3_i_3_n_0;
  wire e_ph_w1_carry__3_i_4_n_0;
  wire e_ph_w1_carry__3_n_0;
  wire e_ph_w1_carry__3_n_1;
  wire e_ph_w1_carry__3_n_2;
  wire e_ph_w1_carry__3_n_3;
  wire e_ph_w1_carry__4_i_1_n_0;
  wire e_ph_w1_carry__4_i_2_n_0;
  wire e_ph_w1_carry__4_i_3_n_0;
  wire e_ph_w1_carry__4_i_4_n_0;
  wire e_ph_w1_carry__4_i_5_n_0;
  wire e_ph_w1_carry__4_n_0;
  wire e_ph_w1_carry__4_n_1;
  wire e_ph_w1_carry__4_n_2;
  wire e_ph_w1_carry__4_n_3;
  wire e_ph_w1_carry__5_i_1_n_0;
  wire e_ph_w1_carry_i_1_n_0;
  wire e_ph_w1_carry_i_2_n_0;
  wire e_ph_w1_carry_i_3_n_0;
  wire e_ph_w1_carry_i_4_n_0;
  wire e_ph_w1_carry_n_0;
  wire e_ph_w1_carry_n_1;
  wire e_ph_w1_carry_n_2;
  wire e_ph_w1_carry_n_3;
  wire \e_ph_w1_inferred__0/i__carry__0_n_0 ;
  wire \e_ph_w1_inferred__0/i__carry__0_n_1 ;
  wire \e_ph_w1_inferred__0/i__carry__0_n_2 ;
  wire \e_ph_w1_inferred__0/i__carry__0_n_3 ;
  wire \e_ph_w1_inferred__0/i__carry__1_n_0 ;
  wire \e_ph_w1_inferred__0/i__carry__1_n_1 ;
  wire \e_ph_w1_inferred__0/i__carry__1_n_2 ;
  wire \e_ph_w1_inferred__0/i__carry__1_n_3 ;
  wire \e_ph_w1_inferred__0/i__carry_n_0 ;
  wire \e_ph_w1_inferred__0/i__carry_n_1 ;
  wire \e_ph_w1_inferred__0/i__carry_n_2 ;
  wire \e_ph_w1_inferred__0/i__carry_n_3 ;
  wire e_ph_w2;
  wire e_ph_w2_carry_i_1_n_0;
  wire e_ph_w2_carry_i_2_n_0;
  wire e_ph_w2_carry_i_4_n_0;
  wire e_ph_w2_carry_i_5_n_0;
  wire e_ph_w2_carry_n_2;
  wire e_ph_w2_carry_n_3;
  wire [42:16]hi_lim;
  wire [42:16]hi_lim0;
  wire hi_lim0_carry__0_i_10_n_0;
  wire hi_lim0_carry__0_i_11_n_0;
  wire hi_lim0_carry__0_i_12_n_0;
  wire hi_lim0_carry__0_i_13_n_0;
  wire hi_lim0_carry__0_i_14_n_0;
  wire hi_lim0_carry__0_i_15_n_0;
  wire hi_lim0_carry__0_i_16_n_0;
  wire hi_lim0_carry__0_i_1_n_0;
  wire hi_lim0_carry__0_i_2_n_0;
  wire hi_lim0_carry__0_i_3_n_0;
  wire hi_lim0_carry__0_i_4_n_0;
  wire hi_lim0_carry__0_i_5_n_0;
  wire hi_lim0_carry__0_i_6_n_0;
  wire hi_lim0_carry__0_i_7_n_0;
  wire hi_lim0_carry__0_i_8_n_0;
  wire hi_lim0_carry__0_i_9_n_0;
  wire hi_lim0_carry__0_n_0;
  wire hi_lim0_carry__0_n_1;
  wire hi_lim0_carry__0_n_2;
  wire hi_lim0_carry__0_n_3;
  wire hi_lim0_carry__1_i_10_n_0;
  wire hi_lim0_carry__1_i_11_n_0;
  wire hi_lim0_carry__1_i_12_n_0;
  wire hi_lim0_carry__1_i_13_n_0;
  wire hi_lim0_carry__1_i_14_n_0;
  wire hi_lim0_carry__1_i_1_n_0;
  wire hi_lim0_carry__1_i_2_n_0;
  wire hi_lim0_carry__1_i_3_n_0;
  wire hi_lim0_carry__1_i_4_n_0;
  wire hi_lim0_carry__1_i_5_n_0;
  wire hi_lim0_carry__1_i_6_n_0;
  wire hi_lim0_carry__1_i_7_n_0;
  wire hi_lim0_carry__1_i_8_n_0;
  wire hi_lim0_carry__1_i_9_n_0;
  wire hi_lim0_carry__1_n_0;
  wire hi_lim0_carry__1_n_1;
  wire hi_lim0_carry__1_n_2;
  wire hi_lim0_carry__1_n_3;
  wire hi_lim0_carry__2_i_10_n_0;
  wire hi_lim0_carry__2_i_11_n_0;
  wire hi_lim0_carry__2_i_12_n_0;
  wire hi_lim0_carry__2_i_13_n_0;
  wire hi_lim0_carry__2_i_1_n_0;
  wire hi_lim0_carry__2_i_2_n_0;
  wire hi_lim0_carry__2_i_3_n_0;
  wire hi_lim0_carry__2_i_4_n_0;
  wire hi_lim0_carry__2_i_5_n_0;
  wire hi_lim0_carry__2_i_6_n_0;
  wire hi_lim0_carry__2_i_7_n_0;
  wire hi_lim0_carry__2_i_8_n_0;
  wire hi_lim0_carry__2_i_9_n_0;
  wire hi_lim0_carry__2_n_0;
  wire hi_lim0_carry__2_n_1;
  wire hi_lim0_carry__2_n_2;
  wire hi_lim0_carry__2_n_3;
  wire hi_lim0_carry__3_i_1_n_0;
  wire hi_lim0_carry__3_i_2_n_0;
  wire hi_lim0_carry__3_n_3;
  wire hi_lim0_carry_i_10_n_0;
  wire hi_lim0_carry_i_11_n_0;
  wire hi_lim0_carry_i_12_n_0;
  wire hi_lim0_carry_i_1_n_0;
  wire hi_lim0_carry_i_2_n_0;
  wire hi_lim0_carry_i_3_n_0;
  wire hi_lim0_carry_i_4_n_0;
  wire hi_lim0_carry_i_5_n_0;
  wire hi_lim0_carry_i_6_n_0;
  wire hi_lim0_carry_i_7_n_0;
  wire hi_lim0_carry_i_8_n_0;
  wire hi_lim0_carry_i_9_n_0;
  wire hi_lim0_carry_n_0;
  wire hi_lim0_carry_n_1;
  wire hi_lim0_carry_n_2;
  wire hi_lim0_carry_n_3;
  wire i__carry__0_i_1_n_0;
  wire i__carry__0_i_2_n_0;
  wire i__carry__0_i_3_n_0;
  wire i__carry__0_i_4_n_0;
  wire i__carry__0_i_5_n_0;
  wire i__carry__0_i_6_n_0;
  wire i__carry__0_i_7_n_0;
  wire i__carry__0_i_8_n_0;
  wire i__carry__1_i_1_n_0;
  wire i__carry__1_i_2_n_0;
  wire i__carry__1_i_3_n_0;
  wire i__carry__1_i_4_n_0;
  wire i__carry__1_i_5_n_0;
  wire i__carry__1_i_6_n_0;
  wire i__carry__1_i_7_n_0;
  wire i__carry__1_i_8_n_0;
  wire i__carry__2_i_1_n_3;
  wire i__carry_i_1_n_0;
  wire i__carry_i_2_n_0;
  wire i__carry_i_3_n_0;
  wire i__carry_i_4_n_0;
  wire i__carry_i_5_n_0;
  wire i__carry_i_6_n_0;
  wire i__carry_i_7_n_0;
  wire i__carry_i_8_n_0;
  wire [37:0]in;
  wire [41:0]inc_a;
  wire \inc_a[10]_i_2_n_0 ;
  wire \inc_a[10]_i_3_n_0 ;
  wire \inc_a[10]_i_4_n_0 ;
  wire \inc_a[11]_i_2_n_0 ;
  wire \inc_a[11]_i_3_n_0 ;
  wire \inc_a[11]_i_4_n_0 ;
  wire \inc_a[12]_i_2_n_0 ;
  wire \inc_a[12]_i_3_n_0 ;
  wire \inc_a[12]_i_4_n_0 ;
  wire \inc_a[13]_i_2_n_0 ;
  wire \inc_a[13]_i_3_n_0 ;
  wire \inc_a[13]_i_4_n_0 ;
  wire \inc_a[14]_i_2_n_0 ;
  wire \inc_a[14]_i_3_n_0 ;
  wire \inc_a[14]_i_4_n_0 ;
  wire \inc_a[15]_i_2_n_0 ;
  wire \inc_a[15]_i_3_n_0 ;
  wire \inc_a[15]_i_4_n_0 ;
  wire \inc_a[15]_i_5_n_0 ;
  wire \inc_a[16]_i_2_n_0 ;
  wire \inc_a[16]_i_3_n_0 ;
  wire \inc_a[17]_i_2_n_0 ;
  wire \inc_a[17]_i_3_n_0 ;
  wire \inc_a[17]_i_4_n_0 ;
  wire \inc_a[18]_i_2_n_0 ;
  wire \inc_a[18]_i_3_n_0 ;
  wire \inc_a[18]_i_4_n_0 ;
  wire \inc_a[19]_i_2_n_0 ;
  wire \inc_a[19]_i_3_n_0 ;
  wire \inc_a[1]_i_2_n_0 ;
  wire \inc_a[20]_i_2_n_0 ;
  wire \inc_a[20]_i_3_n_0 ;
  wire \inc_a[20]_i_4_n_0 ;
  wire \inc_a[20]_i_5_n_0 ;
  wire \inc_a[20]_i_6_n_0 ;
  wire \inc_a[21]_i_2_n_0 ;
  wire \inc_a[21]_i_3_n_0 ;
  wire \inc_a[21]_i_4_n_0 ;
  wire \inc_a[21]_i_5_n_0 ;
  wire \inc_a[21]_i_6_n_0 ;
  wire \inc_a[21]_i_7_n_0 ;
  wire \inc_a[22]_i_2_n_0 ;
  wire \inc_a[22]_i_3_n_0 ;
  wire \inc_a[22]_i_4_n_0 ;
  wire \inc_a[22]_i_5_n_0 ;
  wire \inc_a[22]_i_6_n_0 ;
  wire \inc_a[22]_i_7_n_0 ;
  wire \inc_a[23]_i_2_n_0 ;
  wire \inc_a[23]_i_3_n_0 ;
  wire \inc_a[23]_i_4_n_0 ;
  wire \inc_a[23]_i_5_n_0 ;
  wire \inc_a[23]_i_6_n_0 ;
  wire \inc_a[23]_i_7_n_0 ;
  wire \inc_a[23]_i_8_n_0 ;
  wire \inc_a[24]_i_1_n_0 ;
  wire \inc_a[25]_i_1_n_0 ;
  wire \inc_a[26]_i_1_n_0 ;
  wire \inc_a[27]_i_1_n_0 ;
  wire \inc_a[28]_i_1_n_0 ;
  wire \inc_a[29]_i_1_n_0 ;
  wire \inc_a[2]_i_2_n_0 ;
  wire \inc_a[30]_i_1_n_0 ;
  wire \inc_a[31]_i_1_n_0 ;
  wire \inc_a[32]_i_1_n_0 ;
  wire \inc_a[32]_i_2_n_0 ;
  wire \inc_a[33]_i_1_n_0 ;
  wire \inc_a[33]_i_2_n_0 ;
  wire \inc_a[34]_i_1_n_0 ;
  wire \inc_a[34]_i_2_n_0 ;
  wire \inc_a[35]_i_1_n_0 ;
  wire \inc_a[35]_i_2_n_0 ;
  wire \inc_a[36]_i_1_n_0 ;
  wire \inc_a[37]_i_1_n_0 ;
  wire \inc_a[38]_i_1_n_0 ;
  wire \inc_a[39]_i_1_n_0 ;
  wire \inc_a[39]_i_2_n_0 ;
  wire \inc_a[7]_i_2_n_0 ;
  wire \inc_a[8]_i_2_n_0 ;
  wire \inc_a[8]_i_3_n_0 ;
  wire \inc_a[9]_i_2_n_0 ;
  wire \inc_a[9]_i_3_n_0 ;
  wire \inc_a[9]_i_4_n_0 ;
  wire [23:0]inc_a_w;
  wire \inc_p[11]_i_10_n_0 ;
  wire \inc_p[11]_i_11_n_0 ;
  wire \inc_p[11]_i_2_n_0 ;
  wire \inc_p[11]_i_3_n_0 ;
  wire \inc_p[11]_i_4_n_0 ;
  wire \inc_p[11]_i_5_n_0 ;
  wire \inc_p[11]_i_6_n_0 ;
  wire \inc_p[11]_i_7_n_0 ;
  wire \inc_p[11]_i_8_n_0 ;
  wire \inc_p[11]_i_9_n_0 ;
  wire \inc_p[15]_i_10_n_0 ;
  wire \inc_p[15]_i_11_n_0 ;
  wire \inc_p[15]_i_12_n_0 ;
  wire \inc_p[15]_i_2_n_0 ;
  wire \inc_p[15]_i_3_n_0 ;
  wire \inc_p[15]_i_4_n_0 ;
  wire \inc_p[15]_i_5_n_0 ;
  wire \inc_p[15]_i_6_n_0 ;
  wire \inc_p[15]_i_7_n_0 ;
  wire \inc_p[15]_i_8_n_0 ;
  wire \inc_p[15]_i_9_n_0 ;
  wire \inc_p[19]_i_10_n_0 ;
  wire \inc_p[19]_i_11_n_0 ;
  wire \inc_p[19]_i_12_n_0 ;
  wire \inc_p[19]_i_2_n_0 ;
  wire \inc_p[19]_i_3_n_0 ;
  wire \inc_p[19]_i_4_n_0 ;
  wire \inc_p[19]_i_5_n_0 ;
  wire \inc_p[19]_i_6_n_0 ;
  wire \inc_p[19]_i_7_n_0 ;
  wire \inc_p[19]_i_8_n_0 ;
  wire \inc_p[19]_i_9_n_0 ;
  wire \inc_p[23]_i_10_n_0 ;
  wire \inc_p[23]_i_11_n_0 ;
  wire \inc_p[23]_i_12_n_0 ;
  wire \inc_p[23]_i_13_n_0 ;
  wire \inc_p[23]_i_14_n_0 ;
  wire \inc_p[23]_i_15_n_0 ;
  wire \inc_p[23]_i_16_n_0 ;
  wire \inc_p[23]_i_17_n_0 ;
  wire \inc_p[23]_i_2_n_0 ;
  wire \inc_p[23]_i_3_n_0 ;
  wire \inc_p[23]_i_4_n_0 ;
  wire \inc_p[23]_i_5_n_0 ;
  wire \inc_p[23]_i_6_n_0 ;
  wire \inc_p[23]_i_7_n_0 ;
  wire \inc_p[23]_i_8_n_0 ;
  wire \inc_p[23]_i_9_n_0 ;
  wire \inc_p[27]_i_10_n_0 ;
  wire \inc_p[27]_i_11_n_0 ;
  wire \inc_p[27]_i_12_n_0 ;
  wire \inc_p[27]_i_13_n_0 ;
  wire \inc_p[27]_i_2_n_0 ;
  wire \inc_p[27]_i_3_n_0 ;
  wire \inc_p[27]_i_4_n_0 ;
  wire \inc_p[27]_i_5_n_0 ;
  wire \inc_p[27]_i_6_n_0 ;
  wire \inc_p[27]_i_7_n_0 ;
  wire \inc_p[27]_i_8_n_0 ;
  wire \inc_p[27]_i_9_n_0 ;
  wire \inc_p[31]_i_10_n_0 ;
  wire \inc_p[31]_i_11_n_0 ;
  wire \inc_p[31]_i_12_n_0 ;
  wire \inc_p[31]_i_13_n_0 ;
  wire \inc_p[31]_i_2_n_0 ;
  wire \inc_p[31]_i_3_n_0 ;
  wire \inc_p[31]_i_4_n_0 ;
  wire \inc_p[31]_i_5_n_0 ;
  wire \inc_p[31]_i_6_n_0 ;
  wire \inc_p[31]_i_7_n_0 ;
  wire \inc_p[31]_i_8_n_0 ;
  wire \inc_p[31]_i_9_n_0 ;
  wire \inc_p[35]_i_10_n_0 ;
  wire \inc_p[35]_i_11_n_0 ;
  wire \inc_p[35]_i_12_n_0 ;
  wire \inc_p[35]_i_13_n_0 ;
  wire \inc_p[35]_i_14_n_0 ;
  wire \inc_p[35]_i_2_n_0 ;
  wire \inc_p[35]_i_3_n_0 ;
  wire \inc_p[35]_i_4_n_0 ;
  wire \inc_p[35]_i_5_n_0 ;
  wire \inc_p[35]_i_6_n_0 ;
  wire \inc_p[35]_i_7_n_0 ;
  wire \inc_p[35]_i_8_n_0 ;
  wire \inc_p[35]_i_9_n_0 ;
  wire \inc_p[37]_i_2_n_0 ;
  wire \inc_p[37]_i_3_n_0 ;
  wire \inc_p[37]_i_4_n_0 ;
  wire \inc_p[37]_i_5_n_0 ;
  wire \inc_p[3]_i_3_n_0 ;
  wire \inc_p[3]_i_4_n_0 ;
  wire \inc_p[3]_i_5_n_0 ;
  wire \inc_p[3]_i_6_n_0 ;
  wire \inc_p[3]_i_7_n_0 ;
  wire \inc_p[3]_i_8_n_0 ;
  wire \inc_p[7]_i_2_n_0 ;
  wire \inc_p[7]_i_3_n_0 ;
  wire \inc_p[7]_i_4_n_0 ;
  wire \inc_p[7]_i_5_n_0 ;
  wire \inc_p[7]_i_6_n_0 ;
  wire \inc_p_reg[11]_i_1_n_0 ;
  wire \inc_p_reg[11]_i_1_n_1 ;
  wire \inc_p_reg[11]_i_1_n_2 ;
  wire \inc_p_reg[11]_i_1_n_3 ;
  wire \inc_p_reg[11]_i_1_n_4 ;
  wire \inc_p_reg[11]_i_1_n_5 ;
  wire \inc_p_reg[11]_i_1_n_6 ;
  wire \inc_p_reg[11]_i_1_n_7 ;
  wire \inc_p_reg[15]_i_1_n_0 ;
  wire \inc_p_reg[15]_i_1_n_1 ;
  wire \inc_p_reg[15]_i_1_n_2 ;
  wire \inc_p_reg[15]_i_1_n_3 ;
  wire \inc_p_reg[15]_i_1_n_4 ;
  wire \inc_p_reg[15]_i_1_n_5 ;
  wire \inc_p_reg[15]_i_1_n_6 ;
  wire \inc_p_reg[15]_i_1_n_7 ;
  wire \inc_p_reg[19]_i_1_n_0 ;
  wire \inc_p_reg[19]_i_1_n_1 ;
  wire \inc_p_reg[19]_i_1_n_2 ;
  wire \inc_p_reg[19]_i_1_n_3 ;
  wire \inc_p_reg[19]_i_1_n_4 ;
  wire \inc_p_reg[19]_i_1_n_5 ;
  wire \inc_p_reg[19]_i_1_n_6 ;
  wire \inc_p_reg[19]_i_1_n_7 ;
  wire \inc_p_reg[23]_i_1_n_0 ;
  wire \inc_p_reg[23]_i_1_n_1 ;
  wire \inc_p_reg[23]_i_1_n_2 ;
  wire \inc_p_reg[23]_i_1_n_3 ;
  wire \inc_p_reg[23]_i_1_n_4 ;
  wire \inc_p_reg[23]_i_1_n_5 ;
  wire \inc_p_reg[23]_i_1_n_6 ;
  wire \inc_p_reg[23]_i_1_n_7 ;
  wire \inc_p_reg[27]_i_1_n_0 ;
  wire \inc_p_reg[27]_i_1_n_1 ;
  wire \inc_p_reg[27]_i_1_n_2 ;
  wire \inc_p_reg[27]_i_1_n_3 ;
  wire \inc_p_reg[27]_i_1_n_4 ;
  wire \inc_p_reg[27]_i_1_n_5 ;
  wire \inc_p_reg[27]_i_1_n_6 ;
  wire \inc_p_reg[27]_i_1_n_7 ;
  wire \inc_p_reg[31]_i_1_n_0 ;
  wire \inc_p_reg[31]_i_1_n_1 ;
  wire \inc_p_reg[31]_i_1_n_2 ;
  wire \inc_p_reg[31]_i_1_n_3 ;
  wire \inc_p_reg[31]_i_1_n_4 ;
  wire \inc_p_reg[31]_i_1_n_5 ;
  wire \inc_p_reg[31]_i_1_n_6 ;
  wire \inc_p_reg[31]_i_1_n_7 ;
  wire \inc_p_reg[35]_i_1_n_0 ;
  wire \inc_p_reg[35]_i_1_n_1 ;
  wire \inc_p_reg[35]_i_1_n_2 ;
  wire \inc_p_reg[35]_i_1_n_3 ;
  wire \inc_p_reg[35]_i_1_n_4 ;
  wire \inc_p_reg[35]_i_1_n_5 ;
  wire \inc_p_reg[35]_i_1_n_6 ;
  wire \inc_p_reg[35]_i_1_n_7 ;
  wire \inc_p_reg[37]_i_1_n_3 ;
  wire \inc_p_reg[37]_i_1_n_6 ;
  wire \inc_p_reg[37]_i_1_n_7 ;
  wire \inc_p_reg[3]_i_1_n_0 ;
  wire \inc_p_reg[3]_i_1_n_1 ;
  wire \inc_p_reg[3]_i_1_n_2 ;
  wire \inc_p_reg[3]_i_1_n_3 ;
  wire \inc_p_reg[3]_i_1_n_4 ;
  wire \inc_p_reg[3]_i_1_n_5 ;
  wire \inc_p_reg[3]_i_1_n_6 ;
  wire \inc_p_reg[3]_i_1_n_7 ;
  wire \inc_p_reg[7]_i_1_n_0 ;
  wire \inc_p_reg[7]_i_1_n_1 ;
  wire \inc_p_reg[7]_i_1_n_2 ;
  wire \inc_p_reg[7]_i_1_n_3 ;
  wire \inc_p_reg[7]_i_1_n_4 ;
  wire \inc_p_reg[7]_i_1_n_5 ;
  wire \inc_p_reg[7]_i_1_n_6 ;
  wire \inc_p_reg[7]_i_1_n_7 ;
  wire [42:16]lo_lim;
  wire lo_lim0_carry__0_i_1_n_0;
  wire lo_lim0_carry__0_i_2_n_0;
  wire lo_lim0_carry__0_i_3_n_0;
  wire lo_lim0_carry__0_i_4_n_0;
  wire lo_lim0_carry__0_n_0;
  wire lo_lim0_carry__0_n_1;
  wire lo_lim0_carry__0_n_2;
  wire lo_lim0_carry__0_n_3;
  wire lo_lim0_carry__0_n_4;
  wire lo_lim0_carry__0_n_5;
  wire lo_lim0_carry__0_n_6;
  wire lo_lim0_carry__0_n_7;
  wire lo_lim0_carry__1_i_1_n_0;
  wire lo_lim0_carry__1_i_2_n_0;
  wire lo_lim0_carry__1_i_3_n_0;
  wire lo_lim0_carry__1_i_4_n_0;
  wire lo_lim0_carry__1_n_0;
  wire lo_lim0_carry__1_n_1;
  wire lo_lim0_carry__1_n_2;
  wire lo_lim0_carry__1_n_3;
  wire lo_lim0_carry__1_n_4;
  wire lo_lim0_carry__1_n_5;
  wire lo_lim0_carry__1_n_6;
  wire lo_lim0_carry__1_n_7;
  wire lo_lim0_carry__2_i_1_n_0;
  wire lo_lim0_carry__2_i_2_n_0;
  wire lo_lim0_carry__2_i_3_n_0;
  wire lo_lim0_carry__2_i_4_n_0;
  wire lo_lim0_carry__2_n_0;
  wire lo_lim0_carry__2_n_1;
  wire lo_lim0_carry__2_n_2;
  wire lo_lim0_carry__2_n_3;
  wire lo_lim0_carry__2_n_4;
  wire lo_lim0_carry__2_n_5;
  wire lo_lim0_carry__2_n_6;
  wire lo_lim0_carry__2_n_7;
  wire lo_lim0_carry__3_n_7;
  wire lo_lim0_carry_i_1_n_0;
  wire lo_lim0_carry_i_2_n_0;
  wire lo_lim0_carry_i_3_n_0;
  wire lo_lim0_carry_n_0;
  wire lo_lim0_carry_n_1;
  wire lo_lim0_carry_n_2;
  wire lo_lim0_carry_n_3;
  wire lo_lim0_carry_n_4;
  wire lo_lim0_carry_n_5;
  wire lo_lim0_carry_n_6;
  wire lo_lim0_carry_n_7;
  wire \meas_reg_n_0_[0] ;
  wire \meas_reg_n_0_[10] ;
  wire \meas_reg_n_0_[11] ;
  wire \meas_reg_n_0_[12] ;
  wire \meas_reg_n_0_[13] ;
  wire \meas_reg_n_0_[14] ;
  wire \meas_reg_n_0_[15] ;
  wire \meas_reg_n_0_[16] ;
  wire \meas_reg_n_0_[17] ;
  wire \meas_reg_n_0_[18] ;
  wire \meas_reg_n_0_[19] ;
  wire \meas_reg_n_0_[1] ;
  wire \meas_reg_n_0_[20] ;
  wire \meas_reg_n_0_[21] ;
  wire \meas_reg_n_0_[22] ;
  wire \meas_reg_n_0_[23] ;
  wire \meas_reg_n_0_[24] ;
  wire \meas_reg_n_0_[25] ;
  wire \meas_reg_n_0_[26] ;
  wire \meas_reg_n_0_[27] ;
  wire \meas_reg_n_0_[28] ;
  wire \meas_reg_n_0_[29] ;
  wire \meas_reg_n_0_[2] ;
  wire \meas_reg_n_0_[30] ;
  wire \meas_reg_n_0_[31] ;
  wire \meas_reg_n_0_[32] ;
  wire \meas_reg_n_0_[33] ;
  wire \meas_reg_n_0_[34] ;
  wire \meas_reg_n_0_[35] ;
  wire \meas_reg_n_0_[36] ;
  wire \meas_reg_n_0_[37] ;
  wire \meas_reg_n_0_[38] ;
  wire \meas_reg_n_0_[39] ;
  wire \meas_reg_n_0_[3] ;
  wire \meas_reg_n_0_[40] ;
  wire \meas_reg_n_0_[41] ;
  wire \meas_reg_n_0_[42] ;
  wire \meas_reg_n_0_[43] ;
  wire \meas_reg_n_0_[44] ;
  wire \meas_reg_n_0_[45] ;
  wire \meas_reg_n_0_[46] ;
  wire \meas_reg_n_0_[47] ;
  wire \meas_reg_n_0_[4] ;
  wire \meas_reg_n_0_[5] ;
  wire \meas_reg_n_0_[6] ;
  wire \meas_reg_n_0_[7] ;
  wire \meas_reg_n_0_[8] ;
  wire \meas_reg_n_0_[9] ;
  wire [48:0]meas_sts;
  wire new_meas;
  wire new_meas_i_1_n_0;
  wire [31:16]p_0_in;
  wire p_0_out;
  wire [33:16]p_1_in;
  wire p_1_in0;
  wire phase_en;
  wire phase_inv;
  wire phase_ok;
  wire phase_ok_i_2_n_0;
  wire phase_ok_i_3_n_0;
  wire phase_ok_i_4_n_0;
  wire phase_ok_i_5_n_0;
  wire phase_ok_i_6_n_0;
  wire phase_ok_i_7_n_0;
  wire phase_ok_i_8_n_0;
  wire phase_ok_i_9_n_0;
  wire [47:0]phase_out;
  wire [45:45]phase_out1;
  wire \phase_out[47]_i_2_n_0 ;
  wire \phase_out_reg[47]_i_1_n_1 ;
  wire \phase_out_reg[47]_i_1_n_2 ;
  wire \phase_out_reg[47]_i_1_n_3 ;
  wire \phase_out_reg[47]_i_1_n_4 ;
  wire \phase_out_reg[47]_i_1_n_5 ;
  wire \phase_out_reg[47]_i_1_n_6 ;
  wire \phase_out_reg[47]_i_1_n_7 ;
  wire [47:0]phase_set;
  wire [47:0]phase_set_r;
  wire [47:0]phase_sum;
  wire phase_sum0_carry__0_i_1_n_0;
  wire phase_sum0_carry__0_i_2_n_0;
  wire phase_sum0_carry__0_i_3_n_0;
  wire phase_sum0_carry__0_i_4_n_0;
  wire phase_sum0_carry__0_n_0;
  wire phase_sum0_carry__0_n_1;
  wire phase_sum0_carry__0_n_2;
  wire phase_sum0_carry__0_n_3;
  wire phase_sum0_carry__0_n_4;
  wire phase_sum0_carry__0_n_5;
  wire phase_sum0_carry__0_n_6;
  wire phase_sum0_carry__0_n_7;
  wire phase_sum0_carry__1_i_1_n_0;
  wire phase_sum0_carry__1_i_2_n_0;
  wire phase_sum0_carry__1_i_3_n_0;
  wire phase_sum0_carry__1_i_4_n_0;
  wire phase_sum0_carry__1_n_0;
  wire phase_sum0_carry__1_n_1;
  wire phase_sum0_carry__1_n_2;
  wire phase_sum0_carry__1_n_3;
  wire phase_sum0_carry__1_n_4;
  wire phase_sum0_carry__1_n_5;
  wire phase_sum0_carry__1_n_6;
  wire phase_sum0_carry__1_n_7;
  wire phase_sum0_carry__2_i_1_n_0;
  wire phase_sum0_carry__2_i_2_n_0;
  wire phase_sum0_carry__2_i_3_n_0;
  wire phase_sum0_carry__2_i_4_n_0;
  wire phase_sum0_carry__2_n_0;
  wire phase_sum0_carry__2_n_1;
  wire phase_sum0_carry__2_n_2;
  wire phase_sum0_carry__2_n_3;
  wire phase_sum0_carry__2_n_4;
  wire phase_sum0_carry__2_n_5;
  wire phase_sum0_carry__2_n_6;
  wire phase_sum0_carry__2_n_7;
  wire phase_sum0_carry__3_i_1_n_0;
  wire phase_sum0_carry__3_i_2_n_0;
  wire phase_sum0_carry__3_i_3_n_0;
  wire phase_sum0_carry__3_i_4_n_0;
  wire phase_sum0_carry__3_n_0;
  wire phase_sum0_carry__3_n_1;
  wire phase_sum0_carry__3_n_2;
  wire phase_sum0_carry__3_n_3;
  wire phase_sum0_carry__3_n_4;
  wire phase_sum0_carry__3_n_5;
  wire phase_sum0_carry__3_n_6;
  wire phase_sum0_carry__3_n_7;
  wire phase_sum0_carry__4_i_1_n_0;
  wire phase_sum0_carry__4_i_2_n_0;
  wire phase_sum0_carry__4_i_3_n_0;
  wire phase_sum0_carry__4_i_4_n_0;
  wire phase_sum0_carry__4_n_0;
  wire phase_sum0_carry__4_n_1;
  wire phase_sum0_carry__4_n_2;
  wire phase_sum0_carry__4_n_3;
  wire phase_sum0_carry__4_n_4;
  wire phase_sum0_carry__4_n_5;
  wire phase_sum0_carry__4_n_6;
  wire phase_sum0_carry__4_n_7;
  wire phase_sum0_carry__5_i_1_n_0;
  wire phase_sum0_carry__5_i_2_n_0;
  wire phase_sum0_carry__5_i_3_n_0;
  wire phase_sum0_carry__5_i_4_n_0;
  wire phase_sum0_carry__5_n_0;
  wire phase_sum0_carry__5_n_1;
  wire phase_sum0_carry__5_n_2;
  wire phase_sum0_carry__5_n_3;
  wire phase_sum0_carry__5_n_4;
  wire phase_sum0_carry__5_n_5;
  wire phase_sum0_carry__5_n_6;
  wire phase_sum0_carry__5_n_7;
  wire phase_sum0_carry__6_i_1_n_0;
  wire phase_sum0_carry__6_i_2_n_0;
  wire phase_sum0_carry__6_i_3_n_0;
  wire phase_sum0_carry__6_i_4_n_0;
  wire phase_sum0_carry__6_n_0;
  wire phase_sum0_carry__6_n_1;
  wire phase_sum0_carry__6_n_2;
  wire phase_sum0_carry__6_n_3;
  wire phase_sum0_carry__6_n_4;
  wire phase_sum0_carry__6_n_5;
  wire phase_sum0_carry__6_n_6;
  wire phase_sum0_carry__6_n_7;
  wire phase_sum0_carry__7_i_1_n_0;
  wire phase_sum0_carry__7_i_2_n_0;
  wire phase_sum0_carry__7_i_3_n_0;
  wire phase_sum0_carry__7_i_4_n_0;
  wire phase_sum0_carry__7_n_0;
  wire phase_sum0_carry__7_n_1;
  wire phase_sum0_carry__7_n_2;
  wire phase_sum0_carry__7_n_3;
  wire phase_sum0_carry__7_n_4;
  wire phase_sum0_carry__7_n_5;
  wire phase_sum0_carry__7_n_6;
  wire phase_sum0_carry__7_n_7;
  wire phase_sum0_carry__8_i_1_n_0;
  wire phase_sum0_carry__8_i_2_n_0;
  wire phase_sum0_carry__8_i_3_n_0;
  wire phase_sum0_carry__8_n_2;
  wire phase_sum0_carry__8_n_3;
  wire phase_sum0_carry__8_n_5;
  wire phase_sum0_carry__8_n_6;
  wire phase_sum0_carry__8_n_7;
  wire phase_sum0_carry_i_1_n_0;
  wire phase_sum0_carry_i_2_n_0;
  wire phase_sum0_carry_i_3_n_0;
  wire phase_sum0_carry_n_0;
  wire phase_sum0_carry_n_1;
  wire phase_sum0_carry_n_2;
  wire phase_sum0_carry_n_3;
  wire phase_sum0_carry_n_4;
  wire phase_sum0_carry_n_5;
  wire phase_sum0_carry_n_6;
  wire phase_sum0_carry_n_7;
  wire phase_valid_w;
  wire phase_valid_w00_in;
  wire phase_valid_w0_carry__0_i_1_n_0;
  wire phase_valid_w0_carry__0_i_2_n_0;
  wire phase_valid_w0_carry__0_i_3_n_0;
  wire phase_valid_w0_carry__0_i_4_n_0;
  wire phase_valid_w0_carry__0_i_5_n_0;
  wire phase_valid_w0_carry__0_i_6_n_0;
  wire phase_valid_w0_carry__0_i_7_n_0;
  wire phase_valid_w0_carry__0_i_8_n_0;
  wire phase_valid_w0_carry__0_n_0;
  wire phase_valid_w0_carry__0_n_1;
  wire phase_valid_w0_carry__0_n_2;
  wire phase_valid_w0_carry__0_n_3;
  wire phase_valid_w0_carry__1_i_1_n_0;
  wire phase_valid_w0_carry__1_i_2_n_0;
  wire phase_valid_w0_carry__1_i_3_n_0;
  wire phase_valid_w0_carry__1_i_4_n_0;
  wire phase_valid_w0_carry__1_i_5_n_0;
  wire phase_valid_w0_carry__1_i_6_n_0;
  wire phase_valid_w0_carry__1_i_7_n_0;
  wire phase_valid_w0_carry__1_i_8_n_0;
  wire phase_valid_w0_carry__1_n_1;
  wire phase_valid_w0_carry__1_n_2;
  wire phase_valid_w0_carry__1_n_3;
  wire phase_valid_w0_carry_i_1_n_0;
  wire phase_valid_w0_carry_i_2_n_0;
  wire phase_valid_w0_carry_i_3_n_0;
  wire phase_valid_w0_carry_i_4_n_0;
  wire phase_valid_w0_carry_i_5_n_0;
  wire phase_valid_w0_carry_i_6_n_0;
  wire phase_valid_w0_carry_i_7_n_0;
  wire phase_valid_w0_carry_i_8_n_0;
  wire phase_valid_w0_carry_n_0;
  wire phase_valid_w0_carry_n_1;
  wire phase_valid_w0_carry_n_2;
  wire phase_valid_w0_carry_n_3;
  wire s1;
  wire s2;
  wire s3;
  wire [15:0]sel0;
  wire [4:0]shift_a;
  wire [4:0]shift_p;
  wire [47:0]target_cfg;
  wire \target_r_reg_n_0_[0] ;
  wire \target_r_reg_n_0_[10] ;
  wire \target_r_reg_n_0_[11] ;
  wire \target_r_reg_n_0_[12] ;
  wire \target_r_reg_n_0_[13] ;
  wire \target_r_reg_n_0_[14] ;
  wire \target_r_reg_n_0_[15] ;
  wire \target_r_reg_n_0_[16] ;
  wire \target_r_reg_n_0_[17] ;
  wire \target_r_reg_n_0_[18] ;
  wire \target_r_reg_n_0_[19] ;
  wire \target_r_reg_n_0_[1] ;
  wire \target_r_reg_n_0_[20] ;
  wire \target_r_reg_n_0_[21] ;
  wire \target_r_reg_n_0_[22] ;
  wire \target_r_reg_n_0_[23] ;
  wire \target_r_reg_n_0_[24] ;
  wire \target_r_reg_n_0_[25] ;
  wire \target_r_reg_n_0_[26] ;
  wire \target_r_reg_n_0_[27] ;
  wire \target_r_reg_n_0_[28] ;
  wire \target_r_reg_n_0_[29] ;
  wire \target_r_reg_n_0_[2] ;
  wire \target_r_reg_n_0_[30] ;
  wire \target_r_reg_n_0_[31] ;
  wire \target_r_reg_n_0_[32] ;
  wire \target_r_reg_n_0_[33] ;
  wire \target_r_reg_n_0_[34] ;
  wire \target_r_reg_n_0_[35] ;
  wire \target_r_reg_n_0_[36] ;
  wire \target_r_reg_n_0_[37] ;
  wire \target_r_reg_n_0_[38] ;
  wire \target_r_reg_n_0_[39] ;
  wire \target_r_reg_n_0_[3] ;
  wire \target_r_reg_n_0_[40] ;
  wire \target_r_reg_n_0_[41] ;
  wire \target_r_reg_n_0_[42] ;
  wire \target_r_reg_n_0_[43] ;
  wire \target_r_reg_n_0_[44] ;
  wire \target_r_reg_n_0_[45] ;
  wire \target_r_reg_n_0_[46] ;
  wire \target_r_reg_n_0_[4] ;
  wire \target_r_reg_n_0_[5] ;
  wire \target_r_reg_n_0_[6] ;
  wire \target_r_reg_n_0_[7] ;
  wire \target_r_reg_n_0_[8] ;
  wire \target_r_reg_n_0_[9] ;
  wire test_beat;
  (* async_reg = "true" *) wire [2:0]tog_sync;
  wire [31:0]update_count;
  wire \update_count[3]_i_2_n_0 ;
  wire \update_count_reg[11]_i_1_n_0 ;
  wire \update_count_reg[11]_i_1_n_1 ;
  wire \update_count_reg[11]_i_1_n_2 ;
  wire \update_count_reg[11]_i_1_n_3 ;
  wire \update_count_reg[11]_i_1_n_4 ;
  wire \update_count_reg[11]_i_1_n_5 ;
  wire \update_count_reg[11]_i_1_n_6 ;
  wire \update_count_reg[11]_i_1_n_7 ;
  wire \update_count_reg[15]_i_1_n_0 ;
  wire \update_count_reg[15]_i_1_n_1 ;
  wire \update_count_reg[15]_i_1_n_2 ;
  wire \update_count_reg[15]_i_1_n_3 ;
  wire \update_count_reg[15]_i_1_n_4 ;
  wire \update_count_reg[15]_i_1_n_5 ;
  wire \update_count_reg[15]_i_1_n_6 ;
  wire \update_count_reg[15]_i_1_n_7 ;
  wire \update_count_reg[19]_i_1_n_0 ;
  wire \update_count_reg[19]_i_1_n_1 ;
  wire \update_count_reg[19]_i_1_n_2 ;
  wire \update_count_reg[19]_i_1_n_3 ;
  wire \update_count_reg[19]_i_1_n_4 ;
  wire \update_count_reg[19]_i_1_n_5 ;
  wire \update_count_reg[19]_i_1_n_6 ;
  wire \update_count_reg[19]_i_1_n_7 ;
  wire \update_count_reg[23]_i_1_n_0 ;
  wire \update_count_reg[23]_i_1_n_1 ;
  wire \update_count_reg[23]_i_1_n_2 ;
  wire \update_count_reg[23]_i_1_n_3 ;
  wire \update_count_reg[23]_i_1_n_4 ;
  wire \update_count_reg[23]_i_1_n_5 ;
  wire \update_count_reg[23]_i_1_n_6 ;
  wire \update_count_reg[23]_i_1_n_7 ;
  wire \update_count_reg[27]_i_1_n_0 ;
  wire \update_count_reg[27]_i_1_n_1 ;
  wire \update_count_reg[27]_i_1_n_2 ;
  wire \update_count_reg[27]_i_1_n_3 ;
  wire \update_count_reg[27]_i_1_n_4 ;
  wire \update_count_reg[27]_i_1_n_5 ;
  wire \update_count_reg[27]_i_1_n_6 ;
  wire \update_count_reg[27]_i_1_n_7 ;
  wire \update_count_reg[31]_i_2_n_1 ;
  wire \update_count_reg[31]_i_2_n_2 ;
  wire \update_count_reg[31]_i_2_n_3 ;
  wire \update_count_reg[31]_i_2_n_4 ;
  wire \update_count_reg[31]_i_2_n_5 ;
  wire \update_count_reg[31]_i_2_n_6 ;
  wire \update_count_reg[31]_i_2_n_7 ;
  wire \update_count_reg[3]_i_1_n_0 ;
  wire \update_count_reg[3]_i_1_n_1 ;
  wire \update_count_reg[3]_i_1_n_2 ;
  wire \update_count_reg[3]_i_1_n_3 ;
  wire \update_count_reg[3]_i_1_n_4 ;
  wire \update_count_reg[3]_i_1_n_5 ;
  wire \update_count_reg[3]_i_1_n_6 ;
  wire \update_count_reg[3]_i_1_n_7 ;
  wire \update_count_reg[7]_i_1_n_0 ;
  wire \update_count_reg[7]_i_1_n_1 ;
  wire \update_count_reg[7]_i_1_n_2 ;
  wire \update_count_reg[7]_i_1_n_3 ;
  wire \update_count_reg[7]_i_1_n_4 ;
  wire \update_count_reg[7]_i_1_n_5 ;
  wire \update_count_reg[7]_i_1_n_6 ;
  wire \update_count_reg[7]_i_1_n_7 ;
  wire [3:0]NLW_acc_a2_carry_O_UNCONNECTED;
  wire [3:0]NLW_acc_a2_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_acc_a2_carry__1_O_UNCONNECTED;
  wire [3:2]NLW_acc_a2_carry__2_CO_UNCONNECTED;
  wire [3:0]NLW_acc_a2_carry__2_O_UNCONNECTED;
  wire [3:0]NLW_acc_a3_carry_O_UNCONNECTED;
  wire [3:0]NLW_acc_a3_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_acc_a3_carry__1_O_UNCONNECTED;
  wire [3:0]NLW_acc_a3_carry__2_O_UNCONNECTED;
  wire [3:0]NLW_acc_a3_carry__3_O_UNCONNECTED;
  wire [3:2]NLW_acc_a3_carry__4_CO_UNCONNECTED;
  wire [3:0]NLW_acc_a3_carry__4_O_UNCONNECTED;
  wire [3:1]NLW_acc_a_next0_carry__9_CO_UNCONNECTED;
  wire [3:2]NLW_acc_a_next0_carry__9_O_UNCONNECTED;
  wire [3:1]\NLW_acc_p_reg[37]_i_1_CO_UNCONNECTED ;
  wire [3:2]\NLW_acc_p_reg[37]_i_1_O_UNCONNECTED ;
  wire [3:0]NLW_amp_clip2_carry_O_UNCONNECTED;
  wire [3:0]NLW_amp_clip2_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_amp_clip2_carry__1_O_UNCONNECTED;
  wire [3:2]NLW_amp_clip2_carry__2_CO_UNCONNECTED;
  wire [3:0]NLW_amp_clip2_carry__2_O_UNCONNECTED;
  wire [0:0]NLW_amp_sum0_carry_O_UNCONNECTED;
  wire [3:3]NLW_amp_sum0_carry__3_CO_UNCONNECTED;
  wire [3:0]NLW_e_amp_w_carry__5_CO_UNCONNECTED;
  wire [3:1]NLW_e_amp_w_carry__5_O_UNCONNECTED;
  wire [0:0]NLW_e_ph_w0_carry_O_UNCONNECTED;
  wire [3:0]NLW_e_ph_w0_carry__5_CO_UNCONNECTED;
  wire [3:1]NLW_e_ph_w0_carry__5_O_UNCONNECTED;
  wire [0:0]NLW_e_ph_w1_carry_O_UNCONNECTED;
  wire [3:0]NLW_e_ph_w1_carry__5_CO_UNCONNECTED;
  wire [3:1]NLW_e_ph_w1_carry__5_O_UNCONNECTED;
  wire [3:0]\NLW_e_ph_w1_inferred__0/i__carry_O_UNCONNECTED ;
  wire [3:0]\NLW_e_ph_w1_inferred__0/i__carry__0_O_UNCONNECTED ;
  wire [3:0]\NLW_e_ph_w1_inferred__0/i__carry__1_O_UNCONNECTED ;
  wire [3:1]\NLW_e_ph_w1_inferred__0/i__carry__2_CO_UNCONNECTED ;
  wire [3:0]\NLW_e_ph_w1_inferred__0/i__carry__2_O_UNCONNECTED ;
  wire [3:3]NLW_e_ph_w2_carry_CO_UNCONNECTED;
  wire [3:0]NLW_e_ph_w2_carry_O_UNCONNECTED;
  wire [3:1]NLW_hi_lim0_carry__3_CO_UNCONNECTED;
  wire [3:2]NLW_hi_lim0_carry__3_O_UNCONNECTED;
  wire [3:1]NLW_i__carry__2_i_1_CO_UNCONNECTED;
  wire [3:0]NLW_i__carry__2_i_1_O_UNCONNECTED;
  wire [3:1]\NLW_inc_p_reg[37]_i_1_CO_UNCONNECTED ;
  wire [3:2]\NLW_inc_p_reg[37]_i_1_O_UNCONNECTED ;
  wire [3:0]NLW_lo_lim0_carry__3_CO_UNCONNECTED;
  wire [3:1]NLW_lo_lim0_carry__3_O_UNCONNECTED;
  wire [3:3]\NLW_phase_out_reg[47]_i_1_CO_UNCONNECTED ;
  wire [3:2]NLW_phase_sum0_carry__8_CO_UNCONNECTED;
  wire [3:3]NLW_phase_sum0_carry__8_O_UNCONNECTED;
  wire [3:0]NLW_phase_valid_w0_carry_O_UNCONNECTED;
  wire [3:0]NLW_phase_valid_w0_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_phase_valid_w0_carry__1_O_UNCONNECTED;
  wire [3:3]\NLW_update_count_reg[31]_i_2_CO_UNCONNECTED ;

  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 acc_a2_carry
       (.CI(1'b0),
        .CO({acc_a2_carry_n_0,acc_a2_carry_n_1,acc_a2_carry_n_2,acc_a2_carry_n_3}),
        .CYINIT(1'b0),
        .DI({acc_a2_carry_i_1_n_0,acc_a2_carry_i_2_n_0,acc_a2_carry_i_3_n_0,acc_a2_carry_i_4_n_0}),
        .O(NLW_acc_a2_carry_O_UNCONNECTED[3:0]),
        .S({acc_a2_carry_i_5_n_0,acc_a2_carry_i_6_n_0,acc_a2_carry_i_7_n_0,acc_a2_carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 acc_a2_carry__0
       (.CI(acc_a2_carry_n_0),
        .CO({acc_a2_carry__0_n_0,acc_a2_carry__0_n_1,acc_a2_carry__0_n_2,acc_a2_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({acc_a2_carry__0_i_1_n_0,acc_a2_carry__0_i_2_n_0,acc_a2_carry__0_i_3_n_0,acc_a2_carry__0_i_4_n_0}),
        .O(NLW_acc_a2_carry__0_O_UNCONNECTED[3:0]),
        .S({acc_a2_carry__0_i_5_n_0,acc_a2_carry__0_i_6_n_0,acc_a2_carry__0_i_7_n_0,acc_a2_carry__0_i_8_n_0}));
  LUT4 #(
    .INIT(16'h2F02)) 
    acc_a2_carry__0_i_1
       (.I0(lo_lim[30]),
        .I1(acc_a_next[30]),
        .I2(acc_a_next[31]),
        .I3(lo_lim[31]),
        .O(acc_a2_carry__0_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    acc_a2_carry__0_i_2
       (.I0(lo_lim[28]),
        .I1(acc_a_next[28]),
        .I2(acc_a_next[29]),
        .I3(lo_lim[29]),
        .O(acc_a2_carry__0_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    acc_a2_carry__0_i_3
       (.I0(lo_lim[26]),
        .I1(acc_a_next[26]),
        .I2(acc_a_next[27]),
        .I3(lo_lim[27]),
        .O(acc_a2_carry__0_i_3_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    acc_a2_carry__0_i_4
       (.I0(lo_lim[24]),
        .I1(acc_a_next[24]),
        .I2(acc_a_next[25]),
        .I3(lo_lim[25]),
        .O(acc_a2_carry__0_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    acc_a2_carry__0_i_5
       (.I0(lo_lim[30]),
        .I1(acc_a_next[30]),
        .I2(lo_lim[31]),
        .I3(acc_a_next[31]),
        .O(acc_a2_carry__0_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    acc_a2_carry__0_i_6
       (.I0(lo_lim[28]),
        .I1(acc_a_next[28]),
        .I2(lo_lim[29]),
        .I3(acc_a_next[29]),
        .O(acc_a2_carry__0_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    acc_a2_carry__0_i_7
       (.I0(lo_lim[26]),
        .I1(acc_a_next[26]),
        .I2(lo_lim[27]),
        .I3(acc_a_next[27]),
        .O(acc_a2_carry__0_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    acc_a2_carry__0_i_8
       (.I0(lo_lim[24]),
        .I1(acc_a_next[24]),
        .I2(lo_lim[25]),
        .I3(acc_a_next[25]),
        .O(acc_a2_carry__0_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 acc_a2_carry__1
       (.CI(acc_a2_carry__0_n_0),
        .CO({acc_a2_carry__1_n_0,acc_a2_carry__1_n_1,acc_a2_carry__1_n_2,acc_a2_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({acc_a2_carry__1_i_1_n_0,acc_a2_carry__1_i_2_n_0,acc_a2_carry__1_i_3_n_0,acc_a2_carry__1_i_4_n_0}),
        .O(NLW_acc_a2_carry__1_O_UNCONNECTED[3:0]),
        .S({acc_a2_carry__1_i_5_n_0,acc_a2_carry__1_i_6_n_0,acc_a2_carry__1_i_7_n_0,acc_a2_carry__1_i_8_n_0}));
  LUT3 #(
    .INIT(8'h70)) 
    acc_a2_carry__1_i_1
       (.I0(acc_a_next[38]),
        .I1(acc_a_next[39]),
        .I2(lo_lim[42]),
        .O(acc_a2_carry__1_i_1_n_0));
  LUT3 #(
    .INIT(8'h70)) 
    acc_a2_carry__1_i_2
       (.I0(acc_a_next[36]),
        .I1(acc_a_next[37]),
        .I2(lo_lim[42]),
        .O(acc_a2_carry__1_i_2_n_0));
  LUT3 #(
    .INIT(8'h70)) 
    acc_a2_carry__1_i_3
       (.I0(acc_a_next[34]),
        .I1(acc_a_next[35]),
        .I2(lo_lim[42]),
        .O(acc_a2_carry__1_i_3_n_0));
  LUT3 #(
    .INIT(8'h70)) 
    acc_a2_carry__1_i_4
       (.I0(acc_a_next[32]),
        .I1(acc_a_next[33]),
        .I2(lo_lim[42]),
        .O(acc_a2_carry__1_i_4_n_0));
  LUT3 #(
    .INIT(8'h81)) 
    acc_a2_carry__1_i_5
       (.I0(acc_a_next[38]),
        .I1(lo_lim[42]),
        .I2(acc_a_next[39]),
        .O(acc_a2_carry__1_i_5_n_0));
  LUT3 #(
    .INIT(8'h81)) 
    acc_a2_carry__1_i_6
       (.I0(acc_a_next[36]),
        .I1(lo_lim[42]),
        .I2(acc_a_next[37]),
        .O(acc_a2_carry__1_i_6_n_0));
  LUT3 #(
    .INIT(8'h81)) 
    acc_a2_carry__1_i_7
       (.I0(acc_a_next[34]),
        .I1(lo_lim[42]),
        .I2(acc_a_next[35]),
        .O(acc_a2_carry__1_i_7_n_0));
  LUT3 #(
    .INIT(8'h81)) 
    acc_a2_carry__1_i_8
       (.I0(acc_a_next[32]),
        .I1(lo_lim[42]),
        .I2(acc_a_next[33]),
        .O(acc_a2_carry__1_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 acc_a2_carry__2
       (.CI(acc_a2_carry__1_n_0),
        .CO({NLW_acc_a2_carry__2_CO_UNCONNECTED[3:2],acc_a2,acc_a2_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,acc_a2_carry__2_i_1_n_0,acc_a2_carry__2_i_2_n_0}),
        .O(NLW_acc_a2_carry__2_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,acc_a2_carry__2_i_3_n_0,acc_a2_carry__2_i_4_n_0}));
  LUT2 #(
    .INIT(4'h2)) 
    acc_a2_carry__2_i_1
       (.I0(acc_a_next[42]),
        .I1(lo_lim[42]),
        .O(acc_a2_carry__2_i_1_n_0));
  LUT3 #(
    .INIT(8'h70)) 
    acc_a2_carry__2_i_2
       (.I0(acc_a_next[40]),
        .I1(acc_a_next[42]),
        .I2(lo_lim[42]),
        .O(acc_a2_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    acc_a2_carry__2_i_3
       (.I0(lo_lim[42]),
        .I1(acc_a_next[42]),
        .O(acc_a2_carry__2_i_3_n_0));
  LUT3 #(
    .INIT(8'h81)) 
    acc_a2_carry__2_i_4
       (.I0(acc_a_next[40]),
        .I1(lo_lim[42]),
        .I2(acc_a_next[42]),
        .O(acc_a2_carry__2_i_4_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    acc_a2_carry_i_1
       (.I0(lo_lim[22]),
        .I1(acc_a_next[22]),
        .I2(acc_a_next[23]),
        .I3(lo_lim[23]),
        .O(acc_a2_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    acc_a2_carry_i_2
       (.I0(lo_lim[20]),
        .I1(acc_a_next[20]),
        .I2(acc_a_next[21]),
        .I3(lo_lim[21]),
        .O(acc_a2_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    acc_a2_carry_i_3
       (.I0(lo_lim[18]),
        .I1(acc_a_next[18]),
        .I2(acc_a_next[19]),
        .I3(lo_lim[19]),
        .O(acc_a2_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    acc_a2_carry_i_4
       (.I0(lo_lim[16]),
        .I1(acc_a_next[16]),
        .I2(acc_a_next[17]),
        .I3(lo_lim[17]),
        .O(acc_a2_carry_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    acc_a2_carry_i_5
       (.I0(lo_lim[22]),
        .I1(acc_a_next[22]),
        .I2(lo_lim[23]),
        .I3(acc_a_next[23]),
        .O(acc_a2_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    acc_a2_carry_i_6
       (.I0(lo_lim[20]),
        .I1(acc_a_next[20]),
        .I2(lo_lim[21]),
        .I3(acc_a_next[21]),
        .O(acc_a2_carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    acc_a2_carry_i_7
       (.I0(lo_lim[18]),
        .I1(acc_a_next[18]),
        .I2(lo_lim[19]),
        .I3(acc_a_next[19]),
        .O(acc_a2_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    acc_a2_carry_i_8
       (.I0(lo_lim[16]),
        .I1(acc_a_next[16]),
        .I2(lo_lim[17]),
        .I3(acc_a_next[17]),
        .O(acc_a2_carry_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 acc_a3_carry
       (.CI(1'b0),
        .CO({acc_a3_carry_n_0,acc_a3_carry_n_1,acc_a3_carry_n_2,acc_a3_carry_n_3}),
        .CYINIT(1'b0),
        .DI({acc_a3_carry_i_1_n_0,acc_a3_carry_i_2_n_0,acc_a3_carry_i_3_n_0,acc_a3_carry_i_4_n_0}),
        .O(NLW_acc_a3_carry_O_UNCONNECTED[3:0]),
        .S({acc_a3_carry_i_5_n_0,acc_a3_carry_i_6_n_0,acc_a3_carry_i_7_n_0,acc_a3_carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 acc_a3_carry__0
       (.CI(acc_a3_carry_n_0),
        .CO({acc_a3_carry__0_n_0,acc_a3_carry__0_n_1,acc_a3_carry__0_n_2,acc_a3_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({acc_a3_carry__0_i_1_n_0,acc_a3_carry__0_i_2_n_0,acc_a3_carry__0_i_3_n_0,acc_a3_carry__0_i_4_n_0}),
        .O(NLW_acc_a3_carry__0_O_UNCONNECTED[3:0]),
        .S({acc_a3_carry__0_i_5_n_0,acc_a3_carry__0_i_6_n_0,acc_a3_carry__0_i_7_n_0,acc_a3_carry__0_i_8_n_0}));
  LUT2 #(
    .INIT(4'hE)) 
    acc_a3_carry__0_i_1
       (.I0(acc_a_next[14]),
        .I1(acc_a_next[15]),
        .O(acc_a3_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    acc_a3_carry__0_i_2
       (.I0(acc_a_next[12]),
        .I1(acc_a_next[13]),
        .O(acc_a3_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    acc_a3_carry__0_i_3
       (.I0(acc_a_next[10]),
        .I1(acc_a_next[11]),
        .O(acc_a3_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    acc_a3_carry__0_i_4
       (.I0(acc_a_next[8]),
        .I1(acc_a_next[9]),
        .O(acc_a3_carry__0_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    acc_a3_carry__0_i_5
       (.I0(acc_a_next[14]),
        .I1(acc_a_next[15]),
        .O(acc_a3_carry__0_i_5_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    acc_a3_carry__0_i_6
       (.I0(acc_a_next[12]),
        .I1(acc_a_next[13]),
        .O(acc_a3_carry__0_i_6_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    acc_a3_carry__0_i_7
       (.I0(acc_a_next[10]),
        .I1(acc_a_next[11]),
        .O(acc_a3_carry__0_i_7_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    acc_a3_carry__0_i_8
       (.I0(acc_a_next[8]),
        .I1(acc_a_next[9]),
        .O(acc_a3_carry__0_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 acc_a3_carry__1
       (.CI(acc_a3_carry__0_n_0),
        .CO({acc_a3_carry__1_n_0,acc_a3_carry__1_n_1,acc_a3_carry__1_n_2,acc_a3_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({acc_a3_carry__1_i_1_n_0,acc_a3_carry__1_i_2_n_0,acc_a3_carry__1_i_3_n_0,acc_a3_carry__1_i_4_n_0}),
        .O(NLW_acc_a3_carry__1_O_UNCONNECTED[3:0]),
        .S({acc_a3_carry__1_i_5_n_0,acc_a3_carry__1_i_6_n_0,acc_a3_carry__1_i_7_n_0,acc_a3_carry__1_i_8_n_0}));
  LUT4 #(
    .INIT(16'h2F02)) 
    acc_a3_carry__1_i_1
       (.I0(acc_a_next[22]),
        .I1(hi_lim[22]),
        .I2(hi_lim[23]),
        .I3(acc_a_next[23]),
        .O(acc_a3_carry__1_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    acc_a3_carry__1_i_2
       (.I0(acc_a_next[20]),
        .I1(hi_lim[20]),
        .I2(hi_lim[21]),
        .I3(acc_a_next[21]),
        .O(acc_a3_carry__1_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    acc_a3_carry__1_i_3
       (.I0(acc_a_next[18]),
        .I1(hi_lim[18]),
        .I2(hi_lim[19]),
        .I3(acc_a_next[19]),
        .O(acc_a3_carry__1_i_3_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    acc_a3_carry__1_i_4
       (.I0(acc_a_next[16]),
        .I1(hi_lim[16]),
        .I2(hi_lim[17]),
        .I3(acc_a_next[17]),
        .O(acc_a3_carry__1_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    acc_a3_carry__1_i_5
       (.I0(acc_a_next[22]),
        .I1(hi_lim[22]),
        .I2(acc_a_next[23]),
        .I3(hi_lim[23]),
        .O(acc_a3_carry__1_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    acc_a3_carry__1_i_6
       (.I0(acc_a_next[20]),
        .I1(hi_lim[20]),
        .I2(acc_a_next[21]),
        .I3(hi_lim[21]),
        .O(acc_a3_carry__1_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    acc_a3_carry__1_i_7
       (.I0(acc_a_next[18]),
        .I1(hi_lim[18]),
        .I2(acc_a_next[19]),
        .I3(hi_lim[19]),
        .O(acc_a3_carry__1_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    acc_a3_carry__1_i_8
       (.I0(acc_a_next[16]),
        .I1(hi_lim[16]),
        .I2(acc_a_next[17]),
        .I3(hi_lim[17]),
        .O(acc_a3_carry__1_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 acc_a3_carry__2
       (.CI(acc_a3_carry__1_n_0),
        .CO({acc_a3_carry__2_n_0,acc_a3_carry__2_n_1,acc_a3_carry__2_n_2,acc_a3_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({acc_a3_carry__2_i_1_n_0,acc_a3_carry__2_i_2_n_0,acc_a3_carry__2_i_3_n_0,acc_a3_carry__2_i_4_n_0}),
        .O(NLW_acc_a3_carry__2_O_UNCONNECTED[3:0]),
        .S({acc_a3_carry__2_i_5_n_0,acc_a3_carry__2_i_6_n_0,acc_a3_carry__2_i_7_n_0,acc_a3_carry__2_i_8_n_0}));
  LUT4 #(
    .INIT(16'h2F02)) 
    acc_a3_carry__2_i_1
       (.I0(acc_a_next[30]),
        .I1(hi_lim[30]),
        .I2(hi_lim[31]),
        .I3(acc_a_next[31]),
        .O(acc_a3_carry__2_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    acc_a3_carry__2_i_2
       (.I0(acc_a_next[28]),
        .I1(hi_lim[28]),
        .I2(hi_lim[29]),
        .I3(acc_a_next[29]),
        .O(acc_a3_carry__2_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    acc_a3_carry__2_i_3
       (.I0(acc_a_next[26]),
        .I1(hi_lim[26]),
        .I2(hi_lim[27]),
        .I3(acc_a_next[27]),
        .O(acc_a3_carry__2_i_3_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    acc_a3_carry__2_i_4
       (.I0(acc_a_next[24]),
        .I1(hi_lim[24]),
        .I2(hi_lim[25]),
        .I3(acc_a_next[25]),
        .O(acc_a3_carry__2_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    acc_a3_carry__2_i_5
       (.I0(acc_a_next[30]),
        .I1(hi_lim[30]),
        .I2(acc_a_next[31]),
        .I3(hi_lim[31]),
        .O(acc_a3_carry__2_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    acc_a3_carry__2_i_6
       (.I0(acc_a_next[28]),
        .I1(hi_lim[28]),
        .I2(acc_a_next[29]),
        .I3(hi_lim[29]),
        .O(acc_a3_carry__2_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    acc_a3_carry__2_i_7
       (.I0(acc_a_next[26]),
        .I1(hi_lim[26]),
        .I2(acc_a_next[27]),
        .I3(hi_lim[27]),
        .O(acc_a3_carry__2_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    acc_a3_carry__2_i_8
       (.I0(acc_a_next[24]),
        .I1(hi_lim[24]),
        .I2(acc_a_next[25]),
        .I3(hi_lim[25]),
        .O(acc_a3_carry__2_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 acc_a3_carry__3
       (.CI(acc_a3_carry__2_n_0),
        .CO({acc_a3_carry__3_n_0,acc_a3_carry__3_n_1,acc_a3_carry__3_n_2,acc_a3_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({acc_a3_carry__3_i_1_n_0,acc_a3_carry__3_i_2_n_0,acc_a3_carry__3_i_3_n_0,acc_a3_carry__3_i_4_n_0}),
        .O(NLW_acc_a3_carry__3_O_UNCONNECTED[3:0]),
        .S({acc_a3_carry__3_i_5_n_0,acc_a3_carry__3_i_6_n_0,acc_a3_carry__3_i_7_n_0,acc_a3_carry__3_i_8_n_0}));
  LUT3 #(
    .INIT(8'h32)) 
    acc_a3_carry__3_i_1
       (.I0(acc_a_next[38]),
        .I1(hi_lim[42]),
        .I2(acc_a_next[39]),
        .O(acc_a3_carry__3_i_1_n_0));
  LUT3 #(
    .INIT(8'h32)) 
    acc_a3_carry__3_i_2
       (.I0(acc_a_next[36]),
        .I1(hi_lim[42]),
        .I2(acc_a_next[37]),
        .O(acc_a3_carry__3_i_2_n_0));
  LUT3 #(
    .INIT(8'h32)) 
    acc_a3_carry__3_i_3
       (.I0(acc_a_next[34]),
        .I1(hi_lim[42]),
        .I2(acc_a_next[35]),
        .O(acc_a3_carry__3_i_3_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    acc_a3_carry__3_i_4
       (.I0(acc_a_next[32]),
        .I1(hi_lim[32]),
        .I2(hi_lim[42]),
        .I3(acc_a_next[33]),
        .O(acc_a3_carry__3_i_4_n_0));
  LUT3 #(
    .INIT(8'h81)) 
    acc_a3_carry__3_i_5
       (.I0(acc_a_next[38]),
        .I1(acc_a_next[39]),
        .I2(hi_lim[42]),
        .O(acc_a3_carry__3_i_5_n_0));
  LUT3 #(
    .INIT(8'h81)) 
    acc_a3_carry__3_i_6
       (.I0(acc_a_next[36]),
        .I1(acc_a_next[37]),
        .I2(hi_lim[42]),
        .O(acc_a3_carry__3_i_6_n_0));
  LUT3 #(
    .INIT(8'h81)) 
    acc_a3_carry__3_i_7
       (.I0(acc_a_next[34]),
        .I1(acc_a_next[35]),
        .I2(hi_lim[42]),
        .O(acc_a3_carry__3_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    acc_a3_carry__3_i_8
       (.I0(acc_a_next[32]),
        .I1(hi_lim[32]),
        .I2(acc_a_next[33]),
        .I3(hi_lim[42]),
        .O(acc_a3_carry__3_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 acc_a3_carry__4
       (.CI(acc_a3_carry__3_n_0),
        .CO({NLW_acc_a3_carry__4_CO_UNCONNECTED[3:2],acc_a3,acc_a3_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,acc_a3_carry__4_i_1_n_0,acc_a3_carry__4_i_2_n_0}),
        .O(NLW_acc_a3_carry__4_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,acc_a3_carry__4_i_3_n_0,acc_a3_carry__4_i_4_n_0}));
  LUT2 #(
    .INIT(4'h2)) 
    acc_a3_carry__4_i_1
       (.I0(hi_lim[42]),
        .I1(acc_a_next[42]),
        .O(acc_a3_carry__4_i_1_n_0));
  LUT3 #(
    .INIT(8'h32)) 
    acc_a3_carry__4_i_2
       (.I0(acc_a_next[40]),
        .I1(hi_lim[42]),
        .I2(acc_a_next[42]),
        .O(acc_a3_carry__4_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    acc_a3_carry__4_i_3
       (.I0(acc_a_next[42]),
        .I1(hi_lim[42]),
        .O(acc_a3_carry__4_i_3_n_0));
  LUT3 #(
    .INIT(8'h81)) 
    acc_a3_carry__4_i_4
       (.I0(acc_a_next[40]),
        .I1(acc_a_next[42]),
        .I2(hi_lim[42]),
        .O(acc_a3_carry__4_i_4_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    acc_a3_carry_i_1
       (.I0(acc_a_next[6]),
        .I1(acc_a_next[7]),
        .O(acc_a3_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    acc_a3_carry_i_2
       (.I0(acc_a_next[4]),
        .I1(acc_a_next[5]),
        .O(acc_a3_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    acc_a3_carry_i_3
       (.I0(acc_a_next[2]),
        .I1(acc_a_next[3]),
        .O(acc_a3_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    acc_a3_carry_i_4
       (.I0(acc_a_next[0]),
        .I1(acc_a_next[1]),
        .O(acc_a3_carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    acc_a3_carry_i_5
       (.I0(acc_a_next[6]),
        .I1(acc_a_next[7]),
        .O(acc_a3_carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    acc_a3_carry_i_6
       (.I0(acc_a_next[4]),
        .I1(acc_a_next[5]),
        .O(acc_a3_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    acc_a3_carry_i_7
       (.I0(acc_a_next[2]),
        .I1(acc_a_next[3]),
        .O(acc_a3_carry_i_7_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    acc_a3_carry_i_8
       (.I0(acc_a_next[0]),
        .I1(acc_a_next[1]),
        .O(acc_a3_carry_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \acc_a[0]_i_1 
       (.I0(acc_a3),
        .I1(acc_a_next[0]),
        .I2(acc_a2),
        .O(\acc_a[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \acc_a[10]_i_1 
       (.I0(acc_a3),
        .I1(acc_a_next[10]),
        .I2(acc_a2),
        .O(\acc_a[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \acc_a[11]_i_1 
       (.I0(acc_a3),
        .I1(acc_a_next[11]),
        .I2(acc_a2),
        .O(\acc_a[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \acc_a[12]_i_1 
       (.I0(acc_a3),
        .I1(acc_a_next[12]),
        .I2(acc_a2),
        .O(\acc_a[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \acc_a[13]_i_1 
       (.I0(acc_a3),
        .I1(acc_a_next[13]),
        .I2(acc_a2),
        .O(\acc_a[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \acc_a[14]_i_1 
       (.I0(acc_a3),
        .I1(acc_a_next[14]),
        .I2(acc_a2),
        .O(\acc_a[14]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \acc_a[15]_i_1 
       (.I0(acc_a3),
        .I1(acc_a_next[15]),
        .I2(acc_a2),
        .O(\acc_a[15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \acc_a[16]_i_1 
       (.I0(lo_lim[16]),
        .I1(acc_a2),
        .I2(hi_lim[16]),
        .I3(acc_a3),
        .I4(acc_a_next[16]),
        .O(p_1_in[16]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \acc_a[17]_i_1 
       (.I0(lo_lim[17]),
        .I1(acc_a2),
        .I2(hi_lim[17]),
        .I3(acc_a3),
        .I4(acc_a_next[17]),
        .O(p_1_in[17]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \acc_a[18]_i_1 
       (.I0(lo_lim[18]),
        .I1(acc_a2),
        .I2(hi_lim[18]),
        .I3(acc_a3),
        .I4(acc_a_next[18]),
        .O(p_1_in[18]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \acc_a[19]_i_1 
       (.I0(lo_lim[19]),
        .I1(acc_a2),
        .I2(hi_lim[19]),
        .I3(acc_a3),
        .I4(acc_a_next[19]),
        .O(p_1_in[19]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \acc_a[1]_i_1 
       (.I0(acc_a3),
        .I1(acc_a_next[1]),
        .I2(acc_a2),
        .O(\acc_a[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \acc_a[20]_i_1 
       (.I0(lo_lim[20]),
        .I1(acc_a2),
        .I2(hi_lim[20]),
        .I3(acc_a3),
        .I4(acc_a_next[20]),
        .O(p_1_in[20]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \acc_a[21]_i_1 
       (.I0(lo_lim[21]),
        .I1(acc_a2),
        .I2(hi_lim[21]),
        .I3(acc_a3),
        .I4(acc_a_next[21]),
        .O(p_1_in[21]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \acc_a[22]_i_1 
       (.I0(lo_lim[22]),
        .I1(acc_a2),
        .I2(hi_lim[22]),
        .I3(acc_a3),
        .I4(acc_a_next[22]),
        .O(p_1_in[22]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \acc_a[23]_i_1 
       (.I0(lo_lim[23]),
        .I1(acc_a2),
        .I2(hi_lim[23]),
        .I3(acc_a3),
        .I4(acc_a_next[23]),
        .O(p_1_in[23]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \acc_a[24]_i_1 
       (.I0(lo_lim[24]),
        .I1(acc_a2),
        .I2(hi_lim[24]),
        .I3(acc_a3),
        .I4(acc_a_next[24]),
        .O(p_1_in[24]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \acc_a[25]_i_1 
       (.I0(lo_lim[25]),
        .I1(acc_a2),
        .I2(hi_lim[25]),
        .I3(acc_a3),
        .I4(acc_a_next[25]),
        .O(p_1_in[25]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \acc_a[26]_i_1 
       (.I0(lo_lim[26]),
        .I1(acc_a2),
        .I2(hi_lim[26]),
        .I3(acc_a3),
        .I4(acc_a_next[26]),
        .O(p_1_in[26]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \acc_a[27]_i_1 
       (.I0(lo_lim[27]),
        .I1(acc_a2),
        .I2(hi_lim[27]),
        .I3(acc_a3),
        .I4(acc_a_next[27]),
        .O(p_1_in[27]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \acc_a[28]_i_1 
       (.I0(lo_lim[28]),
        .I1(acc_a2),
        .I2(hi_lim[28]),
        .I3(acc_a3),
        .I4(acc_a_next[28]),
        .O(p_1_in[28]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \acc_a[29]_i_1 
       (.I0(lo_lim[29]),
        .I1(acc_a2),
        .I2(hi_lim[29]),
        .I3(acc_a3),
        .I4(acc_a_next[29]),
        .O(p_1_in[29]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \acc_a[2]_i_1 
       (.I0(acc_a3),
        .I1(acc_a_next[2]),
        .I2(acc_a2),
        .O(\acc_a[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \acc_a[30]_i_1 
       (.I0(lo_lim[30]),
        .I1(acc_a2),
        .I2(hi_lim[30]),
        .I3(acc_a3),
        .I4(acc_a_next[30]),
        .O(p_1_in[30]));
  LUT2 #(
    .INIT(4'hB)) 
    \acc_a[31]_i_1 
       (.I0(clr),
        .I1(aresetn),
        .O(\acc_a[31]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \acc_a[31]_i_2 
       (.I0(s3),
        .I1(\ctrl_r_reg_n_0_[0] ),
        .O(acc_a0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \acc_a[31]_i_3 
       (.I0(lo_lim[31]),
        .I1(acc_a2),
        .I2(hi_lim[31]),
        .I3(acc_a3),
        .I4(acc_a_next[31]),
        .O(p_1_in[31]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \acc_a[32]_i_1 
       (.I0(lo_lim[42]),
        .I1(acc_a2),
        .I2(hi_lim[32]),
        .I3(acc_a3),
        .I4(acc_a_next[32]),
        .O(p_1_in[32]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \acc_a[33]_i_1 
       (.I0(lo_lim[42]),
        .I1(acc_a2),
        .I2(hi_lim[42]),
        .I3(acc_a3),
        .I4(acc_a_next[33]),
        .O(p_1_in[33]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \acc_a[3]_i_1 
       (.I0(acc_a3),
        .I1(acc_a_next[3]),
        .I2(acc_a2),
        .O(\acc_a[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \acc_a[4]_i_1 
       (.I0(acc_a3),
        .I1(acc_a_next[4]),
        .I2(acc_a2),
        .O(\acc_a[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \acc_a[5]_i_1 
       (.I0(acc_a3),
        .I1(acc_a_next[5]),
        .I2(acc_a2),
        .O(\acc_a[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \acc_a[6]_i_1 
       (.I0(acc_a3),
        .I1(acc_a_next[6]),
        .I2(acc_a2),
        .O(\acc_a[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \acc_a[7]_i_1 
       (.I0(acc_a3),
        .I1(acc_a_next[7]),
        .I2(acc_a2),
        .O(\acc_a[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \acc_a[8]_i_1 
       (.I0(acc_a3),
        .I1(acc_a_next[8]),
        .I2(acc_a2),
        .O(\acc_a[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \acc_a[9]_i_1 
       (.I0(acc_a3),
        .I1(acc_a_next[9]),
        .I2(acc_a2),
        .O(\acc_a[9]_i_1_n_0 ));
  CARRY4 acc_a_next0_carry
       (.CI(1'b0),
        .CO({acc_a_next0_carry_n_0,acc_a_next0_carry_n_1,acc_a_next0_carry_n_2,acc_a_next0_carry_n_3}),
        .CYINIT(1'b0),
        .DI(acc_a[3:0]),
        .O({acc_a_next0_carry_n_4,acc_a_next0_carry_n_5,acc_a_next0_carry_n_6,acc_a_next0_carry_n_7}),
        .S({acc_a_next0_carry_i_1_n_0,acc_a_next0_carry_i_2_n_0,acc_a_next0_carry_i_3_n_0,acc_a_next0_carry_i_4_n_0}));
  CARRY4 acc_a_next0_carry__0
       (.CI(acc_a_next0_carry_n_0),
        .CO({acc_a_next0_carry__0_n_0,acc_a_next0_carry__0_n_1,acc_a_next0_carry__0_n_2,acc_a_next0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(acc_a[7:4]),
        .O({acc_a_next0_carry__0_n_4,acc_a_next0_carry__0_n_5,acc_a_next0_carry__0_n_6,acc_a_next0_carry__0_n_7}),
        .S({acc_a_next0_carry__0_i_1_n_0,acc_a_next0_carry__0_i_2_n_0,acc_a_next0_carry__0_i_3_n_0,acc_a_next0_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__0_i_1
       (.I0(acc_a[7]),
        .I1(inc_a[7]),
        .O(acc_a_next0_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__0_i_2
       (.I0(acc_a[6]),
        .I1(inc_a[6]),
        .O(acc_a_next0_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__0_i_3
       (.I0(acc_a[5]),
        .I1(inc_a[5]),
        .O(acc_a_next0_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__0_i_4
       (.I0(acc_a[4]),
        .I1(inc_a[4]),
        .O(acc_a_next0_carry__0_i_4_n_0));
  CARRY4 acc_a_next0_carry__1
       (.CI(acc_a_next0_carry__0_n_0),
        .CO({acc_a_next0_carry__1_n_0,acc_a_next0_carry__1_n_1,acc_a_next0_carry__1_n_2,acc_a_next0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(acc_a[11:8]),
        .O({acc_a_next0_carry__1_n_4,acc_a_next0_carry__1_n_5,acc_a_next0_carry__1_n_6,acc_a_next0_carry__1_n_7}),
        .S({acc_a_next0_carry__1_i_1_n_0,acc_a_next0_carry__1_i_2_n_0,acc_a_next0_carry__1_i_3_n_0,acc_a_next0_carry__1_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__1_i_1
       (.I0(acc_a[11]),
        .I1(inc_a[11]),
        .O(acc_a_next0_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__1_i_2
       (.I0(acc_a[10]),
        .I1(inc_a[10]),
        .O(acc_a_next0_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__1_i_3
       (.I0(acc_a[9]),
        .I1(inc_a[9]),
        .O(acc_a_next0_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__1_i_4
       (.I0(acc_a[8]),
        .I1(inc_a[8]),
        .O(acc_a_next0_carry__1_i_4_n_0));
  CARRY4 acc_a_next0_carry__2
       (.CI(acc_a_next0_carry__1_n_0),
        .CO({acc_a_next0_carry__2_n_0,acc_a_next0_carry__2_n_1,acc_a_next0_carry__2_n_2,acc_a_next0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI(acc_a[15:12]),
        .O({acc_a_next0_carry__2_n_4,acc_a_next0_carry__2_n_5,acc_a_next0_carry__2_n_6,acc_a_next0_carry__2_n_7}),
        .S({acc_a_next0_carry__2_i_1_n_0,acc_a_next0_carry__2_i_2_n_0,acc_a_next0_carry__2_i_3_n_0,acc_a_next0_carry__2_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__2_i_1
       (.I0(acc_a[15]),
        .I1(inc_a[15]),
        .O(acc_a_next0_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__2_i_2
       (.I0(acc_a[14]),
        .I1(inc_a[14]),
        .O(acc_a_next0_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__2_i_3
       (.I0(acc_a[13]),
        .I1(inc_a[13]),
        .O(acc_a_next0_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__2_i_4
       (.I0(acc_a[12]),
        .I1(inc_a[12]),
        .O(acc_a_next0_carry__2_i_4_n_0));
  CARRY4 acc_a_next0_carry__3
       (.CI(acc_a_next0_carry__2_n_0),
        .CO({acc_a_next0_carry__3_n_0,acc_a_next0_carry__3_n_1,acc_a_next0_carry__3_n_2,acc_a_next0_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI(corr_amp_dbg[3:0]),
        .O({acc_a_next0_carry__3_n_4,acc_a_next0_carry__3_n_5,acc_a_next0_carry__3_n_6,acc_a_next0_carry__3_n_7}),
        .S({acc_a_next0_carry__3_i_1_n_0,acc_a_next0_carry__3_i_2_n_0,acc_a_next0_carry__3_i_3_n_0,acc_a_next0_carry__3_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__3_i_1
       (.I0(corr_amp_dbg[3]),
        .I1(inc_a[19]),
        .O(acc_a_next0_carry__3_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__3_i_2
       (.I0(corr_amp_dbg[2]),
        .I1(inc_a[18]),
        .O(acc_a_next0_carry__3_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__3_i_3
       (.I0(corr_amp_dbg[1]),
        .I1(inc_a[17]),
        .O(acc_a_next0_carry__3_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__3_i_4
       (.I0(corr_amp_dbg[0]),
        .I1(inc_a[16]),
        .O(acc_a_next0_carry__3_i_4_n_0));
  CARRY4 acc_a_next0_carry__4
       (.CI(acc_a_next0_carry__3_n_0),
        .CO({acc_a_next0_carry__4_n_0,acc_a_next0_carry__4_n_1,acc_a_next0_carry__4_n_2,acc_a_next0_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI(corr_amp_dbg[7:4]),
        .O({acc_a_next0_carry__4_n_4,acc_a_next0_carry__4_n_5,acc_a_next0_carry__4_n_6,acc_a_next0_carry__4_n_7}),
        .S({acc_a_next0_carry__4_i_1_n_0,acc_a_next0_carry__4_i_2_n_0,acc_a_next0_carry__4_i_3_n_0,acc_a_next0_carry__4_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__4_i_1
       (.I0(corr_amp_dbg[7]),
        .I1(inc_a[23]),
        .O(acc_a_next0_carry__4_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__4_i_2
       (.I0(corr_amp_dbg[6]),
        .I1(inc_a[22]),
        .O(acc_a_next0_carry__4_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__4_i_3
       (.I0(corr_amp_dbg[5]),
        .I1(inc_a[21]),
        .O(acc_a_next0_carry__4_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__4_i_4
       (.I0(corr_amp_dbg[4]),
        .I1(inc_a[20]),
        .O(acc_a_next0_carry__4_i_4_n_0));
  CARRY4 acc_a_next0_carry__5
       (.CI(acc_a_next0_carry__4_n_0),
        .CO({acc_a_next0_carry__5_n_0,acc_a_next0_carry__5_n_1,acc_a_next0_carry__5_n_2,acc_a_next0_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI(corr_amp_dbg[11:8]),
        .O({acc_a_next0_carry__5_n_4,acc_a_next0_carry__5_n_5,acc_a_next0_carry__5_n_6,acc_a_next0_carry__5_n_7}),
        .S({acc_a_next0_carry__5_i_1_n_0,acc_a_next0_carry__5_i_2_n_0,acc_a_next0_carry__5_i_3_n_0,acc_a_next0_carry__5_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__5_i_1
       (.I0(corr_amp_dbg[11]),
        .I1(inc_a[27]),
        .O(acc_a_next0_carry__5_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__5_i_2
       (.I0(corr_amp_dbg[10]),
        .I1(inc_a[26]),
        .O(acc_a_next0_carry__5_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__5_i_3
       (.I0(corr_amp_dbg[9]),
        .I1(inc_a[25]),
        .O(acc_a_next0_carry__5_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__5_i_4
       (.I0(corr_amp_dbg[8]),
        .I1(inc_a[24]),
        .O(acc_a_next0_carry__5_i_4_n_0));
  CARRY4 acc_a_next0_carry__6
       (.CI(acc_a_next0_carry__5_n_0),
        .CO({acc_a_next0_carry__6_n_0,acc_a_next0_carry__6_n_1,acc_a_next0_carry__6_n_2,acc_a_next0_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI(corr_amp_dbg[15:12]),
        .O({acc_a_next0_carry__6_n_4,acc_a_next0_carry__6_n_5,acc_a_next0_carry__6_n_6,acc_a_next0_carry__6_n_7}),
        .S({acc_a_next0_carry__6_i_1_n_0,acc_a_next0_carry__6_i_2_n_0,acc_a_next0_carry__6_i_3_n_0,acc_a_next0_carry__6_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__6_i_1
       (.I0(corr_amp_dbg[15]),
        .I1(inc_a[31]),
        .O(acc_a_next0_carry__6_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__6_i_2
       (.I0(corr_amp_dbg[14]),
        .I1(inc_a[30]),
        .O(acc_a_next0_carry__6_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__6_i_3
       (.I0(corr_amp_dbg[13]),
        .I1(inc_a[29]),
        .O(acc_a_next0_carry__6_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__6_i_4
       (.I0(corr_amp_dbg[12]),
        .I1(inc_a[28]),
        .O(acc_a_next0_carry__6_i_4_n_0));
  CARRY4 acc_a_next0_carry__7
       (.CI(acc_a_next0_carry__6_n_0),
        .CO({acc_a_next0_carry__7_n_0,acc_a_next0_carry__7_n_1,acc_a_next0_carry__7_n_2,acc_a_next0_carry__7_n_3}),
        .CYINIT(1'b0),
        .DI({inc_a[34:33],acc_a_next0_carry__7_i_1_n_0,acc_a[32]}),
        .O({acc_a_next0_carry__7_n_4,acc_a_next0_carry__7_n_5,acc_a_next0_carry__7_n_6,acc_a_next0_carry__7_n_7}),
        .S({acc_a_next0_carry__7_i_2_n_0,acc_a_next0_carry__7_i_3_n_0,acc_a_next0_carry__7_i_4_n_0,acc_a_next0_carry__7_i_5_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    acc_a_next0_carry__7_i_1
       (.I0(inc_a[33]),
        .O(acc_a_next0_carry__7_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    acc_a_next0_carry__7_i_2
       (.I0(inc_a[34]),
        .I1(inc_a[35]),
        .O(acc_a_next0_carry__7_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    acc_a_next0_carry__7_i_3
       (.I0(inc_a[33]),
        .I1(inc_a[34]),
        .O(acc_a_next0_carry__7_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__7_i_4
       (.I0(inc_a[33]),
        .I1(acc_a[33]),
        .O(acc_a_next0_carry__7_i_4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry__7_i_5
       (.I0(acc_a[32]),
        .I1(inc_a[32]),
        .O(acc_a_next0_carry__7_i_5_n_0));
  CARRY4 acc_a_next0_carry__8
       (.CI(acc_a_next0_carry__7_n_0),
        .CO({acc_a_next0_carry__8_n_0,acc_a_next0_carry__8_n_1,acc_a_next0_carry__8_n_2,acc_a_next0_carry__8_n_3}),
        .CYINIT(1'b0),
        .DI(inc_a[38:35]),
        .O({acc_a_next0_carry__8_n_4,acc_a_next0_carry__8_n_5,acc_a_next0_carry__8_n_6,acc_a_next0_carry__8_n_7}),
        .S({acc_a_next0_carry__8_i_1_n_0,acc_a_next0_carry__8_i_2_n_0,acc_a_next0_carry__8_i_3_n_0,acc_a_next0_carry__8_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    acc_a_next0_carry__8_i_1
       (.I0(inc_a[38]),
        .I1(inc_a[39]),
        .O(acc_a_next0_carry__8_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    acc_a_next0_carry__8_i_2
       (.I0(inc_a[37]),
        .I1(inc_a[38]),
        .O(acc_a_next0_carry__8_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    acc_a_next0_carry__8_i_3
       (.I0(inc_a[36]),
        .I1(inc_a[37]),
        .O(acc_a_next0_carry__8_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    acc_a_next0_carry__8_i_4
       (.I0(inc_a[35]),
        .I1(inc_a[36]),
        .O(acc_a_next0_carry__8_i_4_n_0));
  CARRY4 acc_a_next0_carry__9
       (.CI(acc_a_next0_carry__8_n_0),
        .CO({NLW_acc_a_next0_carry__9_CO_UNCONNECTED[3:1],acc_a_next0_carry__9_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,inc_a[39]}),
        .O({NLW_acc_a_next0_carry__9_O_UNCONNECTED[3:2],acc_a_next0_carry__9_n_6,acc_a_next0_carry__9_n_7}),
        .S({1'b0,1'b0,1'b1,acc_a_next0_carry__9_i_1_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    acc_a_next0_carry__9_i_1
       (.I0(inc_a[39]),
        .I1(inc_a[41]),
        .O(acc_a_next0_carry__9_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry_i_1
       (.I0(acc_a[3]),
        .I1(inc_a[3]),
        .O(acc_a_next0_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry_i_2
       (.I0(acc_a[2]),
        .I1(inc_a[2]),
        .O(acc_a_next0_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry_i_3
       (.I0(acc_a[1]),
        .I1(inc_a[1]),
        .O(acc_a_next0_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc_a_next0_carry_i_4
       (.I0(acc_a[0]),
        .I1(inc_a[0]),
        .O(acc_a_next0_carry_i_4_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[0] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry_n_7),
        .Q(acc_a_next[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[10] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__1_n_5),
        .Q(acc_a_next[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[11] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__1_n_4),
        .Q(acc_a_next[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[12] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__2_n_7),
        .Q(acc_a_next[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[13] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__2_n_6),
        .Q(acc_a_next[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[14] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__2_n_5),
        .Q(acc_a_next[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[15] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__2_n_4),
        .Q(acc_a_next[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[16] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__3_n_7),
        .Q(acc_a_next[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[17] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__3_n_6),
        .Q(acc_a_next[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[18] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__3_n_5),
        .Q(acc_a_next[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[19] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__3_n_4),
        .Q(acc_a_next[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[1] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry_n_6),
        .Q(acc_a_next[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[20] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__4_n_7),
        .Q(acc_a_next[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[21] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__4_n_6),
        .Q(acc_a_next[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[22] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__4_n_5),
        .Q(acc_a_next[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[23] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__4_n_4),
        .Q(acc_a_next[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[24] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__5_n_7),
        .Q(acc_a_next[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[25] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__5_n_6),
        .Q(acc_a_next[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[26] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__5_n_5),
        .Q(acc_a_next[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[27] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__5_n_4),
        .Q(acc_a_next[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[28] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__6_n_7),
        .Q(acc_a_next[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[29] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__6_n_6),
        .Q(acc_a_next[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[2] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry_n_5),
        .Q(acc_a_next[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[30] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__6_n_5),
        .Q(acc_a_next[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[31] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__6_n_4),
        .Q(acc_a_next[31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[32] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__7_n_7),
        .Q(acc_a_next[32]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[33] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__7_n_6),
        .Q(acc_a_next[33]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[34] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__7_n_5),
        .Q(acc_a_next[34]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[35] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__7_n_4),
        .Q(acc_a_next[35]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[36] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__8_n_7),
        .Q(acc_a_next[36]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[37] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__8_n_6),
        .Q(acc_a_next[37]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[38] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__8_n_5),
        .Q(acc_a_next[38]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[39] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__8_n_4),
        .Q(acc_a_next[39]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[3] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry_n_4),
        .Q(acc_a_next[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[40] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__9_n_7),
        .Q(acc_a_next[40]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[42] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__9_n_6),
        .Q(acc_a_next[42]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[4] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__0_n_7),
        .Q(acc_a_next[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[5] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__0_n_6),
        .Q(acc_a_next[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[6] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__0_n_5),
        .Q(acc_a_next[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[7] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__0_n_4),
        .Q(acc_a_next[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[8] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__1_n_7),
        .Q(acc_a_next[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_next_reg[9] 
       (.C(clk),
        .CE(s2),
        .D(acc_a_next0_carry__1_n_6),
        .Q(acc_a_next[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[0] 
       (.C(clk),
        .CE(acc_a0),
        .D(\acc_a[0]_i_1_n_0 ),
        .Q(acc_a[0]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[10] 
       (.C(clk),
        .CE(acc_a0),
        .D(\acc_a[10]_i_1_n_0 ),
        .Q(acc_a[10]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[11] 
       (.C(clk),
        .CE(acc_a0),
        .D(\acc_a[11]_i_1_n_0 ),
        .Q(acc_a[11]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[12] 
       (.C(clk),
        .CE(acc_a0),
        .D(\acc_a[12]_i_1_n_0 ),
        .Q(acc_a[12]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[13] 
       (.C(clk),
        .CE(acc_a0),
        .D(\acc_a[13]_i_1_n_0 ),
        .Q(acc_a[13]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[14] 
       (.C(clk),
        .CE(acc_a0),
        .D(\acc_a[14]_i_1_n_0 ),
        .Q(acc_a[14]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[15] 
       (.C(clk),
        .CE(acc_a0),
        .D(\acc_a[15]_i_1_n_0 ),
        .Q(acc_a[15]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[16] 
       (.C(clk),
        .CE(acc_a0),
        .D(p_1_in[16]),
        .Q(corr_amp_dbg[0]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[17] 
       (.C(clk),
        .CE(acc_a0),
        .D(p_1_in[17]),
        .Q(corr_amp_dbg[1]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[18] 
       (.C(clk),
        .CE(acc_a0),
        .D(p_1_in[18]),
        .Q(corr_amp_dbg[2]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[19] 
       (.C(clk),
        .CE(acc_a0),
        .D(p_1_in[19]),
        .Q(corr_amp_dbg[3]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[1] 
       (.C(clk),
        .CE(acc_a0),
        .D(\acc_a[1]_i_1_n_0 ),
        .Q(acc_a[1]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[20] 
       (.C(clk),
        .CE(acc_a0),
        .D(p_1_in[20]),
        .Q(corr_amp_dbg[4]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[21] 
       (.C(clk),
        .CE(acc_a0),
        .D(p_1_in[21]),
        .Q(corr_amp_dbg[5]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[22] 
       (.C(clk),
        .CE(acc_a0),
        .D(p_1_in[22]),
        .Q(corr_amp_dbg[6]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[23] 
       (.C(clk),
        .CE(acc_a0),
        .D(p_1_in[23]),
        .Q(corr_amp_dbg[7]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[24] 
       (.C(clk),
        .CE(acc_a0),
        .D(p_1_in[24]),
        .Q(corr_amp_dbg[8]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[25] 
       (.C(clk),
        .CE(acc_a0),
        .D(p_1_in[25]),
        .Q(corr_amp_dbg[9]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[26] 
       (.C(clk),
        .CE(acc_a0),
        .D(p_1_in[26]),
        .Q(corr_amp_dbg[10]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[27] 
       (.C(clk),
        .CE(acc_a0),
        .D(p_1_in[27]),
        .Q(corr_amp_dbg[11]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[28] 
       (.C(clk),
        .CE(acc_a0),
        .D(p_1_in[28]),
        .Q(corr_amp_dbg[12]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[29] 
       (.C(clk),
        .CE(acc_a0),
        .D(p_1_in[29]),
        .Q(corr_amp_dbg[13]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[2] 
       (.C(clk),
        .CE(acc_a0),
        .D(\acc_a[2]_i_1_n_0 ),
        .Q(acc_a[2]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[30] 
       (.C(clk),
        .CE(acc_a0),
        .D(p_1_in[30]),
        .Q(corr_amp_dbg[14]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[31] 
       (.C(clk),
        .CE(acc_a0),
        .D(p_1_in[31]),
        .Q(corr_amp_dbg[15]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[32] 
       (.C(clk),
        .CE(acc_a0),
        .D(p_1_in[32]),
        .Q(acc_a[32]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[33] 
       (.C(clk),
        .CE(acc_a0),
        .D(p_1_in[33]),
        .Q(acc_a[33]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[3] 
       (.C(clk),
        .CE(acc_a0),
        .D(\acc_a[3]_i_1_n_0 ),
        .Q(acc_a[3]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[4] 
       (.C(clk),
        .CE(acc_a0),
        .D(\acc_a[4]_i_1_n_0 ),
        .Q(acc_a[4]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[5] 
       (.C(clk),
        .CE(acc_a0),
        .D(\acc_a[5]_i_1_n_0 ),
        .Q(acc_a[5]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[6] 
       (.C(clk),
        .CE(acc_a0),
        .D(\acc_a[6]_i_1_n_0 ),
        .Q(acc_a[6]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[7] 
       (.C(clk),
        .CE(acc_a0),
        .D(\acc_a[7]_i_1_n_0 ),
        .Q(acc_a[7]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[8] 
       (.C(clk),
        .CE(acc_a0),
        .D(\acc_a[8]_i_1_n_0 ),
        .Q(acc_a[8]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_a_reg[9] 
       (.C(clk),
        .CE(acc_a0),
        .D(\acc_a[9]_i_1_n_0 ),
        .Q(acc_a[9]),
        .R(\acc_a[31]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h80)) 
    acc_p0
       (.I0(s2),
        .I1(phase_en),
        .I2(phase_ok),
        .O(acc_p0__0));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[0]_i_2 
       (.I0(in[3]),
        .I1(acc_p_reg[3]),
        .O(\acc_p[0]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[0]_i_3 
       (.I0(in[2]),
        .I1(acc_p_reg[2]),
        .O(\acc_p[0]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[0]_i_4 
       (.I0(in[1]),
        .I1(acc_p_reg[1]),
        .O(\acc_p[0]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[0]_i_5 
       (.I0(in[0]),
        .I1(acc_p_reg[0]),
        .O(\acc_p[0]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[12]_i_2 
       (.I0(in[15]),
        .I1(acc_p_reg[15]),
        .O(\acc_p[12]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[12]_i_3 
       (.I0(in[14]),
        .I1(acc_p_reg[14]),
        .O(\acc_p[12]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[12]_i_4 
       (.I0(in[13]),
        .I1(acc_p_reg[13]),
        .O(\acc_p[12]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[12]_i_5 
       (.I0(in[12]),
        .I1(acc_p_reg[12]),
        .O(\acc_p[12]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[19]_i_2 
       (.I0(in[19]),
        .I1(corr_phase_dbg[3]),
        .O(\acc_p[19]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[19]_i_3 
       (.I0(in[18]),
        .I1(corr_phase_dbg[2]),
        .O(\acc_p[19]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[19]_i_4 
       (.I0(in[17]),
        .I1(corr_phase_dbg[1]),
        .O(\acc_p[19]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[19]_i_5 
       (.I0(in[16]),
        .I1(corr_phase_dbg[0]),
        .O(\acc_p[19]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[23]_i_2 
       (.I0(in[23]),
        .I1(corr_phase_dbg[7]),
        .O(\acc_p[23]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[23]_i_3 
       (.I0(in[22]),
        .I1(corr_phase_dbg[6]),
        .O(\acc_p[23]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[23]_i_4 
       (.I0(in[21]),
        .I1(corr_phase_dbg[5]),
        .O(\acc_p[23]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[23]_i_5 
       (.I0(in[20]),
        .I1(corr_phase_dbg[4]),
        .O(\acc_p[23]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[27]_i_2 
       (.I0(in[27]),
        .I1(corr_phase_dbg[11]),
        .O(\acc_p[27]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[27]_i_3 
       (.I0(in[26]),
        .I1(corr_phase_dbg[10]),
        .O(\acc_p[27]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[27]_i_4 
       (.I0(in[25]),
        .I1(corr_phase_dbg[9]),
        .O(\acc_p[27]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[27]_i_5 
       (.I0(in[24]),
        .I1(corr_phase_dbg[8]),
        .O(\acc_p[27]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[31]_i_2 
       (.I0(in[31]),
        .I1(corr_phase_dbg[15]),
        .O(\acc_p[31]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[31]_i_3 
       (.I0(in[30]),
        .I1(corr_phase_dbg[14]),
        .O(\acc_p[31]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[31]_i_4 
       (.I0(in[29]),
        .I1(corr_phase_dbg[13]),
        .O(\acc_p[31]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[31]_i_5 
       (.I0(in[28]),
        .I1(corr_phase_dbg[12]),
        .O(\acc_p[31]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[35]_i_2 
       (.I0(in[35]),
        .I1(corr_phase_dbg[19]),
        .O(\acc_p[35]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[35]_i_3 
       (.I0(in[34]),
        .I1(corr_phase_dbg[18]),
        .O(\acc_p[35]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[35]_i_4 
       (.I0(in[33]),
        .I1(corr_phase_dbg[17]),
        .O(\acc_p[35]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[35]_i_5 
       (.I0(in[32]),
        .I1(corr_phase_dbg[16]),
        .O(\acc_p[35]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[37]_i_2 
       (.I0(in[37]),
        .I1(corr_phase_dbg[21]),
        .O(\acc_p[37]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[37]_i_3 
       (.I0(in[36]),
        .I1(corr_phase_dbg[20]),
        .O(\acc_p[37]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[4]_i_2 
       (.I0(in[7]),
        .I1(acc_p_reg[7]),
        .O(\acc_p[4]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[4]_i_3 
       (.I0(in[6]),
        .I1(acc_p_reg[6]),
        .O(\acc_p[4]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[4]_i_4 
       (.I0(in[5]),
        .I1(acc_p_reg[5]),
        .O(\acc_p[4]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[4]_i_5 
       (.I0(in[4]),
        .I1(acc_p_reg[4]),
        .O(\acc_p[4]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[8]_i_2 
       (.I0(in[11]),
        .I1(acc_p_reg[11]),
        .O(\acc_p[8]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[8]_i_3 
       (.I0(in[10]),
        .I1(acc_p_reg[10]),
        .O(\acc_p[8]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[8]_i_4 
       (.I0(in[9]),
        .I1(acc_p_reg[9]),
        .O(\acc_p[8]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_p[8]_i_5 
       (.I0(in[8]),
        .I1(acc_p_reg[8]),
        .O(\acc_p[8]_i_5_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[0] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[0]_i_1_n_7 ),
        .Q(acc_p_reg[0]),
        .R(\acc_a[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \acc_p_reg[0]_i_1 
       (.CI(1'b0),
        .CO({\acc_p_reg[0]_i_1_n_0 ,\acc_p_reg[0]_i_1_n_1 ,\acc_p_reg[0]_i_1_n_2 ,\acc_p_reg[0]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(in[3:0]),
        .O({\acc_p_reg[0]_i_1_n_4 ,\acc_p_reg[0]_i_1_n_5 ,\acc_p_reg[0]_i_1_n_6 ,\acc_p_reg[0]_i_1_n_7 }),
        .S({\acc_p[0]_i_2_n_0 ,\acc_p[0]_i_3_n_0 ,\acc_p[0]_i_4_n_0 ,\acc_p[0]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[10] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[8]_i_1_n_5 ),
        .Q(acc_p_reg[10]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[11] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[8]_i_1_n_4 ),
        .Q(acc_p_reg[11]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[12] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[12]_i_1_n_7 ),
        .Q(acc_p_reg[12]),
        .R(\acc_a[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \acc_p_reg[12]_i_1 
       (.CI(\acc_p_reg[8]_i_1_n_0 ),
        .CO({\acc_p_reg[12]_i_1_n_0 ,\acc_p_reg[12]_i_1_n_1 ,\acc_p_reg[12]_i_1_n_2 ,\acc_p_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(in[15:12]),
        .O({\acc_p_reg[12]_i_1_n_4 ,\acc_p_reg[12]_i_1_n_5 ,\acc_p_reg[12]_i_1_n_6 ,\acc_p_reg[12]_i_1_n_7 }),
        .S({\acc_p[12]_i_2_n_0 ,\acc_p[12]_i_3_n_0 ,\acc_p[12]_i_4_n_0 ,\acc_p[12]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[13] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[12]_i_1_n_6 ),
        .Q(acc_p_reg[13]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[14] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[12]_i_1_n_5 ),
        .Q(acc_p_reg[14]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[15] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[12]_i_1_n_4 ),
        .Q(acc_p_reg[15]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[16] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[19]_i_1_n_7 ),
        .Q(corr_phase_dbg[0]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[17] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[19]_i_1_n_6 ),
        .Q(corr_phase_dbg[1]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[18] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[19]_i_1_n_5 ),
        .Q(corr_phase_dbg[2]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[19] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[19]_i_1_n_4 ),
        .Q(corr_phase_dbg[3]),
        .R(\acc_a[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \acc_p_reg[19]_i_1 
       (.CI(\acc_p_reg[12]_i_1_n_0 ),
        .CO({\acc_p_reg[19]_i_1_n_0 ,\acc_p_reg[19]_i_1_n_1 ,\acc_p_reg[19]_i_1_n_2 ,\acc_p_reg[19]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(in[19:16]),
        .O({\acc_p_reg[19]_i_1_n_4 ,\acc_p_reg[19]_i_1_n_5 ,\acc_p_reg[19]_i_1_n_6 ,\acc_p_reg[19]_i_1_n_7 }),
        .S({\acc_p[19]_i_2_n_0 ,\acc_p[19]_i_3_n_0 ,\acc_p[19]_i_4_n_0 ,\acc_p[19]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[1] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[0]_i_1_n_6 ),
        .Q(acc_p_reg[1]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[20] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[23]_i_1_n_7 ),
        .Q(corr_phase_dbg[4]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[21] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[23]_i_1_n_6 ),
        .Q(corr_phase_dbg[5]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[22] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[23]_i_1_n_5 ),
        .Q(corr_phase_dbg[6]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[23] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[23]_i_1_n_4 ),
        .Q(corr_phase_dbg[7]),
        .R(\acc_a[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \acc_p_reg[23]_i_1 
       (.CI(\acc_p_reg[19]_i_1_n_0 ),
        .CO({\acc_p_reg[23]_i_1_n_0 ,\acc_p_reg[23]_i_1_n_1 ,\acc_p_reg[23]_i_1_n_2 ,\acc_p_reg[23]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(in[23:20]),
        .O({\acc_p_reg[23]_i_1_n_4 ,\acc_p_reg[23]_i_1_n_5 ,\acc_p_reg[23]_i_1_n_6 ,\acc_p_reg[23]_i_1_n_7 }),
        .S({\acc_p[23]_i_2_n_0 ,\acc_p[23]_i_3_n_0 ,\acc_p[23]_i_4_n_0 ,\acc_p[23]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[24] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[27]_i_1_n_7 ),
        .Q(corr_phase_dbg[8]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[25] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[27]_i_1_n_6 ),
        .Q(corr_phase_dbg[9]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[26] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[27]_i_1_n_5 ),
        .Q(corr_phase_dbg[10]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[27] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[27]_i_1_n_4 ),
        .Q(corr_phase_dbg[11]),
        .R(\acc_a[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \acc_p_reg[27]_i_1 
       (.CI(\acc_p_reg[23]_i_1_n_0 ),
        .CO({\acc_p_reg[27]_i_1_n_0 ,\acc_p_reg[27]_i_1_n_1 ,\acc_p_reg[27]_i_1_n_2 ,\acc_p_reg[27]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(in[27:24]),
        .O({\acc_p_reg[27]_i_1_n_4 ,\acc_p_reg[27]_i_1_n_5 ,\acc_p_reg[27]_i_1_n_6 ,\acc_p_reg[27]_i_1_n_7 }),
        .S({\acc_p[27]_i_2_n_0 ,\acc_p[27]_i_3_n_0 ,\acc_p[27]_i_4_n_0 ,\acc_p[27]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[28] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[31]_i_1_n_7 ),
        .Q(corr_phase_dbg[12]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[29] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[31]_i_1_n_6 ),
        .Q(corr_phase_dbg[13]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[2] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[0]_i_1_n_5 ),
        .Q(acc_p_reg[2]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[30] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[31]_i_1_n_5 ),
        .Q(corr_phase_dbg[14]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[31] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[31]_i_1_n_4 ),
        .Q(corr_phase_dbg[15]),
        .R(\acc_a[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \acc_p_reg[31]_i_1 
       (.CI(\acc_p_reg[27]_i_1_n_0 ),
        .CO({\acc_p_reg[31]_i_1_n_0 ,\acc_p_reg[31]_i_1_n_1 ,\acc_p_reg[31]_i_1_n_2 ,\acc_p_reg[31]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(in[31:28]),
        .O({\acc_p_reg[31]_i_1_n_4 ,\acc_p_reg[31]_i_1_n_5 ,\acc_p_reg[31]_i_1_n_6 ,\acc_p_reg[31]_i_1_n_7 }),
        .S({\acc_p[31]_i_2_n_0 ,\acc_p[31]_i_3_n_0 ,\acc_p[31]_i_4_n_0 ,\acc_p[31]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[32] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[35]_i_1_n_7 ),
        .Q(corr_phase_dbg[16]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[33] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[35]_i_1_n_6 ),
        .Q(corr_phase_dbg[17]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[34] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[35]_i_1_n_5 ),
        .Q(corr_phase_dbg[18]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[35] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[35]_i_1_n_4 ),
        .Q(corr_phase_dbg[19]),
        .R(\acc_a[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \acc_p_reg[35]_i_1 
       (.CI(\acc_p_reg[31]_i_1_n_0 ),
        .CO({\acc_p_reg[35]_i_1_n_0 ,\acc_p_reg[35]_i_1_n_1 ,\acc_p_reg[35]_i_1_n_2 ,\acc_p_reg[35]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(in[35:32]),
        .O({\acc_p_reg[35]_i_1_n_4 ,\acc_p_reg[35]_i_1_n_5 ,\acc_p_reg[35]_i_1_n_6 ,\acc_p_reg[35]_i_1_n_7 }),
        .S({\acc_p[35]_i_2_n_0 ,\acc_p[35]_i_3_n_0 ,\acc_p[35]_i_4_n_0 ,\acc_p[35]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[36] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[37]_i_1_n_7 ),
        .Q(corr_phase_dbg[20]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[37] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[37]_i_1_n_6 ),
        .Q(corr_phase_dbg[21]),
        .R(\acc_a[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \acc_p_reg[37]_i_1 
       (.CI(\acc_p_reg[35]_i_1_n_0 ),
        .CO({\NLW_acc_p_reg[37]_i_1_CO_UNCONNECTED [3:1],\acc_p_reg[37]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,in[36]}),
        .O({\NLW_acc_p_reg[37]_i_1_O_UNCONNECTED [3:2],\acc_p_reg[37]_i_1_n_6 ,\acc_p_reg[37]_i_1_n_7 }),
        .S({1'b0,1'b0,\acc_p[37]_i_2_n_0 ,\acc_p[37]_i_3_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[3] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[0]_i_1_n_4 ),
        .Q(acc_p_reg[3]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[4] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[4]_i_1_n_7 ),
        .Q(acc_p_reg[4]),
        .R(\acc_a[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \acc_p_reg[4]_i_1 
       (.CI(\acc_p_reg[0]_i_1_n_0 ),
        .CO({\acc_p_reg[4]_i_1_n_0 ,\acc_p_reg[4]_i_1_n_1 ,\acc_p_reg[4]_i_1_n_2 ,\acc_p_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(in[7:4]),
        .O({\acc_p_reg[4]_i_1_n_4 ,\acc_p_reg[4]_i_1_n_5 ,\acc_p_reg[4]_i_1_n_6 ,\acc_p_reg[4]_i_1_n_7 }),
        .S({\acc_p[4]_i_2_n_0 ,\acc_p[4]_i_3_n_0 ,\acc_p[4]_i_4_n_0 ,\acc_p[4]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[5] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[4]_i_1_n_6 ),
        .Q(acc_p_reg[5]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[6] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[4]_i_1_n_5 ),
        .Q(acc_p_reg[6]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[7] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[4]_i_1_n_4 ),
        .Q(acc_p_reg[7]),
        .R(\acc_a[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[8] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[8]_i_1_n_7 ),
        .Q(acc_p_reg[8]),
        .R(\acc_a[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \acc_p_reg[8]_i_1 
       (.CI(\acc_p_reg[4]_i_1_n_0 ),
        .CO({\acc_p_reg[8]_i_1_n_0 ,\acc_p_reg[8]_i_1_n_1 ,\acc_p_reg[8]_i_1_n_2 ,\acc_p_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(in[11:8]),
        .O({\acc_p_reg[8]_i_1_n_4 ,\acc_p_reg[8]_i_1_n_5 ,\acc_p_reg[8]_i_1_n_6 ,\acc_p_reg[8]_i_1_n_7 }),
        .S({\acc_p[8]_i_2_n_0 ,\acc_p[8]_i_3_n_0 ,\acc_p[8]_i_4_n_0 ,\acc_p[8]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \acc_p_reg[9] 
       (.C(clk),
        .CE(acc_p0__0),
        .D(\acc_p_reg[8]_i_1_n_6 ),
        .Q(acc_p_reg[9]),
        .R(\acc_a[31]_i_1_n_0 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 amp_clip2_carry
       (.CI(1'b0),
        .CO({amp_clip2_carry_n_0,amp_clip2_carry_n_1,amp_clip2_carry_n_2,amp_clip2_carry_n_3}),
        .CYINIT(1'b0),
        .DI({amp_clip2_carry_i_1_n_0,amp_clip2_carry_i_2_n_0,amp_clip2_carry_i_3_n_0,amp_clip2_carry_i_4_n_0}),
        .O(NLW_amp_clip2_carry_O_UNCONNECTED[3:0]),
        .S({amp_clip2_carry_i_5_n_0,amp_clip2_carry_i_6_n_0,amp_clip2_carry_i_7_n_0,amp_clip2_carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 amp_clip2_carry__0
       (.CI(amp_clip2_carry_n_0),
        .CO({amp_clip2_carry__0_n_0,amp_clip2_carry__0_n_1,amp_clip2_carry__0_n_2,amp_clip2_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({amp_clip2_carry__0_i_1_n_0,amp_clip2_carry__0_i_2_n_0,amp_clip2_carry__0_i_3_n_0,amp_clip2_carry__0_i_4_n_0}),
        .O(NLW_amp_clip2_carry__0_O_UNCONNECTED[3:0]),
        .S({amp_clip2_carry__0_i_5_n_0,amp_clip2_carry__0_i_6_n_0,amp_clip2_carry__0_i_7_n_0,amp_clip2_carry__0_i_8_n_0}));
  LUT5 #(
    .INIT(32'h40F440A0)) 
    amp_clip2_carry__0_i_1
       (.I0(sel0[14]),
        .I1(amp_int[14]),
        .I2(amp_int[15]),
        .I3(sel0[15]),
        .I4(hi_lim0_carry__2_i_9_n_0),
        .O(amp_clip2_carry__0_i_1_n_0));
  LUT5 #(
    .INIT(32'h40F440A0)) 
    amp_clip2_carry__0_i_2
       (.I0(sel0[12]),
        .I1(amp_int[12]),
        .I2(amp_int[13]),
        .I3(sel0[13]),
        .I4(hi_lim0_carry__2_i_10_n_0),
        .O(amp_clip2_carry__0_i_2_n_0));
  LUT5 #(
    .INIT(32'h40F440A0)) 
    amp_clip2_carry__0_i_3
       (.I0(sel0[10]),
        .I1(amp_int[10]),
        .I2(amp_int[11]),
        .I3(sel0[11]),
        .I4(hi_lim0_carry__1_i_9_n_0),
        .O(amp_clip2_carry__0_i_3_n_0));
  LUT5 #(
    .INIT(32'h40F440A0)) 
    amp_clip2_carry__0_i_4
       (.I0(sel0[8]),
        .I1(amp_int[8]),
        .I2(amp_int[9]),
        .I3(sel0[9]),
        .I4(hi_lim0_carry__1_i_10_n_0),
        .O(amp_clip2_carry__0_i_4_n_0));
  LUT6 #(
    .INIT(64'hFFC00C0C30300202)) 
    amp_clip2_carry__0_i_5
       (.I0(hi_lim0_carry__2_i_9_n_0),
        .I1(sel0[15]),
        .I2(sel0[14]),
        .I3(\amp_out[14]_i_2_n_0 ),
        .I4(amp_int[14]),
        .I5(amp_int[15]),
        .O(amp_clip2_carry__0_i_5_n_0));
  LUT6 #(
    .INIT(64'hFFC00C0C30300202)) 
    amp_clip2_carry__0_i_6
       (.I0(hi_lim0_carry__2_i_10_n_0),
        .I1(sel0[13]),
        .I2(sel0[12]),
        .I3(\amp_out[14]_i_2_n_0 ),
        .I4(amp_int[12]),
        .I5(amp_int[13]),
        .O(amp_clip2_carry__0_i_6_n_0));
  LUT6 #(
    .INIT(64'hFFC00C0C30300202)) 
    amp_clip2_carry__0_i_7
       (.I0(hi_lim0_carry__1_i_9_n_0),
        .I1(sel0[11]),
        .I2(sel0[10]),
        .I3(\amp_out[14]_i_2_n_0 ),
        .I4(amp_int[10]),
        .I5(amp_int[11]),
        .O(amp_clip2_carry__0_i_7_n_0));
  LUT6 #(
    .INIT(64'hFFC00C0C30300202)) 
    amp_clip2_carry__0_i_8
       (.I0(hi_lim0_carry__1_i_10_n_0),
        .I1(sel0[9]),
        .I2(sel0[8]),
        .I3(\amp_out[14]_i_2_n_0 ),
        .I4(amp_int[8]),
        .I5(amp_int[9]),
        .O(amp_clip2_carry__0_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 amp_clip2_carry__1
       (.CI(amp_clip2_carry__0_n_0),
        .CO({amp_clip2_carry__1_n_0,amp_clip2_carry__1_n_1,amp_clip2_carry__1_n_2,amp_clip2_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({amp_int[26],amp_int[26],amp_int[26],amp_clip2_carry__1_i_1_n_0}),
        .O(NLW_amp_clip2_carry__1_O_UNCONNECTED[3:0]),
        .S({amp_clip2_carry__1_i_2_n_0,amp_clip2_carry__1_i_3_n_0,amp_clip2_carry__1_i_4_n_0,amp_clip2_carry__1_i_5_n_0}));
  LUT2 #(
    .INIT(4'hE)) 
    amp_clip2_carry__1_i_1
       (.I0(amp_int[16]),
        .I1(amp_int[17]),
        .O(amp_clip2_carry__1_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    amp_clip2_carry__1_i_2
       (.I0(amp_int[26]),
        .O(amp_clip2_carry__1_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    amp_clip2_carry__1_i_3
       (.I0(amp_int[26]),
        .O(amp_clip2_carry__1_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    amp_clip2_carry__1_i_4
       (.I0(amp_int[26]),
        .O(amp_clip2_carry__1_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    amp_clip2_carry__1_i_5
       (.I0(amp_int[16]),
        .I1(amp_int[17]),
        .O(amp_clip2_carry__1_i_5_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 amp_clip2_carry__2
       (.CI(amp_clip2_carry__1_n_0),
        .CO({NLW_amp_clip2_carry__2_CO_UNCONNECTED[3:2],amp_clip2,amp_clip2_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,amp_int[26]}),
        .O(NLW_amp_clip2_carry__2_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,amp_clip2_carry__2_i_1_n_0,amp_clip2_carry__2_i_2_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    amp_clip2_carry__2_i_1
       (.I0(amp_int[26]),
        .O(amp_clip2_carry__2_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    amp_clip2_carry__2_i_2
       (.I0(amp_int[26]),
        .O(amp_clip2_carry__2_i_2_n_0));
  LUT5 #(
    .INIT(32'h40F440A0)) 
    amp_clip2_carry_i_1
       (.I0(sel0[6]),
        .I1(amp_int[6]),
        .I2(amp_int[7]),
        .I3(sel0[7]),
        .I4(hi_lim0_carry__0_i_9_n_0),
        .O(amp_clip2_carry_i_1_n_0));
  LUT5 #(
    .INIT(32'h40F440A0)) 
    amp_clip2_carry_i_2
       (.I0(sel0[4]),
        .I1(amp_int[4]),
        .I2(amp_int[5]),
        .I3(sel0[5]),
        .I4(hi_lim0_carry__0_i_10_n_0),
        .O(amp_clip2_carry_i_2_n_0));
  LUT5 #(
    .INIT(32'h40F440A0)) 
    amp_clip2_carry_i_3
       (.I0(sel0[2]),
        .I1(amp_int[2]),
        .I2(amp_int[3]),
        .I3(sel0[3]),
        .I4(hi_lim0_carry_i_8_n_0),
        .O(amp_clip2_carry_i_3_n_0));
  LUT5 #(
    .INIT(32'h40F440A0)) 
    amp_clip2_carry_i_4
       (.I0(sel0[0]),
        .I1(amp_int[0]),
        .I2(amp_int[1]),
        .I3(sel0[1]),
        .I4(hi_lim0_carry_i_9_n_0),
        .O(amp_clip2_carry_i_4_n_0));
  LUT6 #(
    .INIT(64'hFFC00C0C30300202)) 
    amp_clip2_carry_i_5
       (.I0(hi_lim0_carry__0_i_9_n_0),
        .I1(sel0[7]),
        .I2(sel0[6]),
        .I3(\amp_out[14]_i_2_n_0 ),
        .I4(amp_int[6]),
        .I5(amp_int[7]),
        .O(amp_clip2_carry_i_5_n_0));
  LUT6 #(
    .INIT(64'hFFC00C0C30300202)) 
    amp_clip2_carry_i_6
       (.I0(hi_lim0_carry__0_i_10_n_0),
        .I1(sel0[5]),
        .I2(sel0[4]),
        .I3(\amp_out[14]_i_2_n_0 ),
        .I4(amp_int[4]),
        .I5(amp_int[5]),
        .O(amp_clip2_carry_i_6_n_0));
  LUT6 #(
    .INIT(64'hFFC00C0C30300202)) 
    amp_clip2_carry_i_7
       (.I0(hi_lim0_carry_i_8_n_0),
        .I1(sel0[3]),
        .I2(sel0[2]),
        .I3(\amp_out[14]_i_2_n_0 ),
        .I4(amp_int[2]),
        .I5(amp_int[3]),
        .O(amp_clip2_carry_i_7_n_0));
  LUT6 #(
    .INIT(64'hFFC00C0C30300202)) 
    amp_clip2_carry_i_8
       (.I0(hi_lim0_carry_i_9_n_0),
        .I1(sel0[1]),
        .I2(sel0[0]),
        .I3(\amp_out[14]_i_2_n_0 ),
        .I4(amp_int[0]),
        .I5(amp_int[1]),
        .O(amp_clip2_carry_i_8_n_0));
  LUT6 #(
    .INIT(64'hFF20FF20FF30FF20)) 
    \amp_out[0]_i_1 
       (.I0(\amp_out[14]_i_2_n_0 ),
        .I1(amp_int[26]),
        .I2(amp_clip2),
        .I3(\amp_out[0]_i_2_n_0 ),
        .I4(sel0[0]),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00F000AA000000CC)) 
    \amp_out[0]_i_2 
       (.I0(amp_int[1]),
        .I1(amp_int[0]),
        .I2(sel0[1]),
        .I3(amp_int[26]),
        .I4(amp_clip2),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFF20FF20FF30FF20)) 
    \amp_out[10]_i_1 
       (.I0(\amp_out[14]_i_2_n_0 ),
        .I1(amp_int[26]),
        .I2(amp_clip2),
        .I3(\amp_out[10]_i_2_n_0 ),
        .I4(sel0[10]),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[10]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00F000AA000000CC)) 
    \amp_out[10]_i_2 
       (.I0(amp_int[11]),
        .I1(amp_int[10]),
        .I2(sel0[11]),
        .I3(amp_int[26]),
        .I4(amp_clip2),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[10]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFF20FF20FF30FF20)) 
    \amp_out[11]_i_1 
       (.I0(\amp_out[14]_i_2_n_0 ),
        .I1(amp_int[26]),
        .I2(amp_clip2),
        .I3(\amp_out[11]_i_2_n_0 ),
        .I4(sel0[11]),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[11]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00F000AA000000CC)) 
    \amp_out[11]_i_2 
       (.I0(amp_int[12]),
        .I1(amp_int[11]),
        .I2(sel0[12]),
        .I3(amp_int[26]),
        .I4(amp_clip2),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFF20FF20FF30FF20)) 
    \amp_out[12]_i_1 
       (.I0(\amp_out[14]_i_2_n_0 ),
        .I1(amp_int[26]),
        .I2(amp_clip2),
        .I3(\amp_out[12]_i_2_n_0 ),
        .I4(sel0[12]),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[12]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00F000AA000000CC)) 
    \amp_out[12]_i_2 
       (.I0(amp_int[13]),
        .I1(amp_int[12]),
        .I2(sel0[13]),
        .I3(amp_int[26]),
        .I4(amp_clip2),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFF20FF20FF30FF20)) 
    \amp_out[13]_i_1 
       (.I0(\amp_out[14]_i_2_n_0 ),
        .I1(amp_int[26]),
        .I2(amp_clip2),
        .I3(\amp_out[13]_i_2_n_0 ),
        .I4(sel0[13]),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[13]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00F000AA000000CC)) 
    \amp_out[13]_i_2 
       (.I0(amp_int[14]),
        .I1(amp_int[13]),
        .I2(sel0[14]),
        .I3(amp_int[26]),
        .I4(amp_clip2),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[13]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFF20FF20FF30FF20)) 
    \amp_out[14]_i_1 
       (.I0(\amp_out[14]_i_2_n_0 ),
        .I1(amp_int[26]),
        .I2(amp_clip2),
        .I3(\amp_out[14]_i_3_n_0 ),
        .I4(sel0[14]),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[14]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \amp_out[14]_i_2 
       (.I0(\amp_out[15]_i_3_n_0 ),
        .I1(sel0[15]),
        .I2(sel0[14]),
        .I3(\amp_out[14]_i_4_n_0 ),
        .I4(\amp_out[14]_i_5_n_0 ),
        .I5(\amp_out[14]_i_6_n_0 ),
        .O(\amp_out[14]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00F000AA000000CC)) 
    \amp_out[14]_i_3 
       (.I0(amp_int[15]),
        .I1(amp_int[14]),
        .I2(sel0[15]),
        .I3(amp_int[26]),
        .I4(amp_clip2),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[14]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \amp_out[14]_i_4 
       (.I0(sel0[0]),
        .I1(sel0[1]),
        .O(\amp_out[14]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \amp_out[14]_i_5 
       (.I0(sel0[11]),
        .I1(sel0[10]),
        .I2(sel0[13]),
        .I3(sel0[12]),
        .O(\amp_out[14]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \amp_out[14]_i_6 
       (.I0(sel0[7]),
        .I1(sel0[6]),
        .I2(sel0[9]),
        .I3(sel0[8]),
        .O(\amp_out[14]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h00000A0C)) 
    \amp_out[15]_i_1 
       (.I0(\amp_out[15]_i_2_n_0 ),
        .I1(amp_int[15]),
        .I2(amp_int[26]),
        .I3(amp_clip2),
        .I4(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAAAAB)) 
    \amp_out[15]_i_2 
       (.I0(sel0[15]),
        .I1(sel0[14]),
        .I2(\amp_out[15]_i_3_n_0 ),
        .I3(\amp_out[15]_i_4_n_0 ),
        .I4(sel0[1]),
        .I5(sel0[0]),
        .O(\amp_out[15]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \amp_out[15]_i_3 
       (.I0(sel0[3]),
        .I1(sel0[2]),
        .I2(sel0[5]),
        .I3(sel0[4]),
        .O(\amp_out[15]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \amp_out[15]_i_4 
       (.I0(sel0[8]),
        .I1(sel0[9]),
        .I2(sel0[6]),
        .I3(sel0[7]),
        .I4(\amp_out[14]_i_5_n_0 ),
        .O(\amp_out[15]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFF20FF20FF30FF20)) 
    \amp_out[1]_i_1 
       (.I0(\amp_out[14]_i_2_n_0 ),
        .I1(amp_int[26]),
        .I2(amp_clip2),
        .I3(\amp_out[1]_i_2_n_0 ),
        .I4(sel0[1]),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00F000AA000000CC)) 
    \amp_out[1]_i_2 
       (.I0(amp_int[2]),
        .I1(amp_int[1]),
        .I2(sel0[2]),
        .I3(amp_int[26]),
        .I4(amp_clip2),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFF20FF20FF30FF20)) 
    \amp_out[2]_i_1 
       (.I0(\amp_out[14]_i_2_n_0 ),
        .I1(amp_int[26]),
        .I2(amp_clip2),
        .I3(\amp_out[2]_i_2_n_0 ),
        .I4(sel0[2]),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00F000AA000000CC)) 
    \amp_out[2]_i_2 
       (.I0(amp_int[3]),
        .I1(amp_int[2]),
        .I2(sel0[3]),
        .I3(amp_int[26]),
        .I4(amp_clip2),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFF20FF20FF30FF20)) 
    \amp_out[3]_i_1 
       (.I0(\amp_out[14]_i_2_n_0 ),
        .I1(amp_int[26]),
        .I2(amp_clip2),
        .I3(\amp_out[3]_i_2_n_0 ),
        .I4(sel0[3]),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00F000AA000000CC)) 
    \amp_out[3]_i_2 
       (.I0(amp_int[4]),
        .I1(amp_int[3]),
        .I2(sel0[4]),
        .I3(amp_int[26]),
        .I4(amp_clip2),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFF20FF20FF30FF20)) 
    \amp_out[4]_i_1 
       (.I0(\amp_out[14]_i_2_n_0 ),
        .I1(amp_int[26]),
        .I2(amp_clip2),
        .I3(\amp_out[4]_i_2_n_0 ),
        .I4(sel0[4]),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00F000AA000000CC)) 
    \amp_out[4]_i_2 
       (.I0(amp_int[5]),
        .I1(amp_int[4]),
        .I2(sel0[5]),
        .I3(amp_int[26]),
        .I4(amp_clip2),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFF20FF20FF30FF20)) 
    \amp_out[5]_i_1 
       (.I0(\amp_out[14]_i_2_n_0 ),
        .I1(amp_int[26]),
        .I2(amp_clip2),
        .I3(\amp_out[5]_i_2_n_0 ),
        .I4(sel0[5]),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00F000AA000000CC)) 
    \amp_out[5]_i_2 
       (.I0(amp_int[6]),
        .I1(amp_int[5]),
        .I2(sel0[6]),
        .I3(amp_int[26]),
        .I4(amp_clip2),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFF20FF20FF30FF20)) 
    \amp_out[6]_i_1 
       (.I0(\amp_out[14]_i_2_n_0 ),
        .I1(amp_int[26]),
        .I2(amp_clip2),
        .I3(\amp_out[6]_i_2_n_0 ),
        .I4(sel0[6]),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00F000AA000000CC)) 
    \amp_out[6]_i_2 
       (.I0(amp_int[7]),
        .I1(amp_int[6]),
        .I2(sel0[7]),
        .I3(amp_int[26]),
        .I4(amp_clip2),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFF20FF20FF30FF20)) 
    \amp_out[7]_i_1 
       (.I0(\amp_out[14]_i_2_n_0 ),
        .I1(amp_int[26]),
        .I2(amp_clip2),
        .I3(\amp_out[7]_i_2_n_0 ),
        .I4(sel0[7]),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00F000AA000000CC)) 
    \amp_out[7]_i_2 
       (.I0(amp_int[8]),
        .I1(amp_int[7]),
        .I2(sel0[8]),
        .I3(amp_int[26]),
        .I4(amp_clip2),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFF20FF20FF30FF20)) 
    \amp_out[8]_i_1 
       (.I0(\amp_out[14]_i_2_n_0 ),
        .I1(amp_int[26]),
        .I2(amp_clip2),
        .I3(\amp_out[8]_i_2_n_0 ),
        .I4(sel0[8]),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00F000AA000000CC)) 
    \amp_out[8]_i_2 
       (.I0(amp_int[9]),
        .I1(amp_int[8]),
        .I2(sel0[9]),
        .I3(amp_int[26]),
        .I4(amp_clip2),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFF20FF20FF30FF20)) 
    \amp_out[9]_i_1 
       (.I0(\amp_out[14]_i_2_n_0 ),
        .I1(amp_int[26]),
        .I2(amp_clip2),
        .I3(\amp_out[9]_i_2_n_0 ),
        .I4(sel0[9]),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[9]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00F000AA000000CC)) 
    \amp_out[9]_i_2 
       (.I0(amp_int[10]),
        .I1(amp_int[9]),
        .I2(sel0[10]),
        .I3(amp_int[26]),
        .I4(amp_clip2),
        .I5(\ctrl_r_reg_n_0_[4] ),
        .O(\amp_out[9]_i_2_n_0 ));
  FDRE \amp_out_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\amp_out[0]_i_1_n_0 ),
        .Q(amp_out[0]),
        .R(1'b0));
  FDRE \amp_out_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(\amp_out[10]_i_1_n_0 ),
        .Q(amp_out[10]),
        .R(1'b0));
  FDRE \amp_out_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(\amp_out[11]_i_1_n_0 ),
        .Q(amp_out[11]),
        .R(1'b0));
  FDRE \amp_out_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(\amp_out[12]_i_1_n_0 ),
        .Q(amp_out[12]),
        .R(1'b0));
  FDRE \amp_out_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(\amp_out[13]_i_1_n_0 ),
        .Q(amp_out[13]),
        .R(1'b0));
  FDRE \amp_out_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(\amp_out[14]_i_1_n_0 ),
        .Q(amp_out[14]),
        .R(1'b0));
  FDRE \amp_out_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(\amp_out[15]_i_1_n_0 ),
        .Q(amp_out[15]),
        .R(1'b0));
  FDRE \amp_out_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\amp_out[1]_i_1_n_0 ),
        .Q(amp_out[1]),
        .R(1'b0));
  FDRE \amp_out_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\amp_out[2]_i_1_n_0 ),
        .Q(amp_out[2]),
        .R(1'b0));
  FDRE \amp_out_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\amp_out[3]_i_1_n_0 ),
        .Q(amp_out[3]),
        .R(1'b0));
  FDRE \amp_out_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(\amp_out[4]_i_1_n_0 ),
        .Q(amp_out[4]),
        .R(1'b0));
  FDRE \amp_out_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(\amp_out[5]_i_1_n_0 ),
        .Q(amp_out[5]),
        .R(1'b0));
  FDRE \amp_out_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(\amp_out[6]_i_1_n_0 ),
        .Q(amp_out[6]),
        .R(1'b0));
  FDRE \amp_out_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(\amp_out[7]_i_1_n_0 ),
        .Q(amp_out[7]),
        .R(1'b0));
  FDRE \amp_out_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(\amp_out[8]_i_1_n_0 ),
        .Q(amp_out[8]),
        .R(1'b0));
  FDRE \amp_out_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(\amp_out[9]_i_1_n_0 ),
        .Q(amp_out[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_set_r_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_set[0]),
        .Q(p_0_in[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_set_r_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_set[10]),
        .Q(p_0_in[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_set_r_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_set[11]),
        .Q(p_0_in[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_set_r_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_set[12]),
        .Q(p_0_in[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_set_r_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_set[13]),
        .Q(p_0_in[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_set_r_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_set[14]),
        .Q(p_0_in[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_set_r_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_set[15]),
        .Q(p_0_in[31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_set_r_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_set[1]),
        .Q(p_0_in[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_set_r_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_set[2]),
        .Q(p_0_in[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_set_r_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_set[3]),
        .Q(p_0_in[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_set_r_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_set[4]),
        .Q(p_0_in[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_set_r_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_set[5]),
        .Q(p_0_in[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_set_r_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_set[6]),
        .Q(p_0_in[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_set_r_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_set[7]),
        .Q(p_0_in[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_set_r_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_set[8]),
        .Q(p_0_in[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_set_r_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_set[9]),
        .Q(p_0_in[25]),
        .R(1'b0));
  CARRY4 amp_sum0_carry
       (.CI(1'b0),
        .CO({amp_sum0_carry_n_0,amp_sum0_carry_n_1,amp_sum0_carry_n_2,amp_sum0_carry_n_3}),
        .CYINIT(1'b0),
        .DI({p_0_in[18:16],1'b0}),
        .O({amp_sum0_carry_n_4,amp_sum0_carry_n_5,amp_sum0_carry_n_6,NLW_amp_sum0_carry_O_UNCONNECTED[0]}),
        .S({amp_sum0_carry_i_1_n_0,amp_sum0_carry_i_2_n_0,amp_sum0_carry_i_3_n_0,acc_a[15]}));
  CARRY4 amp_sum0_carry__0
       (.CI(amp_sum0_carry_n_0),
        .CO({amp_sum0_carry__0_n_0,amp_sum0_carry__0_n_1,amp_sum0_carry__0_n_2,amp_sum0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(p_0_in[22:19]),
        .O({amp_sum0_carry__0_n_4,amp_sum0_carry__0_n_5,amp_sum0_carry__0_n_6,amp_sum0_carry__0_n_7}),
        .S({amp_sum0_carry__0_i_1_n_0,amp_sum0_carry__0_i_2_n_0,amp_sum0_carry__0_i_3_n_0,amp_sum0_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    amp_sum0_carry__0_i_1
       (.I0(p_0_in[22]),
        .I1(corr_amp_dbg[6]),
        .O(amp_sum0_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    amp_sum0_carry__0_i_2
       (.I0(p_0_in[21]),
        .I1(corr_amp_dbg[5]),
        .O(amp_sum0_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    amp_sum0_carry__0_i_3
       (.I0(p_0_in[20]),
        .I1(corr_amp_dbg[4]),
        .O(amp_sum0_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    amp_sum0_carry__0_i_4
       (.I0(p_0_in[19]),
        .I1(corr_amp_dbg[3]),
        .O(amp_sum0_carry__0_i_4_n_0));
  CARRY4 amp_sum0_carry__1
       (.CI(amp_sum0_carry__0_n_0),
        .CO({amp_sum0_carry__1_n_0,amp_sum0_carry__1_n_1,amp_sum0_carry__1_n_2,amp_sum0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(p_0_in[26:23]),
        .O({amp_sum0_carry__1_n_4,amp_sum0_carry__1_n_5,amp_sum0_carry__1_n_6,amp_sum0_carry__1_n_7}),
        .S({amp_sum0_carry__1_i_1_n_0,amp_sum0_carry__1_i_2_n_0,amp_sum0_carry__1_i_3_n_0,amp_sum0_carry__1_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    amp_sum0_carry__1_i_1
       (.I0(p_0_in[26]),
        .I1(corr_amp_dbg[10]),
        .O(amp_sum0_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    amp_sum0_carry__1_i_2
       (.I0(p_0_in[25]),
        .I1(corr_amp_dbg[9]),
        .O(amp_sum0_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    amp_sum0_carry__1_i_3
       (.I0(p_0_in[24]),
        .I1(corr_amp_dbg[8]),
        .O(amp_sum0_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    amp_sum0_carry__1_i_4
       (.I0(p_0_in[23]),
        .I1(corr_amp_dbg[7]),
        .O(amp_sum0_carry__1_i_4_n_0));
  CARRY4 amp_sum0_carry__2
       (.CI(amp_sum0_carry__1_n_0),
        .CO({amp_sum0_carry__2_n_0,amp_sum0_carry__2_n_1,amp_sum0_carry__2_n_2,amp_sum0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI(p_0_in[30:27]),
        .O({amp_sum0_carry__2_n_4,amp_sum0_carry__2_n_5,amp_sum0_carry__2_n_6,amp_sum0_carry__2_n_7}),
        .S({amp_sum0_carry__2_i_1_n_0,amp_sum0_carry__2_i_2_n_0,amp_sum0_carry__2_i_3_n_0,amp_sum0_carry__2_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    amp_sum0_carry__2_i_1
       (.I0(p_0_in[30]),
        .I1(corr_amp_dbg[14]),
        .O(amp_sum0_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    amp_sum0_carry__2_i_2
       (.I0(p_0_in[29]),
        .I1(corr_amp_dbg[13]),
        .O(amp_sum0_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    amp_sum0_carry__2_i_3
       (.I0(p_0_in[28]),
        .I1(corr_amp_dbg[12]),
        .O(amp_sum0_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    amp_sum0_carry__2_i_4
       (.I0(p_0_in[27]),
        .I1(corr_amp_dbg[11]),
        .O(amp_sum0_carry__2_i_4_n_0));
  CARRY4 amp_sum0_carry__3
       (.CI(amp_sum0_carry__2_n_0),
        .CO({NLW_amp_sum0_carry__3_CO_UNCONNECTED[3],amp_sum0_carry__3_n_1,amp_sum0_carry__3_n_2,amp_sum0_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b1,1'b0,p_0_in[31]}),
        .O({amp_sum0_carry__3_n_4,amp_sum0_carry__3_n_5,amp_sum0_carry__3_n_6,amp_sum0_carry__3_n_7}),
        .S({1'b1,acc_a[33:32],amp_sum0_carry__3_i_1_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    amp_sum0_carry__3_i_1
       (.I0(p_0_in[31]),
        .I1(corr_amp_dbg[15]),
        .O(amp_sum0_carry__3_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    amp_sum0_carry_i_1
       (.I0(p_0_in[18]),
        .I1(corr_amp_dbg[2]),
        .O(amp_sum0_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    amp_sum0_carry_i_2
       (.I0(p_0_in[17]),
        .I1(corr_amp_dbg[1]),
        .O(amp_sum0_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    amp_sum0_carry_i_3
       (.I0(p_0_in[16]),
        .I1(corr_amp_dbg[0]),
        .O(amp_sum0_carry_i_3_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_sum_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_sum0_carry_n_6),
        .Q(amp_int[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_sum_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_sum0_carry_n_5),
        .Q(amp_int[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_sum_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_sum0_carry_n_4),
        .Q(amp_int[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_sum_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_sum0_carry__0_n_7),
        .Q(amp_int[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_sum_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_sum0_carry__0_n_6),
        .Q(amp_int[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_sum_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_sum0_carry__0_n_5),
        .Q(amp_int[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_sum_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_sum0_carry__0_n_4),
        .Q(amp_int[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_sum_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_sum0_carry__1_n_7),
        .Q(amp_int[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_sum_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_sum0_carry__1_n_6),
        .Q(amp_int[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_sum_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_sum0_carry__1_n_5),
        .Q(amp_int[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_sum_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_sum0_carry__1_n_4),
        .Q(amp_int[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_sum_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_sum0_carry__2_n_7),
        .Q(amp_int[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_sum_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_sum0_carry__2_n_6),
        .Q(amp_int[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_sum_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_sum0_carry__2_n_5),
        .Q(amp_int[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_sum_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_sum0_carry__2_n_4),
        .Q(amp_int[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_sum_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_sum0_carry__3_n_7),
        .Q(amp_int[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_sum_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_sum0_carry__3_n_6),
        .Q(amp_int[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_sum_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_sum0_carry__3_n_5),
        .Q(amp_int[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \amp_sum_reg[42] 
       (.C(clk),
        .CE(1'b1),
        .D(amp_sum0_carry__3_n_4),
        .Q(amp_int[26]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h8)) 
    beat_on_i_1
       (.I0(test_beat),
        .I1(update_count[12]),
        .O(beat_on0));
  FDRE #(
    .INIT(1'b0)) 
    beat_on_reg
       (.C(clk),
        .CE(1'b1),
        .D(beat_on0),
        .Q(phase_out1),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[0]),
        .Q(\ctrl_r_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[8]),
        .Q(shift_a[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[9]),
        .Q(shift_a[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[10]),
        .Q(shift_a[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[11]),
        .Q(shift_p[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[12]),
        .Q(shift_p[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[13]),
        .Q(shift_p[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[14]),
        .Q(shift_p[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[1]),
        .Q(phase_en),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[15]),
        .Q(shift_p[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[2]),
        .Q(clr),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[16]),
        .Q(sel0[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[17]),
        .Q(sel0[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[18]),
        .Q(sel0[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[19]),
        .Q(sel0[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[20]),
        .Q(sel0[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[21]),
        .Q(sel0[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[22]),
        .Q(sel0[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[39] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[23]),
        .Q(sel0[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[3]),
        .Q(phase_inv),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[40] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[24]),
        .Q(sel0[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[41] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[25]),
        .Q(sel0[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[42] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[26]),
        .Q(sel0[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[43] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[27]),
        .Q(sel0[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[44] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[28]),
        .Q(sel0[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[45] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[29]),
        .Q(sel0[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[46] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[30]),
        .Q(sel0[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[47] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[31]),
        .Q(sel0[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[4]),
        .Q(\ctrl_r_reg_n_0_[4] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[5]),
        .Q(test_beat),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[6]),
        .Q(shift_a[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ctrl_r_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(ctrl_cfg[7]),
        .Q(shift_a[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_amp_reg[0] 
       (.C(clk),
        .CE(new_meas),
        .D(e_amp_w[0]),
        .Q(e_amp[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_amp_reg[10] 
       (.C(clk),
        .CE(new_meas),
        .D(e_amp_w[10]),
        .Q(e_amp[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_amp_reg[11] 
       (.C(clk),
        .CE(new_meas),
        .D(e_amp_w[11]),
        .Q(e_amp[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_amp_reg[12] 
       (.C(clk),
        .CE(new_meas),
        .D(e_amp_w[12]),
        .Q(e_amp[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_amp_reg[13] 
       (.C(clk),
        .CE(new_meas),
        .D(e_amp_w[13]),
        .Q(e_amp[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_amp_reg[14] 
       (.C(clk),
        .CE(new_meas),
        .D(e_amp_w[14]),
        .Q(e_amp[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_amp_reg[15] 
       (.C(clk),
        .CE(new_meas),
        .D(e_amp_w[15]),
        .Q(e_amp[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_amp_reg[16] 
       (.C(clk),
        .CE(new_meas),
        .D(e_amp_w[16]),
        .Q(e_amp[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_amp_reg[17] 
       (.C(clk),
        .CE(new_meas),
        .D(e_amp_w[17]),
        .Q(e_amp[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_amp_reg[18] 
       (.C(clk),
        .CE(new_meas),
        .D(e_amp_w[18]),
        .Q(e_amp[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_amp_reg[19] 
       (.C(clk),
        .CE(new_meas),
        .D(e_amp_w[19]),
        .Q(e_amp[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_amp_reg[1] 
       (.C(clk),
        .CE(new_meas),
        .D(e_amp_w[1]),
        .Q(e_amp[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_amp_reg[20] 
       (.C(clk),
        .CE(new_meas),
        .D(e_amp_w[20]),
        .Q(e_amp[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_amp_reg[21] 
       (.C(clk),
        .CE(new_meas),
        .D(e_amp_w[21]),
        .Q(e_amp[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_amp_reg[22] 
       (.C(clk),
        .CE(new_meas),
        .D(e_amp_w[22]),
        .Q(e_amp[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_amp_reg[23] 
       (.C(clk),
        .CE(new_meas),
        .D(e_amp_w[23]),
        .Q(e_amp[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_amp_reg[24] 
       (.C(clk),
        .CE(new_meas),
        .D(e_amp_w[24]),
        .Q(e_amp[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_amp_reg[2] 
       (.C(clk),
        .CE(new_meas),
        .D(e_amp_w[2]),
        .Q(e_amp[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_amp_reg[3] 
       (.C(clk),
        .CE(new_meas),
        .D(e_amp_w[3]),
        .Q(e_amp[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_amp_reg[4] 
       (.C(clk),
        .CE(new_meas),
        .D(e_amp_w[4]),
        .Q(e_amp[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_amp_reg[5] 
       (.C(clk),
        .CE(new_meas),
        .D(e_amp_w[5]),
        .Q(e_amp[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_amp_reg[6] 
       (.C(clk),
        .CE(new_meas),
        .D(e_amp_w[6]),
        .Q(e_amp[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_amp_reg[7] 
       (.C(clk),
        .CE(new_meas),
        .D(e_amp_w[7]),
        .Q(e_amp[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_amp_reg[8] 
       (.C(clk),
        .CE(new_meas),
        .D(e_amp_w[8]),
        .Q(e_amp[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_amp_reg[9] 
       (.C(clk),
        .CE(new_meas),
        .D(e_amp_w[9]),
        .Q(e_amp[9]),
        .R(1'b0));
  CARRY4 e_amp_w_carry
       (.CI(1'b0),
        .CO({e_amp_w_carry_n_0,e_amp_w_carry_n_1,e_amp_w_carry_n_2,e_amp_w_carry_n_3}),
        .CYINIT(1'b1),
        .DI({\target_r_reg_n_0_[3] ,\target_r_reg_n_0_[2] ,\target_r_reg_n_0_[1] ,\target_r_reg_n_0_[0] }),
        .O(e_amp_w[3:0]),
        .S({e_amp_w_carry_i_1_n_0,e_amp_w_carry_i_2_n_0,e_amp_w_carry_i_3_n_0,e_amp_w_carry_i_4_n_0}));
  CARRY4 e_amp_w_carry__0
       (.CI(e_amp_w_carry_n_0),
        .CO({e_amp_w_carry__0_n_0,e_amp_w_carry__0_n_1,e_amp_w_carry__0_n_2,e_amp_w_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({\target_r_reg_n_0_[7] ,\target_r_reg_n_0_[6] ,\target_r_reg_n_0_[5] ,\target_r_reg_n_0_[4] }),
        .O(e_amp_w[7:4]),
        .S({e_amp_w_carry__0_i_1_n_0,e_amp_w_carry__0_i_2_n_0,e_amp_w_carry__0_i_3_n_0,e_amp_w_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    e_amp_w_carry__0_i_1
       (.I0(\target_r_reg_n_0_[7] ),
        .I1(\meas_reg_n_0_[7] ),
        .O(e_amp_w_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_amp_w_carry__0_i_2
       (.I0(\target_r_reg_n_0_[6] ),
        .I1(\meas_reg_n_0_[6] ),
        .O(e_amp_w_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_amp_w_carry__0_i_3
       (.I0(\target_r_reg_n_0_[5] ),
        .I1(\meas_reg_n_0_[5] ),
        .O(e_amp_w_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_amp_w_carry__0_i_4
       (.I0(\target_r_reg_n_0_[4] ),
        .I1(\meas_reg_n_0_[4] ),
        .O(e_amp_w_carry__0_i_4_n_0));
  CARRY4 e_amp_w_carry__1
       (.CI(e_amp_w_carry__0_n_0),
        .CO({e_amp_w_carry__1_n_0,e_amp_w_carry__1_n_1,e_amp_w_carry__1_n_2,e_amp_w_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({\target_r_reg_n_0_[11] ,\target_r_reg_n_0_[10] ,\target_r_reg_n_0_[9] ,\target_r_reg_n_0_[8] }),
        .O(e_amp_w[11:8]),
        .S({e_amp_w_carry__1_i_1_n_0,e_amp_w_carry__1_i_2_n_0,e_amp_w_carry__1_i_3_n_0,e_amp_w_carry__1_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    e_amp_w_carry__1_i_1
       (.I0(\target_r_reg_n_0_[11] ),
        .I1(\meas_reg_n_0_[11] ),
        .O(e_amp_w_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_amp_w_carry__1_i_2
       (.I0(\target_r_reg_n_0_[10] ),
        .I1(\meas_reg_n_0_[10] ),
        .O(e_amp_w_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_amp_w_carry__1_i_3
       (.I0(\target_r_reg_n_0_[9] ),
        .I1(\meas_reg_n_0_[9] ),
        .O(e_amp_w_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_amp_w_carry__1_i_4
       (.I0(\target_r_reg_n_0_[8] ),
        .I1(\meas_reg_n_0_[8] ),
        .O(e_amp_w_carry__1_i_4_n_0));
  CARRY4 e_amp_w_carry__2
       (.CI(e_amp_w_carry__1_n_0),
        .CO({e_amp_w_carry__2_n_0,e_amp_w_carry__2_n_1,e_amp_w_carry__2_n_2,e_amp_w_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({\target_r_reg_n_0_[15] ,\target_r_reg_n_0_[14] ,\target_r_reg_n_0_[13] ,\target_r_reg_n_0_[12] }),
        .O(e_amp_w[15:12]),
        .S({e_amp_w_carry__2_i_1_n_0,e_amp_w_carry__2_i_2_n_0,e_amp_w_carry__2_i_3_n_0,e_amp_w_carry__2_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    e_amp_w_carry__2_i_1
       (.I0(\target_r_reg_n_0_[15] ),
        .I1(\meas_reg_n_0_[15] ),
        .O(e_amp_w_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_amp_w_carry__2_i_2
       (.I0(\target_r_reg_n_0_[14] ),
        .I1(\meas_reg_n_0_[14] ),
        .O(e_amp_w_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_amp_w_carry__2_i_3
       (.I0(\target_r_reg_n_0_[13] ),
        .I1(\meas_reg_n_0_[13] ),
        .O(e_amp_w_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_amp_w_carry__2_i_4
       (.I0(\target_r_reg_n_0_[12] ),
        .I1(\meas_reg_n_0_[12] ),
        .O(e_amp_w_carry__2_i_4_n_0));
  CARRY4 e_amp_w_carry__3
       (.CI(e_amp_w_carry__2_n_0),
        .CO({e_amp_w_carry__3_n_0,e_amp_w_carry__3_n_1,e_amp_w_carry__3_n_2,e_amp_w_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({\target_r_reg_n_0_[19] ,\target_r_reg_n_0_[18] ,\target_r_reg_n_0_[17] ,\target_r_reg_n_0_[16] }),
        .O(e_amp_w[19:16]),
        .S({e_amp_w_carry__3_i_1_n_0,e_amp_w_carry__3_i_2_n_0,e_amp_w_carry__3_i_3_n_0,e_amp_w_carry__3_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    e_amp_w_carry__3_i_1
       (.I0(\target_r_reg_n_0_[19] ),
        .I1(\meas_reg_n_0_[19] ),
        .O(e_amp_w_carry__3_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_amp_w_carry__3_i_2
       (.I0(\target_r_reg_n_0_[18] ),
        .I1(\meas_reg_n_0_[18] ),
        .O(e_amp_w_carry__3_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_amp_w_carry__3_i_3
       (.I0(\target_r_reg_n_0_[17] ),
        .I1(\meas_reg_n_0_[17] ),
        .O(e_amp_w_carry__3_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_amp_w_carry__3_i_4
       (.I0(\target_r_reg_n_0_[16] ),
        .I1(\meas_reg_n_0_[16] ),
        .O(e_amp_w_carry__3_i_4_n_0));
  CARRY4 e_amp_w_carry__4
       (.CI(e_amp_w_carry__3_n_0),
        .CO({e_amp_w_carry__4_n_0,e_amp_w_carry__4_n_1,e_amp_w_carry__4_n_2,e_amp_w_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({\target_r_reg_n_0_[23] ,\target_r_reg_n_0_[22] ,\target_r_reg_n_0_[21] ,\target_r_reg_n_0_[20] }),
        .O(e_amp_w[23:20]),
        .S({e_amp_w_carry__4_i_1_n_0,e_amp_w_carry__4_i_2_n_0,e_amp_w_carry__4_i_3_n_0,e_amp_w_carry__4_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    e_amp_w_carry__4_i_1
       (.I0(\target_r_reg_n_0_[23] ),
        .I1(\meas_reg_n_0_[23] ),
        .O(e_amp_w_carry__4_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_amp_w_carry__4_i_2
       (.I0(\target_r_reg_n_0_[22] ),
        .I1(\meas_reg_n_0_[22] ),
        .O(e_amp_w_carry__4_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_amp_w_carry__4_i_3
       (.I0(\target_r_reg_n_0_[21] ),
        .I1(\meas_reg_n_0_[21] ),
        .O(e_amp_w_carry__4_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_amp_w_carry__4_i_4
       (.I0(\target_r_reg_n_0_[20] ),
        .I1(\meas_reg_n_0_[20] ),
        .O(e_amp_w_carry__4_i_4_n_0));
  CARRY4 e_amp_w_carry__5
       (.CI(e_amp_w_carry__4_n_0),
        .CO(NLW_e_amp_w_carry__5_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_e_amp_w_carry__5_O_UNCONNECTED[3:1],e_amp_w[24]}),
        .S({1'b0,1'b0,1'b0,1'b1}));
  LUT2 #(
    .INIT(4'h9)) 
    e_amp_w_carry_i_1
       (.I0(\target_r_reg_n_0_[3] ),
        .I1(\meas_reg_n_0_[3] ),
        .O(e_amp_w_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_amp_w_carry_i_2
       (.I0(\target_r_reg_n_0_[2] ),
        .I1(\meas_reg_n_0_[2] ),
        .O(e_amp_w_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_amp_w_carry_i_3
       (.I0(\target_r_reg_n_0_[1] ),
        .I1(\meas_reg_n_0_[1] ),
        .O(e_amp_w_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_amp_w_carry_i_4
       (.I0(\target_r_reg_n_0_[0] ),
        .I1(\meas_reg_n_0_[0] ),
        .O(e_amp_w_carry_i_4_n_0));
  LUT5 #(
    .INIT(32'h3C7D3C28)) 
    \e_ph[0]_i_1 
       (.I0(e_ph_w10_in),
        .I1(\meas_reg_n_0_[24] ),
        .I2(\target_r_reg_n_0_[24] ),
        .I3(e_ph_w2),
        .I4(e_ph_raw[0]),
        .O(e_ph_w[0]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \e_ph[10]_i_1 
       (.I0(e_ph_w0[10]),
        .I1(e_ph_w10_in),
        .I2(e_ph_w1[10]),
        .I3(e_ph_w2),
        .I4(e_ph_raw[10]),
        .O(e_ph_w[10]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \e_ph[11]_i_1 
       (.I0(e_ph_w0[11]),
        .I1(e_ph_w10_in),
        .I2(e_ph_w1[11]),
        .I3(e_ph_w2),
        .I4(e_ph_raw[11]),
        .O(e_ph_w[11]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \e_ph[12]_i_1 
       (.I0(e_ph_w0[12]),
        .I1(e_ph_w10_in),
        .I2(e_ph_w1[12]),
        .I3(e_ph_w2),
        .I4(e_ph_raw[12]),
        .O(e_ph_w[12]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \e_ph[13]_i_1 
       (.I0(e_ph_w0[13]),
        .I1(e_ph_w10_in),
        .I2(e_ph_w1[13]),
        .I3(e_ph_w2),
        .I4(e_ph_raw[13]),
        .O(e_ph_w[13]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \e_ph[14]_i_1 
       (.I0(e_ph_w0[14]),
        .I1(e_ph_w10_in),
        .I2(e_ph_w1[14]),
        .I3(e_ph_w2),
        .I4(e_ph_raw[14]),
        .O(e_ph_w[14]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \e_ph[15]_i_1 
       (.I0(e_ph_w0[15]),
        .I1(e_ph_w10_in),
        .I2(e_ph_w1[15]),
        .I3(e_ph_w2),
        .I4(e_ph_raw[15]),
        .O(e_ph_w[15]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \e_ph[16]_i_1 
       (.I0(e_ph_w0[16]),
        .I1(e_ph_w10_in),
        .I2(e_ph_w1[16]),
        .I3(e_ph_w2),
        .I4(e_ph_raw[16]),
        .O(e_ph_w[16]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \e_ph[17]_i_1 
       (.I0(e_ph_w0[17]),
        .I1(e_ph_w10_in),
        .I2(e_ph_w1[17]),
        .I3(e_ph_w2),
        .I4(e_ph_raw[17]),
        .O(e_ph_w[17]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \e_ph[18]_i_1 
       (.I0(e_ph_w0[18]),
        .I1(e_ph_w10_in),
        .I2(e_ph_w1[18]),
        .I3(e_ph_w2),
        .I4(e_ph_raw[18]),
        .O(e_ph_w[18]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \e_ph[19]_i_1 
       (.I0(e_ph_w0[19]),
        .I1(e_ph_w10_in),
        .I2(e_ph_w1[19]),
        .I3(e_ph_w2),
        .I4(e_ph_raw[19]),
        .O(e_ph_w[19]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \e_ph[1]_i_1 
       (.I0(e_ph_w0[1]),
        .I1(e_ph_w10_in),
        .I2(e_ph_w1[1]),
        .I3(e_ph_w2),
        .I4(e_ph_raw[1]),
        .O(e_ph_w[1]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \e_ph[20]_i_1 
       (.I0(e_ph_w0[20]),
        .I1(e_ph_w10_in),
        .I2(e_ph_w1[20]),
        .I3(e_ph_w2),
        .I4(e_ph_raw[20]),
        .O(e_ph_w[20]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \e_ph[21]_i_1 
       (.I0(e_ph_w0[21]),
        .I1(e_ph_w10_in),
        .I2(e_ph_w1[21]),
        .I3(e_ph_w2),
        .I4(e_ph_raw[21]),
        .O(e_ph_w[21]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \e_ph[22]_i_1 
       (.I0(e_ph_w0[22]),
        .I1(e_ph_w10_in),
        .I2(e_ph_w1[22]),
        .I3(e_ph_w2),
        .I4(e_ph_raw[22]),
        .O(e_ph_w[22]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \e_ph[23]_i_1 
       (.I0(e_ph_w0[23]),
        .I1(e_ph_w10_in),
        .I2(e_ph_w1[23]),
        .I3(e_ph_w2),
        .I4(e_ph_raw[23]),
        .O(e_ph_w[23]));
  LUT5 #(
    .INIT(32'hB888B8BB)) 
    \e_ph[24]_i_1 
       (.I0(e_ph_w0[24]),
        .I1(e_ph_w10_in),
        .I2(e_ph_w1[24]),
        .I3(e_ph_w2),
        .I4(i__carry__2_i_1_n_3),
        .O(e_ph_w[24]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \e_ph[2]_i_1 
       (.I0(e_ph_w0[2]),
        .I1(e_ph_w10_in),
        .I2(e_ph_w1[2]),
        .I3(e_ph_w2),
        .I4(e_ph_raw[2]),
        .O(e_ph_w[2]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \e_ph[3]_i_1 
       (.I0(e_ph_w0[3]),
        .I1(e_ph_w10_in),
        .I2(e_ph_w1[3]),
        .I3(e_ph_w2),
        .I4(e_ph_raw[3]),
        .O(e_ph_w[3]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \e_ph[4]_i_1 
       (.I0(e_ph_w0[4]),
        .I1(e_ph_w10_in),
        .I2(e_ph_w1[4]),
        .I3(e_ph_w2),
        .I4(e_ph_raw[4]),
        .O(e_ph_w[4]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \e_ph[5]_i_1 
       (.I0(e_ph_w0[5]),
        .I1(e_ph_w10_in),
        .I2(e_ph_w1[5]),
        .I3(e_ph_w2),
        .I4(e_ph_raw[5]),
        .O(e_ph_w[5]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \e_ph[6]_i_1 
       (.I0(e_ph_w0[6]),
        .I1(e_ph_w10_in),
        .I2(e_ph_w1[6]),
        .I3(e_ph_w2),
        .I4(e_ph_raw[6]),
        .O(e_ph_w[6]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \e_ph[7]_i_1 
       (.I0(e_ph_w0[7]),
        .I1(e_ph_w10_in),
        .I2(e_ph_w1[7]),
        .I3(e_ph_w2),
        .I4(e_ph_raw[7]),
        .O(e_ph_w[7]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \e_ph[8]_i_1 
       (.I0(e_ph_w0[8]),
        .I1(e_ph_w10_in),
        .I2(e_ph_w1[8]),
        .I3(e_ph_w2),
        .I4(e_ph_raw[8]),
        .O(e_ph_w[8]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \e_ph[9]_i_1 
       (.I0(e_ph_w0[9]),
        .I1(e_ph_w10_in),
        .I2(e_ph_w1[9]),
        .I3(e_ph_w2),
        .I4(e_ph_raw[9]),
        .O(e_ph_w[9]));
  CARRY4 e_ph_raw_carry
       (.CI(1'b0),
        .CO({e_ph_raw_carry_n_0,e_ph_raw_carry_n_1,e_ph_raw_carry_n_2,e_ph_raw_carry_n_3}),
        .CYINIT(1'b1),
        .DI({\target_r_reg_n_0_[27] ,\target_r_reg_n_0_[26] ,\target_r_reg_n_0_[25] ,\target_r_reg_n_0_[24] }),
        .O(e_ph_raw[3:0]),
        .S({e_ph_raw_carry_i_1_n_0,e_ph_raw_carry_i_2_n_0,e_ph_raw_carry_i_3_n_0,e_ph_raw_carry_i_4_n_0}));
  CARRY4 e_ph_raw_carry__0
       (.CI(e_ph_raw_carry_n_0),
        .CO({e_ph_raw_carry__0_n_0,e_ph_raw_carry__0_n_1,e_ph_raw_carry__0_n_2,e_ph_raw_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({\target_r_reg_n_0_[31] ,\target_r_reg_n_0_[30] ,\target_r_reg_n_0_[29] ,\target_r_reg_n_0_[28] }),
        .O(e_ph_raw[7:4]),
        .S({e_ph_raw_carry__0_i_1_n_0,e_ph_raw_carry__0_i_2_n_0,e_ph_raw_carry__0_i_3_n_0,e_ph_raw_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_raw_carry__0_i_1
       (.I0(\target_r_reg_n_0_[31] ),
        .I1(\meas_reg_n_0_[31] ),
        .O(e_ph_raw_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_raw_carry__0_i_2
       (.I0(\target_r_reg_n_0_[30] ),
        .I1(\meas_reg_n_0_[30] ),
        .O(e_ph_raw_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_raw_carry__0_i_3
       (.I0(\target_r_reg_n_0_[29] ),
        .I1(\meas_reg_n_0_[29] ),
        .O(e_ph_raw_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_raw_carry__0_i_4
       (.I0(\target_r_reg_n_0_[28] ),
        .I1(\meas_reg_n_0_[28] ),
        .O(e_ph_raw_carry__0_i_4_n_0));
  CARRY4 e_ph_raw_carry__1
       (.CI(e_ph_raw_carry__0_n_0),
        .CO({e_ph_raw_carry__1_n_0,e_ph_raw_carry__1_n_1,e_ph_raw_carry__1_n_2,e_ph_raw_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({\target_r_reg_n_0_[35] ,\target_r_reg_n_0_[34] ,\target_r_reg_n_0_[33] ,\target_r_reg_n_0_[32] }),
        .O(e_ph_raw[11:8]),
        .S({e_ph_raw_carry__1_i_1_n_0,e_ph_raw_carry__1_i_2_n_0,e_ph_raw_carry__1_i_3_n_0,e_ph_raw_carry__1_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_raw_carry__1_i_1
       (.I0(\target_r_reg_n_0_[35] ),
        .I1(\meas_reg_n_0_[35] ),
        .O(e_ph_raw_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_raw_carry__1_i_2
       (.I0(\target_r_reg_n_0_[34] ),
        .I1(\meas_reg_n_0_[34] ),
        .O(e_ph_raw_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_raw_carry__1_i_3
       (.I0(\target_r_reg_n_0_[33] ),
        .I1(\meas_reg_n_0_[33] ),
        .O(e_ph_raw_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_raw_carry__1_i_4
       (.I0(\target_r_reg_n_0_[32] ),
        .I1(\meas_reg_n_0_[32] ),
        .O(e_ph_raw_carry__1_i_4_n_0));
  CARRY4 e_ph_raw_carry__2
       (.CI(e_ph_raw_carry__1_n_0),
        .CO({e_ph_raw_carry__2_n_0,e_ph_raw_carry__2_n_1,e_ph_raw_carry__2_n_2,e_ph_raw_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({\target_r_reg_n_0_[39] ,\target_r_reg_n_0_[38] ,\target_r_reg_n_0_[37] ,\target_r_reg_n_0_[36] }),
        .O(e_ph_raw[15:12]),
        .S({e_ph_raw_carry__2_i_1_n_0,e_ph_raw_carry__2_i_2_n_0,e_ph_raw_carry__2_i_3_n_0,e_ph_raw_carry__2_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_raw_carry__2_i_1
       (.I0(\target_r_reg_n_0_[39] ),
        .I1(\meas_reg_n_0_[39] ),
        .O(e_ph_raw_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_raw_carry__2_i_2
       (.I0(\target_r_reg_n_0_[38] ),
        .I1(\meas_reg_n_0_[38] ),
        .O(e_ph_raw_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_raw_carry__2_i_3
       (.I0(\target_r_reg_n_0_[37] ),
        .I1(\meas_reg_n_0_[37] ),
        .O(e_ph_raw_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_raw_carry__2_i_4
       (.I0(\target_r_reg_n_0_[36] ),
        .I1(\meas_reg_n_0_[36] ),
        .O(e_ph_raw_carry__2_i_4_n_0));
  CARRY4 e_ph_raw_carry__3
       (.CI(e_ph_raw_carry__2_n_0),
        .CO({e_ph_raw_carry__3_n_0,e_ph_raw_carry__3_n_1,e_ph_raw_carry__3_n_2,e_ph_raw_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({\target_r_reg_n_0_[43] ,\target_r_reg_n_0_[42] ,\target_r_reg_n_0_[41] ,\target_r_reg_n_0_[40] }),
        .O(e_ph_raw[19:16]),
        .S({e_ph_raw_carry__3_i_1_n_0,e_ph_raw_carry__3_i_2_n_0,e_ph_raw_carry__3_i_3_n_0,e_ph_raw_carry__3_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_raw_carry__3_i_1
       (.I0(\target_r_reg_n_0_[43] ),
        .I1(\meas_reg_n_0_[43] ),
        .O(e_ph_raw_carry__3_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_raw_carry__3_i_2
       (.I0(\target_r_reg_n_0_[42] ),
        .I1(\meas_reg_n_0_[42] ),
        .O(e_ph_raw_carry__3_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_raw_carry__3_i_3
       (.I0(\target_r_reg_n_0_[41] ),
        .I1(\meas_reg_n_0_[41] ),
        .O(e_ph_raw_carry__3_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_raw_carry__3_i_4
       (.I0(\target_r_reg_n_0_[40] ),
        .I1(\meas_reg_n_0_[40] ),
        .O(e_ph_raw_carry__3_i_4_n_0));
  CARRY4 e_ph_raw_carry__4
       (.CI(e_ph_raw_carry__3_n_0),
        .CO({e_ph_raw_carry__4_n_0,e_ph_raw_carry__4_n_1,e_ph_raw_carry__4_n_2,e_ph_raw_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({\meas_reg_n_0_[47] ,\target_r_reg_n_0_[46] ,\target_r_reg_n_0_[45] ,\target_r_reg_n_0_[44] }),
        .O(e_ph_raw[23:20]),
        .S({e_ph_raw_carry__4_i_1_n_0,e_ph_raw_carry__4_i_2_n_0,e_ph_raw_carry__4_i_3_n_0,e_ph_raw_carry__4_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_raw_carry__4_i_1
       (.I0(p_1_in0),
        .I1(\meas_reg_n_0_[47] ),
        .O(e_ph_raw_carry__4_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_raw_carry__4_i_2
       (.I0(\target_r_reg_n_0_[46] ),
        .I1(\meas_reg_n_0_[46] ),
        .O(e_ph_raw_carry__4_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_raw_carry__4_i_3
       (.I0(\target_r_reg_n_0_[45] ),
        .I1(\meas_reg_n_0_[45] ),
        .O(e_ph_raw_carry__4_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_raw_carry__4_i_4
       (.I0(\target_r_reg_n_0_[44] ),
        .I1(\meas_reg_n_0_[44] ),
        .O(e_ph_raw_carry__4_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_raw_carry_i_1
       (.I0(\target_r_reg_n_0_[27] ),
        .I1(\meas_reg_n_0_[27] ),
        .O(e_ph_raw_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_raw_carry_i_2
       (.I0(\target_r_reg_n_0_[26] ),
        .I1(\meas_reg_n_0_[26] ),
        .O(e_ph_raw_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_raw_carry_i_3
       (.I0(\target_r_reg_n_0_[25] ),
        .I1(\meas_reg_n_0_[25] ),
        .O(e_ph_raw_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_raw_carry_i_4
       (.I0(\target_r_reg_n_0_[24] ),
        .I1(\meas_reg_n_0_[24] ),
        .O(e_ph_raw_carry_i_4_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \e_ph_reg[0] 
       (.C(clk),
        .CE(new_meas),
        .D(e_ph_w[0]),
        .Q(e_ph[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_ph_reg[10] 
       (.C(clk),
        .CE(new_meas),
        .D(e_ph_w[10]),
        .Q(e_ph[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_ph_reg[11] 
       (.C(clk),
        .CE(new_meas),
        .D(e_ph_w[11]),
        .Q(e_ph[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_ph_reg[12] 
       (.C(clk),
        .CE(new_meas),
        .D(e_ph_w[12]),
        .Q(e_ph[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_ph_reg[13] 
       (.C(clk),
        .CE(new_meas),
        .D(e_ph_w[13]),
        .Q(e_ph[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_ph_reg[14] 
       (.C(clk),
        .CE(new_meas),
        .D(e_ph_w[14]),
        .Q(e_ph[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_ph_reg[15] 
       (.C(clk),
        .CE(new_meas),
        .D(e_ph_w[15]),
        .Q(e_ph[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_ph_reg[16] 
       (.C(clk),
        .CE(new_meas),
        .D(e_ph_w[16]),
        .Q(e_ph[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_ph_reg[17] 
       (.C(clk),
        .CE(new_meas),
        .D(e_ph_w[17]),
        .Q(e_ph[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_ph_reg[18] 
       (.C(clk),
        .CE(new_meas),
        .D(e_ph_w[18]),
        .Q(e_ph[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_ph_reg[19] 
       (.C(clk),
        .CE(new_meas),
        .D(e_ph_w[19]),
        .Q(e_ph[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_ph_reg[1] 
       (.C(clk),
        .CE(new_meas),
        .D(e_ph_w[1]),
        .Q(e_ph[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_ph_reg[20] 
       (.C(clk),
        .CE(new_meas),
        .D(e_ph_w[20]),
        .Q(e_ph[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_ph_reg[21] 
       (.C(clk),
        .CE(new_meas),
        .D(e_ph_w[21]),
        .Q(e_ph[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_ph_reg[22] 
       (.C(clk),
        .CE(new_meas),
        .D(e_ph_w[22]),
        .Q(e_ph[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_ph_reg[23] 
       (.C(clk),
        .CE(new_meas),
        .D(e_ph_w[23]),
        .Q(e_ph[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_ph_reg[24] 
       (.C(clk),
        .CE(new_meas),
        .D(e_ph_w[24]),
        .Q(e_ph[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_ph_reg[2] 
       (.C(clk),
        .CE(new_meas),
        .D(e_ph_w[2]),
        .Q(e_ph[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_ph_reg[3] 
       (.C(clk),
        .CE(new_meas),
        .D(e_ph_w[3]),
        .Q(e_ph[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_ph_reg[4] 
       (.C(clk),
        .CE(new_meas),
        .D(e_ph_w[4]),
        .Q(e_ph[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_ph_reg[5] 
       (.C(clk),
        .CE(new_meas),
        .D(e_ph_w[5]),
        .Q(e_ph[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_ph_reg[6] 
       (.C(clk),
        .CE(new_meas),
        .D(e_ph_w[6]),
        .Q(e_ph[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_ph_reg[7] 
       (.C(clk),
        .CE(new_meas),
        .D(e_ph_w[7]),
        .Q(e_ph[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_ph_reg[8] 
       (.C(clk),
        .CE(new_meas),
        .D(e_ph_w[8]),
        .Q(e_ph[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \e_ph_reg[9] 
       (.C(clk),
        .CE(new_meas),
        .D(e_ph_w[9]),
        .Q(e_ph[9]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 e_ph_w0_carry
       (.CI(1'b0),
        .CO({e_ph_w0_carry_n_0,e_ph_w0_carry_n_1,e_ph_w0_carry_n_2,e_ph_w0_carry_n_3}),
        .CYINIT(1'b1),
        .DI({\target_r_reg_n_0_[27] ,\target_r_reg_n_0_[26] ,\target_r_reg_n_0_[25] ,\target_r_reg_n_0_[24] }),
        .O({e_ph_w0[3:1],NLW_e_ph_w0_carry_O_UNCONNECTED[0]}),
        .S({e_ph_w0_carry_i_1_n_0,e_ph_w0_carry_i_2_n_0,e_ph_w0_carry_i_3_n_0,e_ph_w0_carry_i_4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 e_ph_w0_carry__0
       (.CI(e_ph_w0_carry_n_0),
        .CO({e_ph_w0_carry__0_n_0,e_ph_w0_carry__0_n_1,e_ph_w0_carry__0_n_2,e_ph_w0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({\target_r_reg_n_0_[31] ,\target_r_reg_n_0_[30] ,\target_r_reg_n_0_[29] ,\target_r_reg_n_0_[28] }),
        .O(e_ph_w0[7:4]),
        .S({e_ph_w0_carry__0_i_1_n_0,e_ph_w0_carry__0_i_2_n_0,e_ph_w0_carry__0_i_3_n_0,e_ph_w0_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w0_carry__0_i_1
       (.I0(\target_r_reg_n_0_[31] ),
        .I1(\meas_reg_n_0_[31] ),
        .O(e_ph_w0_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w0_carry__0_i_2
       (.I0(\target_r_reg_n_0_[30] ),
        .I1(\meas_reg_n_0_[30] ),
        .O(e_ph_w0_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w0_carry__0_i_3
       (.I0(\target_r_reg_n_0_[29] ),
        .I1(\meas_reg_n_0_[29] ),
        .O(e_ph_w0_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w0_carry__0_i_4
       (.I0(\target_r_reg_n_0_[28] ),
        .I1(\meas_reg_n_0_[28] ),
        .O(e_ph_w0_carry__0_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 e_ph_w0_carry__1
       (.CI(e_ph_w0_carry__0_n_0),
        .CO({e_ph_w0_carry__1_n_0,e_ph_w0_carry__1_n_1,e_ph_w0_carry__1_n_2,e_ph_w0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({\target_r_reg_n_0_[35] ,\target_r_reg_n_0_[34] ,\target_r_reg_n_0_[33] ,\target_r_reg_n_0_[32] }),
        .O(e_ph_w0[11:8]),
        .S({e_ph_w0_carry__1_i_1_n_0,e_ph_w0_carry__1_i_2_n_0,e_ph_w0_carry__1_i_3_n_0,e_ph_w0_carry__1_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w0_carry__1_i_1
       (.I0(\target_r_reg_n_0_[35] ),
        .I1(\meas_reg_n_0_[35] ),
        .O(e_ph_w0_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w0_carry__1_i_2
       (.I0(\target_r_reg_n_0_[34] ),
        .I1(\meas_reg_n_0_[34] ),
        .O(e_ph_w0_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w0_carry__1_i_3
       (.I0(\target_r_reg_n_0_[33] ),
        .I1(\meas_reg_n_0_[33] ),
        .O(e_ph_w0_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w0_carry__1_i_4
       (.I0(\target_r_reg_n_0_[32] ),
        .I1(\meas_reg_n_0_[32] ),
        .O(e_ph_w0_carry__1_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 e_ph_w0_carry__2
       (.CI(e_ph_w0_carry__1_n_0),
        .CO({e_ph_w0_carry__2_n_0,e_ph_w0_carry__2_n_1,e_ph_w0_carry__2_n_2,e_ph_w0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({\target_r_reg_n_0_[39] ,\target_r_reg_n_0_[38] ,\target_r_reg_n_0_[37] ,\target_r_reg_n_0_[36] }),
        .O(e_ph_w0[15:12]),
        .S({e_ph_w0_carry__2_i_1_n_0,e_ph_w0_carry__2_i_2_n_0,e_ph_w0_carry__2_i_3_n_0,e_ph_w0_carry__2_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w0_carry__2_i_1
       (.I0(\target_r_reg_n_0_[39] ),
        .I1(\meas_reg_n_0_[39] ),
        .O(e_ph_w0_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w0_carry__2_i_2
       (.I0(\target_r_reg_n_0_[38] ),
        .I1(\meas_reg_n_0_[38] ),
        .O(e_ph_w0_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w0_carry__2_i_3
       (.I0(\target_r_reg_n_0_[37] ),
        .I1(\meas_reg_n_0_[37] ),
        .O(e_ph_w0_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w0_carry__2_i_4
       (.I0(\target_r_reg_n_0_[36] ),
        .I1(\meas_reg_n_0_[36] ),
        .O(e_ph_w0_carry__2_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 e_ph_w0_carry__3
       (.CI(e_ph_w0_carry__2_n_0),
        .CO({e_ph_w0_carry__3_n_0,e_ph_w0_carry__3_n_1,e_ph_w0_carry__3_n_2,e_ph_w0_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({\target_r_reg_n_0_[43] ,\target_r_reg_n_0_[42] ,\target_r_reg_n_0_[41] ,\target_r_reg_n_0_[40] }),
        .O(e_ph_w0[19:16]),
        .S({e_ph_w0_carry__3_i_1_n_0,e_ph_w0_carry__3_i_2_n_0,e_ph_w0_carry__3_i_3_n_0,e_ph_w0_carry__3_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w0_carry__3_i_1
       (.I0(\target_r_reg_n_0_[43] ),
        .I1(\meas_reg_n_0_[43] ),
        .O(e_ph_w0_carry__3_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w0_carry__3_i_2
       (.I0(\target_r_reg_n_0_[42] ),
        .I1(\meas_reg_n_0_[42] ),
        .O(e_ph_w0_carry__3_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w0_carry__3_i_3
       (.I0(\target_r_reg_n_0_[41] ),
        .I1(\meas_reg_n_0_[41] ),
        .O(e_ph_w0_carry__3_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w0_carry__3_i_4
       (.I0(\target_r_reg_n_0_[40] ),
        .I1(\meas_reg_n_0_[40] ),
        .O(e_ph_w0_carry__3_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 e_ph_w0_carry__4
       (.CI(e_ph_w0_carry__3_n_0),
        .CO({e_ph_w0_carry__4_n_0,e_ph_w0_carry__4_n_1,e_ph_w0_carry__4_n_2,e_ph_w0_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({e_ph_w0_carry__4_i_1_n_0,\meas_reg_n_0_[46] ,\target_r_reg_n_0_[45] ,\target_r_reg_n_0_[44] }),
        .O(e_ph_w0[23:20]),
        .S({e_ph_w0_carry__4_i_2_n_0,e_ph_w0_carry__4_i_3_n_0,e_ph_w0_carry__4_i_4_n_0,e_ph_w0_carry__4_i_5_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    e_ph_w0_carry__4_i_1
       (.I0(\meas_reg_n_0_[47] ),
        .I1(p_1_in0),
        .O(e_ph_w0_carry__4_i_1_n_0));
  LUT3 #(
    .INIT(8'h69)) 
    e_ph_w0_carry__4_i_2
       (.I0(p_1_in0),
        .I1(\meas_reg_n_0_[47] ),
        .I2(\meas_reg_n_0_[46] ),
        .O(e_ph_w0_carry__4_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    e_ph_w0_carry__4_i_3
       (.I0(\meas_reg_n_0_[46] ),
        .I1(\target_r_reg_n_0_[46] ),
        .O(e_ph_w0_carry__4_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w0_carry__4_i_4
       (.I0(\target_r_reg_n_0_[45] ),
        .I1(\meas_reg_n_0_[45] ),
        .O(e_ph_w0_carry__4_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w0_carry__4_i_5
       (.I0(\target_r_reg_n_0_[44] ),
        .I1(\meas_reg_n_0_[44] ),
        .O(e_ph_w0_carry__4_i_5_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 e_ph_w0_carry__5
       (.CI(e_ph_w0_carry__4_n_0),
        .CO(NLW_e_ph_w0_carry__5_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_e_ph_w0_carry__5_O_UNCONNECTED[3:1],e_ph_w0[24]}),
        .S({1'b0,1'b0,1'b0,e_ph_w0_carry__5_i_1_n_0}));
  LUT2 #(
    .INIT(4'hB)) 
    e_ph_w0_carry__5_i_1
       (.I0(\meas_reg_n_0_[47] ),
        .I1(p_1_in0),
        .O(e_ph_w0_carry__5_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w0_carry_i_1
       (.I0(\target_r_reg_n_0_[27] ),
        .I1(\meas_reg_n_0_[27] ),
        .O(e_ph_w0_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w0_carry_i_2
       (.I0(\target_r_reg_n_0_[26] ),
        .I1(\meas_reg_n_0_[26] ),
        .O(e_ph_w0_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w0_carry_i_3
       (.I0(\target_r_reg_n_0_[25] ),
        .I1(\meas_reg_n_0_[25] ),
        .O(e_ph_w0_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w0_carry_i_4
       (.I0(\target_r_reg_n_0_[24] ),
        .I1(\meas_reg_n_0_[24] ),
        .O(e_ph_w0_carry_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 e_ph_w1_carry
       (.CI(1'b0),
        .CO({e_ph_w1_carry_n_0,e_ph_w1_carry_n_1,e_ph_w1_carry_n_2,e_ph_w1_carry_n_3}),
        .CYINIT(1'b1),
        .DI({\target_r_reg_n_0_[27] ,\target_r_reg_n_0_[26] ,\target_r_reg_n_0_[25] ,\target_r_reg_n_0_[24] }),
        .O({e_ph_w1[3:1],NLW_e_ph_w1_carry_O_UNCONNECTED[0]}),
        .S({e_ph_w1_carry_i_1_n_0,e_ph_w1_carry_i_2_n_0,e_ph_w1_carry_i_3_n_0,e_ph_w1_carry_i_4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 e_ph_w1_carry__0
       (.CI(e_ph_w1_carry_n_0),
        .CO({e_ph_w1_carry__0_n_0,e_ph_w1_carry__0_n_1,e_ph_w1_carry__0_n_2,e_ph_w1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({\target_r_reg_n_0_[31] ,\target_r_reg_n_0_[30] ,\target_r_reg_n_0_[29] ,\target_r_reg_n_0_[28] }),
        .O(e_ph_w1[7:4]),
        .S({e_ph_w1_carry__0_i_1_n_0,e_ph_w1_carry__0_i_2_n_0,e_ph_w1_carry__0_i_3_n_0,e_ph_w1_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w1_carry__0_i_1
       (.I0(\target_r_reg_n_0_[31] ),
        .I1(\meas_reg_n_0_[31] ),
        .O(e_ph_w1_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w1_carry__0_i_2
       (.I0(\target_r_reg_n_0_[30] ),
        .I1(\meas_reg_n_0_[30] ),
        .O(e_ph_w1_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w1_carry__0_i_3
       (.I0(\target_r_reg_n_0_[29] ),
        .I1(\meas_reg_n_0_[29] ),
        .O(e_ph_w1_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w1_carry__0_i_4
       (.I0(\target_r_reg_n_0_[28] ),
        .I1(\meas_reg_n_0_[28] ),
        .O(e_ph_w1_carry__0_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 e_ph_w1_carry__1
       (.CI(e_ph_w1_carry__0_n_0),
        .CO({e_ph_w1_carry__1_n_0,e_ph_w1_carry__1_n_1,e_ph_w1_carry__1_n_2,e_ph_w1_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({\target_r_reg_n_0_[35] ,\target_r_reg_n_0_[34] ,\target_r_reg_n_0_[33] ,\target_r_reg_n_0_[32] }),
        .O(e_ph_w1[11:8]),
        .S({e_ph_w1_carry__1_i_1_n_0,e_ph_w1_carry__1_i_2_n_0,e_ph_w1_carry__1_i_3_n_0,e_ph_w1_carry__1_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w1_carry__1_i_1
       (.I0(\target_r_reg_n_0_[35] ),
        .I1(\meas_reg_n_0_[35] ),
        .O(e_ph_w1_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w1_carry__1_i_2
       (.I0(\target_r_reg_n_0_[34] ),
        .I1(\meas_reg_n_0_[34] ),
        .O(e_ph_w1_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w1_carry__1_i_3
       (.I0(\target_r_reg_n_0_[33] ),
        .I1(\meas_reg_n_0_[33] ),
        .O(e_ph_w1_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w1_carry__1_i_4
       (.I0(\target_r_reg_n_0_[32] ),
        .I1(\meas_reg_n_0_[32] ),
        .O(e_ph_w1_carry__1_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 e_ph_w1_carry__2
       (.CI(e_ph_w1_carry__1_n_0),
        .CO({e_ph_w1_carry__2_n_0,e_ph_w1_carry__2_n_1,e_ph_w1_carry__2_n_2,e_ph_w1_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({\target_r_reg_n_0_[39] ,\target_r_reg_n_0_[38] ,\target_r_reg_n_0_[37] ,\target_r_reg_n_0_[36] }),
        .O(e_ph_w1[15:12]),
        .S({e_ph_w1_carry__2_i_1_n_0,e_ph_w1_carry__2_i_2_n_0,e_ph_w1_carry__2_i_3_n_0,e_ph_w1_carry__2_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w1_carry__2_i_1
       (.I0(\target_r_reg_n_0_[39] ),
        .I1(\meas_reg_n_0_[39] ),
        .O(e_ph_w1_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w1_carry__2_i_2
       (.I0(\target_r_reg_n_0_[38] ),
        .I1(\meas_reg_n_0_[38] ),
        .O(e_ph_w1_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w1_carry__2_i_3
       (.I0(\target_r_reg_n_0_[37] ),
        .I1(\meas_reg_n_0_[37] ),
        .O(e_ph_w1_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w1_carry__2_i_4
       (.I0(\target_r_reg_n_0_[36] ),
        .I1(\meas_reg_n_0_[36] ),
        .O(e_ph_w1_carry__2_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 e_ph_w1_carry__3
       (.CI(e_ph_w1_carry__2_n_0),
        .CO({e_ph_w1_carry__3_n_0,e_ph_w1_carry__3_n_1,e_ph_w1_carry__3_n_2,e_ph_w1_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({\target_r_reg_n_0_[43] ,\target_r_reg_n_0_[42] ,\target_r_reg_n_0_[41] ,\target_r_reg_n_0_[40] }),
        .O(e_ph_w1[19:16]),
        .S({e_ph_w1_carry__3_i_1_n_0,e_ph_w1_carry__3_i_2_n_0,e_ph_w1_carry__3_i_3_n_0,e_ph_w1_carry__3_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w1_carry__3_i_1
       (.I0(\target_r_reg_n_0_[43] ),
        .I1(\meas_reg_n_0_[43] ),
        .O(e_ph_w1_carry__3_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w1_carry__3_i_2
       (.I0(\target_r_reg_n_0_[42] ),
        .I1(\meas_reg_n_0_[42] ),
        .O(e_ph_w1_carry__3_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w1_carry__3_i_3
       (.I0(\target_r_reg_n_0_[41] ),
        .I1(\meas_reg_n_0_[41] ),
        .O(e_ph_w1_carry__3_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w1_carry__3_i_4
       (.I0(\target_r_reg_n_0_[40] ),
        .I1(\meas_reg_n_0_[40] ),
        .O(e_ph_w1_carry__3_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 e_ph_w1_carry__4
       (.CI(e_ph_w1_carry__3_n_0),
        .CO({e_ph_w1_carry__4_n_0,e_ph_w1_carry__4_n_1,e_ph_w1_carry__4_n_2,e_ph_w1_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({e_ph_w1_carry__4_i_1_n_0,\meas_reg_n_0_[46] ,\target_r_reg_n_0_[45] ,\target_r_reg_n_0_[44] }),
        .O(e_ph_w1[23:20]),
        .S({e_ph_w1_carry__4_i_2_n_0,e_ph_w1_carry__4_i_3_n_0,e_ph_w1_carry__4_i_4_n_0,e_ph_w1_carry__4_i_5_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    e_ph_w1_carry__4_i_1
       (.I0(\meas_reg_n_0_[46] ),
        .O(e_ph_w1_carry__4_i_1_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    e_ph_w1_carry__4_i_2
       (.I0(\meas_reg_n_0_[46] ),
        .I1(\meas_reg_n_0_[47] ),
        .I2(p_1_in0),
        .O(e_ph_w1_carry__4_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    e_ph_w1_carry__4_i_3
       (.I0(\meas_reg_n_0_[46] ),
        .I1(\target_r_reg_n_0_[46] ),
        .O(e_ph_w1_carry__4_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w1_carry__4_i_4
       (.I0(\target_r_reg_n_0_[45] ),
        .I1(\meas_reg_n_0_[45] ),
        .O(e_ph_w1_carry__4_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w1_carry__4_i_5
       (.I0(\target_r_reg_n_0_[44] ),
        .I1(\meas_reg_n_0_[44] ),
        .O(e_ph_w1_carry__4_i_5_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 e_ph_w1_carry__5
       (.CI(e_ph_w1_carry__4_n_0),
        .CO(NLW_e_ph_w1_carry__5_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_e_ph_w1_carry__5_O_UNCONNECTED[3:1],e_ph_w1[24]}),
        .S({1'b0,1'b0,1'b0,e_ph_w1_carry__5_i_1_n_0}));
  LUT2 #(
    .INIT(4'hB)) 
    e_ph_w1_carry__5_i_1
       (.I0(p_1_in0),
        .I1(\meas_reg_n_0_[47] ),
        .O(e_ph_w1_carry__5_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w1_carry_i_1
       (.I0(\target_r_reg_n_0_[27] ),
        .I1(\meas_reg_n_0_[27] ),
        .O(e_ph_w1_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w1_carry_i_2
       (.I0(\target_r_reg_n_0_[26] ),
        .I1(\meas_reg_n_0_[26] ),
        .O(e_ph_w1_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w1_carry_i_3
       (.I0(\target_r_reg_n_0_[25] ),
        .I1(\meas_reg_n_0_[25] ),
        .O(e_ph_w1_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    e_ph_w1_carry_i_4
       (.I0(\target_r_reg_n_0_[24] ),
        .I1(\meas_reg_n_0_[24] ),
        .O(e_ph_w1_carry_i_4_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \e_ph_w1_inferred__0/i__carry 
       (.CI(1'b0),
        .CO({\e_ph_w1_inferred__0/i__carry_n_0 ,\e_ph_w1_inferred__0/i__carry_n_1 ,\e_ph_w1_inferred__0/i__carry_n_2 ,\e_ph_w1_inferred__0/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry_i_1_n_0,i__carry_i_2_n_0,i__carry_i_3_n_0,i__carry_i_4_n_0}),
        .O(\NLW_e_ph_w1_inferred__0/i__carry_O_UNCONNECTED [3:0]),
        .S({i__carry_i_5_n_0,i__carry_i_6_n_0,i__carry_i_7_n_0,i__carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \e_ph_w1_inferred__0/i__carry__0 
       (.CI(\e_ph_w1_inferred__0/i__carry_n_0 ),
        .CO({\e_ph_w1_inferred__0/i__carry__0_n_0 ,\e_ph_w1_inferred__0/i__carry__0_n_1 ,\e_ph_w1_inferred__0/i__carry__0_n_2 ,\e_ph_w1_inferred__0/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry__0_i_1_n_0,i__carry__0_i_2_n_0,i__carry__0_i_3_n_0,i__carry__0_i_4_n_0}),
        .O(\NLW_e_ph_w1_inferred__0/i__carry__0_O_UNCONNECTED [3:0]),
        .S({i__carry__0_i_5_n_0,i__carry__0_i_6_n_0,i__carry__0_i_7_n_0,i__carry__0_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \e_ph_w1_inferred__0/i__carry__1 
       (.CI(\e_ph_w1_inferred__0/i__carry__0_n_0 ),
        .CO({\e_ph_w1_inferred__0/i__carry__1_n_0 ,\e_ph_w1_inferred__0/i__carry__1_n_1 ,\e_ph_w1_inferred__0/i__carry__1_n_2 ,\e_ph_w1_inferred__0/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry__1_i_1_n_0,i__carry__1_i_2_n_0,i__carry__1_i_3_n_0,i__carry__1_i_4_n_0}),
        .O(\NLW_e_ph_w1_inferred__0/i__carry__1_O_UNCONNECTED [3:0]),
        .S({i__carry__1_i_5_n_0,i__carry__1_i_6_n_0,i__carry__1_i_7_n_0,i__carry__1_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \e_ph_w1_inferred__0/i__carry__2 
       (.CI(\e_ph_w1_inferred__0/i__carry__1_n_0 ),
        .CO({\NLW_e_ph_w1_inferred__0/i__carry__2_CO_UNCONNECTED [3:1],e_ph_w10_in}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\NLW_e_ph_w1_inferred__0/i__carry__2_O_UNCONNECTED [3:0]),
        .S({1'b0,1'b0,1'b0,i__carry__2_i_1_n_3}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 e_ph_w2_carry
       (.CI(1'b0),
        .CO({NLW_e_ph_w2_carry_CO_UNCONNECTED[3],e_ph_w2,e_ph_w2_carry_n_2,e_ph_w2_carry_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,e_ph_w2_carry_i_1_n_0,e_ph_w2_carry_i_2_n_0}),
        .O(NLW_e_ph_w2_carry_O_UNCONNECTED[3:0]),
        .S({1'b0,e_ph_raw[24],e_ph_w2_carry_i_4_n_0,e_ph_w2_carry_i_5_n_0}));
  LUT2 #(
    .INIT(4'h7)) 
    e_ph_w2_carry_i_1
       (.I0(e_ph_raw[22]),
        .I1(e_ph_raw[23]),
        .O(e_ph_w2_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    e_ph_w2_carry_i_2
       (.I0(e_ph_raw[21]),
        .O(e_ph_w2_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    e_ph_w2_carry_i_3
       (.I0(i__carry__2_i_1_n_3),
        .O(e_ph_raw[24]));
  LUT2 #(
    .INIT(4'h8)) 
    e_ph_w2_carry_i_4
       (.I0(e_ph_raw[22]),
        .I1(e_ph_raw[23]),
        .O(e_ph_w2_carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    e_ph_w2_carry_i_5
       (.I0(e_ph_raw[21]),
        .I1(e_ph_raw[20]),
        .O(e_ph_w2_carry_i_5_n_0));
  CARRY4 hi_lim0_carry
       (.CI(1'b0),
        .CO({hi_lim0_carry_n_0,hi_lim0_carry_n_1,hi_lim0_carry_n_2,hi_lim0_carry_n_3}),
        .CYINIT(1'b0),
        .DI({hi_lim0_carry_i_1_n_0,hi_lim0_carry_i_2_n_0,hi_lim0_carry_i_3_n_0,1'b0}),
        .O(hi_lim0[19:16]),
        .S({hi_lim0_carry_i_4_n_0,hi_lim0_carry_i_5_n_0,hi_lim0_carry_i_6_n_0,hi_lim0_carry_i_7_n_0}));
  CARRY4 hi_lim0_carry__0
       (.CI(hi_lim0_carry_n_0),
        .CO({hi_lim0_carry__0_n_0,hi_lim0_carry__0_n_1,hi_lim0_carry__0_n_2,hi_lim0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({hi_lim0_carry__0_i_1_n_0,hi_lim0_carry__0_i_2_n_0,hi_lim0_carry__0_i_3_n_0,hi_lim0_carry__0_i_4_n_0}),
        .O(hi_lim0[23:20]),
        .S({hi_lim0_carry__0_i_5_n_0,hi_lim0_carry__0_i_6_n_0,hi_lim0_carry__0_i_7_n_0,hi_lim0_carry__0_i_8_n_0}));
  LUT4 #(
    .INIT(16'h00F1)) 
    hi_lim0_carry__0_i_1
       (.I0(hi_lim0_carry__0_i_9_n_0),
        .I1(sel0[7]),
        .I2(sel0[6]),
        .I3(p_0_in[22]),
        .O(hi_lim0_carry__0_i_1_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    hi_lim0_carry__0_i_10
       (.I0(sel0[15]),
        .I1(sel0[14]),
        .I2(sel0[1]),
        .I3(sel0[0]),
        .I4(\amp_out[15]_i_4_n_0 ),
        .I5(hi_lim0_carry__0_i_15_n_0),
        .O(hi_lim0_carry__0_i_10_n_0));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAAAAB)) 
    hi_lim0_carry__0_i_11
       (.I0(sel0[5]),
        .I1(sel0[4]),
        .I2(hi_lim0_carry__0_i_16_n_0),
        .I3(\amp_out[15]_i_4_n_0 ),
        .I4(sel0[3]),
        .I5(sel0[2]),
        .O(hi_lim0_carry__0_i_11_n_0));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAAAAB)) 
    hi_lim0_carry__0_i_12
       (.I0(sel0[3]),
        .I1(sel0[2]),
        .I2(hi_lim0_carry__0_i_16_n_0),
        .I3(\amp_out[15]_i_4_n_0 ),
        .I4(sel0[5]),
        .I5(sel0[4]),
        .O(hi_lim0_carry__0_i_12_n_0));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    hi_lim0_carry__0_i_13
       (.I0(sel0[0]),
        .I1(sel0[1]),
        .I2(sel0[14]),
        .I3(sel0[15]),
        .I4(\amp_out[15]_i_3_n_0 ),
        .O(hi_lim0_carry__0_i_13_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    hi_lim0_carry__0_i_14
       (.I0(sel0[8]),
        .I1(sel0[9]),
        .O(hi_lim0_carry__0_i_14_n_0));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'hE)) 
    hi_lim0_carry__0_i_15
       (.I0(sel0[2]),
        .I1(sel0[3]),
        .O(hi_lim0_carry__0_i_15_n_0));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    hi_lim0_carry__0_i_16
       (.I0(sel0[15]),
        .I1(sel0[14]),
        .I2(sel0[1]),
        .I3(sel0[0]),
        .O(hi_lim0_carry__0_i_16_n_0));
  LUT4 #(
    .INIT(16'h00F1)) 
    hi_lim0_carry__0_i_2
       (.I0(hi_lim0_carry__0_i_10_n_0),
        .I1(sel0[4]),
        .I2(sel0[5]),
        .I3(p_0_in[21]),
        .O(hi_lim0_carry__0_i_2_n_0));
  LUT4 #(
    .INIT(16'h00F1)) 
    hi_lim0_carry__0_i_3
       (.I0(hi_lim0_carry__0_i_10_n_0),
        .I1(sel0[5]),
        .I2(sel0[4]),
        .I3(p_0_in[20]),
        .O(hi_lim0_carry__0_i_3_n_0));
  LUT4 #(
    .INIT(16'h00F1)) 
    hi_lim0_carry__0_i_4
       (.I0(hi_lim0_carry_i_8_n_0),
        .I1(sel0[2]),
        .I2(sel0[3]),
        .I3(p_0_in[19]),
        .O(hi_lim0_carry__0_i_4_n_0));
  LUT5 #(
    .INIT(32'h96C396C9)) 
    hi_lim0_carry__0_i_5
       (.I0(p_0_in[22]),
        .I1(p_0_in[23]),
        .I2(sel0[7]),
        .I3(sel0[6]),
        .I4(hi_lim0_carry__0_i_9_n_0),
        .O(hi_lim0_carry__0_i_5_n_0));
  LUT6 #(
    .INIT(64'hB44BB44BB44BB4B4)) 
    hi_lim0_carry__0_i_6
       (.I0(p_0_in[21]),
        .I1(hi_lim0_carry__0_i_11_n_0),
        .I2(p_0_in[22]),
        .I3(sel0[6]),
        .I4(sel0[7]),
        .I5(hi_lim0_carry__0_i_9_n_0),
        .O(hi_lim0_carry__0_i_6_n_0));
  LUT5 #(
    .INIT(32'h96C396C9)) 
    hi_lim0_carry__0_i_7
       (.I0(p_0_in[20]),
        .I1(p_0_in[21]),
        .I2(sel0[5]),
        .I3(sel0[4]),
        .I4(hi_lim0_carry__0_i_10_n_0),
        .O(hi_lim0_carry__0_i_7_n_0));
  LUT6 #(
    .INIT(64'hB44BB44BB44BB4B4)) 
    hi_lim0_carry__0_i_8
       (.I0(p_0_in[19]),
        .I1(hi_lim0_carry__0_i_12_n_0),
        .I2(p_0_in[20]),
        .I3(sel0[4]),
        .I4(sel0[5]),
        .I5(hi_lim0_carry__0_i_10_n_0),
        .O(hi_lim0_carry__0_i_8_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    hi_lim0_carry__0_i_9
       (.I0(sel0[11]),
        .I1(sel0[10]),
        .I2(sel0[13]),
        .I3(sel0[12]),
        .I4(hi_lim0_carry__0_i_13_n_0),
        .I5(hi_lim0_carry__0_i_14_n_0),
        .O(hi_lim0_carry__0_i_9_n_0));
  CARRY4 hi_lim0_carry__1
       (.CI(hi_lim0_carry__0_n_0),
        .CO({hi_lim0_carry__1_n_0,hi_lim0_carry__1_n_1,hi_lim0_carry__1_n_2,hi_lim0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({hi_lim0_carry__1_i_1_n_0,hi_lim0_carry__1_i_2_n_0,hi_lim0_carry__1_i_3_n_0,hi_lim0_carry__1_i_4_n_0}),
        .O(hi_lim0[27:24]),
        .S({hi_lim0_carry__1_i_5_n_0,hi_lim0_carry__1_i_6_n_0,hi_lim0_carry__1_i_7_n_0,hi_lim0_carry__1_i_8_n_0}));
  LUT4 #(
    .INIT(16'h00F1)) 
    hi_lim0_carry__1_i_1
       (.I0(hi_lim0_carry__1_i_9_n_0),
        .I1(sel0[11]),
        .I2(sel0[10]),
        .I3(p_0_in[26]),
        .O(hi_lim0_carry__1_i_1_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    hi_lim0_carry__1_i_10
       (.I0(sel0[11]),
        .I1(sel0[10]),
        .I2(sel0[13]),
        .I3(sel0[12]),
        .I4(hi_lim0_carry__0_i_13_n_0),
        .I5(hi_lim0_carry__1_i_14_n_0),
        .O(hi_lim0_carry__1_i_10_n_0));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAAAAB)) 
    hi_lim0_carry__1_i_11
       (.I0(sel0[9]),
        .I1(sel0[8]),
        .I2(\amp_out[14]_i_5_n_0 ),
        .I3(hi_lim0_carry__0_i_13_n_0),
        .I4(sel0[7]),
        .I5(sel0[6]),
        .O(hi_lim0_carry__1_i_11_n_0));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAAAAB)) 
    hi_lim0_carry__1_i_12
       (.I0(sel0[7]),
        .I1(sel0[6]),
        .I2(\amp_out[14]_i_5_n_0 ),
        .I3(hi_lim0_carry__0_i_13_n_0),
        .I4(sel0[9]),
        .I5(sel0[8]),
        .O(hi_lim0_carry__1_i_12_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    hi_lim0_carry__1_i_13
       (.I0(sel0[12]),
        .I1(sel0[13]),
        .O(hi_lim0_carry__1_i_13_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    hi_lim0_carry__1_i_14
       (.I0(sel0[6]),
        .I1(sel0[7]),
        .O(hi_lim0_carry__1_i_14_n_0));
  LUT4 #(
    .INIT(16'h00F1)) 
    hi_lim0_carry__1_i_2
       (.I0(hi_lim0_carry__1_i_10_n_0),
        .I1(sel0[8]),
        .I2(sel0[9]),
        .I3(p_0_in[25]),
        .O(hi_lim0_carry__1_i_2_n_0));
  LUT4 #(
    .INIT(16'h00F1)) 
    hi_lim0_carry__1_i_3
       (.I0(hi_lim0_carry__1_i_10_n_0),
        .I1(sel0[9]),
        .I2(sel0[8]),
        .I3(p_0_in[24]),
        .O(hi_lim0_carry__1_i_3_n_0));
  LUT4 #(
    .INIT(16'h00F1)) 
    hi_lim0_carry__1_i_4
       (.I0(hi_lim0_carry__0_i_9_n_0),
        .I1(sel0[6]),
        .I2(sel0[7]),
        .I3(p_0_in[23]),
        .O(hi_lim0_carry__1_i_4_n_0));
  LUT5 #(
    .INIT(32'h96C396C9)) 
    hi_lim0_carry__1_i_5
       (.I0(p_0_in[26]),
        .I1(p_0_in[27]),
        .I2(sel0[11]),
        .I3(sel0[10]),
        .I4(hi_lim0_carry__1_i_9_n_0),
        .O(hi_lim0_carry__1_i_5_n_0));
  LUT6 #(
    .INIT(64'hB44BB44BB44BB4B4)) 
    hi_lim0_carry__1_i_6
       (.I0(p_0_in[25]),
        .I1(hi_lim0_carry__1_i_11_n_0),
        .I2(p_0_in[26]),
        .I3(sel0[10]),
        .I4(sel0[11]),
        .I5(hi_lim0_carry__1_i_9_n_0),
        .O(hi_lim0_carry__1_i_6_n_0));
  LUT5 #(
    .INIT(32'h96C396C9)) 
    hi_lim0_carry__1_i_7
       (.I0(p_0_in[24]),
        .I1(p_0_in[25]),
        .I2(sel0[9]),
        .I3(sel0[8]),
        .I4(hi_lim0_carry__1_i_10_n_0),
        .O(hi_lim0_carry__1_i_7_n_0));
  LUT6 #(
    .INIT(64'hB44BB44BB44BB4B4)) 
    hi_lim0_carry__1_i_8
       (.I0(p_0_in[23]),
        .I1(hi_lim0_carry__1_i_12_n_0),
        .I2(p_0_in[24]),
        .I3(sel0[8]),
        .I4(sel0[9]),
        .I5(hi_lim0_carry__1_i_10_n_0),
        .O(hi_lim0_carry__1_i_8_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    hi_lim0_carry__1_i_9
       (.I0(sel0[7]),
        .I1(sel0[6]),
        .I2(sel0[9]),
        .I3(sel0[8]),
        .I4(hi_lim0_carry__0_i_13_n_0),
        .I5(hi_lim0_carry__1_i_13_n_0),
        .O(hi_lim0_carry__1_i_9_n_0));
  CARRY4 hi_lim0_carry__2
       (.CI(hi_lim0_carry__1_n_0),
        .CO({hi_lim0_carry__2_n_0,hi_lim0_carry__2_n_1,hi_lim0_carry__2_n_2,hi_lim0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({hi_lim0_carry__2_i_1_n_0,hi_lim0_carry__2_i_2_n_0,hi_lim0_carry__2_i_3_n_0,hi_lim0_carry__2_i_4_n_0}),
        .O(hi_lim0[31:28]),
        .S({hi_lim0_carry__2_i_5_n_0,hi_lim0_carry__2_i_6_n_0,hi_lim0_carry__2_i_7_n_0,hi_lim0_carry__2_i_8_n_0}));
  LUT4 #(
    .INIT(16'h00F1)) 
    hi_lim0_carry__2_i_1
       (.I0(hi_lim0_carry__2_i_9_n_0),
        .I1(sel0[15]),
        .I2(sel0[14]),
        .I3(p_0_in[30]),
        .O(hi_lim0_carry__2_i_1_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    hi_lim0_carry__2_i_10
       (.I0(sel0[7]),
        .I1(sel0[6]),
        .I2(sel0[9]),
        .I3(sel0[8]),
        .I4(hi_lim0_carry__0_i_13_n_0),
        .I5(hi_lim0_carry__2_i_13_n_0),
        .O(hi_lim0_carry__2_i_10_n_0));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAAAAB)) 
    hi_lim0_carry__2_i_11
       (.I0(sel0[13]),
        .I1(sel0[12]),
        .I2(\amp_out[14]_i_6_n_0 ),
        .I3(hi_lim0_carry__0_i_13_n_0),
        .I4(sel0[11]),
        .I5(sel0[10]),
        .O(hi_lim0_carry__2_i_11_n_0));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAAAAB)) 
    hi_lim0_carry__2_i_12
       (.I0(sel0[11]),
        .I1(sel0[10]),
        .I2(\amp_out[14]_i_6_n_0 ),
        .I3(hi_lim0_carry__0_i_13_n_0),
        .I4(sel0[13]),
        .I5(sel0[12]),
        .O(hi_lim0_carry__2_i_12_n_0));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'hE)) 
    hi_lim0_carry__2_i_13
       (.I0(sel0[10]),
        .I1(sel0[11]),
        .O(hi_lim0_carry__2_i_13_n_0));
  LUT4 #(
    .INIT(16'h00F1)) 
    hi_lim0_carry__2_i_2
       (.I0(hi_lim0_carry__2_i_10_n_0),
        .I1(sel0[12]),
        .I2(sel0[13]),
        .I3(p_0_in[29]),
        .O(hi_lim0_carry__2_i_2_n_0));
  LUT4 #(
    .INIT(16'h00F1)) 
    hi_lim0_carry__2_i_3
       (.I0(hi_lim0_carry__2_i_10_n_0),
        .I1(sel0[13]),
        .I2(sel0[12]),
        .I3(p_0_in[28]),
        .O(hi_lim0_carry__2_i_3_n_0));
  LUT4 #(
    .INIT(16'h00F1)) 
    hi_lim0_carry__2_i_4
       (.I0(hi_lim0_carry__1_i_9_n_0),
        .I1(sel0[10]),
        .I2(sel0[11]),
        .I3(p_0_in[27]),
        .O(hi_lim0_carry__2_i_4_n_0));
  LUT5 #(
    .INIT(32'h96C396C9)) 
    hi_lim0_carry__2_i_5
       (.I0(p_0_in[30]),
        .I1(p_0_in[31]),
        .I2(sel0[15]),
        .I3(sel0[14]),
        .I4(hi_lim0_carry__2_i_9_n_0),
        .O(hi_lim0_carry__2_i_5_n_0));
  LUT6 #(
    .INIT(64'hB44BB44BB44BB4B4)) 
    hi_lim0_carry__2_i_6
       (.I0(p_0_in[29]),
        .I1(hi_lim0_carry__2_i_11_n_0),
        .I2(p_0_in[30]),
        .I3(sel0[14]),
        .I4(sel0[15]),
        .I5(hi_lim0_carry__2_i_9_n_0),
        .O(hi_lim0_carry__2_i_6_n_0));
  LUT5 #(
    .INIT(32'h96C396C9)) 
    hi_lim0_carry__2_i_7
       (.I0(p_0_in[28]),
        .I1(p_0_in[29]),
        .I2(sel0[13]),
        .I3(sel0[12]),
        .I4(hi_lim0_carry__2_i_10_n_0),
        .O(hi_lim0_carry__2_i_7_n_0));
  LUT6 #(
    .INIT(64'hB44BB44BB44BB4B4)) 
    hi_lim0_carry__2_i_8
       (.I0(p_0_in[27]),
        .I1(hi_lim0_carry__2_i_12_n_0),
        .I2(p_0_in[28]),
        .I3(sel0[12]),
        .I4(sel0[13]),
        .I5(hi_lim0_carry__2_i_10_n_0),
        .O(hi_lim0_carry__2_i_8_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    hi_lim0_carry__2_i_9
       (.I0(sel0[3]),
        .I1(sel0[2]),
        .I2(sel0[5]),
        .I3(sel0[4]),
        .I4(\amp_out[15]_i_4_n_0 ),
        .I5(\amp_out[14]_i_4_n_0 ),
        .O(hi_lim0_carry__2_i_9_n_0));
  CARRY4 hi_lim0_carry__3
       (.CI(hi_lim0_carry__2_n_0),
        .CO({NLW_hi_lim0_carry__3_CO_UNCONNECTED[3:1],hi_lim0_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,hi_lim0_carry__3_i_1_n_0}),
        .O({NLW_hi_lim0_carry__3_O_UNCONNECTED[3:2],hi_lim0[42],hi_lim0[32]}),
        .S({1'b0,1'b0,1'b1,hi_lim0_carry__3_i_2_n_0}));
  LUT4 #(
    .INIT(16'h00AB)) 
    hi_lim0_carry__3_i_1
       (.I0(sel0[15]),
        .I1(sel0[14]),
        .I2(hi_lim0_carry__2_i_9_n_0),
        .I3(p_0_in[31]),
        .O(hi_lim0_carry__3_i_1_n_0));
  LUT4 #(
    .INIT(16'hAAFE)) 
    hi_lim0_carry__3_i_2
       (.I0(p_0_in[31]),
        .I1(hi_lim0_carry__2_i_9_n_0),
        .I2(sel0[14]),
        .I3(sel0[15]),
        .O(hi_lim0_carry__3_i_2_n_0));
  LUT4 #(
    .INIT(16'h00F1)) 
    hi_lim0_carry_i_1
       (.I0(hi_lim0_carry_i_8_n_0),
        .I1(sel0[3]),
        .I2(sel0[2]),
        .I3(p_0_in[18]),
        .O(hi_lim0_carry_i_1_n_0));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAAAAB)) 
    hi_lim0_carry_i_10
       (.I0(sel0[1]),
        .I1(sel0[0]),
        .I2(\amp_out[15]_i_3_n_0 ),
        .I3(\amp_out[15]_i_4_n_0 ),
        .I4(sel0[15]),
        .I5(sel0[14]),
        .O(hi_lim0_carry_i_10_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    hi_lim0_carry_i_11
       (.I0(sel0[4]),
        .I1(sel0[5]),
        .O(hi_lim0_carry_i_11_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    hi_lim0_carry_i_12
       (.I0(sel0[14]),
        .I1(sel0[15]),
        .O(hi_lim0_carry_i_12_n_0));
  LUT4 #(
    .INIT(16'h00F1)) 
    hi_lim0_carry_i_2
       (.I0(hi_lim0_carry_i_9_n_0),
        .I1(sel0[0]),
        .I2(sel0[1]),
        .I3(p_0_in[17]),
        .O(hi_lim0_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'hF1FF)) 
    hi_lim0_carry_i_3
       (.I0(hi_lim0_carry_i_9_n_0),
        .I1(sel0[1]),
        .I2(sel0[0]),
        .I3(p_0_in[16]),
        .O(hi_lim0_carry_i_3_n_0));
  LUT5 #(
    .INIT(32'h96C396C9)) 
    hi_lim0_carry_i_4
       (.I0(p_0_in[18]),
        .I1(p_0_in[19]),
        .I2(sel0[3]),
        .I3(sel0[2]),
        .I4(hi_lim0_carry_i_8_n_0),
        .O(hi_lim0_carry_i_4_n_0));
  LUT6 #(
    .INIT(64'hB44BB44BB44BB4B4)) 
    hi_lim0_carry_i_5
       (.I0(p_0_in[17]),
        .I1(hi_lim0_carry_i_10_n_0),
        .I2(p_0_in[18]),
        .I3(sel0[2]),
        .I4(sel0[3]),
        .I5(hi_lim0_carry_i_8_n_0),
        .O(hi_lim0_carry_i_5_n_0));
  LUT5 #(
    .INIT(32'h3C963C93)) 
    hi_lim0_carry_i_6
       (.I0(p_0_in[16]),
        .I1(p_0_in[17]),
        .I2(sel0[1]),
        .I3(sel0[0]),
        .I4(hi_lim0_carry_i_9_n_0),
        .O(hi_lim0_carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h0EF1)) 
    hi_lim0_carry_i_7
       (.I0(hi_lim0_carry_i_9_n_0),
        .I1(sel0[1]),
        .I2(sel0[0]),
        .I3(p_0_in[16]),
        .O(hi_lim0_carry_i_7_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    hi_lim0_carry_i_8
       (.I0(sel0[15]),
        .I1(sel0[14]),
        .I2(sel0[1]),
        .I3(sel0[0]),
        .I4(\amp_out[15]_i_4_n_0 ),
        .I5(hi_lim0_carry_i_11_n_0),
        .O(hi_lim0_carry_i_8_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    hi_lim0_carry_i_9
       (.I0(sel0[3]),
        .I1(sel0[2]),
        .I2(sel0[5]),
        .I3(sel0[4]),
        .I4(\amp_out[15]_i_4_n_0 ),
        .I5(hi_lim0_carry_i_12_n_0),
        .O(hi_lim0_carry_i_9_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \hi_lim_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(hi_lim0[16]),
        .Q(hi_lim[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \hi_lim_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(hi_lim0[17]),
        .Q(hi_lim[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \hi_lim_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(hi_lim0[18]),
        .Q(hi_lim[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \hi_lim_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(hi_lim0[19]),
        .Q(hi_lim[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \hi_lim_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(hi_lim0[20]),
        .Q(hi_lim[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \hi_lim_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(hi_lim0[21]),
        .Q(hi_lim[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \hi_lim_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .D(hi_lim0[22]),
        .Q(hi_lim[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \hi_lim_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .D(hi_lim0[23]),
        .Q(hi_lim[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \hi_lim_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .D(hi_lim0[24]),
        .Q(hi_lim[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \hi_lim_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .D(hi_lim0[25]),
        .Q(hi_lim[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \hi_lim_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .D(hi_lim0[26]),
        .Q(hi_lim[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \hi_lim_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .D(hi_lim0[27]),
        .Q(hi_lim[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \hi_lim_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .D(hi_lim0[28]),
        .Q(hi_lim[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \hi_lim_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .D(hi_lim0[29]),
        .Q(hi_lim[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \hi_lim_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .D(hi_lim0[30]),
        .Q(hi_lim[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \hi_lim_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .D(hi_lim0[31]),
        .Q(hi_lim[31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \hi_lim_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .D(hi_lim0[32]),
        .Q(hi_lim[32]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \hi_lim_reg[42] 
       (.C(clk),
        .CE(1'b1),
        .D(hi_lim0[42]),
        .Q(hi_lim[42]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__0_i_1
       (.I0(e_ph_raw[14]),
        .I1(e_ph_raw[15]),
        .O(i__carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__0_i_2
       (.I0(e_ph_raw[12]),
        .I1(e_ph_raw[13]),
        .O(i__carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__0_i_3
       (.I0(e_ph_raw[10]),
        .I1(e_ph_raw[11]),
        .O(i__carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__0_i_4
       (.I0(e_ph_raw[8]),
        .I1(e_ph_raw[9]),
        .O(i__carry__0_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__0_i_5
       (.I0(e_ph_raw[14]),
        .I1(e_ph_raw[15]),
        .O(i__carry__0_i_5_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__0_i_6
       (.I0(e_ph_raw[12]),
        .I1(e_ph_raw[13]),
        .O(i__carry__0_i_6_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__0_i_7
       (.I0(e_ph_raw[10]),
        .I1(e_ph_raw[11]),
        .O(i__carry__0_i_7_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__0_i_8
       (.I0(e_ph_raw[8]),
        .I1(e_ph_raw[9]),
        .O(i__carry__0_i_8_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__1_i_1
       (.I0(e_ph_raw[22]),
        .I1(e_ph_raw[23]),
        .O(i__carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    i__carry__1_i_2
       (.I0(e_ph_raw[20]),
        .I1(e_ph_raw[21]),
        .O(i__carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__1_i_3
       (.I0(e_ph_raw[18]),
        .I1(e_ph_raw[19]),
        .O(i__carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__1_i_4
       (.I0(e_ph_raw[16]),
        .I1(e_ph_raw[17]),
        .O(i__carry__1_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_5
       (.I0(e_ph_raw[22]),
        .I1(e_ph_raw[23]),
        .O(i__carry__1_i_5_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry__1_i_6
       (.I0(e_ph_raw[21]),
        .I1(e_ph_raw[20]),
        .O(i__carry__1_i_6_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_7
       (.I0(e_ph_raw[18]),
        .I1(e_ph_raw[19]),
        .O(i__carry__1_i_7_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_8
       (.I0(e_ph_raw[16]),
        .I1(e_ph_raw[17]),
        .O(i__carry__1_i_8_n_0));
  CARRY4 i__carry__2_i_1
       (.CI(e_ph_raw_carry__4_n_0),
        .CO({NLW_i__carry__2_i_1_CO_UNCONNECTED[3:1],i__carry__2_i_1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_i__carry__2_i_1_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,1'b1}));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry_i_1
       (.I0(e_ph_raw[6]),
        .I1(e_ph_raw[7]),
        .O(i__carry_i_1_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry_i_2
       (.I0(e_ph_raw[4]),
        .I1(e_ph_raw[5]),
        .O(i__carry_i_2_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry_i_3
       (.I0(e_ph_raw[2]),
        .I1(e_ph_raw[3]),
        .O(i__carry_i_3_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry_i_4
       (.I0(e_ph_raw[0]),
        .I1(e_ph_raw[1]),
        .O(i__carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_5
       (.I0(e_ph_raw[6]),
        .I1(e_ph_raw[7]),
        .O(i__carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_6
       (.I0(e_ph_raw[4]),
        .I1(e_ph_raw[5]),
        .O(i__carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_7
       (.I0(e_ph_raw[2]),
        .I1(e_ph_raw[3]),
        .O(i__carry_i_7_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_8
       (.I0(e_ph_raw[0]),
        .I1(e_ph_raw[1]),
        .O(i__carry_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \inc_a[0]_i_1 
       (.I0(shift_a[4]),
        .I1(\inc_a[16]_i_3_n_0 ),
        .O(inc_a_w[0]));
  LUT6 #(
    .INIT(64'hFFFFF8080000F808)) 
    \inc_a[10]_i_1 
       (.I0(\inc_a[10]_i_2_n_0 ),
        .I1(shift_a[2]),
        .I2(shift_a[3]),
        .I3(\inc_a[10]_i_3_n_0 ),
        .I4(shift_a[4]),
        .I5(\inc_a[10]_i_4_n_0 ),
        .O(inc_a_w[10]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'hE200)) 
    \inc_a[10]_i_2 
       (.I0(e_amp[0]),
        .I1(shift_a[0]),
        .I2(e_amp[1]),
        .I3(shift_a[1]),
        .O(\inc_a[10]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \inc_a[10]_i_3 
       (.I0(\inc_a[22]_i_4_n_0 ),
        .I1(shift_a[2]),
        .I2(\inc_a[18]_i_4_n_0 ),
        .O(\inc_a[10]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \inc_a[10]_i_4 
       (.I0(\inc_a[22]_i_6_n_0 ),
        .I1(\inc_a[22]_i_2_n_0 ),
        .I2(\inc_a[22]_i_5_n_0 ),
        .I3(shift_a[2]),
        .I4(shift_a[3]),
        .I5(\inc_a[22]_i_7_n_0 ),
        .O(\inc_a[10]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFEC200000EC20)) 
    \inc_a[11]_i_1 
       (.I0(shift_a[2]),
        .I1(shift_a[3]),
        .I2(\inc_a[11]_i_2_n_0 ),
        .I3(\inc_a[11]_i_3_n_0 ),
        .I4(shift_a[4]),
        .I5(\inc_a[11]_i_4_n_0 ),
        .O(inc_a_w[11]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'hF0CCAA00)) 
    \inc_a[11]_i_2 
       (.I0(e_amp[1]),
        .I1(e_amp[0]),
        .I2(e_amp[2]),
        .I3(shift_a[1]),
        .I4(shift_a[0]),
        .O(\inc_a[11]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \inc_a[11]_i_3 
       (.I0(\inc_a[23]_i_5_n_0 ),
        .I1(shift_a[2]),
        .I2(\inc_a[7]_i_2_n_0 ),
        .O(\inc_a[11]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \inc_a[11]_i_4 
       (.I0(\inc_a[23]_i_7_n_0 ),
        .I1(\inc_a[15]_i_5_n_0 ),
        .I2(\inc_a[23]_i_6_n_0 ),
        .I3(shift_a[2]),
        .I4(shift_a[3]),
        .I5(\inc_a[23]_i_8_n_0 ),
        .O(\inc_a[11]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFEC200000EC20)) 
    \inc_a[12]_i_1 
       (.I0(shift_a[2]),
        .I1(shift_a[3]),
        .I2(\inc_a[12]_i_2_n_0 ),
        .I3(\inc_a[12]_i_3_n_0 ),
        .I4(shift_a[4]),
        .I5(\inc_a[12]_i_4_n_0 ),
        .O(inc_a_w[12]));
  LUT6 #(
    .INIT(64'hFF00CCCCF0F0AAAA)) 
    \inc_a[12]_i_2 
       (.I0(e_amp[0]),
        .I1(e_amp[1]),
        .I2(e_amp[2]),
        .I3(e_amp[3]),
        .I4(shift_a[1]),
        .I5(shift_a[0]),
        .O(\inc_a[12]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \inc_a[12]_i_3 
       (.I0(\inc_a[20]_i_4_n_0 ),
        .I1(shift_a[2]),
        .I2(\inc_a[8]_i_3_n_0 ),
        .O(\inc_a[12]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFACF0ACFFAC00AC0)) 
    \inc_a[12]_i_4 
       (.I0(\inc_a[20]_i_2_n_0 ),
        .I1(\inc_a[20]_i_6_n_0 ),
        .I2(shift_a[2]),
        .I3(shift_a[3]),
        .I4(e_amp[24]),
        .I5(\inc_a[20]_i_5_n_0 ),
        .O(\inc_a[12]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFFE400E4)) 
    \inc_a[13]_i_1 
       (.I0(shift_a[3]),
        .I1(\inc_a[13]_i_2_n_0 ),
        .I2(\inc_a[13]_i_3_n_0 ),
        .I3(shift_a[4]),
        .I4(\inc_a[13]_i_4_n_0 ),
        .O(inc_a_w[13]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hAAAAC000)) 
    \inc_a[13]_i_2 
       (.I0(\inc_a[17]_i_4_n_0 ),
        .I1(shift_a[1]),
        .I2(shift_a[0]),
        .I3(e_amp[0]),
        .I4(shift_a[2]),
        .O(\inc_a[13]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \inc_a[13]_i_3 
       (.I0(\inc_a[21]_i_5_n_0 ),
        .I1(shift_a[2]),
        .I2(\inc_a[21]_i_4_n_0 ),
        .O(\inc_a[13]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFACF0ACFFAC00AC0)) 
    \inc_a[13]_i_4 
       (.I0(\inc_a[21]_i_2_n_0 ),
        .I1(\inc_a[21]_i_7_n_0 ),
        .I2(shift_a[2]),
        .I3(shift_a[3]),
        .I4(e_amp[24]),
        .I5(\inc_a[21]_i_6_n_0 ),
        .O(\inc_a[13]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFFE400E4)) 
    \inc_a[14]_i_1 
       (.I0(shift_a[3]),
        .I1(\inc_a[14]_i_2_n_0 ),
        .I2(\inc_a[14]_i_3_n_0 ),
        .I3(shift_a[4]),
        .I4(\inc_a[14]_i_4_n_0 ),
        .O(inc_a_w[14]));
  LUT6 #(
    .INIT(64'hAAAAAAAACFC00000)) 
    \inc_a[14]_i_2 
       (.I0(\inc_a[18]_i_4_n_0 ),
        .I1(e_amp[1]),
        .I2(shift_a[0]),
        .I3(e_amp[0]),
        .I4(shift_a[1]),
        .I5(shift_a[2]),
        .O(\inc_a[14]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \inc_a[14]_i_3 
       (.I0(\inc_a[22]_i_5_n_0 ),
        .I1(shift_a[2]),
        .I2(\inc_a[22]_i_4_n_0 ),
        .O(\inc_a[14]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFACF0ACFFAC00AC0)) 
    \inc_a[14]_i_4 
       (.I0(\inc_a[22]_i_2_n_0 ),
        .I1(\inc_a[22]_i_7_n_0 ),
        .I2(shift_a[2]),
        .I3(shift_a[3]),
        .I4(e_amp[24]),
        .I5(\inc_a[22]_i_6_n_0 ),
        .O(\inc_a[14]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFFE400E4)) 
    \inc_a[15]_i_1 
       (.I0(shift_a[3]),
        .I1(\inc_a[15]_i_2_n_0 ),
        .I2(\inc_a[15]_i_3_n_0 ),
        .I3(shift_a[4]),
        .I4(\inc_a[15]_i_4_n_0 ),
        .O(inc_a_w[15]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \inc_a[15]_i_2 
       (.I0(\inc_a[7]_i_2_n_0 ),
        .I1(shift_a[2]),
        .I2(\inc_a[11]_i_2_n_0 ),
        .O(\inc_a[15]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \inc_a[15]_i_3 
       (.I0(\inc_a[23]_i_6_n_0 ),
        .I1(shift_a[2]),
        .I2(\inc_a[23]_i_5_n_0 ),
        .O(\inc_a[15]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFCA0FCAF0CA00CA)) 
    \inc_a[15]_i_4 
       (.I0(\inc_a[23]_i_7_n_0 ),
        .I1(\inc_a[23]_i_8_n_0 ),
        .I2(shift_a[2]),
        .I3(shift_a[3]),
        .I4(e_amp[24]),
        .I5(\inc_a[15]_i_5_n_0 ),
        .O(\inc_a[15]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'hABA8)) 
    \inc_a[15]_i_5 
       (.I0(e_amp[24]),
        .I1(shift_a[1]),
        .I2(shift_a[0]),
        .I3(e_amp[23]),
        .O(\inc_a[15]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \inc_a[16]_i_1 
       (.I0(\inc_a[16]_i_2_n_0 ),
        .I1(shift_a[4]),
        .I2(\inc_a[16]_i_3_n_0 ),
        .O(inc_a_w[16]));
  LUT5 #(
    .INIT(32'hAAAAF0CC)) 
    \inc_a[16]_i_2 
       (.I0(e_amp[24]),
        .I1(\inc_a[20]_i_6_n_0 ),
        .I2(\inc_a[20]_i_2_n_0 ),
        .I3(shift_a[2]),
        .I4(shift_a[3]),
        .O(\inc_a[16]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFF00CCCCF0F0AAAA)) 
    \inc_a[16]_i_3 
       (.I0(\inc_a[12]_i_2_n_0 ),
        .I1(\inc_a[8]_i_3_n_0 ),
        .I2(\inc_a[20]_i_4_n_0 ),
        .I3(\inc_a[20]_i_5_n_0 ),
        .I4(shift_a[3]),
        .I5(shift_a[2]),
        .O(\inc_a[16]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \inc_a[17]_i_1 
       (.I0(\inc_a[17]_i_2_n_0 ),
        .I1(shift_a[4]),
        .I2(\inc_a[17]_i_3_n_0 ),
        .O(inc_a_w[17]));
  LUT5 #(
    .INIT(32'hAAAAF0CC)) 
    \inc_a[17]_i_2 
       (.I0(e_amp[24]),
        .I1(\inc_a[21]_i_7_n_0 ),
        .I2(\inc_a[21]_i_2_n_0 ),
        .I3(shift_a[2]),
        .I4(shift_a[3]),
        .O(\inc_a[17]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFF00CCCCF0F0AAAA)) 
    \inc_a[17]_i_3 
       (.I0(\inc_a[17]_i_4_n_0 ),
        .I1(\inc_a[21]_i_4_n_0 ),
        .I2(\inc_a[21]_i_5_n_0 ),
        .I3(\inc_a[21]_i_6_n_0 ),
        .I4(shift_a[3]),
        .I5(shift_a[2]),
        .O(\inc_a[17]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \inc_a[17]_i_4 
       (.I0(e_amp[2]),
        .I1(e_amp[4]),
        .I2(e_amp[1]),
        .I3(shift_a[0]),
        .I4(shift_a[1]),
        .I5(e_amp[3]),
        .O(\inc_a[17]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \inc_a[18]_i_1 
       (.I0(\inc_a[18]_i_2_n_0 ),
        .I1(shift_a[4]),
        .I2(\inc_a[18]_i_3_n_0 ),
        .O(inc_a_w[18]));
  LUT5 #(
    .INIT(32'hAAAAF0CC)) 
    \inc_a[18]_i_2 
       (.I0(e_amp[24]),
        .I1(\inc_a[22]_i_7_n_0 ),
        .I2(\inc_a[22]_i_2_n_0 ),
        .I3(shift_a[2]),
        .I4(shift_a[3]),
        .O(\inc_a[18]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFF00CCCCF0F0AAAA)) 
    \inc_a[18]_i_3 
       (.I0(\inc_a[18]_i_4_n_0 ),
        .I1(\inc_a[22]_i_4_n_0 ),
        .I2(\inc_a[22]_i_5_n_0 ),
        .I3(\inc_a[22]_i_6_n_0 ),
        .I4(shift_a[3]),
        .I5(shift_a[2]),
        .O(\inc_a[18]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \inc_a[18]_i_4 
       (.I0(e_amp[3]),
        .I1(e_amp[5]),
        .I2(e_amp[2]),
        .I3(shift_a[0]),
        .I4(shift_a[1]),
        .I5(e_amp[4]),
        .O(\inc_a[18]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \inc_a[19]_i_1 
       (.I0(\inc_a[19]_i_2_n_0 ),
        .I1(shift_a[4]),
        .I2(\inc_a[19]_i_3_n_0 ),
        .O(inc_a_w[19]));
  LUT6 #(
    .INIT(64'hAAACAAFFAAACAA00)) 
    \inc_a[19]_i_2 
       (.I0(e_amp[24]),
        .I1(e_amp[23]),
        .I2(\inc_a[23]_i_2_n_0 ),
        .I3(shift_a[3]),
        .I4(shift_a[2]),
        .I5(\inc_a[23]_i_8_n_0 ),
        .O(\inc_a[19]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFF00CCCCF0F0AAAA)) 
    \inc_a[19]_i_3 
       (.I0(\inc_a[7]_i_2_n_0 ),
        .I1(\inc_a[23]_i_5_n_0 ),
        .I2(\inc_a[23]_i_6_n_0 ),
        .I3(\inc_a[23]_i_7_n_0 ),
        .I4(shift_a[3]),
        .I5(shift_a[2]),
        .O(\inc_a[19]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAAC0AA00AA00AA00)) 
    \inc_a[1]_i_1 
       (.I0(\inc_a[17]_i_3_n_0 ),
        .I1(shift_a[2]),
        .I2(shift_a[3]),
        .I3(shift_a[4]),
        .I4(\inc_a[1]_i_2_n_0 ),
        .I5(e_amp[0]),
        .O(inc_a_w[1]));
  LUT2 #(
    .INIT(4'h8)) 
    \inc_a[1]_i_2 
       (.I0(shift_a[1]),
        .I1(shift_a[0]),
        .O(\inc_a[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCCCAFFFFCCCA0000)) 
    \inc_a[20]_i_1 
       (.I0(\inc_a[20]_i_2_n_0 ),
        .I1(e_amp[24]),
        .I2(shift_a[3]),
        .I3(shift_a[2]),
        .I4(shift_a[4]),
        .I5(\inc_a[20]_i_3_n_0 ),
        .O(inc_a_w[20]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \inc_a[20]_i_2 
       (.I0(e_amp[21]),
        .I1(e_amp[23]),
        .I2(e_amp[20]),
        .I3(shift_a[0]),
        .I4(shift_a[1]),
        .I5(e_amp[22]),
        .O(\inc_a[20]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFF00CCCCF0F0AAAA)) 
    \inc_a[20]_i_3 
       (.I0(\inc_a[8]_i_3_n_0 ),
        .I1(\inc_a[20]_i_4_n_0 ),
        .I2(\inc_a[20]_i_5_n_0 ),
        .I3(\inc_a[20]_i_6_n_0 ),
        .I4(shift_a[3]),
        .I5(shift_a[2]),
        .O(\inc_a[20]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \inc_a[20]_i_4 
       (.I0(e_amp[9]),
        .I1(e_amp[11]),
        .I2(e_amp[8]),
        .I3(shift_a[0]),
        .I4(shift_a[1]),
        .I5(e_amp[10]),
        .O(\inc_a[20]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \inc_a[20]_i_5 
       (.I0(e_amp[13]),
        .I1(e_amp[15]),
        .I2(e_amp[12]),
        .I3(shift_a[0]),
        .I4(shift_a[1]),
        .I5(e_amp[14]),
        .O(\inc_a[20]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \inc_a[20]_i_6 
       (.I0(e_amp[17]),
        .I1(e_amp[19]),
        .I2(e_amp[16]),
        .I3(shift_a[0]),
        .I4(shift_a[1]),
        .I5(e_amp[18]),
        .O(\inc_a[20]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hCCCAFFFFCCCA0000)) 
    \inc_a[21]_i_1 
       (.I0(\inc_a[21]_i_2_n_0 ),
        .I1(e_amp[24]),
        .I2(shift_a[3]),
        .I3(shift_a[2]),
        .I4(shift_a[4]),
        .I5(\inc_a[21]_i_3_n_0 ),
        .O(inc_a_w[21]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \inc_a[21]_i_2 
       (.I0(e_amp[22]),
        .I1(e_amp[24]),
        .I2(e_amp[21]),
        .I3(shift_a[0]),
        .I4(shift_a[1]),
        .I5(e_amp[23]),
        .O(\inc_a[21]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFF00CCCCF0F0AAAA)) 
    \inc_a[21]_i_3 
       (.I0(\inc_a[21]_i_4_n_0 ),
        .I1(\inc_a[21]_i_5_n_0 ),
        .I2(\inc_a[21]_i_6_n_0 ),
        .I3(\inc_a[21]_i_7_n_0 ),
        .I4(shift_a[3]),
        .I5(shift_a[2]),
        .O(\inc_a[21]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \inc_a[21]_i_4 
       (.I0(e_amp[6]),
        .I1(e_amp[8]),
        .I2(e_amp[5]),
        .I3(shift_a[0]),
        .I4(shift_a[1]),
        .I5(e_amp[7]),
        .O(\inc_a[21]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \inc_a[21]_i_5 
       (.I0(e_amp[10]),
        .I1(e_amp[12]),
        .I2(e_amp[9]),
        .I3(shift_a[0]),
        .I4(shift_a[1]),
        .I5(e_amp[11]),
        .O(\inc_a[21]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \inc_a[21]_i_6 
       (.I0(e_amp[14]),
        .I1(e_amp[16]),
        .I2(e_amp[13]),
        .I3(shift_a[0]),
        .I4(shift_a[1]),
        .I5(e_amp[15]),
        .O(\inc_a[21]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \inc_a[21]_i_7 
       (.I0(e_amp[18]),
        .I1(e_amp[20]),
        .I2(e_amp[17]),
        .I3(shift_a[0]),
        .I4(shift_a[1]),
        .I5(e_amp[19]),
        .O(\inc_a[21]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hCCCAFFFFCCCA0000)) 
    \inc_a[22]_i_1 
       (.I0(\inc_a[22]_i_2_n_0 ),
        .I1(e_amp[24]),
        .I2(shift_a[3]),
        .I3(shift_a[2]),
        .I4(shift_a[4]),
        .I5(\inc_a[22]_i_3_n_0 ),
        .O(inc_a_w[22]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hFF00E2E2)) 
    \inc_a[22]_i_2 
       (.I0(e_amp[22]),
        .I1(shift_a[0]),
        .I2(e_amp[23]),
        .I3(e_amp[24]),
        .I4(shift_a[1]),
        .O(\inc_a[22]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFF00CCCCF0F0AAAA)) 
    \inc_a[22]_i_3 
       (.I0(\inc_a[22]_i_4_n_0 ),
        .I1(\inc_a[22]_i_5_n_0 ),
        .I2(\inc_a[22]_i_6_n_0 ),
        .I3(\inc_a[22]_i_7_n_0 ),
        .I4(shift_a[3]),
        .I5(shift_a[2]),
        .O(\inc_a[22]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \inc_a[22]_i_4 
       (.I0(e_amp[7]),
        .I1(e_amp[9]),
        .I2(e_amp[6]),
        .I3(shift_a[0]),
        .I4(shift_a[1]),
        .I5(e_amp[8]),
        .O(\inc_a[22]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \inc_a[22]_i_5 
       (.I0(e_amp[11]),
        .I1(e_amp[13]),
        .I2(e_amp[10]),
        .I3(shift_a[0]),
        .I4(shift_a[1]),
        .I5(e_amp[12]),
        .O(\inc_a[22]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \inc_a[22]_i_6 
       (.I0(e_amp[15]),
        .I1(e_amp[17]),
        .I2(e_amp[14]),
        .I3(shift_a[0]),
        .I4(shift_a[1]),
        .I5(e_amp[16]),
        .O(\inc_a[22]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \inc_a[22]_i_7 
       (.I0(e_amp[19]),
        .I1(e_amp[21]),
        .I2(e_amp[18]),
        .I3(shift_a[0]),
        .I4(shift_a[1]),
        .I5(e_amp[20]),
        .O(\inc_a[22]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hF0E4FFFFF0E40000)) 
    \inc_a[23]_i_1 
       (.I0(\inc_a[23]_i_2_n_0 ),
        .I1(e_amp[23]),
        .I2(e_amp[24]),
        .I3(\inc_a[23]_i_3_n_0 ),
        .I4(shift_a[4]),
        .I5(\inc_a[23]_i_4_n_0 ),
        .O(inc_a_w[23]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \inc_a[23]_i_2 
       (.I0(shift_a[1]),
        .I1(shift_a[0]),
        .O(\inc_a[23]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \inc_a[23]_i_3 
       (.I0(shift_a[3]),
        .I1(shift_a[2]),
        .O(\inc_a[23]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFF00CCCCF0F0AAAA)) 
    \inc_a[23]_i_4 
       (.I0(\inc_a[23]_i_5_n_0 ),
        .I1(\inc_a[23]_i_6_n_0 ),
        .I2(\inc_a[23]_i_7_n_0 ),
        .I3(\inc_a[23]_i_8_n_0 ),
        .I4(shift_a[3]),
        .I5(shift_a[2]),
        .O(\inc_a[23]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \inc_a[23]_i_5 
       (.I0(e_amp[8]),
        .I1(e_amp[10]),
        .I2(e_amp[7]),
        .I3(shift_a[0]),
        .I4(shift_a[1]),
        .I5(e_amp[9]),
        .O(\inc_a[23]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \inc_a[23]_i_6 
       (.I0(e_amp[12]),
        .I1(e_amp[14]),
        .I2(e_amp[11]),
        .I3(shift_a[0]),
        .I4(shift_a[1]),
        .I5(e_amp[13]),
        .O(\inc_a[23]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \inc_a[23]_i_7 
       (.I0(e_amp[16]),
        .I1(e_amp[18]),
        .I2(e_amp[15]),
        .I3(shift_a[0]),
        .I4(shift_a[1]),
        .I5(e_amp[17]),
        .O(\inc_a[23]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \inc_a[23]_i_8 
       (.I0(e_amp[20]),
        .I1(e_amp[22]),
        .I2(e_amp[19]),
        .I3(shift_a[0]),
        .I4(shift_a[1]),
        .I5(e_amp[21]),
        .O(\inc_a[23]_i_8_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \inc_a[24]_i_1 
       (.I0(e_amp[24]),
        .I1(shift_a[4]),
        .I2(\inc_a[8]_i_2_n_0 ),
        .O(\inc_a[24]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \inc_a[25]_i_1 
       (.I0(e_amp[24]),
        .I1(shift_a[4]),
        .I2(\inc_a[9]_i_4_n_0 ),
        .O(\inc_a[25]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \inc_a[26]_i_1 
       (.I0(e_amp[24]),
        .I1(shift_a[4]),
        .I2(\inc_a[10]_i_4_n_0 ),
        .O(\inc_a[26]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \inc_a[27]_i_1 
       (.I0(e_amp[24]),
        .I1(shift_a[4]),
        .I2(\inc_a[11]_i_4_n_0 ),
        .O(\inc_a[27]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \inc_a[28]_i_1 
       (.I0(e_amp[24]),
        .I1(shift_a[4]),
        .I2(\inc_a[12]_i_4_n_0 ),
        .O(\inc_a[28]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \inc_a[29]_i_1 
       (.I0(e_amp[24]),
        .I1(shift_a[4]),
        .I2(\inc_a[13]_i_4_n_0 ),
        .O(\inc_a[29]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAC0AA00AA00AA00)) 
    \inc_a[2]_i_1 
       (.I0(\inc_a[18]_i_3_n_0 ),
        .I1(shift_a[2]),
        .I2(shift_a[3]),
        .I3(shift_a[4]),
        .I4(\inc_a[2]_i_2_n_0 ),
        .I5(shift_a[1]),
        .O(inc_a_w[2]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \inc_a[2]_i_2 
       (.I0(e_amp[1]),
        .I1(shift_a[0]),
        .I2(e_amp[0]),
        .O(\inc_a[2]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \inc_a[30]_i_1 
       (.I0(e_amp[24]),
        .I1(shift_a[4]),
        .I2(\inc_a[14]_i_4_n_0 ),
        .O(\inc_a[30]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \inc_a[31]_i_1 
       (.I0(e_amp[24]),
        .I1(shift_a[4]),
        .I2(\inc_a[15]_i_4_n_0 ),
        .O(\inc_a[31]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    \inc_a[32]_i_1 
       (.I0(e_amp[24]),
        .I1(shift_a[4]),
        .I2(\inc_a[32]_i_2_n_0 ),
        .O(\inc_a[32]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00000000FBEA5140)) 
    \inc_a[32]_i_2 
       (.I0(shift_a[3]),
        .I1(shift_a[2]),
        .I2(\inc_a[20]_i_2_n_0 ),
        .I3(\inc_a[20]_i_6_n_0 ),
        .I4(e_amp[24]),
        .I5(shift_a[4]),
        .O(\inc_a[32]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    \inc_a[33]_i_1 
       (.I0(e_amp[24]),
        .I1(shift_a[4]),
        .I2(\inc_a[33]_i_2_n_0 ),
        .O(\inc_a[33]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00000000FBEA5140)) 
    \inc_a[33]_i_2 
       (.I0(shift_a[3]),
        .I1(shift_a[2]),
        .I2(\inc_a[21]_i_2_n_0 ),
        .I3(\inc_a[21]_i_7_n_0 ),
        .I4(e_amp[24]),
        .I5(shift_a[4]),
        .O(\inc_a[33]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    \inc_a[34]_i_1 
       (.I0(e_amp[24]),
        .I1(shift_a[4]),
        .I2(\inc_a[34]_i_2_n_0 ),
        .O(\inc_a[34]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00000000FBEA5140)) 
    \inc_a[34]_i_2 
       (.I0(shift_a[3]),
        .I1(shift_a[2]),
        .I2(\inc_a[22]_i_2_n_0 ),
        .I3(\inc_a[22]_i_7_n_0 ),
        .I4(e_amp[24]),
        .I5(shift_a[4]),
        .O(\inc_a[34]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    \inc_a[35]_i_1 
       (.I0(e_amp[24]),
        .I1(shift_a[4]),
        .I2(\inc_a[35]_i_2_n_0 ),
        .O(\inc_a[35]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00000000FEF20E02)) 
    \inc_a[35]_i_2 
       (.I0(\inc_a[23]_i_8_n_0 ),
        .I1(shift_a[2]),
        .I2(shift_a[3]),
        .I3(\inc_a[15]_i_5_n_0 ),
        .I4(e_amp[24]),
        .I5(shift_a[4]),
        .O(\inc_a[35]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAAABAAA8)) 
    \inc_a[36]_i_1 
       (.I0(e_amp[24]),
        .I1(shift_a[4]),
        .I2(shift_a[2]),
        .I3(shift_a[3]),
        .I4(\inc_a[20]_i_2_n_0 ),
        .O(\inc_a[36]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hAAABAAA8)) 
    \inc_a[37]_i_1 
       (.I0(e_amp[24]),
        .I1(shift_a[4]),
        .I2(shift_a[2]),
        .I3(shift_a[3]),
        .I4(\inc_a[21]_i_2_n_0 ),
        .O(\inc_a[37]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hAAABAAA8)) 
    \inc_a[38]_i_1 
       (.I0(e_amp[24]),
        .I1(shift_a[4]),
        .I2(shift_a[2]),
        .I3(shift_a[3]),
        .I4(\inc_a[22]_i_2_n_0 ),
        .O(\inc_a[38]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    \inc_a[39]_i_1 
       (.I0(e_amp[24]),
        .I1(shift_a[4]),
        .I2(\inc_a[39]_i_2_n_0 ),
        .O(\inc_a[39]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00000000F0F0F1E0)) 
    \inc_a[39]_i_2 
       (.I0(shift_a[2]),
        .I1(shift_a[3]),
        .I2(e_amp[24]),
        .I3(e_amp[23]),
        .I4(\inc_a[23]_i_2_n_0 ),
        .I5(shift_a[4]),
        .O(\inc_a[39]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC000)) 
    \inc_a[3]_i_1 
       (.I0(\inc_a[19]_i_3_n_0 ),
        .I1(\inc_a[11]_i_2_n_0 ),
        .I2(shift_a[2]),
        .I3(shift_a[3]),
        .I4(shift_a[4]),
        .O(inc_a_w[3]));
  LUT5 #(
    .INIT(32'hAAAAC000)) 
    \inc_a[4]_i_1 
       (.I0(\inc_a[20]_i_3_n_0 ),
        .I1(\inc_a[12]_i_2_n_0 ),
        .I2(shift_a[2]),
        .I3(shift_a[3]),
        .I4(shift_a[4]),
        .O(inc_a_w[4]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'hAAC0)) 
    \inc_a[5]_i_1 
       (.I0(\inc_a[21]_i_3_n_0 ),
        .I1(\inc_a[13]_i_2_n_0 ),
        .I2(shift_a[3]),
        .I3(shift_a[4]),
        .O(inc_a_w[5]));
  LUT4 #(
    .INIT(16'hAAC0)) 
    \inc_a[6]_i_1 
       (.I0(\inc_a[22]_i_3_n_0 ),
        .I1(\inc_a[14]_i_2_n_0 ),
        .I2(shift_a[3]),
        .I3(shift_a[4]),
        .O(inc_a_w[6]));
  LUT6 #(
    .INIT(64'hAAAAAAAACFC00000)) 
    \inc_a[7]_i_1 
       (.I0(\inc_a[23]_i_4_n_0 ),
        .I1(\inc_a[7]_i_2_n_0 ),
        .I2(shift_a[2]),
        .I3(\inc_a[11]_i_2_n_0 ),
        .I4(shift_a[3]),
        .I5(shift_a[4]),
        .O(inc_a_w[7]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \inc_a[7]_i_2 
       (.I0(e_amp[4]),
        .I1(e_amp[6]),
        .I2(e_amp[3]),
        .I3(shift_a[0]),
        .I4(shift_a[1]),
        .I5(e_amp[5]),
        .O(\inc_a[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAACFC00000)) 
    \inc_a[8]_i_1 
       (.I0(\inc_a[8]_i_2_n_0 ),
        .I1(\inc_a[8]_i_3_n_0 ),
        .I2(shift_a[2]),
        .I3(\inc_a[12]_i_2_n_0 ),
        .I4(shift_a[3]),
        .I5(shift_a[4]),
        .O(inc_a_w[8]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \inc_a[8]_i_2 
       (.I0(\inc_a[20]_i_5_n_0 ),
        .I1(\inc_a[20]_i_2_n_0 ),
        .I2(\inc_a[20]_i_4_n_0 ),
        .I3(shift_a[2]),
        .I4(shift_a[3]),
        .I5(\inc_a[20]_i_6_n_0 ),
        .O(\inc_a[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \inc_a[8]_i_3 
       (.I0(e_amp[5]),
        .I1(e_amp[7]),
        .I2(e_amp[4]),
        .I3(shift_a[0]),
        .I4(shift_a[1]),
        .I5(e_amp[6]),
        .O(\inc_a[8]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF8080000F808)) 
    \inc_a[9]_i_1 
       (.I0(\inc_a[9]_i_2_n_0 ),
        .I1(shift_a[2]),
        .I2(shift_a[3]),
        .I3(\inc_a[9]_i_3_n_0 ),
        .I4(shift_a[4]),
        .I5(\inc_a[9]_i_4_n_0 ),
        .O(inc_a_w[9]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \inc_a[9]_i_2 
       (.I0(shift_a[0]),
        .I1(shift_a[1]),
        .I2(e_amp[0]),
        .O(\inc_a[9]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \inc_a[9]_i_3 
       (.I0(\inc_a[21]_i_4_n_0 ),
        .I1(shift_a[2]),
        .I2(\inc_a[17]_i_4_n_0 ),
        .O(\inc_a[9]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \inc_a[9]_i_4 
       (.I0(\inc_a[21]_i_6_n_0 ),
        .I1(\inc_a[21]_i_2_n_0 ),
        .I2(\inc_a[21]_i_5_n_0 ),
        .I3(shift_a[2]),
        .I4(shift_a[3]),
        .I5(\inc_a[21]_i_7_n_0 ),
        .O(\inc_a[9]_i_4_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \inc_a_reg[0] 
       (.C(clk),
        .CE(s1),
        .D(inc_a_w[0]),
        .Q(inc_a[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_a_reg[10] 
       (.C(clk),
        .CE(s1),
        .D(inc_a_w[10]),
        .Q(inc_a[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_a_reg[11] 
       (.C(clk),
        .CE(s1),
        .D(inc_a_w[11]),
        .Q(inc_a[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_a_reg[12] 
       (.C(clk),
        .CE(s1),
        .D(inc_a_w[12]),
        .Q(inc_a[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_a_reg[13] 
       (.C(clk),
        .CE(s1),
        .D(inc_a_w[13]),
        .Q(inc_a[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_a_reg[14] 
       (.C(clk),
        .CE(s1),
        .D(inc_a_w[14]),
        .Q(inc_a[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_a_reg[15] 
       (.C(clk),
        .CE(s1),
        .D(inc_a_w[15]),
        .Q(inc_a[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_a_reg[16] 
       (.C(clk),
        .CE(s1),
        .D(inc_a_w[16]),
        .Q(inc_a[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_a_reg[17] 
       (.C(clk),
        .CE(s1),
        .D(inc_a_w[17]),
        .Q(inc_a[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_a_reg[18] 
       (.C(clk),
        .CE(s1),
        .D(inc_a_w[18]),
        .Q(inc_a[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_a_reg[19] 
       (.C(clk),
        .CE(s1),
        .D(inc_a_w[19]),
        .Q(inc_a[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_a_reg[1] 
       (.C(clk),
        .CE(s1),
        .D(inc_a_w[1]),
        .Q(inc_a[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_a_reg[20] 
       (.C(clk),
        .CE(s1),
        .D(inc_a_w[20]),
        .Q(inc_a[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_a_reg[21] 
       (.C(clk),
        .CE(s1),
        .D(inc_a_w[21]),
        .Q(inc_a[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_a_reg[22] 
       (.C(clk),
        .CE(s1),
        .D(inc_a_w[22]),
        .Q(inc_a[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_a_reg[23] 
       (.C(clk),
        .CE(s1),
        .D(inc_a_w[23]),
        .Q(inc_a[23]),
        .R(1'b0));
  FDSE #(
    .INIT(1'b0)) 
    \inc_a_reg[24] 
       (.C(clk),
        .CE(s1),
        .D(\inc_a[24]_i_1_n_0 ),
        .Q(inc_a[24]),
        .S(1'b0));
  FDSE #(
    .INIT(1'b0)) 
    \inc_a_reg[25] 
       (.C(clk),
        .CE(s1),
        .D(\inc_a[25]_i_1_n_0 ),
        .Q(inc_a[25]),
        .S(1'b0));
  FDSE #(
    .INIT(1'b0)) 
    \inc_a_reg[26] 
       (.C(clk),
        .CE(s1),
        .D(\inc_a[26]_i_1_n_0 ),
        .Q(inc_a[26]),
        .S(1'b0));
  FDSE #(
    .INIT(1'b0)) 
    \inc_a_reg[27] 
       (.C(clk),
        .CE(s1),
        .D(\inc_a[27]_i_1_n_0 ),
        .Q(inc_a[27]),
        .S(1'b0));
  FDSE #(
    .INIT(1'b0)) 
    \inc_a_reg[28] 
       (.C(clk),
        .CE(s1),
        .D(\inc_a[28]_i_1_n_0 ),
        .Q(inc_a[28]),
        .S(1'b0));
  FDSE #(
    .INIT(1'b0)) 
    \inc_a_reg[29] 
       (.C(clk),
        .CE(s1),
        .D(\inc_a[29]_i_1_n_0 ),
        .Q(inc_a[29]),
        .S(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_a_reg[2] 
       (.C(clk),
        .CE(s1),
        .D(inc_a_w[2]),
        .Q(inc_a[2]),
        .R(1'b0));
  FDSE #(
    .INIT(1'b0)) 
    \inc_a_reg[30] 
       (.C(clk),
        .CE(s1),
        .D(\inc_a[30]_i_1_n_0 ),
        .Q(inc_a[30]),
        .S(1'b0));
  FDSE #(
    .INIT(1'b0)) 
    \inc_a_reg[31] 
       (.C(clk),
        .CE(s1),
        .D(\inc_a[31]_i_1_n_0 ),
        .Q(inc_a[31]),
        .S(1'b0));
  FDSE #(
    .INIT(1'b0)) 
    \inc_a_reg[32] 
       (.C(clk),
        .CE(s1),
        .D(\inc_a[32]_i_1_n_0 ),
        .Q(inc_a[32]),
        .S(1'b0));
  FDSE #(
    .INIT(1'b0)) 
    \inc_a_reg[33] 
       (.C(clk),
        .CE(s1),
        .D(\inc_a[33]_i_1_n_0 ),
        .Q(inc_a[33]),
        .S(1'b0));
  FDSE #(
    .INIT(1'b0)) 
    \inc_a_reg[34] 
       (.C(clk),
        .CE(s1),
        .D(\inc_a[34]_i_1_n_0 ),
        .Q(inc_a[34]),
        .S(1'b0));
  FDSE #(
    .INIT(1'b0)) 
    \inc_a_reg[35] 
       (.C(clk),
        .CE(s1),
        .D(\inc_a[35]_i_1_n_0 ),
        .Q(inc_a[35]),
        .S(1'b0));
  FDSE #(
    .INIT(1'b0)) 
    \inc_a_reg[36] 
       (.C(clk),
        .CE(s1),
        .D(\inc_a[36]_i_1_n_0 ),
        .Q(inc_a[36]),
        .S(1'b0));
  FDSE #(
    .INIT(1'b0)) 
    \inc_a_reg[37] 
       (.C(clk),
        .CE(s1),
        .D(\inc_a[37]_i_1_n_0 ),
        .Q(inc_a[37]),
        .S(1'b0));
  FDSE #(
    .INIT(1'b0)) 
    \inc_a_reg[38] 
       (.C(clk),
        .CE(s1),
        .D(\inc_a[38]_i_1_n_0 ),
        .Q(inc_a[38]),
        .S(1'b0));
  FDSE #(
    .INIT(1'b0)) 
    \inc_a_reg[39] 
       (.C(clk),
        .CE(s1),
        .D(\inc_a[39]_i_1_n_0 ),
        .Q(inc_a[39]),
        .S(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_a_reg[3] 
       (.C(clk),
        .CE(s1),
        .D(inc_a_w[3]),
        .Q(inc_a[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_a_reg[41] 
       (.C(clk),
        .CE(s1),
        .D(e_amp[24]),
        .Q(inc_a[41]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_a_reg[4] 
       (.C(clk),
        .CE(s1),
        .D(inc_a_w[4]),
        .Q(inc_a[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_a_reg[5] 
       (.C(clk),
        .CE(s1),
        .D(inc_a_w[5]),
        .Q(inc_a[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_a_reg[6] 
       (.C(clk),
        .CE(s1),
        .D(inc_a_w[6]),
        .Q(inc_a[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_a_reg[7] 
       (.C(clk),
        .CE(s1),
        .D(inc_a_w[7]),
        .Q(inc_a[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_a_reg[8] 
       (.C(clk),
        .CE(s1),
        .D(inc_a_w[8]),
        .Q(inc_a[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_a_reg[9] 
       (.C(clk),
        .CE(s1),
        .D(inc_a_w[9]),
        .Q(inc_a[9]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h0200000000000000)) 
    \inc_p[11]_i_10 
       (.I0(shift_p[2]),
        .I1(shift_p[4]),
        .I2(shift_p[3]),
        .I3(e_ph[0]),
        .I4(shift_p[0]),
        .I5(shift_p[1]),
        .O(\inc_p[11]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \inc_p[11]_i_11 
       (.I0(\inc_p[23]_i_17_n_0 ),
        .I1(shift_p[2]),
        .I2(\inc_p[7]_i_6_n_0 ),
        .O(\inc_p[11]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hFF00FF00B84700FF)) 
    \inc_p[11]_i_2 
       (.I0(\inc_p[35]_i_6_n_0 ),
        .I1(shift_p[3]),
        .I2(\inc_p[27]_i_6_n_0 ),
        .I3(phase_inv),
        .I4(shift_p[4]),
        .I5(\inc_p[11]_i_6_n_0 ),
        .O(\inc_p[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA695A695A6A69595)) 
    \inc_p[11]_i_3 
       (.I0(phase_inv),
        .I1(shift_p[4]),
        .I2(\inc_p[27]_i_7_n_0 ),
        .I3(\inc_p[11]_i_7_n_0 ),
        .I4(\inc_p[11]_i_8_n_0 ),
        .I5(shift_p[3]),
        .O(\inc_p[11]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA9A959595)) 
    \inc_p[11]_i_4 
       (.I0(phase_inv),
        .I1(\inc_p[27]_i_8_n_0 ),
        .I2(shift_p[4]),
        .I3(\inc_p[11]_i_9_n_0 ),
        .I4(shift_p[3]),
        .I5(\inc_p[11]_i_10_n_0 ),
        .O(\inc_p[11]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hA6959595)) 
    \inc_p[11]_i_5 
       (.I0(phase_inv),
        .I1(shift_p[4]),
        .I2(\inc_p[27]_i_9_n_0 ),
        .I3(\inc_p[11]_i_11_n_0 ),
        .I4(shift_p[3]),
        .O(\inc_p[11]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0000AAF00000CC00)) 
    \inc_p[11]_i_6 
       (.I0(\inc_p[23]_i_14_n_0 ),
        .I1(\inc_p[19]_i_10_n_0 ),
        .I2(\inc_p[3]_i_7_n_0 ),
        .I3(shift_p[3]),
        .I4(shift_p[4]),
        .I5(shift_p[2]),
        .O(\inc_p[11]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \inc_p[11]_i_7 
       (.I0(\inc_p[23]_i_15_n_0 ),
        .I1(shift_p[2]),
        .I2(\inc_p[19]_i_11_n_0 ),
        .O(\inc_p[11]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h88800080)) 
    \inc_p[11]_i_8 
       (.I0(shift_p[2]),
        .I1(shift_p[1]),
        .I2(e_ph[0]),
        .I3(shift_p[0]),
        .I4(e_ph[1]),
        .O(\inc_p[11]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \inc_p[11]_i_9 
       (.I0(\inc_p[23]_i_16_n_0 ),
        .I1(shift_p[2]),
        .I2(\inc_p[19]_i_12_n_0 ),
        .O(\inc_p[11]_i_9_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \inc_p[15]_i_10 
       (.I0(\inc_p[27]_i_12_n_0 ),
        .I1(shift_p[2]),
        .I2(\inc_p[23]_i_16_n_0 ),
        .O(\inc_p[15]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'hB8888888)) 
    \inc_p[15]_i_11 
       (.I0(\inc_p[19]_i_12_n_0 ),
        .I1(shift_p[2]),
        .I2(shift_p[1]),
        .I3(shift_p[0]),
        .I4(e_ph[0]),
        .O(\inc_p[15]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h0000AAF00000CC00)) 
    \inc_p[15]_i_12 
       (.I0(\inc_p[27]_i_13_n_0 ),
        .I1(\inc_p[23]_i_17_n_0 ),
        .I2(\inc_p[7]_i_6_n_0 ),
        .I3(shift_p[3]),
        .I4(shift_p[4]),
        .I5(shift_p[2]),
        .O(\inc_p[15]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hA695A695A6A69595)) 
    \inc_p[15]_i_2 
       (.I0(phase_inv),
        .I1(shift_p[4]),
        .I2(\inc_p[31]_i_6_n_0 ),
        .I3(\inc_p[15]_i_6_n_0 ),
        .I4(\inc_p[15]_i_7_n_0 ),
        .I5(shift_p[3]),
        .O(\inc_p[15]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA695A695A6A69595)) 
    \inc_p[15]_i_3 
       (.I0(phase_inv),
        .I1(shift_p[4]),
        .I2(\inc_p[31]_i_7_n_0 ),
        .I3(\inc_p[15]_i_8_n_0 ),
        .I4(\inc_p[15]_i_9_n_0 ),
        .I5(shift_p[3]),
        .O(\inc_p[15]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hA695A695A6A69595)) 
    \inc_p[15]_i_4 
       (.I0(phase_inv),
        .I1(shift_p[4]),
        .I2(\inc_p[31]_i_8_n_0 ),
        .I3(\inc_p[15]_i_10_n_0 ),
        .I4(\inc_p[15]_i_11_n_0 ),
        .I5(shift_p[3]),
        .O(\inc_p[15]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hAA95)) 
    \inc_p[15]_i_5 
       (.I0(phase_inv),
        .I1(\inc_p[31]_i_9_n_0 ),
        .I2(shift_p[4]),
        .I3(\inc_p[15]_i_12_n_0 ),
        .O(\inc_p[15]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \inc_p[15]_i_6 
       (.I0(\inc_p[27]_i_10_n_0 ),
        .I1(shift_p[2]),
        .I2(\inc_p[23]_i_14_n_0 ),
        .O(\inc_p[15]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \inc_p[15]_i_7 
       (.I0(\inc_p[19]_i_10_n_0 ),
        .I1(shift_p[2]),
        .I2(\inc_p[3]_i_7_n_0 ),
        .O(\inc_p[15]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \inc_p[15]_i_8 
       (.I0(\inc_p[27]_i_11_n_0 ),
        .I1(shift_p[2]),
        .I2(\inc_p[23]_i_15_n_0 ),
        .O(\inc_p[15]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAACFC00000)) 
    \inc_p[15]_i_9 
       (.I0(\inc_p[19]_i_11_n_0 ),
        .I1(e_ph[1]),
        .I2(shift_p[0]),
        .I3(e_ph[0]),
        .I4(shift_p[1]),
        .I5(shift_p[2]),
        .O(\inc_p[15]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[19]_i_10 
       (.I0(e_ph[6]),
        .I1(e_ph[5]),
        .I2(shift_p[1]),
        .I3(e_ph[4]),
        .I4(shift_p[0]),
        .I5(e_ph[3]),
        .O(\inc_p[19]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[19]_i_11 
       (.I0(e_ph[5]),
        .I1(e_ph[4]),
        .I2(shift_p[1]),
        .I3(e_ph[3]),
        .I4(shift_p[0]),
        .I5(e_ph[2]),
        .O(\inc_p[19]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[19]_i_12 
       (.I0(e_ph[4]),
        .I1(e_ph[3]),
        .I2(shift_p[1]),
        .I3(e_ph[2]),
        .I4(shift_p[0]),
        .I5(e_ph[1]),
        .O(\inc_p[19]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hA9A9A9595959A959)) 
    \inc_p[19]_i_2 
       (.I0(phase_inv),
        .I1(\inc_p[19]_i_6_n_0 ),
        .I2(shift_p[4]),
        .I3(\inc_p[35]_i_6_n_0 ),
        .I4(shift_p[3]),
        .I5(e_ph[24]),
        .O(\inc_p[19]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hA959)) 
    \inc_p[19]_i_3 
       (.I0(phase_inv),
        .I1(\inc_p[19]_i_7_n_0 ),
        .I2(shift_p[4]),
        .I3(\inc_p[35]_i_7_n_0 ),
        .O(\inc_p[19]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hA959)) 
    \inc_p[19]_i_4 
       (.I0(phase_inv),
        .I1(\inc_p[19]_i_8_n_0 ),
        .I2(shift_p[4]),
        .I3(\inc_p[35]_i_8_n_0 ),
        .O(\inc_p[19]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hA959)) 
    \inc_p[19]_i_5 
       (.I0(phase_inv),
        .I1(\inc_p[19]_i_9_n_0 ),
        .I2(shift_p[4]),
        .I3(\inc_p[35]_i_9_n_0 ),
        .O(\inc_p[19]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[19]_i_6 
       (.I0(\inc_p[31]_i_10_n_0 ),
        .I1(\inc_p[27]_i_10_n_0 ),
        .I2(shift_p[3]),
        .I3(\inc_p[23]_i_14_n_0 ),
        .I4(shift_p[2]),
        .I5(\inc_p[19]_i_10_n_0 ),
        .O(\inc_p[19]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[19]_i_7 
       (.I0(\inc_p[31]_i_11_n_0 ),
        .I1(\inc_p[27]_i_11_n_0 ),
        .I2(shift_p[3]),
        .I3(\inc_p[23]_i_15_n_0 ),
        .I4(shift_p[2]),
        .I5(\inc_p[19]_i_11_n_0 ),
        .O(\inc_p[19]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[19]_i_8 
       (.I0(\inc_p[31]_i_12_n_0 ),
        .I1(\inc_p[27]_i_12_n_0 ),
        .I2(shift_p[3]),
        .I3(\inc_p[23]_i_16_n_0 ),
        .I4(shift_p[2]),
        .I5(\inc_p[19]_i_12_n_0 ),
        .O(\inc_p[19]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[19]_i_9 
       (.I0(\inc_p[31]_i_13_n_0 ),
        .I1(\inc_p[27]_i_13_n_0 ),
        .I2(shift_p[3]),
        .I3(\inc_p[23]_i_17_n_0 ),
        .I4(shift_p[2]),
        .I5(\inc_p[7]_i_6_n_0 ),
        .O(\inc_p[19]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[23]_i_10 
       (.I0(\inc_p[35]_i_13_n_0 ),
        .I1(\inc_p[31]_i_12_n_0 ),
        .I2(shift_p[3]),
        .I3(\inc_p[27]_i_12_n_0 ),
        .I4(shift_p[2]),
        .I5(\inc_p[23]_i_16_n_0 ),
        .O(\inc_p[23]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'hFE02)) 
    \inc_p[23]_i_11 
       (.I0(\inc_p[37]_i_4_n_0 ),
        .I1(shift_p[2]),
        .I2(shift_p[3]),
        .I3(e_ph[24]),
        .O(\inc_p[23]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[23]_i_12 
       (.I0(\inc_p[35]_i_14_n_0 ),
        .I1(\inc_p[31]_i_13_n_0 ),
        .I2(shift_p[3]),
        .I3(\inc_p[27]_i_13_n_0 ),
        .I4(shift_p[2]),
        .I5(\inc_p[23]_i_17_n_0 ),
        .O(\inc_p[23]_i_12_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'hFE02)) 
    \inc_p[23]_i_13 
       (.I0(\inc_p[37]_i_5_n_0 ),
        .I1(shift_p[2]),
        .I2(shift_p[3]),
        .I3(e_ph[24]),
        .O(\inc_p[23]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[23]_i_14 
       (.I0(e_ph[10]),
        .I1(e_ph[9]),
        .I2(shift_p[1]),
        .I3(e_ph[8]),
        .I4(shift_p[0]),
        .I5(e_ph[7]),
        .O(\inc_p[23]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[23]_i_15 
       (.I0(e_ph[9]),
        .I1(e_ph[8]),
        .I2(shift_p[1]),
        .I3(e_ph[7]),
        .I4(shift_p[0]),
        .I5(e_ph[6]),
        .O(\inc_p[23]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[23]_i_16 
       (.I0(e_ph[8]),
        .I1(e_ph[7]),
        .I2(shift_p[1]),
        .I3(e_ph[6]),
        .I4(shift_p[0]),
        .I5(e_ph[5]),
        .O(\inc_p[23]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[23]_i_17 
       (.I0(e_ph[7]),
        .I1(e_ph[6]),
        .I2(shift_p[1]),
        .I3(e_ph[5]),
        .I4(shift_p[0]),
        .I5(e_ph[4]),
        .O(\inc_p[23]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'h9AAA9A5A95A59555)) 
    \inc_p[23]_i_2 
       (.I0(phase_inv),
        .I1(e_ph[24]),
        .I2(shift_p[4]),
        .I3(shift_p[3]),
        .I4(\inc_p[23]_i_6_n_0 ),
        .I5(\inc_p[23]_i_7_n_0 ),
        .O(\inc_p[23]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h9AAA9A5A95A59555)) 
    \inc_p[23]_i_3 
       (.I0(phase_inv),
        .I1(e_ph[24]),
        .I2(shift_p[4]),
        .I3(shift_p[3]),
        .I4(\inc_p[23]_i_8_n_0 ),
        .I5(\inc_p[23]_i_9_n_0 ),
        .O(\inc_p[23]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hA959)) 
    \inc_p[23]_i_4 
       (.I0(phase_inv),
        .I1(\inc_p[23]_i_10_n_0 ),
        .I2(shift_p[4]),
        .I3(\inc_p[23]_i_11_n_0 ),
        .O(\inc_p[23]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hA959)) 
    \inc_p[23]_i_5 
       (.I0(phase_inv),
        .I1(\inc_p[23]_i_12_n_0 ),
        .I2(shift_p[4]),
        .I3(\inc_p[23]_i_13_n_0 ),
        .O(\inc_p[23]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hFFFE0010)) 
    \inc_p[23]_i_6 
       (.I0(shift_p[1]),
        .I1(shift_p[0]),
        .I2(e_ph[23]),
        .I3(shift_p[2]),
        .I4(e_ph[24]),
        .O(\inc_p[23]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[23]_i_7 
       (.I0(\inc_p[35]_i_10_n_0 ),
        .I1(\inc_p[31]_i_10_n_0 ),
        .I2(shift_p[3]),
        .I3(\inc_p[27]_i_10_n_0 ),
        .I4(shift_p[2]),
        .I5(\inc_p[23]_i_14_n_0 ),
        .O(\inc_p[23]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFEFEA00004540)) 
    \inc_p[23]_i_8 
       (.I0(shift_p[1]),
        .I1(e_ph[23]),
        .I2(shift_p[0]),
        .I3(e_ph[22]),
        .I4(shift_p[2]),
        .I5(e_ph[24]),
        .O(\inc_p[23]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[23]_i_9 
       (.I0(\inc_p[35]_i_12_n_0 ),
        .I1(\inc_p[31]_i_11_n_0 ),
        .I2(shift_p[3]),
        .I3(\inc_p[27]_i_11_n_0 ),
        .I4(shift_p[2]),
        .I5(\inc_p[23]_i_15_n_0 ),
        .O(\inc_p[23]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[27]_i_10 
       (.I0(e_ph[14]),
        .I1(e_ph[13]),
        .I2(shift_p[1]),
        .I3(e_ph[12]),
        .I4(shift_p[0]),
        .I5(e_ph[11]),
        .O(\inc_p[27]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[27]_i_11 
       (.I0(e_ph[13]),
        .I1(e_ph[12]),
        .I2(shift_p[1]),
        .I3(e_ph[11]),
        .I4(shift_p[0]),
        .I5(e_ph[10]),
        .O(\inc_p[27]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[27]_i_12 
       (.I0(e_ph[12]),
        .I1(e_ph[11]),
        .I2(shift_p[1]),
        .I3(e_ph[10]),
        .I4(shift_p[0]),
        .I5(e_ph[9]),
        .O(\inc_p[27]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[27]_i_13 
       (.I0(e_ph[11]),
        .I1(e_ph[10]),
        .I2(shift_p[1]),
        .I3(e_ph[9]),
        .I4(shift_p[0]),
        .I5(e_ph[8]),
        .O(\inc_p[27]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hFF00B84700FFB847)) 
    \inc_p[27]_i_2 
       (.I0(\inc_p[35]_i_6_n_0 ),
        .I1(shift_p[3]),
        .I2(\inc_p[27]_i_6_n_0 ),
        .I3(phase_inv),
        .I4(shift_p[4]),
        .I5(e_ph[24]),
        .O(\inc_p[27]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hA695)) 
    \inc_p[27]_i_3 
       (.I0(phase_inv),
        .I1(shift_p[4]),
        .I2(e_ph[24]),
        .I3(\inc_p[27]_i_7_n_0 ),
        .O(\inc_p[27]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hA695)) 
    \inc_p[27]_i_4 
       (.I0(phase_inv),
        .I1(shift_p[4]),
        .I2(e_ph[24]),
        .I3(\inc_p[27]_i_8_n_0 ),
        .O(\inc_p[27]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hA695)) 
    \inc_p[27]_i_5 
       (.I0(phase_inv),
        .I1(shift_p[4]),
        .I2(e_ph[24]),
        .I3(\inc_p[27]_i_9_n_0 ),
        .O(\inc_p[27]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \inc_p[27]_i_6 
       (.I0(\inc_p[31]_i_10_n_0 ),
        .I1(shift_p[2]),
        .I2(\inc_p[27]_i_10_n_0 ),
        .O(\inc_p[27]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[27]_i_7 
       (.I0(\inc_p[35]_i_11_n_0 ),
        .I1(\inc_p[35]_i_12_n_0 ),
        .I2(shift_p[3]),
        .I3(\inc_p[31]_i_11_n_0 ),
        .I4(shift_p[2]),
        .I5(\inc_p[27]_i_11_n_0 ),
        .O(\inc_p[27]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[27]_i_8 
       (.I0(\inc_p[37]_i_4_n_0 ),
        .I1(\inc_p[35]_i_13_n_0 ),
        .I2(shift_p[3]),
        .I3(\inc_p[31]_i_12_n_0 ),
        .I4(shift_p[2]),
        .I5(\inc_p[27]_i_12_n_0 ),
        .O(\inc_p[27]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[27]_i_9 
       (.I0(\inc_p[37]_i_5_n_0 ),
        .I1(\inc_p[35]_i_14_n_0 ),
        .I2(shift_p[3]),
        .I3(\inc_p[31]_i_13_n_0 ),
        .I4(shift_p[2]),
        .I5(\inc_p[27]_i_13_n_0 ),
        .O(\inc_p[27]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[31]_i_10 
       (.I0(e_ph[18]),
        .I1(e_ph[17]),
        .I2(shift_p[1]),
        .I3(e_ph[16]),
        .I4(shift_p[0]),
        .I5(e_ph[15]),
        .O(\inc_p[31]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[31]_i_11 
       (.I0(e_ph[17]),
        .I1(e_ph[16]),
        .I2(shift_p[1]),
        .I3(e_ph[15]),
        .I4(shift_p[0]),
        .I5(e_ph[14]),
        .O(\inc_p[31]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[31]_i_12 
       (.I0(e_ph[16]),
        .I1(e_ph[15]),
        .I2(shift_p[1]),
        .I3(e_ph[14]),
        .I4(shift_p[0]),
        .I5(e_ph[13]),
        .O(\inc_p[31]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[31]_i_13 
       (.I0(e_ph[15]),
        .I1(e_ph[14]),
        .I2(shift_p[1]),
        .I3(e_ph[13]),
        .I4(shift_p[0]),
        .I5(e_ph[12]),
        .O(\inc_p[31]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'hA695)) 
    \inc_p[31]_i_2 
       (.I0(phase_inv),
        .I1(shift_p[4]),
        .I2(e_ph[24]),
        .I3(\inc_p[31]_i_6_n_0 ),
        .O(\inc_p[31]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hA695)) 
    \inc_p[31]_i_3 
       (.I0(phase_inv),
        .I1(shift_p[4]),
        .I2(e_ph[24]),
        .I3(\inc_p[31]_i_7_n_0 ),
        .O(\inc_p[31]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hA695)) 
    \inc_p[31]_i_4 
       (.I0(phase_inv),
        .I1(shift_p[4]),
        .I2(e_ph[24]),
        .I3(\inc_p[31]_i_8_n_0 ),
        .O(\inc_p[31]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hA695)) 
    \inc_p[31]_i_5 
       (.I0(phase_inv),
        .I1(shift_p[4]),
        .I2(e_ph[24]),
        .I3(\inc_p[31]_i_9_n_0 ),
        .O(\inc_p[31]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \inc_p[31]_i_6 
       (.I0(\inc_p[23]_i_6_n_0 ),
        .I1(shift_p[3]),
        .I2(\inc_p[35]_i_10_n_0 ),
        .I3(shift_p[2]),
        .I4(\inc_p[31]_i_10_n_0 ),
        .O(\inc_p[31]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \inc_p[31]_i_7 
       (.I0(\inc_p[23]_i_8_n_0 ),
        .I1(shift_p[3]),
        .I2(\inc_p[35]_i_12_n_0 ),
        .I3(shift_p[2]),
        .I4(\inc_p[31]_i_11_n_0 ),
        .O(\inc_p[31]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hCFC0AFAFCFC0A0A0)) 
    \inc_p[31]_i_8 
       (.I0(\inc_p[37]_i_4_n_0 ),
        .I1(e_ph[24]),
        .I2(shift_p[3]),
        .I3(\inc_p[35]_i_13_n_0 ),
        .I4(shift_p[2]),
        .I5(\inc_p[31]_i_12_n_0 ),
        .O(\inc_p[31]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hCFC0AFAFCFC0A0A0)) 
    \inc_p[31]_i_9 
       (.I0(\inc_p[37]_i_5_n_0 ),
        .I1(e_ph[24]),
        .I2(shift_p[3]),
        .I3(\inc_p[35]_i_14_n_0 ),
        .I4(shift_p[2]),
        .I5(\inc_p[31]_i_13_n_0 ),
        .O(\inc_p[31]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[35]_i_10 
       (.I0(e_ph[22]),
        .I1(e_ph[21]),
        .I2(shift_p[1]),
        .I3(e_ph[20]),
        .I4(shift_p[0]),
        .I5(e_ph[19]),
        .O(\inc_p[35]_i_10_n_0 ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \inc_p[35]_i_11 
       (.I0(e_ph[24]),
        .I1(shift_p[1]),
        .I2(e_ph[23]),
        .I3(shift_p[0]),
        .I4(e_ph[22]),
        .O(\inc_p[35]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[35]_i_12 
       (.I0(e_ph[21]),
        .I1(e_ph[20]),
        .I2(shift_p[1]),
        .I3(e_ph[19]),
        .I4(shift_p[0]),
        .I5(e_ph[18]),
        .O(\inc_p[35]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[35]_i_13 
       (.I0(e_ph[20]),
        .I1(e_ph[19]),
        .I2(shift_p[1]),
        .I3(e_ph[18]),
        .I4(shift_p[0]),
        .I5(e_ph[17]),
        .O(\inc_p[35]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[35]_i_14 
       (.I0(e_ph[19]),
        .I1(e_ph[18]),
        .I2(shift_p[1]),
        .I3(e_ph[17]),
        .I4(shift_p[0]),
        .I5(e_ph[16]),
        .O(\inc_p[35]_i_14_n_0 ));
  LUT5 #(
    .INIT(32'hA5A6A595)) 
    \inc_p[35]_i_2 
       (.I0(phase_inv),
        .I1(shift_p[4]),
        .I2(e_ph[24]),
        .I3(shift_p[3]),
        .I4(\inc_p[35]_i_6_n_0 ),
        .O(\inc_p[35]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hA695)) 
    \inc_p[35]_i_3 
       (.I0(phase_inv),
        .I1(shift_p[4]),
        .I2(e_ph[24]),
        .I3(\inc_p[35]_i_7_n_0 ),
        .O(\inc_p[35]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hA695)) 
    \inc_p[35]_i_4 
       (.I0(phase_inv),
        .I1(shift_p[4]),
        .I2(e_ph[24]),
        .I3(\inc_p[35]_i_8_n_0 ),
        .O(\inc_p[35]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hA695)) 
    \inc_p[35]_i_5 
       (.I0(phase_inv),
        .I1(shift_p[4]),
        .I2(e_ph[24]),
        .I3(\inc_p[35]_i_9_n_0 ),
        .O(\inc_p[35]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hCDC8FFFFCDC80000)) 
    \inc_p[35]_i_6 
       (.I0(shift_p[1]),
        .I1(e_ph[24]),
        .I2(shift_p[0]),
        .I3(e_ph[23]),
        .I4(shift_p[2]),
        .I5(\inc_p[35]_i_10_n_0 ),
        .O(\inc_p[35]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hFFB800B8)) 
    \inc_p[35]_i_7 
       (.I0(\inc_p[35]_i_11_n_0 ),
        .I1(shift_p[2]),
        .I2(\inc_p[35]_i_12_n_0 ),
        .I3(shift_p[3]),
        .I4(e_ph[24]),
        .O(\inc_p[35]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'hFFB800B8)) 
    \inc_p[35]_i_8 
       (.I0(\inc_p[37]_i_4_n_0 ),
        .I1(shift_p[2]),
        .I2(\inc_p[35]_i_13_n_0 ),
        .I3(shift_p[3]),
        .I4(e_ph[24]),
        .O(\inc_p[35]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'hFFB800B8)) 
    \inc_p[35]_i_9 
       (.I0(\inc_p[37]_i_5_n_0 ),
        .I1(shift_p[2]),
        .I2(\inc_p[35]_i_14_n_0 ),
        .I3(shift_p[3]),
        .I4(e_ph[24]),
        .O(\inc_p[35]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hA5A5A5A6A5A5A595)) 
    \inc_p[37]_i_2 
       (.I0(phase_inv),
        .I1(shift_p[4]),
        .I2(e_ph[24]),
        .I3(shift_p[3]),
        .I4(shift_p[2]),
        .I5(\inc_p[37]_i_4_n_0 ),
        .O(\inc_p[37]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA5A5A5A6A5A5A595)) 
    \inc_p[37]_i_3 
       (.I0(phase_inv),
        .I1(shift_p[4]),
        .I2(e_ph[24]),
        .I3(shift_p[3]),
        .I4(shift_p[2]),
        .I5(\inc_p[37]_i_5_n_0 ),
        .O(\inc_p[37]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[37]_i_4 
       (.I0(e_ph[24]),
        .I1(e_ph[23]),
        .I2(shift_p[1]),
        .I3(e_ph[22]),
        .I4(shift_p[0]),
        .I5(e_ph[21]),
        .O(\inc_p[37]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[37]_i_5 
       (.I0(e_ph[23]),
        .I1(e_ph[22]),
        .I2(shift_p[1]),
        .I3(e_ph[21]),
        .I4(shift_p[0]),
        .I5(e_ph[20]),
        .O(\inc_p[37]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \inc_p[3]_i_2 
       (.I0(phase_inv),
        .O(p_0_out));
  LUT6 #(
    .INIT(64'hAA95AA5555955555)) 
    \inc_p[3]_i_3 
       (.I0(phase_inv),
        .I1(shift_p[2]),
        .I2(shift_p[3]),
        .I3(shift_p[4]),
        .I4(\inc_p[3]_i_7_n_0 ),
        .I5(\inc_p[19]_i_6_n_0 ),
        .O(\inc_p[3]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hA6959595)) 
    \inc_p[3]_i_4 
       (.I0(phase_inv),
        .I1(shift_p[4]),
        .I2(\inc_p[19]_i_7_n_0 ),
        .I3(\inc_p[11]_i_8_n_0 ),
        .I4(shift_p[3]),
        .O(\inc_p[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAA95AA5555955555)) 
    \inc_p[3]_i_5 
       (.I0(phase_inv),
        .I1(shift_p[2]),
        .I2(shift_p[3]),
        .I3(shift_p[4]),
        .I4(\inc_p[3]_i_8_n_0 ),
        .I5(\inc_p[19]_i_8_n_0 ),
        .O(\inc_p[3]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \inc_p[3]_i_6 
       (.I0(shift_p[4]),
        .I1(\inc_p[19]_i_9_n_0 ),
        .O(\inc_p[3]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hAFA0C0C0)) 
    \inc_p[3]_i_7 
       (.I0(e_ph[2]),
        .I1(e_ph[1]),
        .I2(shift_p[1]),
        .I3(e_ph[0]),
        .I4(shift_p[0]),
        .O(\inc_p[3]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \inc_p[3]_i_8 
       (.I0(shift_p[1]),
        .I1(shift_p[0]),
        .I2(e_ph[0]),
        .O(\inc_p[3]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hA6959595)) 
    \inc_p[7]_i_2 
       (.I0(phase_inv),
        .I1(shift_p[4]),
        .I2(\inc_p[23]_i_7_n_0 ),
        .I3(\inc_p[15]_i_7_n_0 ),
        .I4(shift_p[3]),
        .O(\inc_p[7]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA6959595)) 
    \inc_p[7]_i_3 
       (.I0(phase_inv),
        .I1(shift_p[4]),
        .I2(\inc_p[23]_i_9_n_0 ),
        .I3(\inc_p[15]_i_9_n_0 ),
        .I4(shift_p[3]),
        .O(\inc_p[7]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hA6959595)) 
    \inc_p[7]_i_4 
       (.I0(phase_inv),
        .I1(shift_p[4]),
        .I2(\inc_p[23]_i_10_n_0 ),
        .I3(\inc_p[15]_i_11_n_0 ),
        .I4(shift_p[3]),
        .O(\inc_p[7]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAA95AA5555955555)) 
    \inc_p[7]_i_5 
       (.I0(phase_inv),
        .I1(shift_p[2]),
        .I2(shift_p[3]),
        .I3(shift_p[4]),
        .I4(\inc_p[7]_i_6_n_0 ),
        .I5(\inc_p[23]_i_12_n_0 ),
        .O(\inc_p[7]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \inc_p[7]_i_6 
       (.I0(e_ph[3]),
        .I1(e_ph[2]),
        .I2(shift_p[1]),
        .I3(e_ph[1]),
        .I4(shift_p[0]),
        .I5(e_ph[0]),
        .O(\inc_p[7]_i_6_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[0] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[3]_i_1_n_7 ),
        .Q(in[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[10] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[11]_i_1_n_5 ),
        .Q(in[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[11] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[11]_i_1_n_4 ),
        .Q(in[11]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \inc_p_reg[11]_i_1 
       (.CI(\inc_p_reg[7]_i_1_n_0 ),
        .CO({\inc_p_reg[11]_i_1_n_0 ,\inc_p_reg[11]_i_1_n_1 ,\inc_p_reg[11]_i_1_n_2 ,\inc_p_reg[11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\inc_p_reg[11]_i_1_n_4 ,\inc_p_reg[11]_i_1_n_5 ,\inc_p_reg[11]_i_1_n_6 ,\inc_p_reg[11]_i_1_n_7 }),
        .S({\inc_p[11]_i_2_n_0 ,\inc_p[11]_i_3_n_0 ,\inc_p[11]_i_4_n_0 ,\inc_p[11]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[12] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[15]_i_1_n_7 ),
        .Q(in[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[13] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[15]_i_1_n_6 ),
        .Q(in[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[14] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[15]_i_1_n_5 ),
        .Q(in[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[15] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[15]_i_1_n_4 ),
        .Q(in[15]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \inc_p_reg[15]_i_1 
       (.CI(\inc_p_reg[11]_i_1_n_0 ),
        .CO({\inc_p_reg[15]_i_1_n_0 ,\inc_p_reg[15]_i_1_n_1 ,\inc_p_reg[15]_i_1_n_2 ,\inc_p_reg[15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\inc_p_reg[15]_i_1_n_4 ,\inc_p_reg[15]_i_1_n_5 ,\inc_p_reg[15]_i_1_n_6 ,\inc_p_reg[15]_i_1_n_7 }),
        .S({\inc_p[15]_i_2_n_0 ,\inc_p[15]_i_3_n_0 ,\inc_p[15]_i_4_n_0 ,\inc_p[15]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[16] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[19]_i_1_n_7 ),
        .Q(in[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[17] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[19]_i_1_n_6 ),
        .Q(in[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[18] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[19]_i_1_n_5 ),
        .Q(in[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[19] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[19]_i_1_n_4 ),
        .Q(in[19]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \inc_p_reg[19]_i_1 
       (.CI(\inc_p_reg[15]_i_1_n_0 ),
        .CO({\inc_p_reg[19]_i_1_n_0 ,\inc_p_reg[19]_i_1_n_1 ,\inc_p_reg[19]_i_1_n_2 ,\inc_p_reg[19]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\inc_p_reg[19]_i_1_n_4 ,\inc_p_reg[19]_i_1_n_5 ,\inc_p_reg[19]_i_1_n_6 ,\inc_p_reg[19]_i_1_n_7 }),
        .S({\inc_p[19]_i_2_n_0 ,\inc_p[19]_i_3_n_0 ,\inc_p[19]_i_4_n_0 ,\inc_p[19]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[1] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[3]_i_1_n_6 ),
        .Q(in[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[20] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[23]_i_1_n_7 ),
        .Q(in[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[21] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[23]_i_1_n_6 ),
        .Q(in[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[22] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[23]_i_1_n_5 ),
        .Q(in[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[23] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[23]_i_1_n_4 ),
        .Q(in[23]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \inc_p_reg[23]_i_1 
       (.CI(\inc_p_reg[19]_i_1_n_0 ),
        .CO({\inc_p_reg[23]_i_1_n_0 ,\inc_p_reg[23]_i_1_n_1 ,\inc_p_reg[23]_i_1_n_2 ,\inc_p_reg[23]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\inc_p_reg[23]_i_1_n_4 ,\inc_p_reg[23]_i_1_n_5 ,\inc_p_reg[23]_i_1_n_6 ,\inc_p_reg[23]_i_1_n_7 }),
        .S({\inc_p[23]_i_2_n_0 ,\inc_p[23]_i_3_n_0 ,\inc_p[23]_i_4_n_0 ,\inc_p[23]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[24] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[27]_i_1_n_7 ),
        .Q(in[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[25] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[27]_i_1_n_6 ),
        .Q(in[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[26] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[27]_i_1_n_5 ),
        .Q(in[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[27] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[27]_i_1_n_4 ),
        .Q(in[27]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \inc_p_reg[27]_i_1 
       (.CI(\inc_p_reg[23]_i_1_n_0 ),
        .CO({\inc_p_reg[27]_i_1_n_0 ,\inc_p_reg[27]_i_1_n_1 ,\inc_p_reg[27]_i_1_n_2 ,\inc_p_reg[27]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\inc_p_reg[27]_i_1_n_4 ,\inc_p_reg[27]_i_1_n_5 ,\inc_p_reg[27]_i_1_n_6 ,\inc_p_reg[27]_i_1_n_7 }),
        .S({\inc_p[27]_i_2_n_0 ,\inc_p[27]_i_3_n_0 ,\inc_p[27]_i_4_n_0 ,\inc_p[27]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[28] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[31]_i_1_n_7 ),
        .Q(in[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[29] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[31]_i_1_n_6 ),
        .Q(in[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[2] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[3]_i_1_n_5 ),
        .Q(in[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[30] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[31]_i_1_n_5 ),
        .Q(in[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[31] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[31]_i_1_n_4 ),
        .Q(in[31]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \inc_p_reg[31]_i_1 
       (.CI(\inc_p_reg[27]_i_1_n_0 ),
        .CO({\inc_p_reg[31]_i_1_n_0 ,\inc_p_reg[31]_i_1_n_1 ,\inc_p_reg[31]_i_1_n_2 ,\inc_p_reg[31]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\inc_p_reg[31]_i_1_n_4 ,\inc_p_reg[31]_i_1_n_5 ,\inc_p_reg[31]_i_1_n_6 ,\inc_p_reg[31]_i_1_n_7 }),
        .S({\inc_p[31]_i_2_n_0 ,\inc_p[31]_i_3_n_0 ,\inc_p[31]_i_4_n_0 ,\inc_p[31]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[32] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[35]_i_1_n_7 ),
        .Q(in[32]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[33] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[35]_i_1_n_6 ),
        .Q(in[33]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[34] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[35]_i_1_n_5 ),
        .Q(in[34]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[35] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[35]_i_1_n_4 ),
        .Q(in[35]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \inc_p_reg[35]_i_1 
       (.CI(\inc_p_reg[31]_i_1_n_0 ),
        .CO({\inc_p_reg[35]_i_1_n_0 ,\inc_p_reg[35]_i_1_n_1 ,\inc_p_reg[35]_i_1_n_2 ,\inc_p_reg[35]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\inc_p_reg[35]_i_1_n_4 ,\inc_p_reg[35]_i_1_n_5 ,\inc_p_reg[35]_i_1_n_6 ,\inc_p_reg[35]_i_1_n_7 }),
        .S({\inc_p[35]_i_2_n_0 ,\inc_p[35]_i_3_n_0 ,\inc_p[35]_i_4_n_0 ,\inc_p[35]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[36] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[37]_i_1_n_7 ),
        .Q(in[36]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[37] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[37]_i_1_n_6 ),
        .Q(in[37]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \inc_p_reg[37]_i_1 
       (.CI(\inc_p_reg[35]_i_1_n_0 ),
        .CO({\NLW_inc_p_reg[37]_i_1_CO_UNCONNECTED [3:1],\inc_p_reg[37]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_inc_p_reg[37]_i_1_O_UNCONNECTED [3:2],\inc_p_reg[37]_i_1_n_6 ,\inc_p_reg[37]_i_1_n_7 }),
        .S({1'b0,1'b0,\inc_p[37]_i_2_n_0 ,\inc_p[37]_i_3_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[3] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[3]_i_1_n_4 ),
        .Q(in[3]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \inc_p_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\inc_p_reg[3]_i_1_n_0 ,\inc_p_reg[3]_i_1_n_1 ,\inc_p_reg[3]_i_1_n_2 ,\inc_p_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,p_0_out}),
        .O({\inc_p_reg[3]_i_1_n_4 ,\inc_p_reg[3]_i_1_n_5 ,\inc_p_reg[3]_i_1_n_6 ,\inc_p_reg[3]_i_1_n_7 }),
        .S({\inc_p[3]_i_3_n_0 ,\inc_p[3]_i_4_n_0 ,\inc_p[3]_i_5_n_0 ,\inc_p[3]_i_6_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[4] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[7]_i_1_n_7 ),
        .Q(in[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[5] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[7]_i_1_n_6 ),
        .Q(in[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[6] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[7]_i_1_n_5 ),
        .Q(in[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[7] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[7]_i_1_n_4 ),
        .Q(in[7]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \inc_p_reg[7]_i_1 
       (.CI(\inc_p_reg[3]_i_1_n_0 ),
        .CO({\inc_p_reg[7]_i_1_n_0 ,\inc_p_reg[7]_i_1_n_1 ,\inc_p_reg[7]_i_1_n_2 ,\inc_p_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\inc_p_reg[7]_i_1_n_4 ,\inc_p_reg[7]_i_1_n_5 ,\inc_p_reg[7]_i_1_n_6 ,\inc_p_reg[7]_i_1_n_7 }),
        .S({\inc_p[7]_i_2_n_0 ,\inc_p[7]_i_3_n_0 ,\inc_p[7]_i_4_n_0 ,\inc_p[7]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[8] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[11]_i_1_n_7 ),
        .Q(in[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \inc_p_reg[9] 
       (.C(clk),
        .CE(s1),
        .D(\inc_p_reg[11]_i_1_n_6 ),
        .Q(in[9]),
        .R(1'b0));
  CARRY4 lo_lim0_carry
       (.CI(1'b0),
        .CO({lo_lim0_carry_n_0,lo_lim0_carry_n_1,lo_lim0_carry_n_2,lo_lim0_carry_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({lo_lim0_carry_n_4,lo_lim0_carry_n_5,lo_lim0_carry_n_6,lo_lim0_carry_n_7}),
        .S({lo_lim0_carry_i_1_n_0,lo_lim0_carry_i_2_n_0,lo_lim0_carry_i_3_n_0,p_0_in[16]}));
  CARRY4 lo_lim0_carry__0
       (.CI(lo_lim0_carry_n_0),
        .CO({lo_lim0_carry__0_n_0,lo_lim0_carry__0_n_1,lo_lim0_carry__0_n_2,lo_lim0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({lo_lim0_carry__0_n_4,lo_lim0_carry__0_n_5,lo_lim0_carry__0_n_6,lo_lim0_carry__0_n_7}),
        .S({lo_lim0_carry__0_i_1_n_0,lo_lim0_carry__0_i_2_n_0,lo_lim0_carry__0_i_3_n_0,lo_lim0_carry__0_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    lo_lim0_carry__0_i_1
       (.I0(p_0_in[23]),
        .O(lo_lim0_carry__0_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    lo_lim0_carry__0_i_2
       (.I0(p_0_in[22]),
        .O(lo_lim0_carry__0_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    lo_lim0_carry__0_i_3
       (.I0(p_0_in[21]),
        .O(lo_lim0_carry__0_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    lo_lim0_carry__0_i_4
       (.I0(p_0_in[20]),
        .O(lo_lim0_carry__0_i_4_n_0));
  CARRY4 lo_lim0_carry__1
       (.CI(lo_lim0_carry__0_n_0),
        .CO({lo_lim0_carry__1_n_0,lo_lim0_carry__1_n_1,lo_lim0_carry__1_n_2,lo_lim0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({lo_lim0_carry__1_n_4,lo_lim0_carry__1_n_5,lo_lim0_carry__1_n_6,lo_lim0_carry__1_n_7}),
        .S({lo_lim0_carry__1_i_1_n_0,lo_lim0_carry__1_i_2_n_0,lo_lim0_carry__1_i_3_n_0,lo_lim0_carry__1_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    lo_lim0_carry__1_i_1
       (.I0(p_0_in[27]),
        .O(lo_lim0_carry__1_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    lo_lim0_carry__1_i_2
       (.I0(p_0_in[26]),
        .O(lo_lim0_carry__1_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    lo_lim0_carry__1_i_3
       (.I0(p_0_in[25]),
        .O(lo_lim0_carry__1_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    lo_lim0_carry__1_i_4
       (.I0(p_0_in[24]),
        .O(lo_lim0_carry__1_i_4_n_0));
  CARRY4 lo_lim0_carry__2
       (.CI(lo_lim0_carry__1_n_0),
        .CO({lo_lim0_carry__2_n_0,lo_lim0_carry__2_n_1,lo_lim0_carry__2_n_2,lo_lim0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({lo_lim0_carry__2_n_4,lo_lim0_carry__2_n_5,lo_lim0_carry__2_n_6,lo_lim0_carry__2_n_7}),
        .S({lo_lim0_carry__2_i_1_n_0,lo_lim0_carry__2_i_2_n_0,lo_lim0_carry__2_i_3_n_0,lo_lim0_carry__2_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    lo_lim0_carry__2_i_1
       (.I0(p_0_in[31]),
        .O(lo_lim0_carry__2_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    lo_lim0_carry__2_i_2
       (.I0(p_0_in[30]),
        .O(lo_lim0_carry__2_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    lo_lim0_carry__2_i_3
       (.I0(p_0_in[29]),
        .O(lo_lim0_carry__2_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    lo_lim0_carry__2_i_4
       (.I0(p_0_in[28]),
        .O(lo_lim0_carry__2_i_4_n_0));
  CARRY4 lo_lim0_carry__3
       (.CI(lo_lim0_carry__2_n_0),
        .CO(NLW_lo_lim0_carry__3_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_lo_lim0_carry__3_O_UNCONNECTED[3:1],lo_lim0_carry__3_n_7}),
        .S({1'b0,1'b0,1'b0,1'b1}));
  LUT1 #(
    .INIT(2'h1)) 
    lo_lim0_carry_i_1
       (.I0(p_0_in[19]),
        .O(lo_lim0_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    lo_lim0_carry_i_2
       (.I0(p_0_in[18]),
        .O(lo_lim0_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    lo_lim0_carry_i_3
       (.I0(p_0_in[17]),
        .O(lo_lim0_carry_i_3_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \lo_lim_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(lo_lim0_carry_n_7),
        .Q(lo_lim[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lo_lim_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(lo_lim0_carry_n_6),
        .Q(lo_lim[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lo_lim_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(lo_lim0_carry_n_5),
        .Q(lo_lim[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lo_lim_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(lo_lim0_carry_n_4),
        .Q(lo_lim[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lo_lim_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(lo_lim0_carry__0_n_7),
        .Q(lo_lim[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lo_lim_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(lo_lim0_carry__0_n_6),
        .Q(lo_lim[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lo_lim_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .D(lo_lim0_carry__0_n_5),
        .Q(lo_lim[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lo_lim_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .D(lo_lim0_carry__0_n_4),
        .Q(lo_lim[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lo_lim_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .D(lo_lim0_carry__1_n_7),
        .Q(lo_lim[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lo_lim_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .D(lo_lim0_carry__1_n_6),
        .Q(lo_lim[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lo_lim_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .D(lo_lim0_carry__1_n_5),
        .Q(lo_lim[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lo_lim_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .D(lo_lim0_carry__1_n_4),
        .Q(lo_lim[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lo_lim_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .D(lo_lim0_carry__2_n_7),
        .Q(lo_lim[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lo_lim_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .D(lo_lim0_carry__2_n_6),
        .Q(lo_lim[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lo_lim_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .D(lo_lim0_carry__2_n_5),
        .Q(lo_lim[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lo_lim_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .D(lo_lim0_carry__2_n_4),
        .Q(lo_lim[31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \lo_lim_reg[42] 
       (.C(clk),
        .CE(1'b1),
        .D(lo_lim0_carry__3_n_7),
        .Q(lo_lim[42]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[0] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[0]),
        .Q(\meas_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[10] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[10]),
        .Q(\meas_reg_n_0_[10] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[11] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[11]),
        .Q(\meas_reg_n_0_[11] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[12] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[12]),
        .Q(\meas_reg_n_0_[12] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[13] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[13]),
        .Q(\meas_reg_n_0_[13] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[14] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[14]),
        .Q(\meas_reg_n_0_[14] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[15] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[15]),
        .Q(\meas_reg_n_0_[15] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[16] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[16]),
        .Q(\meas_reg_n_0_[16] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[17] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[17]),
        .Q(\meas_reg_n_0_[17] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[18] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[18]),
        .Q(\meas_reg_n_0_[18] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[19] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[19]),
        .Q(\meas_reg_n_0_[19] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[1] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[1]),
        .Q(\meas_reg_n_0_[1] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[20] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[20]),
        .Q(\meas_reg_n_0_[20] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[21] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[21]),
        .Q(\meas_reg_n_0_[21] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[22] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[22]),
        .Q(\meas_reg_n_0_[22] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[23] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[23]),
        .Q(\meas_reg_n_0_[23] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[24] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[24]),
        .Q(\meas_reg_n_0_[24] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[25] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[25]),
        .Q(\meas_reg_n_0_[25] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[26] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[26]),
        .Q(\meas_reg_n_0_[26] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[27] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[27]),
        .Q(\meas_reg_n_0_[27] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[28] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[28]),
        .Q(\meas_reg_n_0_[28] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[29] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[29]),
        .Q(\meas_reg_n_0_[29] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[2] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[2]),
        .Q(\meas_reg_n_0_[2] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[30] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[30]),
        .Q(\meas_reg_n_0_[30] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[31] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[31]),
        .Q(\meas_reg_n_0_[31] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[32] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[32]),
        .Q(\meas_reg_n_0_[32] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[33] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[33]),
        .Q(\meas_reg_n_0_[33] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[34] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[34]),
        .Q(\meas_reg_n_0_[34] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[35] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[35]),
        .Q(\meas_reg_n_0_[35] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[36] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[36]),
        .Q(\meas_reg_n_0_[36] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[37] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[37]),
        .Q(\meas_reg_n_0_[37] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[38] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[38]),
        .Q(\meas_reg_n_0_[38] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[39] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[39]),
        .Q(\meas_reg_n_0_[39] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[3] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[3]),
        .Q(\meas_reg_n_0_[3] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[40] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[40]),
        .Q(\meas_reg_n_0_[40] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[41] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[41]),
        .Q(\meas_reg_n_0_[41] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[42] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[42]),
        .Q(\meas_reg_n_0_[42] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[43] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[43]),
        .Q(\meas_reg_n_0_[43] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[44] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[44]),
        .Q(\meas_reg_n_0_[44] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[45] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[45]),
        .Q(\meas_reg_n_0_[45] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[46] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[46]),
        .Q(\meas_reg_n_0_[46] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[47] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[47]),
        .Q(\meas_reg_n_0_[47] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[4] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[4]),
        .Q(\meas_reg_n_0_[4] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[5] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[5]),
        .Q(\meas_reg_n_0_[5] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[6] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[6]),
        .Q(\meas_reg_n_0_[6] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[7] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[7]),
        .Q(\meas_reg_n_0_[7] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[8] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[8]),
        .Q(\meas_reg_n_0_[8] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \meas_reg[9] 
       (.C(clk),
        .CE(new_meas_i_1_n_0),
        .D(meas_sts[9]),
        .Q(\meas_reg_n_0_[9] ),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h6)) 
    new_meas_i_1
       (.I0(tog_sync[1]),
        .I1(tog_sync[2]),
        .O(new_meas_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    new_meas_reg
       (.C(clk),
        .CE(1'b1),
        .D(new_meas_i_1_n_0),
        .Q(new_meas),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    phase_ok_i_1
       (.I0(phase_ok_i_2_n_0),
        .I1(phase_ok_i_3_n_0),
        .I2(phase_ok_i_4_n_0),
        .I3(phase_ok_i_5_n_0),
        .I4(phase_ok_i_6_n_0),
        .I5(phase_ok_i_7_n_0),
        .O(phase_valid_w));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT2 #(
    .INIT(4'h8)) 
    phase_ok_i_2
       (.I0(phase_valid_w00_in),
        .I1(\meas_reg_n_0_[1] ),
        .O(phase_ok_i_2_n_0));
  LUT6 #(
    .INIT(64'hFFFF0000FFFE0000)) 
    phase_ok_i_3
       (.I0(\meas_reg_n_0_[7] ),
        .I1(\meas_reg_n_0_[10] ),
        .I2(\meas_reg_n_0_[11] ),
        .I3(\meas_reg_n_0_[9] ),
        .I4(phase_valid_w00_in),
        .I5(\meas_reg_n_0_[8] ),
        .O(phase_ok_i_3_n_0));
  LUT6 #(
    .INIT(64'hFFFF0000FFFE0000)) 
    phase_ok_i_4
       (.I0(\meas_reg_n_0_[17] ),
        .I1(\meas_reg_n_0_[18] ),
        .I2(\meas_reg_n_0_[19] ),
        .I3(phase_ok_i_8_n_0),
        .I4(phase_valid_w00_in),
        .I5(phase_ok_i_9_n_0),
        .O(phase_ok_i_4_n_0));
  LUT6 #(
    .INIT(64'hFFFF0000FFFE0000)) 
    phase_ok_i_5
       (.I0(\meas_reg_n_0_[12] ),
        .I1(\meas_reg_n_0_[15] ),
        .I2(\meas_reg_n_0_[16] ),
        .I3(\meas_reg_n_0_[14] ),
        .I4(phase_valid_w00_in),
        .I5(\meas_reg_n_0_[13] ),
        .O(phase_ok_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT2 #(
    .INIT(4'h8)) 
    phase_ok_i_6
       (.I0(\meas_reg_n_0_[0] ),
        .I1(phase_valid_w00_in),
        .O(phase_ok_i_6_n_0));
  LUT6 #(
    .INIT(64'hFFFF0000FFFE0000)) 
    phase_ok_i_7
       (.I0(\meas_reg_n_0_[2] ),
        .I1(\meas_reg_n_0_[5] ),
        .I2(\meas_reg_n_0_[6] ),
        .I3(\meas_reg_n_0_[4] ),
        .I4(phase_valid_w00_in),
        .I5(\meas_reg_n_0_[3] ),
        .O(phase_ok_i_7_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    phase_ok_i_8
       (.I0(\meas_reg_n_0_[22] ),
        .I1(\meas_reg_n_0_[23] ),
        .O(phase_ok_i_8_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    phase_ok_i_9
       (.I0(\meas_reg_n_0_[20] ),
        .I1(\meas_reg_n_0_[21] ),
        .O(phase_ok_i_9_n_0));
  FDRE #(
    .INIT(1'b0)) 
    phase_ok_reg
       (.C(clk),
        .CE(new_meas),
        .D(phase_valid_w),
        .Q(phase_ok),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h6)) 
    \phase_out[47]_i_2 
       (.I0(phase_sum[45]),
        .I1(phase_out1),
        .O(\phase_out[47]_i_2_n_0 ));
  FDRE \phase_out_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[0]),
        .Q(phase_out[0]),
        .R(1'b0));
  FDRE \phase_out_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[10]),
        .Q(phase_out[10]),
        .R(1'b0));
  FDRE \phase_out_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[11]),
        .Q(phase_out[11]),
        .R(1'b0));
  FDRE \phase_out_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[12]),
        .Q(phase_out[12]),
        .R(1'b0));
  FDRE \phase_out_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[13]),
        .Q(phase_out[13]),
        .R(1'b0));
  FDRE \phase_out_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[14]),
        .Q(phase_out[14]),
        .R(1'b0));
  FDRE \phase_out_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[15]),
        .Q(phase_out[15]),
        .R(1'b0));
  FDRE \phase_out_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[16]),
        .Q(phase_out[16]),
        .R(1'b0));
  FDRE \phase_out_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[17]),
        .Q(phase_out[17]),
        .R(1'b0));
  FDRE \phase_out_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[18]),
        .Q(phase_out[18]),
        .R(1'b0));
  FDRE \phase_out_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[19]),
        .Q(phase_out[19]),
        .R(1'b0));
  FDRE \phase_out_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[1]),
        .Q(phase_out[1]),
        .R(1'b0));
  FDRE \phase_out_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[20]),
        .Q(phase_out[20]),
        .R(1'b0));
  FDRE \phase_out_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[21]),
        .Q(phase_out[21]),
        .R(1'b0));
  FDRE \phase_out_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[22]),
        .Q(phase_out[22]),
        .R(1'b0));
  FDRE \phase_out_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[23]),
        .Q(phase_out[23]),
        .R(1'b0));
  FDRE \phase_out_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[24]),
        .Q(phase_out[24]),
        .R(1'b0));
  FDRE \phase_out_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[25]),
        .Q(phase_out[25]),
        .R(1'b0));
  FDRE \phase_out_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[26]),
        .Q(phase_out[26]),
        .R(1'b0));
  FDRE \phase_out_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[27]),
        .Q(phase_out[27]),
        .R(1'b0));
  FDRE \phase_out_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[28]),
        .Q(phase_out[28]),
        .R(1'b0));
  FDRE \phase_out_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[29]),
        .Q(phase_out[29]),
        .R(1'b0));
  FDRE \phase_out_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[2]),
        .Q(phase_out[2]),
        .R(1'b0));
  FDRE \phase_out_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[30]),
        .Q(phase_out[30]),
        .R(1'b0));
  FDRE \phase_out_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[31]),
        .Q(phase_out[31]),
        .R(1'b0));
  FDRE \phase_out_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[32]),
        .Q(phase_out[32]),
        .R(1'b0));
  FDRE \phase_out_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[33]),
        .Q(phase_out[33]),
        .R(1'b0));
  FDRE \phase_out_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[34]),
        .Q(phase_out[34]),
        .R(1'b0));
  FDRE \phase_out_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[35]),
        .Q(phase_out[35]),
        .R(1'b0));
  FDRE \phase_out_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[36]),
        .Q(phase_out[36]),
        .R(1'b0));
  FDRE \phase_out_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[37]),
        .Q(phase_out[37]),
        .R(1'b0));
  FDRE \phase_out_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[38]),
        .Q(phase_out[38]),
        .R(1'b0));
  FDRE \phase_out_reg[39] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[39]),
        .Q(phase_out[39]),
        .R(1'b0));
  FDRE \phase_out_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[3]),
        .Q(phase_out[3]),
        .R(1'b0));
  FDRE \phase_out_reg[40] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[40]),
        .Q(phase_out[40]),
        .R(1'b0));
  FDRE \phase_out_reg[41] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[41]),
        .Q(phase_out[41]),
        .R(1'b0));
  FDRE \phase_out_reg[42] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[42]),
        .Q(phase_out[42]),
        .R(1'b0));
  FDRE \phase_out_reg[43] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[43]),
        .Q(phase_out[43]),
        .R(1'b0));
  FDRE \phase_out_reg[44] 
       (.C(clk),
        .CE(1'b1),
        .D(\phase_out_reg[47]_i_1_n_7 ),
        .Q(phase_out[44]),
        .R(1'b0));
  FDRE \phase_out_reg[45] 
       (.C(clk),
        .CE(1'b1),
        .D(\phase_out_reg[47]_i_1_n_6 ),
        .Q(phase_out[45]),
        .R(1'b0));
  FDRE \phase_out_reg[46] 
       (.C(clk),
        .CE(1'b1),
        .D(\phase_out_reg[47]_i_1_n_5 ),
        .Q(phase_out[46]),
        .R(1'b0));
  FDRE \phase_out_reg[47] 
       (.C(clk),
        .CE(1'b1),
        .D(\phase_out_reg[47]_i_1_n_4 ),
        .Q(phase_out[47]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \phase_out_reg[47]_i_1 
       (.CI(1'b0),
        .CO({\NLW_phase_out_reg[47]_i_1_CO_UNCONNECTED [3],\phase_out_reg[47]_i_1_n_1 ,\phase_out_reg[47]_i_1_n_2 ,\phase_out_reg[47]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,phase_sum[45],1'b0}),
        .O({\phase_out_reg[47]_i_1_n_4 ,\phase_out_reg[47]_i_1_n_5 ,\phase_out_reg[47]_i_1_n_6 ,\phase_out_reg[47]_i_1_n_7 }),
        .S({phase_sum[47:46],\phase_out[47]_i_2_n_0 ,phase_sum[44]}));
  FDRE \phase_out_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[4]),
        .Q(phase_out[4]),
        .R(1'b0));
  FDRE \phase_out_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[5]),
        .Q(phase_out[5]),
        .R(1'b0));
  FDRE \phase_out_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[6]),
        .Q(phase_out[6]),
        .R(1'b0));
  FDRE \phase_out_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[7]),
        .Q(phase_out[7]),
        .R(1'b0));
  FDRE \phase_out_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[8]),
        .Q(phase_out[8]),
        .R(1'b0));
  FDRE \phase_out_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum[9]),
        .Q(phase_out[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[0]),
        .Q(phase_set_r[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[10]),
        .Q(phase_set_r[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[11]),
        .Q(phase_set_r[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[12]),
        .Q(phase_set_r[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[13]),
        .Q(phase_set_r[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[14]),
        .Q(phase_set_r[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[15]),
        .Q(phase_set_r[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[16]),
        .Q(phase_set_r[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[17]),
        .Q(phase_set_r[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[18]),
        .Q(phase_set_r[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[19]),
        .Q(phase_set_r[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[1]),
        .Q(phase_set_r[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[20]),
        .Q(phase_set_r[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[21]),
        .Q(phase_set_r[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[22]),
        .Q(phase_set_r[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[23]),
        .Q(phase_set_r[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[24]),
        .Q(phase_set_r[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[25]),
        .Q(phase_set_r[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[26]),
        .Q(phase_set_r[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[27]),
        .Q(phase_set_r[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[28]),
        .Q(phase_set_r[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[29]),
        .Q(phase_set_r[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[2]),
        .Q(phase_set_r[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[30]),
        .Q(phase_set_r[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[31]),
        .Q(phase_set_r[31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[32]),
        .Q(phase_set_r[32]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[33]),
        .Q(phase_set_r[33]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[34]),
        .Q(phase_set_r[34]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[35]),
        .Q(phase_set_r[35]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[36]),
        .Q(phase_set_r[36]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[37]),
        .Q(phase_set_r[37]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[38]),
        .Q(phase_set_r[38]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[39] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[39]),
        .Q(phase_set_r[39]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[3]),
        .Q(phase_set_r[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[40] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[40]),
        .Q(phase_set_r[40]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[41] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[41]),
        .Q(phase_set_r[41]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[42] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[42]),
        .Q(phase_set_r[42]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[43] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[43]),
        .Q(phase_set_r[43]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[44] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[44]),
        .Q(phase_set_r[44]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[45] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[45]),
        .Q(phase_set_r[45]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[46] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[46]),
        .Q(phase_set_r[46]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[47] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[47]),
        .Q(phase_set_r[47]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[4]),
        .Q(phase_set_r[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[5]),
        .Q(phase_set_r[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[6]),
        .Q(phase_set_r[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[7]),
        .Q(phase_set_r[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[8]),
        .Q(phase_set_r[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_set_r_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set[9]),
        .Q(phase_set_r[9]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 phase_sum0_carry
       (.CI(1'b0),
        .CO({phase_sum0_carry_n_0,phase_sum0_carry_n_1,phase_sum0_carry_n_2,phase_sum0_carry_n_3}),
        .CYINIT(1'b0),
        .DI({phase_set_r[12:10],1'b0}),
        .O({phase_sum0_carry_n_4,phase_sum0_carry_n_5,phase_sum0_carry_n_6,phase_sum0_carry_n_7}),
        .S({phase_sum0_carry_i_1_n_0,phase_sum0_carry_i_2_n_0,phase_sum0_carry_i_3_n_0,phase_set_r[9]}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 phase_sum0_carry__0
       (.CI(phase_sum0_carry_n_0),
        .CO({phase_sum0_carry__0_n_0,phase_sum0_carry__0_n_1,phase_sum0_carry__0_n_2,phase_sum0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(phase_set_r[16:13]),
        .O({phase_sum0_carry__0_n_4,phase_sum0_carry__0_n_5,phase_sum0_carry__0_n_6,phase_sum0_carry__0_n_7}),
        .S({phase_sum0_carry__0_i_1_n_0,phase_sum0_carry__0_i_2_n_0,phase_sum0_carry__0_i_3_n_0,phase_sum0_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__0_i_1
       (.I0(phase_set_r[16]),
        .I1(acc_p_reg[6]),
        .O(phase_sum0_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__0_i_2
       (.I0(phase_set_r[15]),
        .I1(acc_p_reg[5]),
        .O(phase_sum0_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__0_i_3
       (.I0(phase_set_r[14]),
        .I1(acc_p_reg[4]),
        .O(phase_sum0_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__0_i_4
       (.I0(phase_set_r[13]),
        .I1(acc_p_reg[3]),
        .O(phase_sum0_carry__0_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 phase_sum0_carry__1
       (.CI(phase_sum0_carry__0_n_0),
        .CO({phase_sum0_carry__1_n_0,phase_sum0_carry__1_n_1,phase_sum0_carry__1_n_2,phase_sum0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(phase_set_r[20:17]),
        .O({phase_sum0_carry__1_n_4,phase_sum0_carry__1_n_5,phase_sum0_carry__1_n_6,phase_sum0_carry__1_n_7}),
        .S({phase_sum0_carry__1_i_1_n_0,phase_sum0_carry__1_i_2_n_0,phase_sum0_carry__1_i_3_n_0,phase_sum0_carry__1_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__1_i_1
       (.I0(phase_set_r[20]),
        .I1(acc_p_reg[10]),
        .O(phase_sum0_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__1_i_2
       (.I0(phase_set_r[19]),
        .I1(acc_p_reg[9]),
        .O(phase_sum0_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__1_i_3
       (.I0(phase_set_r[18]),
        .I1(acc_p_reg[8]),
        .O(phase_sum0_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__1_i_4
       (.I0(phase_set_r[17]),
        .I1(acc_p_reg[7]),
        .O(phase_sum0_carry__1_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 phase_sum0_carry__2
       (.CI(phase_sum0_carry__1_n_0),
        .CO({phase_sum0_carry__2_n_0,phase_sum0_carry__2_n_1,phase_sum0_carry__2_n_2,phase_sum0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI(phase_set_r[24:21]),
        .O({phase_sum0_carry__2_n_4,phase_sum0_carry__2_n_5,phase_sum0_carry__2_n_6,phase_sum0_carry__2_n_7}),
        .S({phase_sum0_carry__2_i_1_n_0,phase_sum0_carry__2_i_2_n_0,phase_sum0_carry__2_i_3_n_0,phase_sum0_carry__2_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__2_i_1
       (.I0(phase_set_r[24]),
        .I1(acc_p_reg[14]),
        .O(phase_sum0_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__2_i_2
       (.I0(phase_set_r[23]),
        .I1(acc_p_reg[13]),
        .O(phase_sum0_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__2_i_3
       (.I0(phase_set_r[22]),
        .I1(acc_p_reg[12]),
        .O(phase_sum0_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__2_i_4
       (.I0(phase_set_r[21]),
        .I1(acc_p_reg[11]),
        .O(phase_sum0_carry__2_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 phase_sum0_carry__3
       (.CI(phase_sum0_carry__2_n_0),
        .CO({phase_sum0_carry__3_n_0,phase_sum0_carry__3_n_1,phase_sum0_carry__3_n_2,phase_sum0_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI(phase_set_r[28:25]),
        .O({phase_sum0_carry__3_n_4,phase_sum0_carry__3_n_5,phase_sum0_carry__3_n_6,phase_sum0_carry__3_n_7}),
        .S({phase_sum0_carry__3_i_1_n_0,phase_sum0_carry__3_i_2_n_0,phase_sum0_carry__3_i_3_n_0,phase_sum0_carry__3_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__3_i_1
       (.I0(phase_set_r[28]),
        .I1(corr_phase_dbg[2]),
        .O(phase_sum0_carry__3_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__3_i_2
       (.I0(phase_set_r[27]),
        .I1(corr_phase_dbg[1]),
        .O(phase_sum0_carry__3_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__3_i_3
       (.I0(phase_set_r[26]),
        .I1(corr_phase_dbg[0]),
        .O(phase_sum0_carry__3_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__3_i_4
       (.I0(phase_set_r[25]),
        .I1(acc_p_reg[15]),
        .O(phase_sum0_carry__3_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 phase_sum0_carry__4
       (.CI(phase_sum0_carry__3_n_0),
        .CO({phase_sum0_carry__4_n_0,phase_sum0_carry__4_n_1,phase_sum0_carry__4_n_2,phase_sum0_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI(phase_set_r[32:29]),
        .O({phase_sum0_carry__4_n_4,phase_sum0_carry__4_n_5,phase_sum0_carry__4_n_6,phase_sum0_carry__4_n_7}),
        .S({phase_sum0_carry__4_i_1_n_0,phase_sum0_carry__4_i_2_n_0,phase_sum0_carry__4_i_3_n_0,phase_sum0_carry__4_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__4_i_1
       (.I0(phase_set_r[32]),
        .I1(corr_phase_dbg[6]),
        .O(phase_sum0_carry__4_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__4_i_2
       (.I0(phase_set_r[31]),
        .I1(corr_phase_dbg[5]),
        .O(phase_sum0_carry__4_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__4_i_3
       (.I0(phase_set_r[30]),
        .I1(corr_phase_dbg[4]),
        .O(phase_sum0_carry__4_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__4_i_4
       (.I0(phase_set_r[29]),
        .I1(corr_phase_dbg[3]),
        .O(phase_sum0_carry__4_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 phase_sum0_carry__5
       (.CI(phase_sum0_carry__4_n_0),
        .CO({phase_sum0_carry__5_n_0,phase_sum0_carry__5_n_1,phase_sum0_carry__5_n_2,phase_sum0_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI(phase_set_r[36:33]),
        .O({phase_sum0_carry__5_n_4,phase_sum0_carry__5_n_5,phase_sum0_carry__5_n_6,phase_sum0_carry__5_n_7}),
        .S({phase_sum0_carry__5_i_1_n_0,phase_sum0_carry__5_i_2_n_0,phase_sum0_carry__5_i_3_n_0,phase_sum0_carry__5_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__5_i_1
       (.I0(phase_set_r[36]),
        .I1(corr_phase_dbg[10]),
        .O(phase_sum0_carry__5_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__5_i_2
       (.I0(phase_set_r[35]),
        .I1(corr_phase_dbg[9]),
        .O(phase_sum0_carry__5_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__5_i_3
       (.I0(phase_set_r[34]),
        .I1(corr_phase_dbg[8]),
        .O(phase_sum0_carry__5_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__5_i_4
       (.I0(phase_set_r[33]),
        .I1(corr_phase_dbg[7]),
        .O(phase_sum0_carry__5_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 phase_sum0_carry__6
       (.CI(phase_sum0_carry__5_n_0),
        .CO({phase_sum0_carry__6_n_0,phase_sum0_carry__6_n_1,phase_sum0_carry__6_n_2,phase_sum0_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI(phase_set_r[40:37]),
        .O({phase_sum0_carry__6_n_4,phase_sum0_carry__6_n_5,phase_sum0_carry__6_n_6,phase_sum0_carry__6_n_7}),
        .S({phase_sum0_carry__6_i_1_n_0,phase_sum0_carry__6_i_2_n_0,phase_sum0_carry__6_i_3_n_0,phase_sum0_carry__6_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__6_i_1
       (.I0(phase_set_r[40]),
        .I1(corr_phase_dbg[14]),
        .O(phase_sum0_carry__6_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__6_i_2
       (.I0(phase_set_r[39]),
        .I1(corr_phase_dbg[13]),
        .O(phase_sum0_carry__6_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__6_i_3
       (.I0(phase_set_r[38]),
        .I1(corr_phase_dbg[12]),
        .O(phase_sum0_carry__6_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__6_i_4
       (.I0(phase_set_r[37]),
        .I1(corr_phase_dbg[11]),
        .O(phase_sum0_carry__6_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 phase_sum0_carry__7
       (.CI(phase_sum0_carry__6_n_0),
        .CO({phase_sum0_carry__7_n_0,phase_sum0_carry__7_n_1,phase_sum0_carry__7_n_2,phase_sum0_carry__7_n_3}),
        .CYINIT(1'b0),
        .DI(phase_set_r[44:41]),
        .O({phase_sum0_carry__7_n_4,phase_sum0_carry__7_n_5,phase_sum0_carry__7_n_6,phase_sum0_carry__7_n_7}),
        .S({phase_sum0_carry__7_i_1_n_0,phase_sum0_carry__7_i_2_n_0,phase_sum0_carry__7_i_3_n_0,phase_sum0_carry__7_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__7_i_1
       (.I0(phase_set_r[44]),
        .I1(corr_phase_dbg[18]),
        .O(phase_sum0_carry__7_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__7_i_2
       (.I0(phase_set_r[43]),
        .I1(corr_phase_dbg[17]),
        .O(phase_sum0_carry__7_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__7_i_3
       (.I0(phase_set_r[42]),
        .I1(corr_phase_dbg[16]),
        .O(phase_sum0_carry__7_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__7_i_4
       (.I0(phase_set_r[41]),
        .I1(corr_phase_dbg[15]),
        .O(phase_sum0_carry__7_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 phase_sum0_carry__8
       (.CI(phase_sum0_carry__7_n_0),
        .CO({NLW_phase_sum0_carry__8_CO_UNCONNECTED[3:2],phase_sum0_carry__8_n_2,phase_sum0_carry__8_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,phase_set_r[46:45]}),
        .O({NLW_phase_sum0_carry__8_O_UNCONNECTED[3],phase_sum0_carry__8_n_5,phase_sum0_carry__8_n_6,phase_sum0_carry__8_n_7}),
        .S({1'b0,phase_sum0_carry__8_i_1_n_0,phase_sum0_carry__8_i_2_n_0,phase_sum0_carry__8_i_3_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__8_i_1
       (.I0(phase_set_r[47]),
        .I1(corr_phase_dbg[21]),
        .O(phase_sum0_carry__8_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__8_i_2
       (.I0(phase_set_r[46]),
        .I1(corr_phase_dbg[20]),
        .O(phase_sum0_carry__8_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry__8_i_3
       (.I0(phase_set_r[45]),
        .I1(corr_phase_dbg[19]),
        .O(phase_sum0_carry__8_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry_i_1
       (.I0(phase_set_r[12]),
        .I1(acc_p_reg[2]),
        .O(phase_sum0_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry_i_2
       (.I0(phase_set_r[11]),
        .I1(acc_p_reg[1]),
        .O(phase_sum0_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    phase_sum0_carry_i_3
       (.I0(phase_set_r[10]),
        .I1(acc_p_reg[0]),
        .O(phase_sum0_carry_i_3_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set_r[0]),
        .Q(phase_sum[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry_n_6),
        .Q(phase_sum[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry_n_5),
        .Q(phase_sum[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry_n_4),
        .Q(phase_sum[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__0_n_7),
        .Q(phase_sum[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__0_n_6),
        .Q(phase_sum[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__0_n_5),
        .Q(phase_sum[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__0_n_4),
        .Q(phase_sum[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__1_n_7),
        .Q(phase_sum[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__1_n_6),
        .Q(phase_sum[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__1_n_5),
        .Q(phase_sum[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set_r[1]),
        .Q(phase_sum[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__1_n_4),
        .Q(phase_sum[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__2_n_7),
        .Q(phase_sum[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__2_n_6),
        .Q(phase_sum[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__2_n_5),
        .Q(phase_sum[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__2_n_4),
        .Q(phase_sum[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__3_n_7),
        .Q(phase_sum[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__3_n_6),
        .Q(phase_sum[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__3_n_5),
        .Q(phase_sum[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__3_n_4),
        .Q(phase_sum[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__4_n_7),
        .Q(phase_sum[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set_r[2]),
        .Q(phase_sum[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__4_n_6),
        .Q(phase_sum[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__4_n_5),
        .Q(phase_sum[31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__4_n_4),
        .Q(phase_sum[32]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__5_n_7),
        .Q(phase_sum[33]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__5_n_6),
        .Q(phase_sum[34]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__5_n_5),
        .Q(phase_sum[35]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__5_n_4),
        .Q(phase_sum[36]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__6_n_7),
        .Q(phase_sum[37]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__6_n_6),
        .Q(phase_sum[38]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[39] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__6_n_5),
        .Q(phase_sum[39]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set_r[3]),
        .Q(phase_sum[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[40] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__6_n_4),
        .Q(phase_sum[40]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[41] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__7_n_7),
        .Q(phase_sum[41]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[42] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__7_n_6),
        .Q(phase_sum[42]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[43] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__7_n_5),
        .Q(phase_sum[43]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[44] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__7_n_4),
        .Q(phase_sum[44]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[45] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__8_n_7),
        .Q(phase_sum[45]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[46] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__8_n_6),
        .Q(phase_sum[46]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[47] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry__8_n_5),
        .Q(phase_sum[47]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set_r[4]),
        .Q(phase_sum[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set_r[5]),
        .Q(phase_sum[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set_r[6]),
        .Q(phase_sum[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set_r[7]),
        .Q(phase_sum[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_set_r[8]),
        .Q(phase_sum[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_sum_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(phase_sum0_carry_n_7),
        .Q(phase_sum[9]),
        .R(1'b0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 phase_valid_w0_carry
       (.CI(1'b0),
        .CO({phase_valid_w0_carry_n_0,phase_valid_w0_carry_n_1,phase_valid_w0_carry_n_2,phase_valid_w0_carry_n_3}),
        .CYINIT(1'b1),
        .DI({phase_valid_w0_carry_i_1_n_0,phase_valid_w0_carry_i_2_n_0,phase_valid_w0_carry_i_3_n_0,phase_valid_w0_carry_i_4_n_0}),
        .O(NLW_phase_valid_w0_carry_O_UNCONNECTED[3:0]),
        .S({phase_valid_w0_carry_i_5_n_0,phase_valid_w0_carry_i_6_n_0,phase_valid_w0_carry_i_7_n_0,phase_valid_w0_carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 phase_valid_w0_carry__0
       (.CI(phase_valid_w0_carry_n_0),
        .CO({phase_valid_w0_carry__0_n_0,phase_valid_w0_carry__0_n_1,phase_valid_w0_carry__0_n_2,phase_valid_w0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({phase_valid_w0_carry__0_i_1_n_0,phase_valid_w0_carry__0_i_2_n_0,phase_valid_w0_carry__0_i_3_n_0,phase_valid_w0_carry__0_i_4_n_0}),
        .O(NLW_phase_valid_w0_carry__0_O_UNCONNECTED[3:0]),
        .S({phase_valid_w0_carry__0_i_5_n_0,phase_valid_w0_carry__0_i_6_n_0,phase_valid_w0_carry__0_i_7_n_0,phase_valid_w0_carry__0_i_8_n_0}));
  LUT4 #(
    .INIT(16'h22B2)) 
    phase_valid_w0_carry__0_i_1
       (.I0(\meas_reg_n_0_[15] ),
        .I1(\target_r_reg_n_0_[18] ),
        .I2(\meas_reg_n_0_[14] ),
        .I3(\target_r_reg_n_0_[17] ),
        .O(phase_valid_w0_carry__0_i_1_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    phase_valid_w0_carry__0_i_2
       (.I0(\meas_reg_n_0_[13] ),
        .I1(\target_r_reg_n_0_[16] ),
        .I2(\meas_reg_n_0_[12] ),
        .I3(\target_r_reg_n_0_[15] ),
        .O(phase_valid_w0_carry__0_i_2_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    phase_valid_w0_carry__0_i_3
       (.I0(\meas_reg_n_0_[11] ),
        .I1(\target_r_reg_n_0_[14] ),
        .I2(\meas_reg_n_0_[10] ),
        .I3(\target_r_reg_n_0_[13] ),
        .O(phase_valid_w0_carry__0_i_3_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    phase_valid_w0_carry__0_i_4
       (.I0(\meas_reg_n_0_[9] ),
        .I1(\target_r_reg_n_0_[12] ),
        .I2(\meas_reg_n_0_[8] ),
        .I3(\target_r_reg_n_0_[11] ),
        .O(phase_valid_w0_carry__0_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    phase_valid_w0_carry__0_i_5
       (.I0(\target_r_reg_n_0_[18] ),
        .I1(\meas_reg_n_0_[15] ),
        .I2(\target_r_reg_n_0_[17] ),
        .I3(\meas_reg_n_0_[14] ),
        .O(phase_valid_w0_carry__0_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    phase_valid_w0_carry__0_i_6
       (.I0(\target_r_reg_n_0_[16] ),
        .I1(\meas_reg_n_0_[13] ),
        .I2(\target_r_reg_n_0_[15] ),
        .I3(\meas_reg_n_0_[12] ),
        .O(phase_valid_w0_carry__0_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    phase_valid_w0_carry__0_i_7
       (.I0(\target_r_reg_n_0_[14] ),
        .I1(\meas_reg_n_0_[11] ),
        .I2(\target_r_reg_n_0_[13] ),
        .I3(\meas_reg_n_0_[10] ),
        .O(phase_valid_w0_carry__0_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    phase_valid_w0_carry__0_i_8
       (.I0(\target_r_reg_n_0_[12] ),
        .I1(\meas_reg_n_0_[9] ),
        .I2(\target_r_reg_n_0_[11] ),
        .I3(\meas_reg_n_0_[8] ),
        .O(phase_valid_w0_carry__0_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 phase_valid_w0_carry__1
       (.CI(phase_valid_w0_carry__0_n_0),
        .CO({phase_valid_w00_in,phase_valid_w0_carry__1_n_1,phase_valid_w0_carry__1_n_2,phase_valid_w0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({phase_valid_w0_carry__1_i_1_n_0,phase_valid_w0_carry__1_i_2_n_0,phase_valid_w0_carry__1_i_3_n_0,phase_valid_w0_carry__1_i_4_n_0}),
        .O(NLW_phase_valid_w0_carry__1_O_UNCONNECTED[3:0]),
        .S({phase_valid_w0_carry__1_i_5_n_0,phase_valid_w0_carry__1_i_6_n_0,phase_valid_w0_carry__1_i_7_n_0,phase_valid_w0_carry__1_i_8_n_0}));
  LUT2 #(
    .INIT(4'hE)) 
    phase_valid_w0_carry__1_i_1
       (.I0(\meas_reg_n_0_[22] ),
        .I1(\meas_reg_n_0_[23] ),
        .O(phase_valid_w0_carry__1_i_1_n_0));
  LUT3 #(
    .INIT(8'hF4)) 
    phase_valid_w0_carry__1_i_2
       (.I0(\target_r_reg_n_0_[23] ),
        .I1(\meas_reg_n_0_[20] ),
        .I2(\meas_reg_n_0_[21] ),
        .O(phase_valid_w0_carry__1_i_2_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    phase_valid_w0_carry__1_i_3
       (.I0(\meas_reg_n_0_[19] ),
        .I1(\target_r_reg_n_0_[22] ),
        .I2(\meas_reg_n_0_[18] ),
        .I3(\target_r_reg_n_0_[21] ),
        .O(phase_valid_w0_carry__1_i_3_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    phase_valid_w0_carry__1_i_4
       (.I0(\meas_reg_n_0_[17] ),
        .I1(\target_r_reg_n_0_[20] ),
        .I2(\meas_reg_n_0_[16] ),
        .I3(\target_r_reg_n_0_[19] ),
        .O(phase_valid_w0_carry__1_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    phase_valid_w0_carry__1_i_5
       (.I0(\meas_reg_n_0_[23] ),
        .I1(\meas_reg_n_0_[22] ),
        .O(phase_valid_w0_carry__1_i_5_n_0));
  LUT3 #(
    .INIT(8'h09)) 
    phase_valid_w0_carry__1_i_6
       (.I0(\target_r_reg_n_0_[23] ),
        .I1(\meas_reg_n_0_[20] ),
        .I2(\meas_reg_n_0_[21] ),
        .O(phase_valid_w0_carry__1_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    phase_valid_w0_carry__1_i_7
       (.I0(\target_r_reg_n_0_[22] ),
        .I1(\meas_reg_n_0_[19] ),
        .I2(\target_r_reg_n_0_[21] ),
        .I3(\meas_reg_n_0_[18] ),
        .O(phase_valid_w0_carry__1_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    phase_valid_w0_carry__1_i_8
       (.I0(\target_r_reg_n_0_[20] ),
        .I1(\meas_reg_n_0_[17] ),
        .I2(\target_r_reg_n_0_[19] ),
        .I3(\meas_reg_n_0_[16] ),
        .O(phase_valid_w0_carry__1_i_8_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    phase_valid_w0_carry_i_1
       (.I0(\meas_reg_n_0_[7] ),
        .I1(\target_r_reg_n_0_[10] ),
        .I2(\meas_reg_n_0_[6] ),
        .I3(\target_r_reg_n_0_[9] ),
        .O(phase_valid_w0_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    phase_valid_w0_carry_i_2
       (.I0(\meas_reg_n_0_[5] ),
        .I1(\target_r_reg_n_0_[8] ),
        .I2(\meas_reg_n_0_[4] ),
        .I3(\target_r_reg_n_0_[7] ),
        .O(phase_valid_w0_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    phase_valid_w0_carry_i_3
       (.I0(\meas_reg_n_0_[3] ),
        .I1(\target_r_reg_n_0_[6] ),
        .I2(\meas_reg_n_0_[2] ),
        .I3(\target_r_reg_n_0_[5] ),
        .O(phase_valid_w0_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    phase_valid_w0_carry_i_4
       (.I0(\meas_reg_n_0_[1] ),
        .I1(\target_r_reg_n_0_[4] ),
        .I2(\meas_reg_n_0_[0] ),
        .I3(\target_r_reg_n_0_[3] ),
        .O(phase_valid_w0_carry_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    phase_valid_w0_carry_i_5
       (.I0(\target_r_reg_n_0_[10] ),
        .I1(\meas_reg_n_0_[7] ),
        .I2(\target_r_reg_n_0_[9] ),
        .I3(\meas_reg_n_0_[6] ),
        .O(phase_valid_w0_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    phase_valid_w0_carry_i_6
       (.I0(\target_r_reg_n_0_[8] ),
        .I1(\meas_reg_n_0_[5] ),
        .I2(\target_r_reg_n_0_[7] ),
        .I3(\meas_reg_n_0_[4] ),
        .O(phase_valid_w0_carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    phase_valid_w0_carry_i_7
       (.I0(\target_r_reg_n_0_[6] ),
        .I1(\meas_reg_n_0_[3] ),
        .I2(\target_r_reg_n_0_[5] ),
        .I3(\meas_reg_n_0_[2] ),
        .O(phase_valid_w0_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    phase_valid_w0_carry_i_8
       (.I0(\target_r_reg_n_0_[4] ),
        .I1(\meas_reg_n_0_[1] ),
        .I2(\target_r_reg_n_0_[3] ),
        .I3(\meas_reg_n_0_[0] ),
        .O(phase_valid_w0_carry_i_8_n_0));
  FDRE #(
    .INIT(1'b0)) 
    s1_reg
       (.C(clk),
        .CE(1'b1),
        .D(new_meas),
        .Q(s1),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    s2_reg
       (.C(clk),
        .CE(1'b1),
        .D(s1),
        .Q(s2),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    s3_reg
       (.C(clk),
        .CE(1'b1),
        .D(s2),
        .Q(s3),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[0]),
        .Q(\target_r_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[10]),
        .Q(\target_r_reg_n_0_[10] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[11]),
        .Q(\target_r_reg_n_0_[11] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[12]),
        .Q(\target_r_reg_n_0_[12] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[13]),
        .Q(\target_r_reg_n_0_[13] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[14]),
        .Q(\target_r_reg_n_0_[14] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[15]),
        .Q(\target_r_reg_n_0_[15] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[16]),
        .Q(\target_r_reg_n_0_[16] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[17]),
        .Q(\target_r_reg_n_0_[17] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[18]),
        .Q(\target_r_reg_n_0_[18] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[19]),
        .Q(\target_r_reg_n_0_[19] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[1]),
        .Q(\target_r_reg_n_0_[1] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[20]),
        .Q(\target_r_reg_n_0_[20] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[21]),
        .Q(\target_r_reg_n_0_[21] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[22]),
        .Q(\target_r_reg_n_0_[22] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[23]),
        .Q(\target_r_reg_n_0_[23] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[24]),
        .Q(\target_r_reg_n_0_[24] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[25]),
        .Q(\target_r_reg_n_0_[25] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[26]),
        .Q(\target_r_reg_n_0_[26] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[27]),
        .Q(\target_r_reg_n_0_[27] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[28]),
        .Q(\target_r_reg_n_0_[28] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[29]),
        .Q(\target_r_reg_n_0_[29] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[2]),
        .Q(\target_r_reg_n_0_[2] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[30]),
        .Q(\target_r_reg_n_0_[30] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[31]),
        .Q(\target_r_reg_n_0_[31] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[32]),
        .Q(\target_r_reg_n_0_[32] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[33]),
        .Q(\target_r_reg_n_0_[33] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[34]),
        .Q(\target_r_reg_n_0_[34] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[35]),
        .Q(\target_r_reg_n_0_[35] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[36]),
        .Q(\target_r_reg_n_0_[36] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[37]),
        .Q(\target_r_reg_n_0_[37] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[38]),
        .Q(\target_r_reg_n_0_[38] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[39] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[39]),
        .Q(\target_r_reg_n_0_[39] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[3]),
        .Q(\target_r_reg_n_0_[3] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[40] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[40]),
        .Q(\target_r_reg_n_0_[40] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[41] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[41]),
        .Q(\target_r_reg_n_0_[41] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[42] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[42]),
        .Q(\target_r_reg_n_0_[42] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[43] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[43]),
        .Q(\target_r_reg_n_0_[43] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[44] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[44]),
        .Q(\target_r_reg_n_0_[44] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[45] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[45]),
        .Q(\target_r_reg_n_0_[45] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[46] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[46]),
        .Q(\target_r_reg_n_0_[46] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[47] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[47]),
        .Q(p_1_in0),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[4]),
        .Q(\target_r_reg_n_0_[4] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[5]),
        .Q(\target_r_reg_n_0_[5] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[6]),
        .Q(\target_r_reg_n_0_[6] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[7]),
        .Q(\target_r_reg_n_0_[7] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[8]),
        .Q(\target_r_reg_n_0_[8] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \target_r_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(target_cfg[9]),
        .Q(\target_r_reg_n_0_[9] ),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0)) 
    \tog_sync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(meas_sts[48]),
        .Q(tog_sync[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0)) 
    \tog_sync_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(tog_sync[0]),
        .Q(tog_sync[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0)) 
    \tog_sync_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(tog_sync[1]),
        .Q(tog_sync[2]),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \update_count[31]_i_1 
       (.I0(aresetn),
        .O(clear));
  LUT1 #(
    .INIT(2'h1)) 
    \update_count[3]_i_2 
       (.I0(update_count[0]),
        .O(\update_count[3]_i_2_n_0 ));
  FDRE \update_count_reg[0] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[3]_i_1_n_7 ),
        .Q(update_count[0]),
        .R(clear));
  FDRE \update_count_reg[10] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[11]_i_1_n_5 ),
        .Q(update_count[10]),
        .R(clear));
  FDRE \update_count_reg[11] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[11]_i_1_n_4 ),
        .Q(update_count[11]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \update_count_reg[11]_i_1 
       (.CI(\update_count_reg[7]_i_1_n_0 ),
        .CO({\update_count_reg[11]_i_1_n_0 ,\update_count_reg[11]_i_1_n_1 ,\update_count_reg[11]_i_1_n_2 ,\update_count_reg[11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\update_count_reg[11]_i_1_n_4 ,\update_count_reg[11]_i_1_n_5 ,\update_count_reg[11]_i_1_n_6 ,\update_count_reg[11]_i_1_n_7 }),
        .S(update_count[11:8]));
  FDRE \update_count_reg[12] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[15]_i_1_n_7 ),
        .Q(update_count[12]),
        .R(clear));
  FDRE \update_count_reg[13] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[15]_i_1_n_6 ),
        .Q(update_count[13]),
        .R(clear));
  FDRE \update_count_reg[14] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[15]_i_1_n_5 ),
        .Q(update_count[14]),
        .R(clear));
  FDRE \update_count_reg[15] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[15]_i_1_n_4 ),
        .Q(update_count[15]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \update_count_reg[15]_i_1 
       (.CI(\update_count_reg[11]_i_1_n_0 ),
        .CO({\update_count_reg[15]_i_1_n_0 ,\update_count_reg[15]_i_1_n_1 ,\update_count_reg[15]_i_1_n_2 ,\update_count_reg[15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\update_count_reg[15]_i_1_n_4 ,\update_count_reg[15]_i_1_n_5 ,\update_count_reg[15]_i_1_n_6 ,\update_count_reg[15]_i_1_n_7 }),
        .S(update_count[15:12]));
  FDRE \update_count_reg[16] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[19]_i_1_n_7 ),
        .Q(update_count[16]),
        .R(clear));
  FDRE \update_count_reg[17] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[19]_i_1_n_6 ),
        .Q(update_count[17]),
        .R(clear));
  FDRE \update_count_reg[18] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[19]_i_1_n_5 ),
        .Q(update_count[18]),
        .R(clear));
  FDRE \update_count_reg[19] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[19]_i_1_n_4 ),
        .Q(update_count[19]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \update_count_reg[19]_i_1 
       (.CI(\update_count_reg[15]_i_1_n_0 ),
        .CO({\update_count_reg[19]_i_1_n_0 ,\update_count_reg[19]_i_1_n_1 ,\update_count_reg[19]_i_1_n_2 ,\update_count_reg[19]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\update_count_reg[19]_i_1_n_4 ,\update_count_reg[19]_i_1_n_5 ,\update_count_reg[19]_i_1_n_6 ,\update_count_reg[19]_i_1_n_7 }),
        .S(update_count[19:16]));
  FDRE \update_count_reg[1] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[3]_i_1_n_6 ),
        .Q(update_count[1]),
        .R(clear));
  FDRE \update_count_reg[20] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[23]_i_1_n_7 ),
        .Q(update_count[20]),
        .R(clear));
  FDRE \update_count_reg[21] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[23]_i_1_n_6 ),
        .Q(update_count[21]),
        .R(clear));
  FDRE \update_count_reg[22] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[23]_i_1_n_5 ),
        .Q(update_count[22]),
        .R(clear));
  FDRE \update_count_reg[23] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[23]_i_1_n_4 ),
        .Q(update_count[23]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \update_count_reg[23]_i_1 
       (.CI(\update_count_reg[19]_i_1_n_0 ),
        .CO({\update_count_reg[23]_i_1_n_0 ,\update_count_reg[23]_i_1_n_1 ,\update_count_reg[23]_i_1_n_2 ,\update_count_reg[23]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\update_count_reg[23]_i_1_n_4 ,\update_count_reg[23]_i_1_n_5 ,\update_count_reg[23]_i_1_n_6 ,\update_count_reg[23]_i_1_n_7 }),
        .S(update_count[23:20]));
  FDRE \update_count_reg[24] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[27]_i_1_n_7 ),
        .Q(update_count[24]),
        .R(clear));
  FDRE \update_count_reg[25] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[27]_i_1_n_6 ),
        .Q(update_count[25]),
        .R(clear));
  FDRE \update_count_reg[26] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[27]_i_1_n_5 ),
        .Q(update_count[26]),
        .R(clear));
  FDRE \update_count_reg[27] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[27]_i_1_n_4 ),
        .Q(update_count[27]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \update_count_reg[27]_i_1 
       (.CI(\update_count_reg[23]_i_1_n_0 ),
        .CO({\update_count_reg[27]_i_1_n_0 ,\update_count_reg[27]_i_1_n_1 ,\update_count_reg[27]_i_1_n_2 ,\update_count_reg[27]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\update_count_reg[27]_i_1_n_4 ,\update_count_reg[27]_i_1_n_5 ,\update_count_reg[27]_i_1_n_6 ,\update_count_reg[27]_i_1_n_7 }),
        .S(update_count[27:24]));
  FDRE \update_count_reg[28] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[31]_i_2_n_7 ),
        .Q(update_count[28]),
        .R(clear));
  FDRE \update_count_reg[29] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[31]_i_2_n_6 ),
        .Q(update_count[29]),
        .R(clear));
  FDRE \update_count_reg[2] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[3]_i_1_n_5 ),
        .Q(update_count[2]),
        .R(clear));
  FDRE \update_count_reg[30] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[31]_i_2_n_5 ),
        .Q(update_count[30]),
        .R(clear));
  FDRE \update_count_reg[31] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[31]_i_2_n_4 ),
        .Q(update_count[31]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \update_count_reg[31]_i_2 
       (.CI(\update_count_reg[27]_i_1_n_0 ),
        .CO({\NLW_update_count_reg[31]_i_2_CO_UNCONNECTED [3],\update_count_reg[31]_i_2_n_1 ,\update_count_reg[31]_i_2_n_2 ,\update_count_reg[31]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\update_count_reg[31]_i_2_n_4 ,\update_count_reg[31]_i_2_n_5 ,\update_count_reg[31]_i_2_n_6 ,\update_count_reg[31]_i_2_n_7 }),
        .S(update_count[31:28]));
  FDRE \update_count_reg[3] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[3]_i_1_n_4 ),
        .Q(update_count[3]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \update_count_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\update_count_reg[3]_i_1_n_0 ,\update_count_reg[3]_i_1_n_1 ,\update_count_reg[3]_i_1_n_2 ,\update_count_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\update_count_reg[3]_i_1_n_4 ,\update_count_reg[3]_i_1_n_5 ,\update_count_reg[3]_i_1_n_6 ,\update_count_reg[3]_i_1_n_7 }),
        .S({update_count[3:1],\update_count[3]_i_2_n_0 }));
  FDRE \update_count_reg[4] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[7]_i_1_n_7 ),
        .Q(update_count[4]),
        .R(clear));
  FDRE \update_count_reg[5] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[7]_i_1_n_6 ),
        .Q(update_count[5]),
        .R(clear));
  FDRE \update_count_reg[6] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[7]_i_1_n_5 ),
        .Q(update_count[6]),
        .R(clear));
  FDRE \update_count_reg[7] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[7]_i_1_n_4 ),
        .Q(update_count[7]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \update_count_reg[7]_i_1 
       (.CI(\update_count_reg[3]_i_1_n_0 ),
        .CO({\update_count_reg[7]_i_1_n_0 ,\update_count_reg[7]_i_1_n_1 ,\update_count_reg[7]_i_1_n_2 ,\update_count_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\update_count_reg[7]_i_1_n_4 ,\update_count_reg[7]_i_1_n_5 ,\update_count_reg[7]_i_1_n_6 ,\update_count_reg[7]_i_1_n_7 }),
        .S(update_count[7:4]));
  FDRE \update_count_reg[8] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[11]_i_1_n_7 ),
        .Q(update_count[8]),
        .R(clear));
  FDRE \update_count_reg[9] 
       (.C(clk),
        .CE(s1),
        .D(\update_count_reg[11]_i_1_n_6 ),
        .Q(update_count[9]),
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
