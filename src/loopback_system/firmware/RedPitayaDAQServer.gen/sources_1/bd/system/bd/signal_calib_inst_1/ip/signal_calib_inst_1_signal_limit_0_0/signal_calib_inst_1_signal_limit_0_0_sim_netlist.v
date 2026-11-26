// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:48:43 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/bd/signal_calib_inst_1/ip/signal_calib_inst_1_signal_limit_0_0/signal_calib_inst_1_signal_limit_0_0_sim_netlist.v
// Design      : signal_calib_inst_1_signal_limit_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "signal_calib_inst_1_signal_limit_0_0,signal_limit,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "signal_limit,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module signal_calib_inst_1_signal_limit_0_0
   (clk,
    signal_in,
    limit_upper,
    limit_lower,
    limited_signal);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input clk;
  input [18:0]signal_in;
  input [15:0]limit_upper;
  input [15:0]limit_lower;
  output [15:0]limited_signal;

  wire clk;
  wire [15:0]limit_lower;
  wire [15:0]limit_upper;
  wire [13:0]\^limited_signal ;
  wire [18:0]signal_in;

  assign limited_signal[15] = \^limited_signal [13];
  assign limited_signal[14] = \^limited_signal [13];
  assign limited_signal[13:0] = \^limited_signal [13:0];
  signal_calib_inst_1_signal_limit_0_0_signal_limit inst
       (.clk(clk),
        .limit_lower(limit_lower),
        .limit_upper(limit_upper),
        .limited_signal(\^limited_signal ),
        .signal_in(signal_in));
endmodule

