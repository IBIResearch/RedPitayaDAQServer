// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:33:45 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_signal_composer_0_0/system_signal_composer_0_0_sim_netlist.v
// Design      : system_signal_composer_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "system_signal_composer_0_0,signal_composer,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "signal_composer,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module system_signal_composer_0_0
   (clk,
    wave0,
    wave1,
    wave2,
    wave3,
    valid0,
    valid1,
    valid2,
    valid3,
    offset,
    seq,
    disable_dac,
    signal_valid,
    signal_out);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input clk;
  input [15:0]wave0;
  input [15:0]wave1;
  input [15:0]wave2;
  input [15:0]wave3;
  input valid0;
  input valid1;
  input valid2;
  input valid3;
  input [15:0]offset;
  input [15:0]seq;
  input disable_dac;
  output signal_valid;
  output [18:0]signal_out;

  wire clk;
  wire disable_dac;
  wire [15:0]offset;
  wire [15:0]seq;
  wire [18:0]signal_out;
  wire signal_valid;
  wire valid0;
  wire valid1;
  wire valid2;
  wire valid3;
  wire [15:0]wave0;
  wire [15:0]wave1;
  wire [15:0]wave2;
  wire [15:0]wave3;

  system_signal_composer_0_0_signal_composer inst
       (.clk(clk),
        .disable_dac(disable_dac),
        .offset(offset),
        .seq(seq),
        .signal_out(signal_out),
        .signal_valid(signal_valid),
        .valid0(valid0),
        .valid1(valid1),
        .valid2(valid2),
        .valid3(valid3),
        .wave0(wave0),
        .wave1(wave1),
        .wave2(wave2),
        .wave3(wave3));
endmodule

