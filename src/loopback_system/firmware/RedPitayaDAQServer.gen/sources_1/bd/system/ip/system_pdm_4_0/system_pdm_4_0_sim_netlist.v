// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:42:05 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_pdm_4_0/system_pdm_4_0_sim_netlist.v
// Design      : system_pdm_4_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "system_pdm_4_0,pdm,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "package_project" *) 
(* X_CORE_INFO = "pdm,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module system_pdm_4_0
   (clk,
    din,
    aresetn,
    dout,
    error);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_RESET aresetn, FREQ_HZ 250000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input clk;
  input [10:0]din;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input aresetn;
  output dout;
  output [10:0]error;

  wire aresetn;
  wire clk;
  wire [10:0]din;
  wire dout;
  wire [10:0]error;

  system_pdm_4_0_pdm inst
       (.Q(error),
        .aresetn(aresetn),
        .clk(clk),
        .din(din),
        .dout(dout));
endmodule

(* ORIG_REF_NAME = "pdm" *) 
module system_pdm_4_0_pdm
   (Q,
    dout,
    aresetn,
    clk,
    din);
  output [10:0]Q;
  output dout;
  input aresetn;
  input clk;
  input [10:0]din;

  wire [10:0]Q;
  wire aresetn;
  wire aresetn_reg;
  wire clk;
  wire [10:0]din;
  wire [10:0]din_reg;
  wire dout;
  wire dout0_carry__0_i_1_n_0;
  wire dout0_carry__0_i_2_n_0;
  wire dout0_carry__0_i_3_n_0;
  wire dout0_carry__0_i_4_n_0;
  wire dout0_carry__0_n_2;
  wire dout0_carry__0_n_3;
  wire dout0_carry_i_1_n_0;
  wire dout0_carry_i_2_n_0;
  wire dout0_carry_i_3_n_0;
  wire dout0_carry_i_4_n_0;
  wire dout0_carry_i_5_n_0;
  wire dout0_carry_i_6_n_0;
  wire dout0_carry_i_7_n_0;
  wire dout0_carry_i_8_n_0;
  wire dout0_carry_n_0;
  wire dout0_carry_n_1;
  wire dout0_carry_n_2;
  wire dout0_carry_n_3;
  wire dout_i_1_n_0;
  wire [10:0]error_0;
  wire [10:0]error_00;
  wire \error_0[10]_i_2_n_0 ;
  wire \error_0[10]_i_3_n_0 ;
  wire \error_0[10]_i_4_n_0 ;
  wire \error_0[3]_i_2_n_0 ;
  wire \error_0[3]_i_3_n_0 ;
  wire \error_0[3]_i_4_n_0 ;
  wire \error_0[3]_i_5_n_0 ;
  wire \error_0[7]_i_2_n_0 ;
  wire \error_0[7]_i_3_n_0 ;
  wire \error_0[7]_i_4_n_0 ;
  wire \error_0[7]_i_5_n_0 ;
  wire \error_0_reg[10]_i_1_n_2 ;
  wire \error_0_reg[10]_i_1_n_3 ;
  wire \error_0_reg[3]_i_1_n_0 ;
  wire \error_0_reg[3]_i_1_n_1 ;
  wire \error_0_reg[3]_i_1_n_2 ;
  wire \error_0_reg[3]_i_1_n_3 ;
  wire \error_0_reg[7]_i_1_n_0 ;
  wire \error_0_reg[7]_i_1_n_1 ;
  wire \error_0_reg[7]_i_1_n_2 ;
  wire \error_0_reg[7]_i_1_n_3 ;
  wire [10:0]error_1;
  wire [10:0]error_10;
  wire \error_1[10]_i_2_n_0 ;
  wire \error_1[10]_i_3_n_0 ;
  wire \error_1[10]_i_4_n_0 ;
  wire \error_1[3]_i_2_n_0 ;
  wire \error_1[3]_i_3_n_0 ;
  wire \error_1[3]_i_4_n_0 ;
  wire \error_1[3]_i_5_n_0 ;
  wire \error_1[7]_i_2_n_0 ;
  wire \error_1[7]_i_3_n_0 ;
  wire \error_1[7]_i_4_n_0 ;
  wire \error_1[7]_i_5_n_0 ;
  wire \error_1_reg[10]_i_1_n_2 ;
  wire \error_1_reg[10]_i_1_n_3 ;
  wire \error_1_reg[3]_i_1_n_0 ;
  wire \error_1_reg[3]_i_1_n_1 ;
  wire \error_1_reg[3]_i_1_n_2 ;
  wire \error_1_reg[3]_i_1_n_3 ;
  wire \error_1_reg[7]_i_1_n_0 ;
  wire \error_1_reg[7]_i_1_n_1 ;
  wire \error_1_reg[7]_i_1_n_2 ;
  wire \error_1_reg[7]_i_1_n_3 ;
  wire [10:0]p_1_in;
  wire [3:0]NLW_dout0_carry_O_UNCONNECTED;
  wire [3:2]NLW_dout0_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_dout0_carry__0_O_UNCONNECTED;
  wire [3:2]\NLW_error_0_reg[10]_i_1_CO_UNCONNECTED ;
  wire [3:3]\NLW_error_0_reg[10]_i_1_O_UNCONNECTED ;
  wire [3:2]\NLW_error_1_reg[10]_i_1_CO_UNCONNECTED ;
  wire [3:3]\NLW_error_1_reg[10]_i_1_O_UNCONNECTED ;

  FDRE aresetn_reg_reg
       (.C(clk),
        .CE(1'b1),
        .D(aresetn),
        .Q(aresetn_reg),
        .R(1'b0));
  FDRE \din_reg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(din[0]),
        .Q(din_reg[0]),
        .R(1'b0));
  FDRE \din_reg_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(din[10]),
        .Q(din_reg[10]),
        .R(1'b0));
  FDRE \din_reg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(din[1]),
        .Q(din_reg[1]),
        .R(1'b0));
  FDRE \din_reg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(din[2]),
        .Q(din_reg[2]),
        .R(1'b0));
  FDRE \din_reg_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(din[3]),
        .Q(din_reg[3]),
        .R(1'b0));
  FDRE \din_reg_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(din[4]),
        .Q(din_reg[4]),
        .R(1'b0));
  FDRE \din_reg_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(din[5]),
        .Q(din_reg[5]),
        .R(1'b0));
  FDRE \din_reg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(din[6]),
        .Q(din_reg[6]),
        .R(1'b0));
  FDRE \din_reg_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(din[7]),
        .Q(din_reg[7]),
        .R(1'b0));
  FDRE \din_reg_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(din[8]),
        .Q(din_reg[8]),
        .R(1'b0));
  FDRE \din_reg_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(din[9]),
        .Q(din_reg[9]),
        .R(1'b0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 dout0_carry
       (.CI(1'b0),
        .CO({dout0_carry_n_0,dout0_carry_n_1,dout0_carry_n_2,dout0_carry_n_3}),
        .CYINIT(1'b1),
        .DI({dout0_carry_i_1_n_0,dout0_carry_i_2_n_0,dout0_carry_i_3_n_0,dout0_carry_i_4_n_0}),
        .O(NLW_dout0_carry_O_UNCONNECTED[3:0]),
        .S({dout0_carry_i_5_n_0,dout0_carry_i_6_n_0,dout0_carry_i_7_n_0,dout0_carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 dout0_carry__0
       (.CI(dout0_carry_n_0),
        .CO({NLW_dout0_carry__0_CO_UNCONNECTED[3:2],dout0_carry__0_n_2,dout0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,dout0_carry__0_i_1_n_0,dout0_carry__0_i_2_n_0}),
        .O(NLW_dout0_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,dout0_carry__0_i_3_n_0,dout0_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h2)) 
    dout0_carry__0_i_1
       (.I0(din_reg[10]),
        .I1(Q[10]),
        .O(dout0_carry__0_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    dout0_carry__0_i_2
       (.I0(din_reg[8]),
        .I1(Q[8]),
        .I2(Q[9]),
        .I3(din_reg[9]),
        .O(dout0_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    dout0_carry__0_i_3
       (.I0(Q[10]),
        .I1(din_reg[10]),
        .O(dout0_carry__0_i_3_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    dout0_carry__0_i_4
       (.I0(din_reg[8]),
        .I1(Q[8]),
        .I2(din_reg[9]),
        .I3(Q[9]),
        .O(dout0_carry__0_i_4_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    dout0_carry_i_1
       (.I0(din_reg[6]),
        .I1(Q[6]),
        .I2(Q[7]),
        .I3(din_reg[7]),
        .O(dout0_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    dout0_carry_i_2
       (.I0(din_reg[4]),
        .I1(Q[4]),
        .I2(Q[5]),
        .I3(din_reg[5]),
        .O(dout0_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    dout0_carry_i_3
       (.I0(din_reg[2]),
        .I1(Q[2]),
        .I2(Q[3]),
        .I3(din_reg[3]),
        .O(dout0_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    dout0_carry_i_4
       (.I0(din_reg[0]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(din_reg[1]),
        .O(dout0_carry_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    dout0_carry_i_5
       (.I0(din_reg[6]),
        .I1(Q[6]),
        .I2(din_reg[7]),
        .I3(Q[7]),
        .O(dout0_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    dout0_carry_i_6
       (.I0(din_reg[4]),
        .I1(Q[4]),
        .I2(din_reg[5]),
        .I3(Q[5]),
        .O(dout0_carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    dout0_carry_i_7
       (.I0(din_reg[2]),
        .I1(Q[2]),
        .I2(din_reg[3]),
        .I3(Q[3]),
        .O(dout0_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    dout0_carry_i_8
       (.I0(din_reg[0]),
        .I1(Q[0]),
        .I2(din_reg[1]),
        .I3(Q[1]),
        .O(dout0_carry_i_8_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    dout_i_1
       (.I0(aresetn_reg),
        .O(dout_i_1_n_0));
  FDRE dout_reg
       (.C(clk),
        .CE(1'b1),
        .D(dout0_carry__0_n_2),
        .Q(dout),
        .R(dout_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \error[0]_i_1 
       (.I0(error_1[0]),
        .I1(error_0[0]),
        .I2(dout),
        .O(p_1_in[0]));
  LUT3 #(
    .INIT(8'hAC)) 
    \error[10]_i_1 
       (.I0(error_1[10]),
        .I1(error_0[10]),
        .I2(dout),
        .O(p_1_in[10]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \error[1]_i_1 
       (.I0(error_1[1]),
        .I1(error_0[1]),
        .I2(dout),
        .O(p_1_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \error[2]_i_1 
       (.I0(error_1[2]),
        .I1(error_0[2]),
        .I2(dout),
        .O(p_1_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \error[3]_i_1 
       (.I0(error_1[3]),
        .I1(error_0[3]),
        .I2(dout),
        .O(p_1_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \error[4]_i_1 
       (.I0(error_1[4]),
        .I1(error_0[4]),
        .I2(dout),
        .O(p_1_in[4]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \error[5]_i_1 
       (.I0(error_1[5]),
        .I1(error_0[5]),
        .I2(dout),
        .O(p_1_in[5]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \error[6]_i_1 
       (.I0(error_1[6]),
        .I1(error_0[6]),
        .I2(dout),
        .O(p_1_in[6]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \error[7]_i_1 
       (.I0(error_1[7]),
        .I1(error_0[7]),
        .I2(dout),
        .O(p_1_in[7]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \error[8]_i_1 
       (.I0(error_1[8]),
        .I1(error_0[8]),
        .I2(dout),
        .O(p_1_in[8]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \error[9]_i_1 
       (.I0(error_1[9]),
        .I1(error_0[9]),
        .I2(dout),
        .O(p_1_in[9]));
  LUT2 #(
    .INIT(4'h9)) 
    \error_0[10]_i_2 
       (.I0(Q[10]),
        .I1(din_reg[10]),
        .O(\error_0[10]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \error_0[10]_i_3 
       (.I0(Q[9]),
        .I1(din_reg[9]),
        .O(\error_0[10]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \error_0[10]_i_4 
       (.I0(Q[8]),
        .I1(din_reg[8]),
        .O(\error_0[10]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \error_0[3]_i_2 
       (.I0(Q[3]),
        .I1(din_reg[3]),
        .O(\error_0[3]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \error_0[3]_i_3 
       (.I0(Q[2]),
        .I1(din_reg[2]),
        .O(\error_0[3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \error_0[3]_i_4 
       (.I0(Q[1]),
        .I1(din_reg[1]),
        .O(\error_0[3]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \error_0[3]_i_5 
       (.I0(Q[0]),
        .I1(din_reg[0]),
        .O(\error_0[3]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \error_0[7]_i_2 
       (.I0(Q[7]),
        .I1(din_reg[7]),
        .O(\error_0[7]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \error_0[7]_i_3 
       (.I0(Q[6]),
        .I1(din_reg[6]),
        .O(\error_0[7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \error_0[7]_i_4 
       (.I0(Q[5]),
        .I1(din_reg[5]),
        .O(\error_0[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \error_0[7]_i_5 
       (.I0(Q[4]),
        .I1(din_reg[4]),
        .O(\error_0[7]_i_5_n_0 ));
  FDRE \error_0_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(error_00[0]),
        .Q(error_0[0]),
        .R(1'b0));
  FDRE \error_0_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(error_00[10]),
        .Q(error_0[10]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \error_0_reg[10]_i_1 
       (.CI(\error_0_reg[7]_i_1_n_0 ),
        .CO({\NLW_error_0_reg[10]_i_1_CO_UNCONNECTED [3:2],\error_0_reg[10]_i_1_n_2 ,\error_0_reg[10]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,Q[9:8]}),
        .O({\NLW_error_0_reg[10]_i_1_O_UNCONNECTED [3],error_00[10:8]}),
        .S({1'b0,\error_0[10]_i_2_n_0 ,\error_0[10]_i_3_n_0 ,\error_0[10]_i_4_n_0 }));
  FDRE \error_0_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(error_00[1]),
        .Q(error_0[1]),
        .R(1'b0));
  FDRE \error_0_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(error_00[2]),
        .Q(error_0[2]),
        .R(1'b0));
  FDRE \error_0_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(error_00[3]),
        .Q(error_0[3]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \error_0_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\error_0_reg[3]_i_1_n_0 ,\error_0_reg[3]_i_1_n_1 ,\error_0_reg[3]_i_1_n_2 ,\error_0_reg[3]_i_1_n_3 }),
        .CYINIT(1'b1),
        .DI(Q[3:0]),
        .O(error_00[3:0]),
        .S({\error_0[3]_i_2_n_0 ,\error_0[3]_i_3_n_0 ,\error_0[3]_i_4_n_0 ,\error_0[3]_i_5_n_0 }));
  FDRE \error_0_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(error_00[4]),
        .Q(error_0[4]),
        .R(1'b0));
  FDRE \error_0_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(error_00[5]),
        .Q(error_0[5]),
        .R(1'b0));
  FDRE \error_0_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(error_00[6]),
        .Q(error_0[6]),
        .R(1'b0));
  FDRE \error_0_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(error_00[7]),
        .Q(error_0[7]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \error_0_reg[7]_i_1 
       (.CI(\error_0_reg[3]_i_1_n_0 ),
        .CO({\error_0_reg[7]_i_1_n_0 ,\error_0_reg[7]_i_1_n_1 ,\error_0_reg[7]_i_1_n_2 ,\error_0_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(Q[7:4]),
        .O(error_00[7:4]),
        .S({\error_0[7]_i_2_n_0 ,\error_0[7]_i_3_n_0 ,\error_0[7]_i_4_n_0 ,\error_0[7]_i_5_n_0 }));
  FDRE \error_0_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(error_00[8]),
        .Q(error_0[8]),
        .R(1'b0));
  FDRE \error_0_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(error_00[9]),
        .Q(error_0[9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h9)) 
    \error_1[10]_i_2 
       (.I0(Q[10]),
        .I1(din_reg[10]),
        .O(\error_1[10]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \error_1[10]_i_3 
       (.I0(Q[9]),
        .I1(din_reg[9]),
        .O(\error_1[10]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \error_1[10]_i_4 
       (.I0(Q[8]),
        .I1(din_reg[8]),
        .O(\error_1[10]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \error_1[3]_i_2 
       (.I0(Q[3]),
        .I1(din_reg[3]),
        .O(\error_1[3]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \error_1[3]_i_3 
       (.I0(Q[2]),
        .I1(din_reg[2]),
        .O(\error_1[3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \error_1[3]_i_4 
       (.I0(Q[1]),
        .I1(din_reg[1]),
        .O(\error_1[3]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \error_1[3]_i_5 
       (.I0(Q[0]),
        .I1(din_reg[0]),
        .O(\error_1[3]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \error_1[7]_i_2 
       (.I0(Q[7]),
        .I1(din_reg[7]),
        .O(\error_1[7]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \error_1[7]_i_3 
       (.I0(Q[6]),
        .I1(din_reg[6]),
        .O(\error_1[7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \error_1[7]_i_4 
       (.I0(Q[5]),
        .I1(din_reg[5]),
        .O(\error_1[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \error_1[7]_i_5 
       (.I0(Q[4]),
        .I1(din_reg[4]),
        .O(\error_1[7]_i_5_n_0 ));
  FDRE \error_1_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(error_10[0]),
        .Q(error_1[0]),
        .R(1'b0));
  FDRE \error_1_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(error_10[10]),
        .Q(error_1[10]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \error_1_reg[10]_i_1 
       (.CI(\error_1_reg[7]_i_1_n_0 ),
        .CO({\NLW_error_1_reg[10]_i_1_CO_UNCONNECTED [3:2],\error_1_reg[10]_i_1_n_2 ,\error_1_reg[10]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,Q[9:8]}),
        .O({\NLW_error_1_reg[10]_i_1_O_UNCONNECTED [3],error_10[10:8]}),
        .S({1'b0,\error_1[10]_i_2_n_0 ,\error_1[10]_i_3_n_0 ,\error_1[10]_i_4_n_0 }));
  FDRE \error_1_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(error_10[1]),
        .Q(error_1[1]),
        .R(1'b0));
  FDRE \error_1_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(error_10[2]),
        .Q(error_1[2]),
        .R(1'b0));
  FDRE \error_1_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(error_10[3]),
        .Q(error_1[3]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \error_1_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\error_1_reg[3]_i_1_n_0 ,\error_1_reg[3]_i_1_n_1 ,\error_1_reg[3]_i_1_n_2 ,\error_1_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(Q[3:0]),
        .O(error_10[3:0]),
        .S({\error_1[3]_i_2_n_0 ,\error_1[3]_i_3_n_0 ,\error_1[3]_i_4_n_0 ,\error_1[3]_i_5_n_0 }));
  FDRE \error_1_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(error_10[4]),
        .Q(error_1[4]),
        .R(1'b0));
  FDRE \error_1_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(error_10[5]),
        .Q(error_1[5]),
        .R(1'b0));
  FDRE \error_1_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(error_10[6]),
        .Q(error_1[6]),
        .R(1'b0));
  FDRE \error_1_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(error_10[7]),
        .Q(error_1[7]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \error_1_reg[7]_i_1 
       (.CI(\error_1_reg[3]_i_1_n_0 ),
        .CO({\error_1_reg[7]_i_1_n_0 ,\error_1_reg[7]_i_1_n_1 ,\error_1_reg[7]_i_1_n_2 ,\error_1_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(Q[7:4]),
        .O(error_10[7:4]),
        .S({\error_1[7]_i_2_n_0 ,\error_1[7]_i_3_n_0 ,\error_1[7]_i_4_n_0 ,\error_1[7]_i_5_n_0 }));
  FDRE \error_1_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(error_10[8]),
        .Q(error_1[8]),
        .R(1'b0));
  FDRE \error_1_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(error_10[9]),
        .Q(error_1[9]),
        .R(1'b0));
  FDRE \error_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[0]),
        .Q(Q[0]),
        .R(dout_i_1_n_0));
  FDRE \error_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[10]),
        .Q(Q[10]),
        .R(dout_i_1_n_0));
  FDRE \error_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[1]),
        .Q(Q[1]),
        .R(dout_i_1_n_0));
  FDRE \error_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[2]),
        .Q(Q[2]),
        .R(dout_i_1_n_0));
  FDRE \error_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[3]),
        .Q(Q[3]),
        .R(dout_i_1_n_0));
  FDRE \error_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[4]),
        .Q(Q[4]),
        .R(dout_i_1_n_0));
  FDRE \error_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[5]),
        .Q(Q[5]),
        .R(dout_i_1_n_0));
  FDRE \error_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[6]),
        .Q(Q[6]),
        .R(dout_i_1_n_0));
  FDRE \error_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[7]),
        .Q(Q[7]),
        .R(dout_i_1_n_0));
  FDRE \error_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[8]),
        .Q(Q[8]),
        .R(dout_i_1_n_0));
  FDRE \error_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[9]),
        .Q(Q[9]),
        .R(dout_i_1_n_0));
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