(* ORIG_REF_NAME = "signal_limit" *) 
module signal_calib_inst_1_signal_limit_0_0_signal_limit
   (limited_signal,
    signal_in,
    limit_lower,
    limit_upper,
    clk);
  output [13:0]limited_signal;
  input [18:0]signal_in;
  input [15:0]limit_lower;
  input [15:0]limit_upper;
  input clk;

  wire clk;
  wire [15:0]limit_lower;
  wire [15:0]limit_upper;
  wire [13:0]limited_signal;
  wire [15:2]p_0_in;
  wire [18:0]signal_in;
  wire signal_result1;
  wire signal_result10_in;
  wire signal_result1__10_carry__0_i_1_n_0;
  wire signal_result1__10_carry__0_i_2_n_0;
  wire signal_result1__10_carry__0_i_3_n_0;
  wire signal_result1__10_carry__0_i_4_n_0;
  wire signal_result1__10_carry__0_i_5_n_0;
  wire signal_result1__10_carry__0_i_6_n_0;
  wire signal_result1__10_carry__0_i_7_n_0;
  wire signal_result1__10_carry__0_i_8_n_0;
  wire signal_result1__10_carry__0_n_0;
  wire signal_result1__10_carry__0_n_1;
  wire signal_result1__10_carry__0_n_2;
  wire signal_result1__10_carry__0_n_3;
  wire signal_result1__10_carry__1_i_1_n_0;
  wire signal_result1__10_carry__1_i_2_n_0;
  wire signal_result1__10_carry__1_i_3_n_0;
  wire signal_result1__10_carry__1_i_4_n_0;
  wire signal_result1__10_carry__1_n_3;
  wire signal_result1__10_carry_i_1_n_0;
  wire signal_result1__10_carry_i_2_n_0;
  wire signal_result1__10_carry_i_3_n_0;
  wire signal_result1__10_carry_i_4_n_0;
  wire signal_result1__10_carry_i_5_n_0;
  wire signal_result1__10_carry_i_6_n_0;
  wire signal_result1__10_carry_i_7_n_0;
  wire signal_result1__10_carry_i_8_n_0;
  wire signal_result1__10_carry_n_0;
  wire signal_result1__10_carry_n_1;
  wire signal_result1__10_carry_n_2;
  wire signal_result1__10_carry_n_3;
  wire signal_result1_carry__0_i_1_n_0;
  wire signal_result1_carry__0_i_2_n_0;
  wire signal_result1_carry__0_i_3_n_0;
  wire signal_result1_carry__0_i_4_n_0;
  wire signal_result1_carry__0_i_5_n_0;
  wire signal_result1_carry__0_i_6_n_0;
  wire signal_result1_carry__0_i_7_n_0;
  wire signal_result1_carry__0_i_8_n_0;
  wire signal_result1_carry__0_n_0;
  wire signal_result1_carry__0_n_1;
  wire signal_result1_carry__0_n_2;
  wire signal_result1_carry__0_n_3;
  wire signal_result1_carry__1_i_1_n_0;
  wire signal_result1_carry__1_i_2_n_0;
  wire signal_result1_carry__1_i_3_n_0;
  wire signal_result1_carry__1_i_4_n_0;
  wire signal_result1_carry__1_n_3;
  wire signal_result1_carry_i_1_n_0;
  wire signal_result1_carry_i_2_n_0;
  wire signal_result1_carry_i_3_n_0;
  wire signal_result1_carry_i_4_n_0;
  wire signal_result1_carry_i_5_n_0;
  wire signal_result1_carry_i_6_n_0;
  wire signal_result1_carry_i_7_n_0;
  wire signal_result1_carry_i_8_n_0;
  wire signal_result1_carry_n_0;
  wire signal_result1_carry_n_1;
  wire signal_result1_carry_n_2;
  wire signal_result1_carry_n_3;
  wire [3:0]NLW_signal_result1__10_carry_O_UNCONNECTED;
  wire [3:0]NLW_signal_result1__10_carry__0_O_UNCONNECTED;
  wire [3:2]NLW_signal_result1__10_carry__1_CO_UNCONNECTED;
  wire [3:0]NLW_signal_result1__10_carry__1_O_UNCONNECTED;
  wire [3:0]NLW_signal_result1_carry_O_UNCONNECTED;
  wire [3:0]NLW_signal_result1_carry__0_O_UNCONNECTED;
  wire [3:2]NLW_signal_result1_carry__1_CO_UNCONNECTED;
  wire [3:0]NLW_signal_result1_carry__1_O_UNCONNECTED;

  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 signal_result1__10_carry
       (.CI(1'b0),
        .CO({signal_result1__10_carry_n_0,signal_result1__10_carry_n_1,signal_result1__10_carry_n_2,signal_result1__10_carry_n_3}),
        .CYINIT(1'b0),
        .DI({signal_result1__10_carry_i_1_n_0,signal_result1__10_carry_i_2_n_0,signal_result1__10_carry_i_3_n_0,signal_result1__10_carry_i_4_n_0}),
        .O(NLW_signal_result1__10_carry_O_UNCONNECTED[3:0]),
        .S({signal_result1__10_carry_i_5_n_0,signal_result1__10_carry_i_6_n_0,signal_result1__10_carry_i_7_n_0,signal_result1__10_carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 signal_result1__10_carry__0
       (.CI(signal_result1__10_carry_n_0),
        .CO({signal_result1__10_carry__0_n_0,signal_result1__10_carry__0_n_1,signal_result1__10_carry__0_n_2,signal_result1__10_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({signal_result1__10_carry__0_i_1_n_0,signal_result1__10_carry__0_i_2_n_0,signal_result1__10_carry__0_i_3_n_0,signal_result1__10_carry__0_i_4_n_0}),
        .O(NLW_signal_result1__10_carry__0_O_UNCONNECTED[3:0]),
        .S({signal_result1__10_carry__0_i_5_n_0,signal_result1__10_carry__0_i_6_n_0,signal_result1__10_carry__0_i_7_n_0,signal_result1__10_carry__0_i_8_n_0}));
  LUT4 #(
    .INIT(16'h2F02)) 
    signal_result1__10_carry__0_i_1
       (.I0(signal_in[14]),
        .I1(limit_upper[14]),
        .I2(limit_upper[15]),
        .I3(signal_in[15]),
        .O(signal_result1__10_carry__0_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    signal_result1__10_carry__0_i_2
       (.I0(signal_in[12]),
        .I1(limit_upper[12]),
        .I2(limit_upper[13]),
        .I3(signal_in[13]),
        .O(signal_result1__10_carry__0_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    signal_result1__10_carry__0_i_3
       (.I0(signal_in[10]),
        .I1(limit_upper[10]),
        .I2(limit_upper[11]),
        .I3(signal_in[11]),
        .O(signal_result1__10_carry__0_i_3_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    signal_result1__10_carry__0_i_4
       (.I0(signal_in[8]),
        .I1(limit_upper[8]),
        .I2(limit_upper[9]),
        .I3(signal_in[9]),
        .O(signal_result1__10_carry__0_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    signal_result1__10_carry__0_i_5
       (.I0(signal_in[14]),
        .I1(limit_upper[14]),
        .I2(signal_in[15]),
        .I3(limit_upper[15]),
        .O(signal_result1__10_carry__0_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    signal_result1__10_carry__0_i_6
       (.I0(signal_in[12]),
        .I1(limit_upper[12]),
        .I2(signal_in[13]),
        .I3(limit_upper[13]),
        .O(signal_result1__10_carry__0_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    signal_result1__10_carry__0_i_7
       (.I0(signal_in[10]),
        .I1(limit_upper[10]),
        .I2(signal_in[11]),
        .I3(limit_upper[11]),
        .O(signal_result1__10_carry__0_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    signal_result1__10_carry__0_i_8
       (.I0(signal_in[8]),
        .I1(limit_upper[8]),
        .I2(signal_in[9]),
        .I3(limit_upper[9]),
        .O(signal_result1__10_carry__0_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 signal_result1__10_carry__1
       (.CI(signal_result1__10_carry__0_n_0),
        .CO({NLW_signal_result1__10_carry__1_CO_UNCONNECTED[3:2],signal_result10_in,signal_result1__10_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,signal_result1__10_carry__1_i_1_n_0,signal_result1__10_carry__1_i_2_n_0}),
        .O(NLW_signal_result1__10_carry__1_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,signal_result1__10_carry__1_i_3_n_0,signal_result1__10_carry__1_i_4_n_0}));
  LUT2 #(
    .INIT(4'h2)) 
    signal_result1__10_carry__1_i_1
       (.I0(limit_upper[15]),
        .I1(signal_in[18]),
        .O(signal_result1__10_carry__1_i_1_n_0));
  LUT3 #(
    .INIT(8'h32)) 
    signal_result1__10_carry__1_i_2
       (.I0(signal_in[16]),
        .I1(limit_upper[15]),
        .I2(signal_in[17]),
        .O(signal_result1__10_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    signal_result1__10_carry__1_i_3
       (.I0(signal_in[18]),
        .I1(limit_upper[15]),
        .O(signal_result1__10_carry__1_i_3_n_0));
  LUT3 #(
    .INIT(8'h81)) 
    signal_result1__10_carry__1_i_4
       (.I0(signal_in[16]),
        .I1(signal_in[17]),
        .I2(limit_upper[15]),
        .O(signal_result1__10_carry__1_i_4_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    signal_result1__10_carry_i_1
       (.I0(signal_in[6]),
        .I1(limit_upper[6]),
        .I2(limit_upper[7]),
        .I3(signal_in[7]),
        .O(signal_result1__10_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    signal_result1__10_carry_i_2
       (.I0(signal_in[4]),
        .I1(limit_upper[4]),
        .I2(limit_upper[5]),
        .I3(signal_in[5]),
        .O(signal_result1__10_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    signal_result1__10_carry_i_3
       (.I0(signal_in[2]),
        .I1(limit_upper[2]),
        .I2(limit_upper[3]),
        .I3(signal_in[3]),
        .O(signal_result1__10_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    signal_result1__10_carry_i_4
       (.I0(signal_in[0]),
        .I1(limit_upper[0]),
        .I2(limit_upper[1]),
        .I3(signal_in[1]),
        .O(signal_result1__10_carry_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    signal_result1__10_carry_i_5
       (.I0(signal_in[6]),
        .I1(limit_upper[6]),
        .I2(signal_in[7]),
        .I3(limit_upper[7]),
        .O(signal_result1__10_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    signal_result1__10_carry_i_6
       (.I0(signal_in[4]),
        .I1(limit_upper[4]),
        .I2(signal_in[5]),
        .I3(limit_upper[5]),
        .O(signal_result1__10_carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    signal_result1__10_carry_i_7
       (.I0(signal_in[2]),
        .I1(limit_upper[2]),
        .I2(signal_in[3]),
        .I3(limit_upper[3]),
        .O(signal_result1__10_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    signal_result1__10_carry_i_8
       (.I0(signal_in[0]),
        .I1(limit_upper[0]),
        .I2(signal_in[1]),
        .I3(limit_upper[1]),
        .O(signal_result1__10_carry_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 signal_result1_carry
       (.CI(1'b0),
        .CO({signal_result1_carry_n_0,signal_result1_carry_n_1,signal_result1_carry_n_2,signal_result1_carry_n_3}),
        .CYINIT(1'b0),
        .DI({signal_result1_carry_i_1_n_0,signal_result1_carry_i_2_n_0,signal_result1_carry_i_3_n_0,signal_result1_carry_i_4_n_0}),
        .O(NLW_signal_result1_carry_O_UNCONNECTED[3:0]),
        .S({signal_result1_carry_i_5_n_0,signal_result1_carry_i_6_n_0,signal_result1_carry_i_7_n_0,signal_result1_carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 signal_result1_carry__0
       (.CI(signal_result1_carry_n_0),
        .CO({signal_result1_carry__0_n_0,signal_result1_carry__0_n_1,signal_result1_carry__0_n_2,signal_result1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({signal_result1_carry__0_i_1_n_0,signal_result1_carry__0_i_2_n_0,signal_result1_carry__0_i_3_n_0,signal_result1_carry__0_i_4_n_0}),
        .O(NLW_signal_result1_carry__0_O_UNCONNECTED[3:0]),
        .S({signal_result1_carry__0_i_5_n_0,signal_result1_carry__0_i_6_n_0,signal_result1_carry__0_i_7_n_0,signal_result1_carry__0_i_8_n_0}));
  LUT4 #(
    .INIT(16'h2F02)) 
    signal_result1_carry__0_i_1
       (.I0(limit_lower[14]),
        .I1(signal_in[14]),
        .I2(signal_in[15]),
        .I3(limit_lower[15]),
        .O(signal_result1_carry__0_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    signal_result1_carry__0_i_2
       (.I0(limit_lower[12]),
        .I1(signal_in[12]),
        .I2(signal_in[13]),
        .I3(limit_lower[13]),
        .O(signal_result1_carry__0_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    signal_result1_carry__0_i_3
       (.I0(limit_lower[10]),
        .I1(signal_in[10]),
        .I2(signal_in[11]),
        .I3(limit_lower[11]),
        .O(signal_result1_carry__0_i_3_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    signal_result1_carry__0_i_4
       (.I0(limit_lower[8]),
        .I1(signal_in[8]),
        .I2(signal_in[9]),
        .I3(limit_lower[9]),
        .O(signal_result1_carry__0_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    signal_result1_carry__0_i_5
       (.I0(limit_lower[14]),
        .I1(signal_in[14]),
        .I2(limit_lower[15]),
        .I3(signal_in[15]),
        .O(signal_result1_carry__0_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    signal_result1_carry__0_i_6
       (.I0(limit_lower[12]),
        .I1(signal_in[12]),
        .I2(limit_lower[13]),
        .I3(signal_in[13]),
        .O(signal_result1_carry__0_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    signal_result1_carry__0_i_7
       (.I0(limit_lower[10]),
        .I1(signal_in[10]),
        .I2(limit_lower[11]),
        .I3(signal_in[11]),
        .O(signal_result1_carry__0_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    signal_result1_carry__0_i_8
       (.I0(limit_lower[8]),
        .I1(signal_in[8]),
        .I2(limit_lower[9]),
        .I3(signal_in[9]),
        .O(signal_result1_carry__0_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 signal_result1_carry__1
       (.CI(signal_result1_carry__0_n_0),
        .CO({NLW_signal_result1_carry__1_CO_UNCONNECTED[3:2],signal_result1,signal_result1_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,signal_result1_carry__1_i_1_n_0,signal_result1_carry__1_i_2_n_0}),
        .O(NLW_signal_result1_carry__1_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,signal_result1_carry__1_i_3_n_0,signal_result1_carry__1_i_4_n_0}));
  LUT2 #(
    .INIT(4'h2)) 
    signal_result1_carry__1_i_1
       (.I0(signal_in[18]),
        .I1(limit_lower[15]),
        .O(signal_result1_carry__1_i_1_n_0));
  LUT3 #(
    .INIT(8'h70)) 
    signal_result1_carry__1_i_2
       (.I0(signal_in[16]),
        .I1(signal_in[17]),
        .I2(limit_lower[15]),
        .O(signal_result1_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    signal_result1_carry__1_i_3
       (.I0(limit_lower[15]),
        .I1(signal_in[18]),
        .O(signal_result1_carry__1_i_3_n_0));
  LUT3 #(
    .INIT(8'h81)) 
    signal_result1_carry__1_i_4
       (.I0(signal_in[16]),
        .I1(limit_lower[15]),
        .I2(signal_in[17]),
        .O(signal_result1_carry__1_i_4_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    signal_result1_carry_i_1
       (.I0(limit_lower[6]),
        .I1(signal_in[6]),
        .I2(signal_in[7]),
        .I3(limit_lower[7]),
        .O(signal_result1_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    signal_result1_carry_i_2
       (.I0(limit_lower[4]),
        .I1(signal_in[4]),
        .I2(signal_in[5]),
        .I3(limit_lower[5]),
        .O(signal_result1_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    signal_result1_carry_i_3
       (.I0(limit_lower[2]),
        .I1(signal_in[2]),
        .I2(signal_in[3]),
        .I3(limit_lower[3]),
        .O(signal_result1_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    signal_result1_carry_i_4
       (.I0(limit_lower[0]),
        .I1(signal_in[0]),
        .I2(signal_in[1]),
        .I3(limit_lower[1]),
        .O(signal_result1_carry_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    signal_result1_carry_i_5
       (.I0(limit_lower[6]),
        .I1(signal_in[6]),
        .I2(limit_lower[7]),
        .I3(signal_in[7]),
        .O(signal_result1_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    signal_result1_carry_i_6
       (.I0(limit_lower[4]),
        .I1(signal_in[4]),
        .I2(limit_lower[5]),
        .I3(signal_in[5]),
        .O(signal_result1_carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    signal_result1_carry_i_7
       (.I0(limit_lower[2]),
        .I1(signal_in[2]),
        .I2(limit_lower[3]),
        .I3(signal_in[3]),
        .O(signal_result1_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    signal_result1_carry_i_8
       (.I0(limit_lower[0]),
        .I1(signal_in[0]),
        .I2(limit_lower[1]),
        .I3(signal_in[1]),
        .O(signal_result1_carry_i_8_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \signal_result[10]_i_1 
       (.I0(limit_upper[10]),
        .I1(signal_result10_in),
        .I2(limit_lower[10]),
        .I3(signal_result1),
        .I4(signal_in[10]),
        .O(p_0_in[10]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \signal_result[11]_i_1 
       (.I0(limit_upper[11]),
        .I1(signal_result10_in),
        .I2(limit_lower[11]),
        .I3(signal_result1),
        .I4(signal_in[11]),
        .O(p_0_in[11]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \signal_result[12]_i_1 
       (.I0(limit_upper[12]),
        .I1(signal_result10_in),
        .I2(limit_lower[12]),
        .I3(signal_result1),
        .I4(signal_in[12]),
        .O(p_0_in[12]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \signal_result[13]_i_1 
       (.I0(limit_upper[13]),
        .I1(signal_result10_in),
        .I2(limit_lower[13]),
        .I3(signal_result1),
        .I4(signal_in[13]),
        .O(p_0_in[13]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \signal_result[14]_i_1 
       (.I0(limit_upper[14]),
        .I1(signal_result10_in),
        .I2(limit_lower[14]),
        .I3(signal_result1),
        .I4(signal_in[14]),
        .O(p_0_in[14]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \signal_result[15]_i_1 
       (.I0(limit_upper[15]),
        .I1(signal_result10_in),
        .I2(limit_lower[15]),
        .I3(signal_result1),
        .I4(signal_in[15]),
        .O(p_0_in[15]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \signal_result[2]_i_1 
       (.I0(limit_upper[2]),
        .I1(signal_result10_in),
        .I2(limit_lower[2]),
        .I3(signal_result1),
        .I4(signal_in[2]),
        .O(p_0_in[2]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \signal_result[3]_i_1 
       (.I0(limit_upper[3]),
        .I1(signal_result10_in),
        .I2(limit_lower[3]),
        .I3(signal_result1),
        .I4(signal_in[3]),
        .O(p_0_in[3]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \signal_result[4]_i_1 
       (.I0(limit_upper[4]),
        .I1(signal_result10_in),
        .I2(limit_lower[4]),
        .I3(signal_result1),
        .I4(signal_in[4]),
        .O(p_0_in[4]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \signal_result[5]_i_1 
       (.I0(limit_upper[5]),
        .I1(signal_result10_in),
        .I2(limit_lower[5]),
        .I3(signal_result1),
        .I4(signal_in[5]),
        .O(p_0_in[5]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \signal_result[6]_i_1 
       (.I0(limit_upper[6]),
        .I1(signal_result10_in),
        .I2(limit_lower[6]),
        .I3(signal_result1),
        .I4(signal_in[6]),
        .O(p_0_in[6]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \signal_result[7]_i_1 
       (.I0(limit_upper[7]),
        .I1(signal_result10_in),
        .I2(limit_lower[7]),
        .I3(signal_result1),
        .I4(signal_in[7]),
        .O(p_0_in[7]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \signal_result[8]_i_1 
       (.I0(limit_upper[8]),
        .I1(signal_result10_in),
        .I2(limit_lower[8]),
        .I3(signal_result1),
        .I4(signal_in[8]),
        .O(p_0_in[8]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \signal_result[9]_i_1 
       (.I0(limit_upper[9]),
        .I1(signal_result10_in),
        .I2(limit_lower[9]),
        .I3(signal_result1),
        .I4(signal_in[9]),
        .O(p_0_in[9]));
  FDRE \signal_result_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[10]),
        .Q(limited_signal[8]),
        .R(1'b0));
  FDRE \signal_result_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[11]),
        .Q(limited_signal[9]),
        .R(1'b0));
  FDRE \signal_result_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[12]),
        .Q(limited_signal[10]),
        .R(1'b0));
  FDRE \signal_result_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[13]),
        .Q(limited_signal[11]),
        .R(1'b0));
  FDRE \signal_result_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[14]),
        .Q(limited_signal[12]),
        .R(1'b0));
  FDRE \signal_result_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[15]),
        .Q(limited_signal[13]),
        .R(1'b0));
  FDRE \signal_result_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[2]),
        .Q(limited_signal[0]),
        .R(1'b0));
  FDRE \signal_result_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[3]),
        .Q(limited_signal[1]),
        .R(1'b0));
  FDRE \signal_result_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[4]),
        .Q(limited_signal[2]),
        .R(1'b0));
  FDRE \signal_result_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[5]),
        .Q(limited_signal[3]),
        .R(1'b0));
  FDRE \signal_result_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[6]),
        .Q(limited_signal[4]),
        .R(1'b0));
  FDRE \signal_result_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[7]),
        .Q(limited_signal[5]),
        .R(1'b0));
  FDRE \signal_result_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[8]),
        .Q(limited_signal[6]),
        .R(1'b0));
  FDRE \signal_result_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[9]),
        .Q(limited_signal[7]),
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