(* ORIG_REF_NAME = "signal_composer" *) 
module system_signal_composer_0_0_signal_composer
   (signal_valid,
    signal_out,
    seq,
    offset,
    wave2,
    wave3,
    wave0,
    wave1,
    clk,
    disable_dac,
    valid2,
    valid3,
    valid0,
    valid1);
  output signal_valid;
  output [18:0]signal_out;
  input [15:0]seq;
  input [15:0]offset;
  input [15:0]wave2;
  input [15:0]wave3;
  input [15:0]wave0;
  input [15:0]wave1;
  input clk;
  input disable_dac;
  input valid2;
  input valid3;
  input valid0;
  input valid1;

  wire clk;
  wire disable_dac;
  wire [15:0]offset;
  wire [17:0]p_0_in;
  wire [15:0]seq;
  wire [18:0]signal_out;
  wire [16:0]signal_temp0;
  wire \signal_temp0[11]_i_2_n_0 ;
  wire \signal_temp0[11]_i_3_n_0 ;
  wire \signal_temp0[11]_i_4_n_0 ;
  wire \signal_temp0[11]_i_5_n_0 ;
  wire \signal_temp0[15]_i_2_n_0 ;
  wire \signal_temp0[15]_i_3_n_0 ;
  wire \signal_temp0[15]_i_4_n_0 ;
  wire \signal_temp0[15]_i_5_n_0 ;
  wire \signal_temp0[15]_i_6_n_0 ;
  wire \signal_temp0[3]_i_2_n_0 ;
  wire \signal_temp0[3]_i_3_n_0 ;
  wire \signal_temp0[3]_i_4_n_0 ;
  wire \signal_temp0[3]_i_5_n_0 ;
  wire \signal_temp0[7]_i_2_n_0 ;
  wire \signal_temp0[7]_i_3_n_0 ;
  wire \signal_temp0[7]_i_4_n_0 ;
  wire \signal_temp0[7]_i_5_n_0 ;
  wire \signal_temp0_reg[11]_i_1_n_0 ;
  wire \signal_temp0_reg[11]_i_1_n_1 ;
  wire \signal_temp0_reg[11]_i_1_n_2 ;
  wire \signal_temp0_reg[11]_i_1_n_3 ;
  wire \signal_temp0_reg[11]_i_1_n_4 ;
  wire \signal_temp0_reg[11]_i_1_n_5 ;
  wire \signal_temp0_reg[11]_i_1_n_6 ;
  wire \signal_temp0_reg[11]_i_1_n_7 ;
  wire \signal_temp0_reg[15]_i_1_n_0 ;
  wire \signal_temp0_reg[15]_i_1_n_1 ;
  wire \signal_temp0_reg[15]_i_1_n_2 ;
  wire \signal_temp0_reg[15]_i_1_n_3 ;
  wire \signal_temp0_reg[15]_i_1_n_4 ;
  wire \signal_temp0_reg[15]_i_1_n_5 ;
  wire \signal_temp0_reg[15]_i_1_n_6 ;
  wire \signal_temp0_reg[15]_i_1_n_7 ;
  wire \signal_temp0_reg[16]_i_1_n_7 ;
  wire \signal_temp0_reg[3]_i_1_n_0 ;
  wire \signal_temp0_reg[3]_i_1_n_1 ;
  wire \signal_temp0_reg[3]_i_1_n_2 ;
  wire \signal_temp0_reg[3]_i_1_n_3 ;
  wire \signal_temp0_reg[3]_i_1_n_4 ;
  wire \signal_temp0_reg[3]_i_1_n_5 ;
  wire \signal_temp0_reg[3]_i_1_n_6 ;
  wire \signal_temp0_reg[3]_i_1_n_7 ;
  wire \signal_temp0_reg[7]_i_1_n_0 ;
  wire \signal_temp0_reg[7]_i_1_n_1 ;
  wire \signal_temp0_reg[7]_i_1_n_2 ;
  wire \signal_temp0_reg[7]_i_1_n_3 ;
  wire \signal_temp0_reg[7]_i_1_n_4 ;
  wire \signal_temp0_reg[7]_i_1_n_5 ;
  wire \signal_temp0_reg[7]_i_1_n_6 ;
  wire \signal_temp0_reg[7]_i_1_n_7 ;
  wire [16:0]signal_temp1;
  wire \signal_temp1[11]_i_2_n_0 ;
  wire \signal_temp1[11]_i_3_n_0 ;
  wire \signal_temp1[11]_i_4_n_0 ;
  wire \signal_temp1[11]_i_5_n_0 ;
  wire \signal_temp1[15]_i_2_n_0 ;
  wire \signal_temp1[15]_i_3_n_0 ;
  wire \signal_temp1[15]_i_4_n_0 ;
  wire \signal_temp1[15]_i_5_n_0 ;
  wire \signal_temp1[15]_i_6_n_0 ;
  wire \signal_temp1[3]_i_2_n_0 ;
  wire \signal_temp1[3]_i_3_n_0 ;
  wire \signal_temp1[3]_i_4_n_0 ;
  wire \signal_temp1[3]_i_5_n_0 ;
  wire \signal_temp1[7]_i_2_n_0 ;
  wire \signal_temp1[7]_i_3_n_0 ;
  wire \signal_temp1[7]_i_4_n_0 ;
  wire \signal_temp1[7]_i_5_n_0 ;
  wire \signal_temp1_reg[11]_i_1_n_0 ;
  wire \signal_temp1_reg[11]_i_1_n_1 ;
  wire \signal_temp1_reg[11]_i_1_n_2 ;
  wire \signal_temp1_reg[11]_i_1_n_3 ;
  wire \signal_temp1_reg[11]_i_1_n_4 ;
  wire \signal_temp1_reg[11]_i_1_n_5 ;
  wire \signal_temp1_reg[11]_i_1_n_6 ;
  wire \signal_temp1_reg[11]_i_1_n_7 ;
  wire \signal_temp1_reg[15]_i_1_n_0 ;
  wire \signal_temp1_reg[15]_i_1_n_1 ;
  wire \signal_temp1_reg[15]_i_1_n_2 ;
  wire \signal_temp1_reg[15]_i_1_n_3 ;
  wire \signal_temp1_reg[15]_i_1_n_4 ;
  wire \signal_temp1_reg[15]_i_1_n_5 ;
  wire \signal_temp1_reg[15]_i_1_n_6 ;
  wire \signal_temp1_reg[15]_i_1_n_7 ;
  wire \signal_temp1_reg[16]_i_1_n_7 ;
  wire \signal_temp1_reg[3]_i_1_n_0 ;
  wire \signal_temp1_reg[3]_i_1_n_1 ;
  wire \signal_temp1_reg[3]_i_1_n_2 ;
  wire \signal_temp1_reg[3]_i_1_n_3 ;
  wire \signal_temp1_reg[3]_i_1_n_4 ;
  wire \signal_temp1_reg[3]_i_1_n_5 ;
  wire \signal_temp1_reg[3]_i_1_n_6 ;
  wire \signal_temp1_reg[3]_i_1_n_7 ;
  wire \signal_temp1_reg[7]_i_1_n_0 ;
  wire \signal_temp1_reg[7]_i_1_n_1 ;
  wire \signal_temp1_reg[7]_i_1_n_2 ;
  wire \signal_temp1_reg[7]_i_1_n_3 ;
  wire \signal_temp1_reg[7]_i_1_n_4 ;
  wire \signal_temp1_reg[7]_i_1_n_5 ;
  wire \signal_temp1_reg[7]_i_1_n_6 ;
  wire \signal_temp1_reg[7]_i_1_n_7 ;
  wire [18:0]signal_temp2;
  wire \signal_temp2[11]_i_2_n_0 ;
  wire \signal_temp2[11]_i_3_n_0 ;
  wire \signal_temp2[11]_i_4_n_0 ;
  wire \signal_temp2[11]_i_5_n_0 ;
  wire \signal_temp2[15]_i_2_n_0 ;
  wire \signal_temp2[15]_i_3_n_0 ;
  wire \signal_temp2[15]_i_4_n_0 ;
  wire \signal_temp2[15]_i_5_n_0 ;
  wire \signal_temp2[18]_i_2_n_0 ;
  wire \signal_temp2[18]_i_3_n_0 ;
  wire \signal_temp2[18]_i_4_n_0 ;
  wire \signal_temp2[3]_i_2_n_0 ;
  wire \signal_temp2[3]_i_3_n_0 ;
  wire \signal_temp2[3]_i_4_n_0 ;
  wire \signal_temp2[3]_i_5_n_0 ;
  wire \signal_temp2[7]_i_2_n_0 ;
  wire \signal_temp2[7]_i_3_n_0 ;
  wire \signal_temp2[7]_i_4_n_0 ;
  wire \signal_temp2[7]_i_5_n_0 ;
  wire \signal_temp2_reg[11]_i_1_n_0 ;
  wire \signal_temp2_reg[11]_i_1_n_1 ;
  wire \signal_temp2_reg[11]_i_1_n_2 ;
  wire \signal_temp2_reg[11]_i_1_n_3 ;
  wire \signal_temp2_reg[11]_i_1_n_4 ;
  wire \signal_temp2_reg[11]_i_1_n_5 ;
  wire \signal_temp2_reg[11]_i_1_n_6 ;
  wire \signal_temp2_reg[11]_i_1_n_7 ;
  wire \signal_temp2_reg[15]_i_1_n_0 ;
  wire \signal_temp2_reg[15]_i_1_n_1 ;
  wire \signal_temp2_reg[15]_i_1_n_2 ;
  wire \signal_temp2_reg[15]_i_1_n_3 ;
  wire \signal_temp2_reg[15]_i_1_n_4 ;
  wire \signal_temp2_reg[15]_i_1_n_5 ;
  wire \signal_temp2_reg[15]_i_1_n_6 ;
  wire \signal_temp2_reg[15]_i_1_n_7 ;
  wire \signal_temp2_reg[18]_i_1_n_2 ;
  wire \signal_temp2_reg[18]_i_1_n_3 ;
  wire \signal_temp2_reg[18]_i_1_n_5 ;
  wire \signal_temp2_reg[18]_i_1_n_6 ;
  wire \signal_temp2_reg[18]_i_1_n_7 ;
  wire \signal_temp2_reg[3]_i_1_n_0 ;
  wire \signal_temp2_reg[3]_i_1_n_1 ;
  wire \signal_temp2_reg[3]_i_1_n_2 ;
  wire \signal_temp2_reg[3]_i_1_n_3 ;
  wire \signal_temp2_reg[3]_i_1_n_4 ;
  wire \signal_temp2_reg[3]_i_1_n_5 ;
  wire \signal_temp2_reg[3]_i_1_n_6 ;
  wire \signal_temp2_reg[3]_i_1_n_7 ;
  wire \signal_temp2_reg[7]_i_1_n_0 ;
  wire \signal_temp2_reg[7]_i_1_n_1 ;
  wire \signal_temp2_reg[7]_i_1_n_2 ;
  wire \signal_temp2_reg[7]_i_1_n_3 ;
  wire \signal_temp2_reg[7]_i_1_n_4 ;
  wire \signal_temp2_reg[7]_i_1_n_5 ;
  wire \signal_temp2_reg[7]_i_1_n_6 ;
  wire \signal_temp2_reg[7]_i_1_n_7 ;
  wire [17:0]signal_temp3;
  wire \signal_temp3[11]_i_2_n_0 ;
  wire \signal_temp3[11]_i_3_n_0 ;
  wire \signal_temp3[11]_i_4_n_0 ;
  wire \signal_temp3[11]_i_5_n_0 ;
  wire \signal_temp3[15]_i_2_n_0 ;
  wire \signal_temp3[15]_i_3_n_0 ;
  wire \signal_temp3[15]_i_4_n_0 ;
  wire \signal_temp3[15]_i_5_n_0 ;
  wire \signal_temp3[15]_i_6_n_0 ;
  wire \signal_temp3[3]_i_2_n_0 ;
  wire \signal_temp3[3]_i_3_n_0 ;
  wire \signal_temp3[3]_i_4_n_0 ;
  wire \signal_temp3[3]_i_5_n_0 ;
  wire \signal_temp3[7]_i_2_n_0 ;
  wire \signal_temp3[7]_i_3_n_0 ;
  wire \signal_temp3[7]_i_4_n_0 ;
  wire \signal_temp3[7]_i_5_n_0 ;
  wire \signal_temp3_reg[11]_i_1_n_0 ;
  wire \signal_temp3_reg[11]_i_1_n_1 ;
  wire \signal_temp3_reg[11]_i_1_n_2 ;
  wire \signal_temp3_reg[11]_i_1_n_3 ;
  wire \signal_temp3_reg[15]_i_1_n_0 ;
  wire \signal_temp3_reg[15]_i_1_n_1 ;
  wire \signal_temp3_reg[15]_i_1_n_2 ;
  wire \signal_temp3_reg[15]_i_1_n_3 ;
  wire \signal_temp3_reg[3]_i_1_n_0 ;
  wire \signal_temp3_reg[3]_i_1_n_1 ;
  wire \signal_temp3_reg[3]_i_1_n_2 ;
  wire \signal_temp3_reg[3]_i_1_n_3 ;
  wire \signal_temp3_reg[7]_i_1_n_0 ;
  wire \signal_temp3_reg[7]_i_1_n_1 ;
  wire \signal_temp3_reg[7]_i_1_n_2 ;
  wire \signal_temp3_reg[7]_i_1_n_3 ;
  wire [18:0]signal_temp4;
  wire \signal_temp4[11]_i_2_n_0 ;
  wire \signal_temp4[11]_i_3_n_0 ;
  wire \signal_temp4[11]_i_4_n_0 ;
  wire \signal_temp4[11]_i_5_n_0 ;
  wire \signal_temp4[15]_i_2_n_0 ;
  wire \signal_temp4[15]_i_3_n_0 ;
  wire \signal_temp4[15]_i_4_n_0 ;
  wire \signal_temp4[15]_i_5_n_0 ;
  wire \signal_temp4[18]_i_2_n_0 ;
  wire \signal_temp4[18]_i_3_n_0 ;
  wire \signal_temp4[18]_i_4_n_0 ;
  wire \signal_temp4[3]_i_2_n_0 ;
  wire \signal_temp4[3]_i_3_n_0 ;
  wire \signal_temp4[3]_i_4_n_0 ;
  wire \signal_temp4[3]_i_5_n_0 ;
  wire \signal_temp4[7]_i_2_n_0 ;
  wire \signal_temp4[7]_i_3_n_0 ;
  wire \signal_temp4[7]_i_4_n_0 ;
  wire \signal_temp4[7]_i_5_n_0 ;
  wire \signal_temp4_reg[11]_i_1_n_0 ;
  wire \signal_temp4_reg[11]_i_1_n_1 ;
  wire \signal_temp4_reg[11]_i_1_n_2 ;
  wire \signal_temp4_reg[11]_i_1_n_3 ;
  wire \signal_temp4_reg[11]_i_1_n_4 ;
  wire \signal_temp4_reg[11]_i_1_n_5 ;
  wire \signal_temp4_reg[11]_i_1_n_6 ;
  wire \signal_temp4_reg[11]_i_1_n_7 ;
  wire \signal_temp4_reg[15]_i_1_n_0 ;
  wire \signal_temp4_reg[15]_i_1_n_1 ;
  wire \signal_temp4_reg[15]_i_1_n_2 ;
  wire \signal_temp4_reg[15]_i_1_n_3 ;
  wire \signal_temp4_reg[15]_i_1_n_4 ;
  wire \signal_temp4_reg[15]_i_1_n_5 ;
  wire \signal_temp4_reg[15]_i_1_n_6 ;
  wire \signal_temp4_reg[15]_i_1_n_7 ;
  wire \signal_temp4_reg[18]_i_1_n_2 ;
  wire \signal_temp4_reg[18]_i_1_n_3 ;
  wire \signal_temp4_reg[18]_i_1_n_5 ;
  wire \signal_temp4_reg[18]_i_1_n_6 ;
  wire \signal_temp4_reg[18]_i_1_n_7 ;
  wire \signal_temp4_reg[3]_i_1_n_0 ;
  wire \signal_temp4_reg[3]_i_1_n_1 ;
  wire \signal_temp4_reg[3]_i_1_n_2 ;
  wire \signal_temp4_reg[3]_i_1_n_3 ;
  wire \signal_temp4_reg[3]_i_1_n_4 ;
  wire \signal_temp4_reg[3]_i_1_n_5 ;
  wire \signal_temp4_reg[3]_i_1_n_6 ;
  wire \signal_temp4_reg[3]_i_1_n_7 ;
  wire \signal_temp4_reg[7]_i_1_n_0 ;
  wire \signal_temp4_reg[7]_i_1_n_1 ;
  wire \signal_temp4_reg[7]_i_1_n_2 ;
  wire \signal_temp4_reg[7]_i_1_n_3 ;
  wire \signal_temp4_reg[7]_i_1_n_4 ;
  wire \signal_temp4_reg[7]_i_1_n_5 ;
  wire \signal_temp4_reg[7]_i_1_n_6 ;
  wire \signal_temp4_reg[7]_i_1_n_7 ;
  wire signal_valid;
  wire valid0;
  wire valid1;
  wire valid2;
  wire valid3;
  wire valid_int0;
  wire valid_temp0;
  wire valid_temp00;
  wire valid_temp1;
  wire valid_temp10;
  wire [15:0]wave0;
  wire [15:0]wave1;
  wire [15:0]wave2;
  wire [15:0]wave3;
  wire [3:0]\NLW_signal_temp0_reg[16]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_signal_temp0_reg[16]_i_1_O_UNCONNECTED ;
  wire [3:0]\NLW_signal_temp1_reg[16]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_signal_temp1_reg[16]_i_1_O_UNCONNECTED ;
  wire [3:2]\NLW_signal_temp2_reg[18]_i_1_CO_UNCONNECTED ;
  wire [3:3]\NLW_signal_temp2_reg[18]_i_1_O_UNCONNECTED ;
  wire [3:0]\NLW_signal_temp3_reg[17]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_signal_temp3_reg[17]_i_1_O_UNCONNECTED ;
  wire [3:2]\NLW_signal_temp4_reg[18]_i_1_CO_UNCONNECTED ;
  wire [3:3]\NLW_signal_temp4_reg[18]_i_1_O_UNCONNECTED ;

  FDRE #(
    .INIT(1'b0)) 
    \signal_int_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(signal_temp4[0]),
        .Q(signal_out[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_int_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(signal_temp4[10]),
        .Q(signal_out[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_int_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(signal_temp4[11]),
        .Q(signal_out[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_int_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(signal_temp4[12]),
        .Q(signal_out[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_int_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(signal_temp4[13]),
        .Q(signal_out[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_int_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(signal_temp4[14]),
        .Q(signal_out[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_int_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(signal_temp4[15]),
        .Q(signal_out[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_int_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(signal_temp4[16]),
        .Q(signal_out[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_int_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(signal_temp4[17]),
        .Q(signal_out[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_int_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(signal_temp4[18]),
        .Q(signal_out[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_int_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(signal_temp4[1]),
        .Q(signal_out[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_int_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(signal_temp4[2]),
        .Q(signal_out[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_int_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(signal_temp4[3]),
        .Q(signal_out[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_int_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(signal_temp4[4]),
        .Q(signal_out[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_int_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(signal_temp4[5]),
        .Q(signal_out[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_int_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(signal_temp4[6]),
        .Q(signal_out[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_int_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(signal_temp4[7]),
        .Q(signal_out[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_int_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(signal_temp4[8]),
        .Q(signal_out[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_int_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(signal_temp4[9]),
        .Q(signal_out[9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp0[11]_i_2 
       (.I0(wave0[11]),
        .I1(wave1[11]),
        .O(\signal_temp0[11]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp0[11]_i_3 
       (.I0(wave0[10]),
        .I1(wave1[10]),
        .O(\signal_temp0[11]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp0[11]_i_4 
       (.I0(wave0[9]),
        .I1(wave1[9]),
        .O(\signal_temp0[11]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp0[11]_i_5 
       (.I0(wave0[8]),
        .I1(wave1[8]),
        .O(\signal_temp0[11]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \signal_temp0[15]_i_2 
       (.I0(wave0[15]),
        .O(\signal_temp0[15]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp0[15]_i_3 
       (.I0(wave0[15]),
        .I1(wave1[15]),
        .O(\signal_temp0[15]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp0[15]_i_4 
       (.I0(wave0[14]),
        .I1(wave1[14]),
        .O(\signal_temp0[15]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp0[15]_i_5 
       (.I0(wave0[13]),
        .I1(wave1[13]),
        .O(\signal_temp0[15]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp0[15]_i_6 
       (.I0(wave0[12]),
        .I1(wave1[12]),
        .O(\signal_temp0[15]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp0[3]_i_2 
       (.I0(wave0[3]),
        .I1(wave1[3]),
        .O(\signal_temp0[3]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp0[3]_i_3 
       (.I0(wave0[2]),
        .I1(wave1[2]),
        .O(\signal_temp0[3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp0[3]_i_4 
       (.I0(wave0[1]),
        .I1(wave1[1]),
        .O(\signal_temp0[3]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp0[3]_i_5 
       (.I0(wave0[0]),
        .I1(wave1[0]),
        .O(\signal_temp0[3]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp0[7]_i_2 
       (.I0(wave0[7]),
        .I1(wave1[7]),
        .O(\signal_temp0[7]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp0[7]_i_3 
       (.I0(wave0[6]),
        .I1(wave1[6]),
        .O(\signal_temp0[7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp0[7]_i_4 
       (.I0(wave0[5]),
        .I1(wave1[5]),
        .O(\signal_temp0[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp0[7]_i_5 
       (.I0(wave0[4]),
        .I1(wave1[4]),
        .O(\signal_temp0[7]_i_5_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp0_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp0_reg[3]_i_1_n_7 ),
        .Q(signal_temp0[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp0_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp0_reg[11]_i_1_n_5 ),
        .Q(signal_temp0[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp0_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp0_reg[11]_i_1_n_4 ),
        .Q(signal_temp0[11]),
        .R(1'b0));
  CARRY4 \signal_temp0_reg[11]_i_1 
       (.CI(\signal_temp0_reg[7]_i_1_n_0 ),
        .CO({\signal_temp0_reg[11]_i_1_n_0 ,\signal_temp0_reg[11]_i_1_n_1 ,\signal_temp0_reg[11]_i_1_n_2 ,\signal_temp0_reg[11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(wave0[11:8]),
        .O({\signal_temp0_reg[11]_i_1_n_4 ,\signal_temp0_reg[11]_i_1_n_5 ,\signal_temp0_reg[11]_i_1_n_6 ,\signal_temp0_reg[11]_i_1_n_7 }),
        .S({\signal_temp0[11]_i_2_n_0 ,\signal_temp0[11]_i_3_n_0 ,\signal_temp0[11]_i_4_n_0 ,\signal_temp0[11]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp0_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp0_reg[15]_i_1_n_7 ),
        .Q(signal_temp0[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp0_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp0_reg[15]_i_1_n_6 ),
        .Q(signal_temp0[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp0_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp0_reg[15]_i_1_n_5 ),
        .Q(signal_temp0[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp0_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp0_reg[15]_i_1_n_4 ),
        .Q(signal_temp0[15]),
        .R(1'b0));
  CARRY4 \signal_temp0_reg[15]_i_1 
       (.CI(\signal_temp0_reg[11]_i_1_n_0 ),
        .CO({\signal_temp0_reg[15]_i_1_n_0 ,\signal_temp0_reg[15]_i_1_n_1 ,\signal_temp0_reg[15]_i_1_n_2 ,\signal_temp0_reg[15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\signal_temp0[15]_i_2_n_0 ,wave0[14:12]}),
        .O({\signal_temp0_reg[15]_i_1_n_4 ,\signal_temp0_reg[15]_i_1_n_5 ,\signal_temp0_reg[15]_i_1_n_6 ,\signal_temp0_reg[15]_i_1_n_7 }),
        .S({\signal_temp0[15]_i_3_n_0 ,\signal_temp0[15]_i_4_n_0 ,\signal_temp0[15]_i_5_n_0 ,\signal_temp0[15]_i_6_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp0_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp0_reg[16]_i_1_n_7 ),
        .Q(signal_temp0[16]),
        .R(1'b0));
  CARRY4 \signal_temp0_reg[16]_i_1 
       (.CI(\signal_temp0_reg[15]_i_1_n_0 ),
        .CO(\NLW_signal_temp0_reg[16]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_signal_temp0_reg[16]_i_1_O_UNCONNECTED [3:1],\signal_temp0_reg[16]_i_1_n_7 }),
        .S({1'b0,1'b0,1'b0,1'b1}));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp0_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp0_reg[3]_i_1_n_6 ),
        .Q(signal_temp0[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp0_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp0_reg[3]_i_1_n_5 ),
        .Q(signal_temp0[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp0_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp0_reg[3]_i_1_n_4 ),
        .Q(signal_temp0[3]),
        .R(1'b0));
  CARRY4 \signal_temp0_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\signal_temp0_reg[3]_i_1_n_0 ,\signal_temp0_reg[3]_i_1_n_1 ,\signal_temp0_reg[3]_i_1_n_2 ,\signal_temp0_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(wave0[3:0]),
        .O({\signal_temp0_reg[3]_i_1_n_4 ,\signal_temp0_reg[3]_i_1_n_5 ,\signal_temp0_reg[3]_i_1_n_6 ,\signal_temp0_reg[3]_i_1_n_7 }),
        .S({\signal_temp0[3]_i_2_n_0 ,\signal_temp0[3]_i_3_n_0 ,\signal_temp0[3]_i_4_n_0 ,\signal_temp0[3]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp0_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp0_reg[7]_i_1_n_7 ),
        .Q(signal_temp0[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp0_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp0_reg[7]_i_1_n_6 ),
        .Q(signal_temp0[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp0_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp0_reg[7]_i_1_n_5 ),
        .Q(signal_temp0[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp0_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp0_reg[7]_i_1_n_4 ),
        .Q(signal_temp0[7]),
        .R(1'b0));
  CARRY4 \signal_temp0_reg[7]_i_1 
       (.CI(\signal_temp0_reg[3]_i_1_n_0 ),
        .CO({\signal_temp0_reg[7]_i_1_n_0 ,\signal_temp0_reg[7]_i_1_n_1 ,\signal_temp0_reg[7]_i_1_n_2 ,\signal_temp0_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(wave0[7:4]),
        .O({\signal_temp0_reg[7]_i_1_n_4 ,\signal_temp0_reg[7]_i_1_n_5 ,\signal_temp0_reg[7]_i_1_n_6 ,\signal_temp0_reg[7]_i_1_n_7 }),
        .S({\signal_temp0[7]_i_2_n_0 ,\signal_temp0[7]_i_3_n_0 ,\signal_temp0[7]_i_4_n_0 ,\signal_temp0[7]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp0_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp0_reg[11]_i_1_n_7 ),
        .Q(signal_temp0[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp0_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp0_reg[11]_i_1_n_6 ),
        .Q(signal_temp0[9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp1[11]_i_2 
       (.I0(wave2[11]),
        .I1(wave3[11]),
        .O(\signal_temp1[11]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp1[11]_i_3 
       (.I0(wave2[10]),
        .I1(wave3[10]),
        .O(\signal_temp1[11]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp1[11]_i_4 
       (.I0(wave2[9]),
        .I1(wave3[9]),
        .O(\signal_temp1[11]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp1[11]_i_5 
       (.I0(wave2[8]),
        .I1(wave3[8]),
        .O(\signal_temp1[11]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \signal_temp1[15]_i_2 
       (.I0(wave2[15]),
        .O(\signal_temp1[15]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp1[15]_i_3 
       (.I0(wave2[15]),
        .I1(wave3[15]),
        .O(\signal_temp1[15]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp1[15]_i_4 
       (.I0(wave2[14]),
        .I1(wave3[14]),
        .O(\signal_temp1[15]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp1[15]_i_5 
       (.I0(wave2[13]),
        .I1(wave3[13]),
        .O(\signal_temp1[15]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp1[15]_i_6 
       (.I0(wave2[12]),
        .I1(wave3[12]),
        .O(\signal_temp1[15]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp1[3]_i_2 
       (.I0(wave2[3]),
        .I1(wave3[3]),
        .O(\signal_temp1[3]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp1[3]_i_3 
       (.I0(wave2[2]),
        .I1(wave3[2]),
        .O(\signal_temp1[3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp1[3]_i_4 
       (.I0(wave2[1]),
        .I1(wave3[1]),
        .O(\signal_temp1[3]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp1[3]_i_5 
       (.I0(wave2[0]),
        .I1(wave3[0]),
        .O(\signal_temp1[3]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp1[7]_i_2 
       (.I0(wave2[7]),
        .I1(wave3[7]),
        .O(\signal_temp1[7]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp1[7]_i_3 
       (.I0(wave2[6]),
        .I1(wave3[6]),
        .O(\signal_temp1[7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp1[7]_i_4 
       (.I0(wave2[5]),
        .I1(wave3[5]),
        .O(\signal_temp1[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp1[7]_i_5 
       (.I0(wave2[4]),
        .I1(wave3[4]),
        .O(\signal_temp1[7]_i_5_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp1_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp1_reg[3]_i_1_n_7 ),
        .Q(signal_temp1[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp1_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp1_reg[11]_i_1_n_5 ),
        .Q(signal_temp1[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp1_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp1_reg[11]_i_1_n_4 ),
        .Q(signal_temp1[11]),
        .R(1'b0));
  CARRY4 \signal_temp1_reg[11]_i_1 
       (.CI(\signal_temp1_reg[7]_i_1_n_0 ),
        .CO({\signal_temp1_reg[11]_i_1_n_0 ,\signal_temp1_reg[11]_i_1_n_1 ,\signal_temp1_reg[11]_i_1_n_2 ,\signal_temp1_reg[11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(wave2[11:8]),
        .O({\signal_temp1_reg[11]_i_1_n_4 ,\signal_temp1_reg[11]_i_1_n_5 ,\signal_temp1_reg[11]_i_1_n_6 ,\signal_temp1_reg[11]_i_1_n_7 }),
        .S({\signal_temp1[11]_i_2_n_0 ,\signal_temp1[11]_i_3_n_0 ,\signal_temp1[11]_i_4_n_0 ,\signal_temp1[11]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp1_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp1_reg[15]_i_1_n_7 ),
        .Q(signal_temp1[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp1_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp1_reg[15]_i_1_n_6 ),
        .Q(signal_temp1[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp1_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp1_reg[15]_i_1_n_5 ),
        .Q(signal_temp1[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp1_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp1_reg[15]_i_1_n_4 ),
        .Q(signal_temp1[15]),
        .R(1'b0));
  CARRY4 \signal_temp1_reg[15]_i_1 
       (.CI(\signal_temp1_reg[11]_i_1_n_0 ),
        .CO({\signal_temp1_reg[15]_i_1_n_0 ,\signal_temp1_reg[15]_i_1_n_1 ,\signal_temp1_reg[15]_i_1_n_2 ,\signal_temp1_reg[15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\signal_temp1[15]_i_2_n_0 ,wave2[14:12]}),
        .O({\signal_temp1_reg[15]_i_1_n_4 ,\signal_temp1_reg[15]_i_1_n_5 ,\signal_temp1_reg[15]_i_1_n_6 ,\signal_temp1_reg[15]_i_1_n_7 }),
        .S({\signal_temp1[15]_i_3_n_0 ,\signal_temp1[15]_i_4_n_0 ,\signal_temp1[15]_i_5_n_0 ,\signal_temp1[15]_i_6_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp1_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp1_reg[16]_i_1_n_7 ),
        .Q(signal_temp1[16]),
        .R(1'b0));
  CARRY4 \signal_temp1_reg[16]_i_1 
       (.CI(\signal_temp1_reg[15]_i_1_n_0 ),
        .CO(\NLW_signal_temp1_reg[16]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_signal_temp1_reg[16]_i_1_O_UNCONNECTED [3:1],\signal_temp1_reg[16]_i_1_n_7 }),
        .S({1'b0,1'b0,1'b0,1'b1}));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp1_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp1_reg[3]_i_1_n_6 ),
        .Q(signal_temp1[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp1_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp1_reg[3]_i_1_n_5 ),
        .Q(signal_temp1[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp1_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp1_reg[3]_i_1_n_4 ),
        .Q(signal_temp1[3]),
        .R(1'b0));
  CARRY4 \signal_temp1_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\signal_temp1_reg[3]_i_1_n_0 ,\signal_temp1_reg[3]_i_1_n_1 ,\signal_temp1_reg[3]_i_1_n_2 ,\signal_temp1_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(wave2[3:0]),
        .O({\signal_temp1_reg[3]_i_1_n_4 ,\signal_temp1_reg[3]_i_1_n_5 ,\signal_temp1_reg[3]_i_1_n_6 ,\signal_temp1_reg[3]_i_1_n_7 }),
        .S({\signal_temp1[3]_i_2_n_0 ,\signal_temp1[3]_i_3_n_0 ,\signal_temp1[3]_i_4_n_0 ,\signal_temp1[3]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp1_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp1_reg[7]_i_1_n_7 ),
        .Q(signal_temp1[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp1_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp1_reg[7]_i_1_n_6 ),
        .Q(signal_temp1[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp1_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp1_reg[7]_i_1_n_5 ),
        .Q(signal_temp1[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp1_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp1_reg[7]_i_1_n_4 ),
        .Q(signal_temp1[7]),
        .R(1'b0));
  CARRY4 \signal_temp1_reg[7]_i_1 
       (.CI(\signal_temp1_reg[3]_i_1_n_0 ),
        .CO({\signal_temp1_reg[7]_i_1_n_0 ,\signal_temp1_reg[7]_i_1_n_1 ,\signal_temp1_reg[7]_i_1_n_2 ,\signal_temp1_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(wave2[7:4]),
        .O({\signal_temp1_reg[7]_i_1_n_4 ,\signal_temp1_reg[7]_i_1_n_5 ,\signal_temp1_reg[7]_i_1_n_6 ,\signal_temp1_reg[7]_i_1_n_7 }),
        .S({\signal_temp1[7]_i_2_n_0 ,\signal_temp1[7]_i_3_n_0 ,\signal_temp1[7]_i_4_n_0 ,\signal_temp1[7]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp1_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp1_reg[11]_i_1_n_7 ),
        .Q(signal_temp1[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp1_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp1_reg[11]_i_1_n_6 ),
        .Q(signal_temp1[9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp2[11]_i_2 
       (.I0(signal_temp0[11]),
        .I1(signal_temp1[11]),
        .O(\signal_temp2[11]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp2[11]_i_3 
       (.I0(signal_temp0[10]),
        .I1(signal_temp1[10]),
        .O(\signal_temp2[11]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp2[11]_i_4 
       (.I0(signal_temp0[9]),
        .I1(signal_temp1[9]),
        .O(\signal_temp2[11]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp2[11]_i_5 
       (.I0(signal_temp0[8]),
        .I1(signal_temp1[8]),
        .O(\signal_temp2[11]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp2[15]_i_2 
       (.I0(signal_temp0[15]),
        .I1(signal_temp1[15]),
        .O(\signal_temp2[15]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp2[15]_i_3 
       (.I0(signal_temp0[14]),
        .I1(signal_temp1[14]),
        .O(\signal_temp2[15]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp2[15]_i_4 
       (.I0(signal_temp0[13]),
        .I1(signal_temp1[13]),
        .O(\signal_temp2[15]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp2[15]_i_5 
       (.I0(signal_temp0[12]),
        .I1(signal_temp1[12]),
        .O(\signal_temp2[15]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp2[18]_i_2 
       (.I0(signal_temp0[16]),
        .I1(signal_temp1[16]),
        .O(\signal_temp2[18]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp2[18]_i_3 
       (.I0(signal_temp0[16]),
        .I1(signal_temp1[16]),
        .O(\signal_temp2[18]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp2[18]_i_4 
       (.I0(signal_temp0[16]),
        .I1(signal_temp1[16]),
        .O(\signal_temp2[18]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp2[3]_i_2 
       (.I0(signal_temp0[3]),
        .I1(signal_temp1[3]),
        .O(\signal_temp2[3]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp2[3]_i_3 
       (.I0(signal_temp0[2]),
        .I1(signal_temp1[2]),
        .O(\signal_temp2[3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp2[3]_i_4 
       (.I0(signal_temp0[1]),
        .I1(signal_temp1[1]),
        .O(\signal_temp2[3]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp2[3]_i_5 
       (.I0(signal_temp0[0]),
        .I1(signal_temp1[0]),
        .O(\signal_temp2[3]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp2[7]_i_2 
       (.I0(signal_temp0[7]),
        .I1(signal_temp1[7]),
        .O(\signal_temp2[7]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp2[7]_i_3 
       (.I0(signal_temp0[6]),
        .I1(signal_temp1[6]),
        .O(\signal_temp2[7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp2[7]_i_4 
       (.I0(signal_temp0[5]),
        .I1(signal_temp1[5]),
        .O(\signal_temp2[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp2[7]_i_5 
       (.I0(signal_temp0[4]),
        .I1(signal_temp1[4]),
        .O(\signal_temp2[7]_i_5_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp2_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp2_reg[3]_i_1_n_7 ),
        .Q(signal_temp2[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp2_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp2_reg[11]_i_1_n_5 ),
        .Q(signal_temp2[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp2_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp2_reg[11]_i_1_n_4 ),
        .Q(signal_temp2[11]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \signal_temp2_reg[11]_i_1 
       (.CI(\signal_temp2_reg[7]_i_1_n_0 ),
        .CO({\signal_temp2_reg[11]_i_1_n_0 ,\signal_temp2_reg[11]_i_1_n_1 ,\signal_temp2_reg[11]_i_1_n_2 ,\signal_temp2_reg[11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(signal_temp0[11:8]),
        .O({\signal_temp2_reg[11]_i_1_n_4 ,\signal_temp2_reg[11]_i_1_n_5 ,\signal_temp2_reg[11]_i_1_n_6 ,\signal_temp2_reg[11]_i_1_n_7 }),
        .S({\signal_temp2[11]_i_2_n_0 ,\signal_temp2[11]_i_3_n_0 ,\signal_temp2[11]_i_4_n_0 ,\signal_temp2[11]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp2_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp2_reg[15]_i_1_n_7 ),
        .Q(signal_temp2[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp2_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp2_reg[15]_i_1_n_6 ),
        .Q(signal_temp2[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp2_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp2_reg[15]_i_1_n_5 ),
        .Q(signal_temp2[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp2_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp2_reg[15]_i_1_n_4 ),
        .Q(signal_temp2[15]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \signal_temp2_reg[15]_i_1 
       (.CI(\signal_temp2_reg[11]_i_1_n_0 ),
        .CO({\signal_temp2_reg[15]_i_1_n_0 ,\signal_temp2_reg[15]_i_1_n_1 ,\signal_temp2_reg[15]_i_1_n_2 ,\signal_temp2_reg[15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(signal_temp0[15:12]),
        .O({\signal_temp2_reg[15]_i_1_n_4 ,\signal_temp2_reg[15]_i_1_n_5 ,\signal_temp2_reg[15]_i_1_n_6 ,\signal_temp2_reg[15]_i_1_n_7 }),
        .S({\signal_temp2[15]_i_2_n_0 ,\signal_temp2[15]_i_3_n_0 ,\signal_temp2[15]_i_4_n_0 ,\signal_temp2[15]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp2_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp2_reg[18]_i_1_n_7 ),
        .Q(signal_temp2[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp2_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp2_reg[18]_i_1_n_6 ),
        .Q(signal_temp2[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp2_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp2_reg[18]_i_1_n_5 ),
        .Q(signal_temp2[18]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \signal_temp2_reg[18]_i_1 
       (.CI(\signal_temp2_reg[15]_i_1_n_0 ),
        .CO({\NLW_signal_temp2_reg[18]_i_1_CO_UNCONNECTED [3:2],\signal_temp2_reg[18]_i_1_n_2 ,\signal_temp2_reg[18]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,signal_temp0[16],signal_temp0[16]}),
        .O({\NLW_signal_temp2_reg[18]_i_1_O_UNCONNECTED [3],\signal_temp2_reg[18]_i_1_n_5 ,\signal_temp2_reg[18]_i_1_n_6 ,\signal_temp2_reg[18]_i_1_n_7 }),
        .S({1'b0,\signal_temp2[18]_i_2_n_0 ,\signal_temp2[18]_i_3_n_0 ,\signal_temp2[18]_i_4_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp2_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp2_reg[3]_i_1_n_6 ),
        .Q(signal_temp2[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp2_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp2_reg[3]_i_1_n_5 ),
        .Q(signal_temp2[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp2_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp2_reg[3]_i_1_n_4 ),
        .Q(signal_temp2[3]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \signal_temp2_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\signal_temp2_reg[3]_i_1_n_0 ,\signal_temp2_reg[3]_i_1_n_1 ,\signal_temp2_reg[3]_i_1_n_2 ,\signal_temp2_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(signal_temp0[3:0]),
        .O({\signal_temp2_reg[3]_i_1_n_4 ,\signal_temp2_reg[3]_i_1_n_5 ,\signal_temp2_reg[3]_i_1_n_6 ,\signal_temp2_reg[3]_i_1_n_7 }),
        .S({\signal_temp2[3]_i_2_n_0 ,\signal_temp2[3]_i_3_n_0 ,\signal_temp2[3]_i_4_n_0 ,\signal_temp2[3]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp2_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp2_reg[7]_i_1_n_7 ),
        .Q(signal_temp2[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp2_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp2_reg[7]_i_1_n_6 ),
        .Q(signal_temp2[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp2_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp2_reg[7]_i_1_n_5 ),
        .Q(signal_temp2[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp2_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp2_reg[7]_i_1_n_4 ),
        .Q(signal_temp2[7]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \signal_temp2_reg[7]_i_1 
       (.CI(\signal_temp2_reg[3]_i_1_n_0 ),
        .CO({\signal_temp2_reg[7]_i_1_n_0 ,\signal_temp2_reg[7]_i_1_n_1 ,\signal_temp2_reg[7]_i_1_n_2 ,\signal_temp2_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(signal_temp0[7:4]),
        .O({\signal_temp2_reg[7]_i_1_n_4 ,\signal_temp2_reg[7]_i_1_n_5 ,\signal_temp2_reg[7]_i_1_n_6 ,\signal_temp2_reg[7]_i_1_n_7 }),
        .S({\signal_temp2[7]_i_2_n_0 ,\signal_temp2[7]_i_3_n_0 ,\signal_temp2[7]_i_4_n_0 ,\signal_temp2[7]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp2_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp2_reg[11]_i_1_n_7 ),
        .Q(signal_temp2[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp2_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp2_reg[11]_i_1_n_6 ),
        .Q(signal_temp2[9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp3[11]_i_2 
       (.I0(seq[11]),
        .I1(offset[11]),
        .O(\signal_temp3[11]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp3[11]_i_3 
       (.I0(seq[10]),
        .I1(offset[10]),
        .O(\signal_temp3[11]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp3[11]_i_4 
       (.I0(seq[9]),
        .I1(offset[9]),
        .O(\signal_temp3[11]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp3[11]_i_5 
       (.I0(seq[8]),
        .I1(offset[8]),
        .O(\signal_temp3[11]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \signal_temp3[15]_i_2 
       (.I0(seq[15]),
        .O(\signal_temp3[15]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp3[15]_i_3 
       (.I0(seq[15]),
        .I1(offset[15]),
        .O(\signal_temp3[15]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp3[15]_i_4 
       (.I0(seq[14]),
        .I1(offset[14]),
        .O(\signal_temp3[15]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp3[15]_i_5 
       (.I0(seq[13]),
        .I1(offset[13]),
        .O(\signal_temp3[15]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp3[15]_i_6 
       (.I0(seq[12]),
        .I1(offset[12]),
        .O(\signal_temp3[15]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp3[3]_i_2 
       (.I0(seq[3]),
        .I1(offset[3]),
        .O(\signal_temp3[3]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp3[3]_i_3 
       (.I0(seq[2]),
        .I1(offset[2]),
        .O(\signal_temp3[3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp3[3]_i_4 
       (.I0(seq[1]),
        .I1(offset[1]),
        .O(\signal_temp3[3]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp3[3]_i_5 
       (.I0(seq[0]),
        .I1(offset[0]),
        .O(\signal_temp3[3]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp3[7]_i_2 
       (.I0(seq[7]),
        .I1(offset[7]),
        .O(\signal_temp3[7]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp3[7]_i_3 
       (.I0(seq[6]),
        .I1(offset[6]),
        .O(\signal_temp3[7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp3[7]_i_4 
       (.I0(seq[5]),
        .I1(offset[5]),
        .O(\signal_temp3[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp3[7]_i_5 
       (.I0(seq[4]),
        .I1(offset[4]),
        .O(\signal_temp3[7]_i_5_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp3_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[0]),
        .Q(signal_temp3[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp3_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[10]),
        .Q(signal_temp3[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp3_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[11]),
        .Q(signal_temp3[11]),
        .R(1'b0));
  CARRY4 \signal_temp3_reg[11]_i_1 
       (.CI(\signal_temp3_reg[7]_i_1_n_0 ),
        .CO({\signal_temp3_reg[11]_i_1_n_0 ,\signal_temp3_reg[11]_i_1_n_1 ,\signal_temp3_reg[11]_i_1_n_2 ,\signal_temp3_reg[11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(seq[11:8]),
        .O(p_0_in[11:8]),
        .S({\signal_temp3[11]_i_2_n_0 ,\signal_temp3[11]_i_3_n_0 ,\signal_temp3[11]_i_4_n_0 ,\signal_temp3[11]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp3_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[12]),
        .Q(signal_temp3[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp3_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[13]),
        .Q(signal_temp3[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp3_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[14]),
        .Q(signal_temp3[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp3_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[15]),
        .Q(signal_temp3[15]),
        .R(1'b0));
  CARRY4 \signal_temp3_reg[15]_i_1 
       (.CI(\signal_temp3_reg[11]_i_1_n_0 ),
        .CO({\signal_temp3_reg[15]_i_1_n_0 ,\signal_temp3_reg[15]_i_1_n_1 ,\signal_temp3_reg[15]_i_1_n_2 ,\signal_temp3_reg[15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\signal_temp3[15]_i_2_n_0 ,seq[14:12]}),
        .O(p_0_in[15:12]),
        .S({\signal_temp3[15]_i_3_n_0 ,\signal_temp3[15]_i_4_n_0 ,\signal_temp3[15]_i_5_n_0 ,\signal_temp3[15]_i_6_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp3_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[17]),
        .Q(signal_temp3[17]),
        .R(1'b0));
  CARRY4 \signal_temp3_reg[17]_i_1 
       (.CI(\signal_temp3_reg[15]_i_1_n_0 ),
        .CO(\NLW_signal_temp3_reg[17]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_signal_temp3_reg[17]_i_1_O_UNCONNECTED [3:1],p_0_in[17]}),
        .S({1'b0,1'b0,1'b0,1'b1}));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp3_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[1]),
        .Q(signal_temp3[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp3_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[2]),
        .Q(signal_temp3[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp3_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[3]),
        .Q(signal_temp3[3]),
        .R(1'b0));
  CARRY4 \signal_temp3_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\signal_temp3_reg[3]_i_1_n_0 ,\signal_temp3_reg[3]_i_1_n_1 ,\signal_temp3_reg[3]_i_1_n_2 ,\signal_temp3_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(seq[3:0]),
        .O(p_0_in[3:0]),
        .S({\signal_temp3[3]_i_2_n_0 ,\signal_temp3[3]_i_3_n_0 ,\signal_temp3[3]_i_4_n_0 ,\signal_temp3[3]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp3_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[4]),
        .Q(signal_temp3[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp3_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[5]),
        .Q(signal_temp3[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp3_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[6]),
        .Q(signal_temp3[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp3_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[7]),
        .Q(signal_temp3[7]),
        .R(1'b0));
  CARRY4 \signal_temp3_reg[7]_i_1 
       (.CI(\signal_temp3_reg[3]_i_1_n_0 ),
        .CO({\signal_temp3_reg[7]_i_1_n_0 ,\signal_temp3_reg[7]_i_1_n_1 ,\signal_temp3_reg[7]_i_1_n_2 ,\signal_temp3_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(seq[7:4]),
        .O(p_0_in[7:4]),
        .S({\signal_temp3[7]_i_2_n_0 ,\signal_temp3[7]_i_3_n_0 ,\signal_temp3[7]_i_4_n_0 ,\signal_temp3[7]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp3_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[8]),
        .Q(signal_temp3[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp3_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(p_0_in[9]),
        .Q(signal_temp3[9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp4[11]_i_2 
       (.I0(signal_temp2[11]),
        .I1(signal_temp3[11]),
        .O(\signal_temp4[11]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp4[11]_i_3 
       (.I0(signal_temp2[10]),
        .I1(signal_temp3[10]),
        .O(\signal_temp4[11]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp4[11]_i_4 
       (.I0(signal_temp2[9]),
        .I1(signal_temp3[9]),
        .O(\signal_temp4[11]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp4[11]_i_5 
       (.I0(signal_temp2[8]),
        .I1(signal_temp3[8]),
        .O(\signal_temp4[11]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp4[15]_i_2 
       (.I0(signal_temp2[15]),
        .I1(signal_temp3[15]),
        .O(\signal_temp4[15]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp4[15]_i_3 
       (.I0(signal_temp2[14]),
        .I1(signal_temp3[14]),
        .O(\signal_temp4[15]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp4[15]_i_4 
       (.I0(signal_temp2[13]),
        .I1(signal_temp3[13]),
        .O(\signal_temp4[15]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp4[15]_i_5 
       (.I0(signal_temp2[12]),
        .I1(signal_temp3[12]),
        .O(\signal_temp4[15]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp4[18]_i_2 
       (.I0(signal_temp2[18]),
        .I1(signal_temp3[17]),
        .O(\signal_temp4[18]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp4[18]_i_3 
       (.I0(signal_temp2[17]),
        .I1(signal_temp3[17]),
        .O(\signal_temp4[18]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp4[18]_i_4 
       (.I0(signal_temp2[16]),
        .I1(signal_temp3[17]),
        .O(\signal_temp4[18]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp4[3]_i_2 
       (.I0(signal_temp2[3]),
        .I1(signal_temp3[3]),
        .O(\signal_temp4[3]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp4[3]_i_3 
       (.I0(signal_temp2[2]),
        .I1(signal_temp3[2]),
        .O(\signal_temp4[3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp4[3]_i_4 
       (.I0(signal_temp2[1]),
        .I1(signal_temp3[1]),
        .O(\signal_temp4[3]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp4[3]_i_5 
       (.I0(signal_temp2[0]),
        .I1(signal_temp3[0]),
        .O(\signal_temp4[3]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp4[7]_i_2 
       (.I0(signal_temp2[7]),
        .I1(signal_temp3[7]),
        .O(\signal_temp4[7]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp4[7]_i_3 
       (.I0(signal_temp2[6]),
        .I1(signal_temp3[6]),
        .O(\signal_temp4[7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp4[7]_i_4 
       (.I0(signal_temp2[5]),
        .I1(signal_temp3[5]),
        .O(\signal_temp4[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \signal_temp4[7]_i_5 
       (.I0(signal_temp2[4]),
        .I1(signal_temp3[4]),
        .O(\signal_temp4[7]_i_5_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp4_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp4_reg[3]_i_1_n_7 ),
        .Q(signal_temp4[0]),
        .R(disable_dac));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp4_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp4_reg[11]_i_1_n_5 ),
        .Q(signal_temp4[10]),
        .R(disable_dac));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp4_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp4_reg[11]_i_1_n_4 ),
        .Q(signal_temp4[11]),
        .R(disable_dac));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \signal_temp4_reg[11]_i_1 
       (.CI(\signal_temp4_reg[7]_i_1_n_0 ),
        .CO({\signal_temp4_reg[11]_i_1_n_0 ,\signal_temp4_reg[11]_i_1_n_1 ,\signal_temp4_reg[11]_i_1_n_2 ,\signal_temp4_reg[11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(signal_temp2[11:8]),
        .O({\signal_temp4_reg[11]_i_1_n_4 ,\signal_temp4_reg[11]_i_1_n_5 ,\signal_temp4_reg[11]_i_1_n_6 ,\signal_temp4_reg[11]_i_1_n_7 }),
        .S({\signal_temp4[11]_i_2_n_0 ,\signal_temp4[11]_i_3_n_0 ,\signal_temp4[11]_i_4_n_0 ,\signal_temp4[11]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp4_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp4_reg[15]_i_1_n_7 ),
        .Q(signal_temp4[12]),
        .R(disable_dac));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp4_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp4_reg[15]_i_1_n_6 ),
        .Q(signal_temp4[13]),
        .R(disable_dac));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp4_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp4_reg[15]_i_1_n_5 ),
        .Q(signal_temp4[14]),
        .R(disable_dac));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp4_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp4_reg[15]_i_1_n_4 ),
        .Q(signal_temp4[15]),
        .R(disable_dac));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \signal_temp4_reg[15]_i_1 
       (.CI(\signal_temp4_reg[11]_i_1_n_0 ),
        .CO({\signal_temp4_reg[15]_i_1_n_0 ,\signal_temp4_reg[15]_i_1_n_1 ,\signal_temp4_reg[15]_i_1_n_2 ,\signal_temp4_reg[15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(signal_temp2[15:12]),
        .O({\signal_temp4_reg[15]_i_1_n_4 ,\signal_temp4_reg[15]_i_1_n_5 ,\signal_temp4_reg[15]_i_1_n_6 ,\signal_temp4_reg[15]_i_1_n_7 }),
        .S({\signal_temp4[15]_i_2_n_0 ,\signal_temp4[15]_i_3_n_0 ,\signal_temp4[15]_i_4_n_0 ,\signal_temp4[15]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp4_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp4_reg[18]_i_1_n_7 ),
        .Q(signal_temp4[16]),
        .R(disable_dac));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp4_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp4_reg[18]_i_1_n_6 ),
        .Q(signal_temp4[17]),
        .R(disable_dac));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp4_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp4_reg[18]_i_1_n_5 ),
        .Q(signal_temp4[18]),
        .R(disable_dac));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \signal_temp4_reg[18]_i_1 
       (.CI(\signal_temp4_reg[15]_i_1_n_0 ),
        .CO({\NLW_signal_temp4_reg[18]_i_1_CO_UNCONNECTED [3:2],\signal_temp4_reg[18]_i_1_n_2 ,\signal_temp4_reg[18]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,signal_temp2[17:16]}),
        .O({\NLW_signal_temp4_reg[18]_i_1_O_UNCONNECTED [3],\signal_temp4_reg[18]_i_1_n_5 ,\signal_temp4_reg[18]_i_1_n_6 ,\signal_temp4_reg[18]_i_1_n_7 }),
        .S({1'b0,\signal_temp4[18]_i_2_n_0 ,\signal_temp4[18]_i_3_n_0 ,\signal_temp4[18]_i_4_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp4_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp4_reg[3]_i_1_n_6 ),
        .Q(signal_temp4[1]),
        .R(disable_dac));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp4_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp4_reg[3]_i_1_n_5 ),
        .Q(signal_temp4[2]),
        .R(disable_dac));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp4_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp4_reg[3]_i_1_n_4 ),
        .Q(signal_temp4[3]),
        .R(disable_dac));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \signal_temp4_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\signal_temp4_reg[3]_i_1_n_0 ,\signal_temp4_reg[3]_i_1_n_1 ,\signal_temp4_reg[3]_i_1_n_2 ,\signal_temp4_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(signal_temp2[3:0]),
        .O({\signal_temp4_reg[3]_i_1_n_4 ,\signal_temp4_reg[3]_i_1_n_5 ,\signal_temp4_reg[3]_i_1_n_6 ,\signal_temp4_reg[3]_i_1_n_7 }),
        .S({\signal_temp4[3]_i_2_n_0 ,\signal_temp4[3]_i_3_n_0 ,\signal_temp4[3]_i_4_n_0 ,\signal_temp4[3]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp4_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp4_reg[7]_i_1_n_7 ),
        .Q(signal_temp4[4]),
        .R(disable_dac));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp4_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp4_reg[7]_i_1_n_6 ),
        .Q(signal_temp4[5]),
        .R(disable_dac));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp4_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp4_reg[7]_i_1_n_5 ),
        .Q(signal_temp4[6]),
        .R(disable_dac));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp4_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp4_reg[7]_i_1_n_4 ),
        .Q(signal_temp4[7]),
        .R(disable_dac));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \signal_temp4_reg[7]_i_1 
       (.CI(\signal_temp4_reg[3]_i_1_n_0 ),
        .CO({\signal_temp4_reg[7]_i_1_n_0 ,\signal_temp4_reg[7]_i_1_n_1 ,\signal_temp4_reg[7]_i_1_n_2 ,\signal_temp4_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(signal_temp2[7:4]),
        .O({\signal_temp4_reg[7]_i_1_n_4 ,\signal_temp4_reg[7]_i_1_n_5 ,\signal_temp4_reg[7]_i_1_n_6 ,\signal_temp4_reg[7]_i_1_n_7 }),
        .S({\signal_temp4[7]_i_2_n_0 ,\signal_temp4[7]_i_3_n_0 ,\signal_temp4[7]_i_4_n_0 ,\signal_temp4[7]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp4_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp4_reg[11]_i_1_n_7 ),
        .Q(signal_temp4[8]),
        .R(disable_dac));
  FDRE #(
    .INIT(1'b0)) 
    \signal_temp4_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal_temp4_reg[11]_i_1_n_6 ),
        .Q(signal_temp4[9]),
        .R(disable_dac));
  LUT2 #(
    .INIT(4'h8)) 
    valid_int_i_1
       (.I0(valid_temp0),
        .I1(valid_temp1),
        .O(valid_int0));
  FDRE #(
    .INIT(1'b0)) 
    valid_int_reg
       (.C(clk),
        .CE(1'b1),
        .D(valid_int0),
        .Q(signal_valid),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h8)) 
    valid_temp0_i_1
       (.I0(valid0),
        .I1(valid1),
        .O(valid_temp00));
  FDRE #(
    .INIT(1'b0)) 
    valid_temp0_reg
       (.C(clk),
        .CE(1'b1),
        .D(valid_temp00),
        .Q(valid_temp0),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h8)) 
    valid_temp1_i_1
       (.I0(valid2),
        .I1(valid3),
        .O(valid_temp10));
  FDRE #(
    .INIT(1'b0)) 
    valid_temp1_reg
       (.C(clk),
        .CE(1'b1),
        .D(valid_temp10),
        .Q(valid_temp1),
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
