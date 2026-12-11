// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:44:57 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_counter_delayed_trig_0_0/system_counter_delayed_trig_0_0_sim_netlist.v
// Design      : system_counter_delayed_trig_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "system_counter_delayed_trig_0_0,counter_delayed_trigger,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "counter_delayed_trigger,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module system_counter_delayed_trig_0_0
   (clk,
    enable,
    trigger_arm,
    trigger_reset,
    dios,
    adc0,
    adc1,
    source_select,
    trigger_presamples,
    reference_counter,
    trigger,
    trigger_armed,
    last_counter);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input clk;
  input enable;
  input trigger_arm;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 trigger_reset RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME trigger_reset, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input trigger_reset;
  input [7:0]dios;
  input [15:0]adc0;
  input [15:0]adc1;
  input [4:0]source_select;
  input [31:0]trigger_presamples;
  input [31:0]reference_counter;
  output trigger;
  output trigger_armed;
  output [31:0]last_counter;

  wire [15:0]adc0;
  wire [15:0]adc1;
  wire clk;
  wire [7:0]dios;
  wire enable;
  wire [31:0]last_counter;
  wire [31:0]reference_counter;
  wire [4:0]source_select;
  wire trigger;
  wire trigger_arm;
  wire trigger_armed;
  wire [31:0]trigger_presamples;
  wire trigger_reset;

  system_counter_delayed_trig_0_0_counter_delayed_trigger inst
       (.adc0(adc0[15]),
        .adc1(adc1[15]),
        .clk(clk),
        .dios(dios),
        .enable(enable),
        .last_counter(last_counter),
        .reference_counter(reference_counter),
        .source_select(source_select),
        .trigger(trigger),
        .trigger_arm(trigger_arm),
        .trigger_armed_int_reg_0(trigger_armed),
        .trigger_presamples(trigger_presamples),
        .trigger_reset(trigger_reset));
endmodule

(* ORIG_REF_NAME = "counter_delayed_trigger" *) 
module system_counter_delayed_trig_0_0_counter_delayed_trigger
   (last_counter,
    trigger_armed_int_reg_0,
    trigger,
    reference_counter,
    trigger_presamples,
    clk,
    source_select,
    enable,
    dios,
    trigger_reset,
    adc0,
    adc1,
    trigger_arm);
  output [31:0]last_counter;
  output trigger_armed_int_reg_0;
  output trigger;
  input [31:0]reference_counter;
  input [31:0]trigger_presamples;
  input clk;
  input [4:0]source_select;
  input enable;
  input [7:0]dios;
  input trigger_reset;
  input [0:0]adc0;
  input [0:0]adc1;
  input trigger_arm;

  wire [0:0]adc0;
  wire [0:0]adc1;
  wire clk;
  wire counter_reset10_out;
  wire counter_reset_first_i_1_n_0;
  wire counter_reset_first_reg_n_0;
  wire counter_reset_i_2_n_0;
  wire counter_reset_i_3_n_0;
  wire counter_reset_i_4_n_0;
  wire counter_reset_reg_n_0;
  wire \curr_adc_val[15]_i_1_n_0 ;
  wire \curr_adc_val[15]_i_2_n_0 ;
  wire \delayed_trigger_counter[0]_i_1_n_0 ;
  wire \delayed_trigger_counter[0]_i_3_n_0 ;
  wire [31:0]delayed_trigger_counter_reg;
  wire \delayed_trigger_counter_reg[0]_i_2_n_0 ;
  wire \delayed_trigger_counter_reg[0]_i_2_n_1 ;
  wire \delayed_trigger_counter_reg[0]_i_2_n_2 ;
  wire \delayed_trigger_counter_reg[0]_i_2_n_3 ;
  wire \delayed_trigger_counter_reg[0]_i_2_n_4 ;
  wire \delayed_trigger_counter_reg[0]_i_2_n_5 ;
  wire \delayed_trigger_counter_reg[0]_i_2_n_6 ;
  wire \delayed_trigger_counter_reg[0]_i_2_n_7 ;
  wire \delayed_trigger_counter_reg[12]_i_1_n_0 ;
  wire \delayed_trigger_counter_reg[12]_i_1_n_1 ;
  wire \delayed_trigger_counter_reg[12]_i_1_n_2 ;
  wire \delayed_trigger_counter_reg[12]_i_1_n_3 ;
  wire \delayed_trigger_counter_reg[12]_i_1_n_4 ;
  wire \delayed_trigger_counter_reg[12]_i_1_n_5 ;
  wire \delayed_trigger_counter_reg[12]_i_1_n_6 ;
  wire \delayed_trigger_counter_reg[12]_i_1_n_7 ;
  wire \delayed_trigger_counter_reg[16]_i_1_n_0 ;
  wire \delayed_trigger_counter_reg[16]_i_1_n_1 ;
  wire \delayed_trigger_counter_reg[16]_i_1_n_2 ;
  wire \delayed_trigger_counter_reg[16]_i_1_n_3 ;
  wire \delayed_trigger_counter_reg[16]_i_1_n_4 ;
  wire \delayed_trigger_counter_reg[16]_i_1_n_5 ;
  wire \delayed_trigger_counter_reg[16]_i_1_n_6 ;
  wire \delayed_trigger_counter_reg[16]_i_1_n_7 ;
  wire \delayed_trigger_counter_reg[20]_i_1_n_0 ;
  wire \delayed_trigger_counter_reg[20]_i_1_n_1 ;
  wire \delayed_trigger_counter_reg[20]_i_1_n_2 ;
  wire \delayed_trigger_counter_reg[20]_i_1_n_3 ;
  wire \delayed_trigger_counter_reg[20]_i_1_n_4 ;
  wire \delayed_trigger_counter_reg[20]_i_1_n_5 ;
  wire \delayed_trigger_counter_reg[20]_i_1_n_6 ;
  wire \delayed_trigger_counter_reg[20]_i_1_n_7 ;
  wire \delayed_trigger_counter_reg[24]_i_1_n_0 ;
  wire \delayed_trigger_counter_reg[24]_i_1_n_1 ;
  wire \delayed_trigger_counter_reg[24]_i_1_n_2 ;
  wire \delayed_trigger_counter_reg[24]_i_1_n_3 ;
  wire \delayed_trigger_counter_reg[24]_i_1_n_4 ;
  wire \delayed_trigger_counter_reg[24]_i_1_n_5 ;
  wire \delayed_trigger_counter_reg[24]_i_1_n_6 ;
  wire \delayed_trigger_counter_reg[24]_i_1_n_7 ;
  wire \delayed_trigger_counter_reg[28]_i_1_n_1 ;
  wire \delayed_trigger_counter_reg[28]_i_1_n_2 ;
  wire \delayed_trigger_counter_reg[28]_i_1_n_3 ;
  wire \delayed_trigger_counter_reg[28]_i_1_n_4 ;
  wire \delayed_trigger_counter_reg[28]_i_1_n_5 ;
  wire \delayed_trigger_counter_reg[28]_i_1_n_6 ;
  wire \delayed_trigger_counter_reg[28]_i_1_n_7 ;
  wire \delayed_trigger_counter_reg[4]_i_1_n_0 ;
  wire \delayed_trigger_counter_reg[4]_i_1_n_1 ;
  wire \delayed_trigger_counter_reg[4]_i_1_n_2 ;
  wire \delayed_trigger_counter_reg[4]_i_1_n_3 ;
  wire \delayed_trigger_counter_reg[4]_i_1_n_4 ;
  wire \delayed_trigger_counter_reg[4]_i_1_n_5 ;
  wire \delayed_trigger_counter_reg[4]_i_1_n_6 ;
  wire \delayed_trigger_counter_reg[4]_i_1_n_7 ;
  wire \delayed_trigger_counter_reg[8]_i_1_n_0 ;
  wire \delayed_trigger_counter_reg[8]_i_1_n_1 ;
  wire \delayed_trigger_counter_reg[8]_i_1_n_2 ;
  wire \delayed_trigger_counter_reg[8]_i_1_n_3 ;
  wire \delayed_trigger_counter_reg[8]_i_1_n_4 ;
  wire \delayed_trigger_counter_reg[8]_i_1_n_5 ;
  wire \delayed_trigger_counter_reg[8]_i_1_n_6 ;
  wire \delayed_trigger_counter_reg[8]_i_1_n_7 ;
  wire [7:0]dios;
  wire enable;
  wire [31:0]last_counter;
  wire \last_counter_out[31]_i_1_n_0 ;
  wire \last_counter_out[31]_i_2_n_0 ;
  wire \last_counter_out_reg[12]_i_2_n_0 ;
  wire \last_counter_out_reg[12]_i_2_n_1 ;
  wire \last_counter_out_reg[12]_i_2_n_2 ;
  wire \last_counter_out_reg[12]_i_2_n_3 ;
  wire \last_counter_out_reg[12]_i_2_n_4 ;
  wire \last_counter_out_reg[12]_i_2_n_5 ;
  wire \last_counter_out_reg[12]_i_2_n_6 ;
  wire \last_counter_out_reg[12]_i_2_n_7 ;
  wire \last_counter_out_reg[16]_i_2_n_0 ;
  wire \last_counter_out_reg[16]_i_2_n_1 ;
  wire \last_counter_out_reg[16]_i_2_n_2 ;
  wire \last_counter_out_reg[16]_i_2_n_3 ;
  wire \last_counter_out_reg[16]_i_2_n_4 ;
  wire \last_counter_out_reg[16]_i_2_n_5 ;
  wire \last_counter_out_reg[16]_i_2_n_6 ;
  wire \last_counter_out_reg[16]_i_2_n_7 ;
  wire \last_counter_out_reg[20]_i_2_n_0 ;
  wire \last_counter_out_reg[20]_i_2_n_1 ;
  wire \last_counter_out_reg[20]_i_2_n_2 ;
  wire \last_counter_out_reg[20]_i_2_n_3 ;
  wire \last_counter_out_reg[20]_i_2_n_4 ;
  wire \last_counter_out_reg[20]_i_2_n_5 ;
  wire \last_counter_out_reg[20]_i_2_n_6 ;
  wire \last_counter_out_reg[20]_i_2_n_7 ;
  wire \last_counter_out_reg[24]_i_2_n_0 ;
  wire \last_counter_out_reg[24]_i_2_n_1 ;
  wire \last_counter_out_reg[24]_i_2_n_2 ;
  wire \last_counter_out_reg[24]_i_2_n_3 ;
  wire \last_counter_out_reg[24]_i_2_n_4 ;
  wire \last_counter_out_reg[24]_i_2_n_5 ;
  wire \last_counter_out_reg[24]_i_2_n_6 ;
  wire \last_counter_out_reg[24]_i_2_n_7 ;
  wire \last_counter_out_reg[28]_i_2_n_0 ;
  wire \last_counter_out_reg[28]_i_2_n_1 ;
  wire \last_counter_out_reg[28]_i_2_n_2 ;
  wire \last_counter_out_reg[28]_i_2_n_3 ;
  wire \last_counter_out_reg[28]_i_2_n_4 ;
  wire \last_counter_out_reg[28]_i_2_n_5 ;
  wire \last_counter_out_reg[28]_i_2_n_6 ;
  wire \last_counter_out_reg[28]_i_2_n_7 ;
  wire \last_counter_out_reg[31]_i_4_n_2 ;
  wire \last_counter_out_reg[31]_i_4_n_3 ;
  wire \last_counter_out_reg[31]_i_4_n_5 ;
  wire \last_counter_out_reg[31]_i_4_n_6 ;
  wire \last_counter_out_reg[31]_i_4_n_7 ;
  wire \last_counter_out_reg[4]_i_2_n_0 ;
  wire \last_counter_out_reg[4]_i_2_n_1 ;
  wire \last_counter_out_reg[4]_i_2_n_2 ;
  wire \last_counter_out_reg[4]_i_2_n_3 ;
  wire \last_counter_out_reg[4]_i_2_n_4 ;
  wire \last_counter_out_reg[4]_i_2_n_5 ;
  wire \last_counter_out_reg[4]_i_2_n_6 ;
  wire \last_counter_out_reg[4]_i_2_n_7 ;
  wire \last_counter_out_reg[8]_i_2_n_0 ;
  wire \last_counter_out_reg[8]_i_2_n_1 ;
  wire \last_counter_out_reg[8]_i_2_n_2 ;
  wire \last_counter_out_reg[8]_i_2_n_3 ;
  wire \last_counter_out_reg[8]_i_2_n_4 ;
  wire \last_counter_out_reg[8]_i_2_n_5 ;
  wire \last_counter_out_reg[8]_i_2_n_6 ;
  wire \last_counter_out_reg[8]_i_2_n_7 ;
  wire last_sign;
  wire last_sign_i_1_n_0;
  wire p_0_in;
  wire [31:0]p_2_in;
  wire [31:0]reference_counter;
  wire [4:0]source_select;
  wire trigger;
  wire trigger_arm;
  wire trigger_armed_int1;
  wire trigger_armed_int_i_1_n_0;
  wire trigger_armed_int_i_3_n_0;
  wire trigger_armed_int_i_4_n_0;
  wire trigger_armed_int_i_5_n_0;
  wire trigger_armed_int_i_6_n_0;
  wire trigger_armed_int_i_7_n_0;
  wire trigger_armed_int_i_8_n_0;
  wire trigger_armed_int_i_9_n_0;
  wire trigger_armed_int_pre_i_1_n_0;
  wire trigger_armed_int_pre_reg_n_0;
  wire trigger_armed_int_reg_0;
  wire trigger_out2;
  wire trigger_out2_carry__0_i_1_n_0;
  wire trigger_out2_carry__0_i_2_n_0;
  wire trigger_out2_carry__0_i_3_n_0;
  wire trigger_out2_carry__0_i_4_n_0;
  wire trigger_out2_carry__0_i_5_n_0;
  wire trigger_out2_carry__0_i_6_n_0;
  wire trigger_out2_carry__0_i_7_n_0;
  wire trigger_out2_carry__0_i_8_n_0;
  wire trigger_out2_carry__0_n_0;
  wire trigger_out2_carry__0_n_1;
  wire trigger_out2_carry__0_n_2;
  wire trigger_out2_carry__0_n_3;
  wire trigger_out2_carry__1_i_1_n_0;
  wire trigger_out2_carry__1_i_2_n_0;
  wire trigger_out2_carry__1_i_3_n_0;
  wire trigger_out2_carry__1_i_4_n_0;
  wire trigger_out2_carry__1_i_5_n_0;
  wire trigger_out2_carry__1_i_6_n_0;
  wire trigger_out2_carry__1_i_7_n_0;
  wire trigger_out2_carry__1_i_8_n_0;
  wire trigger_out2_carry__1_n_0;
  wire trigger_out2_carry__1_n_1;
  wire trigger_out2_carry__1_n_2;
  wire trigger_out2_carry__1_n_3;
  wire trigger_out2_carry__2_i_1_n_0;
  wire trigger_out2_carry__2_i_2_n_0;
  wire trigger_out2_carry__2_i_3_n_0;
  wire trigger_out2_carry__2_i_4_n_0;
  wire trigger_out2_carry__2_i_5_n_0;
  wire trigger_out2_carry__2_i_6_n_0;
  wire trigger_out2_carry__2_i_7_n_0;
  wire trigger_out2_carry__2_i_8_n_0;
  wire trigger_out2_carry__2_n_1;
  wire trigger_out2_carry__2_n_2;
  wire trigger_out2_carry__2_n_3;
  wire trigger_out2_carry_i_1_n_0;
  wire trigger_out2_carry_i_2_n_0;
  wire trigger_out2_carry_i_3_n_0;
  wire trigger_out2_carry_i_4_n_0;
  wire trigger_out2_carry_i_5_n_0;
  wire trigger_out2_carry_i_6_n_0;
  wire trigger_out2_carry_i_7_n_0;
  wire trigger_out2_carry_i_8_n_0;
  wire trigger_out2_carry_n_0;
  wire trigger_out2_carry_n_1;
  wire trigger_out2_carry_n_2;
  wire trigger_out2_carry_n_3;
  wire [31:0]trigger_out3;
  wire trigger_out3_carry__0_i_1_n_0;
  wire trigger_out3_carry__0_i_2_n_0;
  wire trigger_out3_carry__0_i_3_n_0;
  wire trigger_out3_carry__0_i_4_n_0;
  wire trigger_out3_carry__0_n_0;
  wire trigger_out3_carry__0_n_1;
  wire trigger_out3_carry__0_n_2;
  wire trigger_out3_carry__0_n_3;
  wire trigger_out3_carry__1_i_1_n_0;
  wire trigger_out3_carry__1_i_2_n_0;
  wire trigger_out3_carry__1_i_3_n_0;
  wire trigger_out3_carry__1_i_4_n_0;
  wire trigger_out3_carry__1_n_0;
  wire trigger_out3_carry__1_n_1;
  wire trigger_out3_carry__1_n_2;
  wire trigger_out3_carry__1_n_3;
  wire trigger_out3_carry__2_i_1_n_0;
  wire trigger_out3_carry__2_i_2_n_0;
  wire trigger_out3_carry__2_i_3_n_0;
  wire trigger_out3_carry__2_i_4_n_0;
  wire trigger_out3_carry__2_n_0;
  wire trigger_out3_carry__2_n_1;
  wire trigger_out3_carry__2_n_2;
  wire trigger_out3_carry__2_n_3;
  wire trigger_out3_carry__3_i_1_n_0;
  wire trigger_out3_carry__3_i_2_n_0;
  wire trigger_out3_carry__3_i_3_n_0;
  wire trigger_out3_carry__3_i_4_n_0;
  wire trigger_out3_carry__3_n_0;
  wire trigger_out3_carry__3_n_1;
  wire trigger_out3_carry__3_n_2;
  wire trigger_out3_carry__3_n_3;
  wire trigger_out3_carry__4_i_1_n_0;
  wire trigger_out3_carry__4_i_2_n_0;
  wire trigger_out3_carry__4_i_3_n_0;
  wire trigger_out3_carry__4_i_4_n_0;
  wire trigger_out3_carry__4_n_0;
  wire trigger_out3_carry__4_n_1;
  wire trigger_out3_carry__4_n_2;
  wire trigger_out3_carry__4_n_3;
  wire trigger_out3_carry__5_i_1_n_0;
  wire trigger_out3_carry__5_i_2_n_0;
  wire trigger_out3_carry__5_i_3_n_0;
  wire trigger_out3_carry__5_i_4_n_0;
  wire trigger_out3_carry__5_n_0;
  wire trigger_out3_carry__5_n_1;
  wire trigger_out3_carry__5_n_2;
  wire trigger_out3_carry__5_n_3;
  wire trigger_out3_carry__6_i_1_n_0;
  wire trigger_out3_carry__6_i_2_n_0;
  wire trigger_out3_carry__6_i_3_n_0;
  wire trigger_out3_carry__6_i_4_n_0;
  wire trigger_out3_carry__6_n_1;
  wire trigger_out3_carry__6_n_2;
  wire trigger_out3_carry__6_n_3;
  wire trigger_out3_carry_i_1_n_0;
  wire trigger_out3_carry_i_2_n_0;
  wire trigger_out3_carry_i_3_n_0;
  wire trigger_out3_carry_i_4_n_0;
  wire trigger_out3_carry_n_0;
  wire trigger_out3_carry_n_1;
  wire trigger_out3_carry_n_2;
  wire trigger_out3_carry_n_3;
  wire trigger_out_i_1_n_0;
  wire [31:0]trigger_presamples;
  wire trigger_reset;
  wire [3:3]\NLW_delayed_trigger_counter_reg[28]_i_1_CO_UNCONNECTED ;
  wire [3:2]\NLW_last_counter_out_reg[31]_i_4_CO_UNCONNECTED ;
  wire [3:3]\NLW_last_counter_out_reg[31]_i_4_O_UNCONNECTED ;
  wire [3:0]NLW_trigger_out2_carry_O_UNCONNECTED;
  wire [3:0]NLW_trigger_out2_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_trigger_out2_carry__1_O_UNCONNECTED;
  wire [3:0]NLW_trigger_out2_carry__2_O_UNCONNECTED;
  wire [3:3]NLW_trigger_out3_carry__6_CO_UNCONNECTED;

  LUT2 #(
    .INIT(4'h2)) 
    counter_reset_first_i_1
       (.I0(enable),
        .I1(counter_reset_reg_n_0),
        .O(counter_reset_first_i_1_n_0));
  FDRE #(
    .INIT(1'b1)) 
    counter_reset_first_reg
       (.C(clk),
        .CE(1'b1),
        .D(counter_reset_first_i_1_n_0),
        .Q(counter_reset_first_reg_n_0),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hFFFFFFFF30201000)) 
    counter_reset_i_1
       (.I0(source_select[2]),
        .I1(source_select[4]),
        .I2(enable),
        .I3(counter_reset_i_2_n_0),
        .I4(counter_reset_i_3_n_0),
        .I5(counter_reset_i_4_n_0),
        .O(counter_reset10_out));
  LUT6 #(
    .INIT(64'hCACAFFF0CACA0F00)) 
    counter_reset_i_2
       (.I0(dios[1]),
        .I1(dios[3]),
        .I2(source_select[1]),
        .I3(dios[0]),
        .I4(source_select[0]),
        .I5(dios[2]),
        .O(counter_reset_i_2_n_0));
  LUT6 #(
    .INIT(64'hCACAFFF0CACA0F00)) 
    counter_reset_i_3
       (.I0(dios[5]),
        .I1(dios[7]),
        .I2(source_select[1]),
        .I3(dios[4]),
        .I4(source_select[0]),
        .I5(dios[6]),
        .O(counter_reset_i_3_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h0880)) 
    counter_reset_i_4
       (.I0(source_select[4]),
        .I1(enable),
        .I2(last_sign),
        .I3(p_0_in),
        .O(counter_reset_i_4_n_0));
  FDRE #(
    .INIT(1'b0)) 
    counter_reset_reg
       (.C(clk),
        .CE(1'b1),
        .D(counter_reset10_out),
        .Q(counter_reset_reg_n_0),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hB8FF0000B8000000)) 
    \curr_adc_val[15]_i_1 
       (.I0(adc0),
        .I1(\curr_adc_val[15]_i_2_n_0 ),
        .I2(adc1),
        .I3(source_select[4]),
        .I4(enable),
        .I5(p_0_in),
        .O(\curr_adc_val[15]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h0001)) 
    \curr_adc_val[15]_i_2 
       (.I0(source_select[1]),
        .I1(source_select[0]),
        .I2(source_select[3]),
        .I3(source_select[2]),
        .O(\curr_adc_val[15]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \curr_adc_val_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(\curr_adc_val[15]_i_1_n_0 ),
        .Q(p_0_in),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h7FFF7555)) 
    \delayed_trigger_counter[0]_i_1 
       (.I0(enable),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_first_reg_n_0),
        .I3(counter_reset_reg_n_0),
        .I4(trigger_reset),
        .O(\delayed_trigger_counter[0]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \delayed_trigger_counter[0]_i_3 
       (.I0(delayed_trigger_counter_reg[0]),
        .O(\delayed_trigger_counter[0]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[0]_i_2_n_7 ),
        .Q(delayed_trigger_counter_reg[0]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \delayed_trigger_counter_reg[0]_i_2 
       (.CI(1'b0),
        .CO({\delayed_trigger_counter_reg[0]_i_2_n_0 ,\delayed_trigger_counter_reg[0]_i_2_n_1 ,\delayed_trigger_counter_reg[0]_i_2_n_2 ,\delayed_trigger_counter_reg[0]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\delayed_trigger_counter_reg[0]_i_2_n_4 ,\delayed_trigger_counter_reg[0]_i_2_n_5 ,\delayed_trigger_counter_reg[0]_i_2_n_6 ,\delayed_trigger_counter_reg[0]_i_2_n_7 }),
        .S({delayed_trigger_counter_reg[3:1],\delayed_trigger_counter[0]_i_3_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[8]_i_1_n_5 ),
        .Q(delayed_trigger_counter_reg[10]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[8]_i_1_n_4 ),
        .Q(delayed_trigger_counter_reg[11]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[12]_i_1_n_7 ),
        .Q(delayed_trigger_counter_reg[12]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \delayed_trigger_counter_reg[12]_i_1 
       (.CI(\delayed_trigger_counter_reg[8]_i_1_n_0 ),
        .CO({\delayed_trigger_counter_reg[12]_i_1_n_0 ,\delayed_trigger_counter_reg[12]_i_1_n_1 ,\delayed_trigger_counter_reg[12]_i_1_n_2 ,\delayed_trigger_counter_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\delayed_trigger_counter_reg[12]_i_1_n_4 ,\delayed_trigger_counter_reg[12]_i_1_n_5 ,\delayed_trigger_counter_reg[12]_i_1_n_6 ,\delayed_trigger_counter_reg[12]_i_1_n_7 }),
        .S(delayed_trigger_counter_reg[15:12]));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[12]_i_1_n_6 ),
        .Q(delayed_trigger_counter_reg[13]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[12]_i_1_n_5 ),
        .Q(delayed_trigger_counter_reg[14]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[12]_i_1_n_4 ),
        .Q(delayed_trigger_counter_reg[15]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[16]_i_1_n_7 ),
        .Q(delayed_trigger_counter_reg[16]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \delayed_trigger_counter_reg[16]_i_1 
       (.CI(\delayed_trigger_counter_reg[12]_i_1_n_0 ),
        .CO({\delayed_trigger_counter_reg[16]_i_1_n_0 ,\delayed_trigger_counter_reg[16]_i_1_n_1 ,\delayed_trigger_counter_reg[16]_i_1_n_2 ,\delayed_trigger_counter_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\delayed_trigger_counter_reg[16]_i_1_n_4 ,\delayed_trigger_counter_reg[16]_i_1_n_5 ,\delayed_trigger_counter_reg[16]_i_1_n_6 ,\delayed_trigger_counter_reg[16]_i_1_n_7 }),
        .S(delayed_trigger_counter_reg[19:16]));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[16]_i_1_n_6 ),
        .Q(delayed_trigger_counter_reg[17]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[16]_i_1_n_5 ),
        .Q(delayed_trigger_counter_reg[18]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[16]_i_1_n_4 ),
        .Q(delayed_trigger_counter_reg[19]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[0]_i_2_n_6 ),
        .Q(delayed_trigger_counter_reg[1]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[20]_i_1_n_7 ),
        .Q(delayed_trigger_counter_reg[20]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \delayed_trigger_counter_reg[20]_i_1 
       (.CI(\delayed_trigger_counter_reg[16]_i_1_n_0 ),
        .CO({\delayed_trigger_counter_reg[20]_i_1_n_0 ,\delayed_trigger_counter_reg[20]_i_1_n_1 ,\delayed_trigger_counter_reg[20]_i_1_n_2 ,\delayed_trigger_counter_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\delayed_trigger_counter_reg[20]_i_1_n_4 ,\delayed_trigger_counter_reg[20]_i_1_n_5 ,\delayed_trigger_counter_reg[20]_i_1_n_6 ,\delayed_trigger_counter_reg[20]_i_1_n_7 }),
        .S(delayed_trigger_counter_reg[23:20]));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[20]_i_1_n_6 ),
        .Q(delayed_trigger_counter_reg[21]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[20]_i_1_n_5 ),
        .Q(delayed_trigger_counter_reg[22]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[20]_i_1_n_4 ),
        .Q(delayed_trigger_counter_reg[23]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[24]_i_1_n_7 ),
        .Q(delayed_trigger_counter_reg[24]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \delayed_trigger_counter_reg[24]_i_1 
       (.CI(\delayed_trigger_counter_reg[20]_i_1_n_0 ),
        .CO({\delayed_trigger_counter_reg[24]_i_1_n_0 ,\delayed_trigger_counter_reg[24]_i_1_n_1 ,\delayed_trigger_counter_reg[24]_i_1_n_2 ,\delayed_trigger_counter_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\delayed_trigger_counter_reg[24]_i_1_n_4 ,\delayed_trigger_counter_reg[24]_i_1_n_5 ,\delayed_trigger_counter_reg[24]_i_1_n_6 ,\delayed_trigger_counter_reg[24]_i_1_n_7 }),
        .S(delayed_trigger_counter_reg[27:24]));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[24]_i_1_n_6 ),
        .Q(delayed_trigger_counter_reg[25]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[24]_i_1_n_5 ),
        .Q(delayed_trigger_counter_reg[26]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[24]_i_1_n_4 ),
        .Q(delayed_trigger_counter_reg[27]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[28]_i_1_n_7 ),
        .Q(delayed_trigger_counter_reg[28]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \delayed_trigger_counter_reg[28]_i_1 
       (.CI(\delayed_trigger_counter_reg[24]_i_1_n_0 ),
        .CO({\NLW_delayed_trigger_counter_reg[28]_i_1_CO_UNCONNECTED [3],\delayed_trigger_counter_reg[28]_i_1_n_1 ,\delayed_trigger_counter_reg[28]_i_1_n_2 ,\delayed_trigger_counter_reg[28]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\delayed_trigger_counter_reg[28]_i_1_n_4 ,\delayed_trigger_counter_reg[28]_i_1_n_5 ,\delayed_trigger_counter_reg[28]_i_1_n_6 ,\delayed_trigger_counter_reg[28]_i_1_n_7 }),
        .S(delayed_trigger_counter_reg[31:28]));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[28]_i_1_n_6 ),
        .Q(delayed_trigger_counter_reg[29]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[0]_i_2_n_5 ),
        .Q(delayed_trigger_counter_reg[2]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[28]_i_1_n_5 ),
        .Q(delayed_trigger_counter_reg[30]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[28]_i_1_n_4 ),
        .Q(delayed_trigger_counter_reg[31]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[0]_i_2_n_4 ),
        .Q(delayed_trigger_counter_reg[3]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[4]_i_1_n_7 ),
        .Q(delayed_trigger_counter_reg[4]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \delayed_trigger_counter_reg[4]_i_1 
       (.CI(\delayed_trigger_counter_reg[0]_i_2_n_0 ),
        .CO({\delayed_trigger_counter_reg[4]_i_1_n_0 ,\delayed_trigger_counter_reg[4]_i_1_n_1 ,\delayed_trigger_counter_reg[4]_i_1_n_2 ,\delayed_trigger_counter_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\delayed_trigger_counter_reg[4]_i_1_n_4 ,\delayed_trigger_counter_reg[4]_i_1_n_5 ,\delayed_trigger_counter_reg[4]_i_1_n_6 ,\delayed_trigger_counter_reg[4]_i_1_n_7 }),
        .S(delayed_trigger_counter_reg[7:4]));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[4]_i_1_n_6 ),
        .Q(delayed_trigger_counter_reg[5]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[4]_i_1_n_5 ),
        .Q(delayed_trigger_counter_reg[6]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[4]_i_1_n_4 ),
        .Q(delayed_trigger_counter_reg[7]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[8]_i_1_n_7 ),
        .Q(delayed_trigger_counter_reg[8]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \delayed_trigger_counter_reg[8]_i_1 
       (.CI(\delayed_trigger_counter_reg[4]_i_1_n_0 ),
        .CO({\delayed_trigger_counter_reg[8]_i_1_n_0 ,\delayed_trigger_counter_reg[8]_i_1_n_1 ,\delayed_trigger_counter_reg[8]_i_1_n_2 ,\delayed_trigger_counter_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\delayed_trigger_counter_reg[8]_i_1_n_4 ,\delayed_trigger_counter_reg[8]_i_1_n_5 ,\delayed_trigger_counter_reg[8]_i_1_n_6 ,\delayed_trigger_counter_reg[8]_i_1_n_7 }),
        .S(delayed_trigger_counter_reg[11:8]));
  FDRE #(
    .INIT(1'b0)) 
    \delayed_trigger_counter_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(\delayed_trigger_counter_reg[8]_i_1_n_6 ),
        .Q(delayed_trigger_counter_reg[9]),
        .R(\delayed_trigger_counter[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h08F7)) 
    \last_counter_out[0]_i_1 
       (.I0(counter_reset_first_reg_n_0),
        .I1(counter_reset_reg_n_0),
        .I2(trigger_armed_int_reg_0),
        .I3(delayed_trigger_counter_reg[0]),
        .O(p_2_in[0]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[10]_i_1 
       (.I0(\last_counter_out_reg[12]_i_2_n_6 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[10]),
        .O(p_2_in[10]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[11]_i_1 
       (.I0(\last_counter_out_reg[12]_i_2_n_5 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[11]),
        .O(p_2_in[11]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[12]_i_1 
       (.I0(\last_counter_out_reg[12]_i_2_n_4 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[12]),
        .O(p_2_in[12]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[13]_i_1 
       (.I0(\last_counter_out_reg[16]_i_2_n_7 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[13]),
        .O(p_2_in[13]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[14]_i_1 
       (.I0(\last_counter_out_reg[16]_i_2_n_6 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[14]),
        .O(p_2_in[14]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[15]_i_1 
       (.I0(\last_counter_out_reg[16]_i_2_n_5 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[15]),
        .O(p_2_in[15]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[16]_i_1 
       (.I0(\last_counter_out_reg[16]_i_2_n_4 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[16]),
        .O(p_2_in[16]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[17]_i_1 
       (.I0(\last_counter_out_reg[20]_i_2_n_7 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[17]),
        .O(p_2_in[17]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[18]_i_1 
       (.I0(\last_counter_out_reg[20]_i_2_n_6 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[18]),
        .O(p_2_in[18]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[19]_i_1 
       (.I0(\last_counter_out_reg[20]_i_2_n_5 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[19]),
        .O(p_2_in[19]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[1]_i_1 
       (.I0(\last_counter_out_reg[4]_i_2_n_7 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[1]),
        .O(p_2_in[1]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[20]_i_1 
       (.I0(\last_counter_out_reg[20]_i_2_n_4 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[20]),
        .O(p_2_in[20]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[21]_i_1 
       (.I0(\last_counter_out_reg[24]_i_2_n_7 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[21]),
        .O(p_2_in[21]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[22]_i_1 
       (.I0(\last_counter_out_reg[24]_i_2_n_6 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[22]),
        .O(p_2_in[22]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[23]_i_1 
       (.I0(\last_counter_out_reg[24]_i_2_n_5 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[23]),
        .O(p_2_in[23]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[24]_i_1 
       (.I0(\last_counter_out_reg[24]_i_2_n_4 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[24]),
        .O(p_2_in[24]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[25]_i_1 
       (.I0(\last_counter_out_reg[28]_i_2_n_7 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[25]),
        .O(p_2_in[25]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[26]_i_1 
       (.I0(\last_counter_out_reg[28]_i_2_n_6 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[26]),
        .O(p_2_in[26]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[27]_i_1 
       (.I0(\last_counter_out_reg[28]_i_2_n_5 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[27]),
        .O(p_2_in[27]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[28]_i_1 
       (.I0(\last_counter_out_reg[28]_i_2_n_4 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[28]),
        .O(p_2_in[28]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[29]_i_1 
       (.I0(\last_counter_out_reg[31]_i_4_n_7 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[29]),
        .O(p_2_in[29]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[2]_i_1 
       (.I0(\last_counter_out_reg[4]_i_2_n_6 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[2]),
        .O(p_2_in[2]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[30]_i_1 
       (.I0(\last_counter_out_reg[31]_i_4_n_6 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[30]),
        .O(p_2_in[30]));
  LUT1 #(
    .INIT(2'h1)) 
    \last_counter_out[31]_i_1 
       (.I0(enable),
        .O(\last_counter_out[31]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hF444)) 
    \last_counter_out[31]_i_2 
       (.I0(trigger_reset),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .O(\last_counter_out[31]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[31]_i_3 
       (.I0(\last_counter_out_reg[31]_i_4_n_5 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[31]),
        .O(p_2_in[31]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[3]_i_1 
       (.I0(\last_counter_out_reg[4]_i_2_n_5 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[3]),
        .O(p_2_in[3]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[4]_i_1 
       (.I0(\last_counter_out_reg[4]_i_2_n_4 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[4]),
        .O(p_2_in[4]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[5]_i_1 
       (.I0(\last_counter_out_reg[8]_i_2_n_7 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[5]),
        .O(p_2_in[5]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[6]_i_1 
       (.I0(\last_counter_out_reg[8]_i_2_n_6 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[6]),
        .O(p_2_in[6]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[7]_i_1 
       (.I0(\last_counter_out_reg[8]_i_2_n_5 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[7]),
        .O(p_2_in[7]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[8]_i_1 
       (.I0(\last_counter_out_reg[8]_i_2_n_4 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[8]),
        .O(p_2_in[8]));
  LUT5 #(
    .INIT(32'hBAAA8AAA)) 
    \last_counter_out[9]_i_1 
       (.I0(\last_counter_out_reg[12]_i_2_n_7 ),
        .I1(trigger_armed_int_reg_0),
        .I2(counter_reset_reg_n_0),
        .I3(counter_reset_first_reg_n_0),
        .I4(delayed_trigger_counter_reg[9]),
        .O(p_2_in[9]));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[0] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[0]),
        .Q(last_counter[0]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[10] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[10]),
        .Q(last_counter[10]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[11] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[11]),
        .Q(last_counter[11]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[12] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[12]),
        .Q(last_counter[12]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \last_counter_out_reg[12]_i_2 
       (.CI(\last_counter_out_reg[8]_i_2_n_0 ),
        .CO({\last_counter_out_reg[12]_i_2_n_0 ,\last_counter_out_reg[12]_i_2_n_1 ,\last_counter_out_reg[12]_i_2_n_2 ,\last_counter_out_reg[12]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\last_counter_out_reg[12]_i_2_n_4 ,\last_counter_out_reg[12]_i_2_n_5 ,\last_counter_out_reg[12]_i_2_n_6 ,\last_counter_out_reg[12]_i_2_n_7 }),
        .S(delayed_trigger_counter_reg[12:9]));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[13] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[13]),
        .Q(last_counter[13]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[14] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[14]),
        .Q(last_counter[14]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[15] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[15]),
        .Q(last_counter[15]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[16] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[16]),
        .Q(last_counter[16]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \last_counter_out_reg[16]_i_2 
       (.CI(\last_counter_out_reg[12]_i_2_n_0 ),
        .CO({\last_counter_out_reg[16]_i_2_n_0 ,\last_counter_out_reg[16]_i_2_n_1 ,\last_counter_out_reg[16]_i_2_n_2 ,\last_counter_out_reg[16]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\last_counter_out_reg[16]_i_2_n_4 ,\last_counter_out_reg[16]_i_2_n_5 ,\last_counter_out_reg[16]_i_2_n_6 ,\last_counter_out_reg[16]_i_2_n_7 }),
        .S(delayed_trigger_counter_reg[16:13]));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[17] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[17]),
        .Q(last_counter[17]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[18] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[18]),
        .Q(last_counter[18]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[19] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[19]),
        .Q(last_counter[19]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[1] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[1]),
        .Q(last_counter[1]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[20] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[20]),
        .Q(last_counter[20]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \last_counter_out_reg[20]_i_2 
       (.CI(\last_counter_out_reg[16]_i_2_n_0 ),
        .CO({\last_counter_out_reg[20]_i_2_n_0 ,\last_counter_out_reg[20]_i_2_n_1 ,\last_counter_out_reg[20]_i_2_n_2 ,\last_counter_out_reg[20]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\last_counter_out_reg[20]_i_2_n_4 ,\last_counter_out_reg[20]_i_2_n_5 ,\last_counter_out_reg[20]_i_2_n_6 ,\last_counter_out_reg[20]_i_2_n_7 }),
        .S(delayed_trigger_counter_reg[20:17]));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[21] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[21]),
        .Q(last_counter[21]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[22] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[22]),
        .Q(last_counter[22]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[23] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[23]),
        .Q(last_counter[23]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[24] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[24]),
        .Q(last_counter[24]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \last_counter_out_reg[24]_i_2 
       (.CI(\last_counter_out_reg[20]_i_2_n_0 ),
        .CO({\last_counter_out_reg[24]_i_2_n_0 ,\last_counter_out_reg[24]_i_2_n_1 ,\last_counter_out_reg[24]_i_2_n_2 ,\last_counter_out_reg[24]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\last_counter_out_reg[24]_i_2_n_4 ,\last_counter_out_reg[24]_i_2_n_5 ,\last_counter_out_reg[24]_i_2_n_6 ,\last_counter_out_reg[24]_i_2_n_7 }),
        .S(delayed_trigger_counter_reg[24:21]));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[25] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[25]),
        .Q(last_counter[25]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[26] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[26]),
        .Q(last_counter[26]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[27] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[27]),
        .Q(last_counter[27]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[28] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[28]),
        .Q(last_counter[28]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \last_counter_out_reg[28]_i_2 
       (.CI(\last_counter_out_reg[24]_i_2_n_0 ),
        .CO({\last_counter_out_reg[28]_i_2_n_0 ,\last_counter_out_reg[28]_i_2_n_1 ,\last_counter_out_reg[28]_i_2_n_2 ,\last_counter_out_reg[28]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\last_counter_out_reg[28]_i_2_n_4 ,\last_counter_out_reg[28]_i_2_n_5 ,\last_counter_out_reg[28]_i_2_n_6 ,\last_counter_out_reg[28]_i_2_n_7 }),
        .S(delayed_trigger_counter_reg[28:25]));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[29] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[29]),
        .Q(last_counter[29]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[2] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[2]),
        .Q(last_counter[2]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[30] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[30]),
        .Q(last_counter[30]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[31] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[31]),
        .Q(last_counter[31]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \last_counter_out_reg[31]_i_4 
       (.CI(\last_counter_out_reg[28]_i_2_n_0 ),
        .CO({\NLW_last_counter_out_reg[31]_i_4_CO_UNCONNECTED [3:2],\last_counter_out_reg[31]_i_4_n_2 ,\last_counter_out_reg[31]_i_4_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_last_counter_out_reg[31]_i_4_O_UNCONNECTED [3],\last_counter_out_reg[31]_i_4_n_5 ,\last_counter_out_reg[31]_i_4_n_6 ,\last_counter_out_reg[31]_i_4_n_7 }),
        .S({1'b0,delayed_trigger_counter_reg[31:29]}));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[3] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[3]),
        .Q(last_counter[3]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[4] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[4]),
        .Q(last_counter[4]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \last_counter_out_reg[4]_i_2 
       (.CI(1'b0),
        .CO({\last_counter_out_reg[4]_i_2_n_0 ,\last_counter_out_reg[4]_i_2_n_1 ,\last_counter_out_reg[4]_i_2_n_2 ,\last_counter_out_reg[4]_i_2_n_3 }),
        .CYINIT(delayed_trigger_counter_reg[0]),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\last_counter_out_reg[4]_i_2_n_4 ,\last_counter_out_reg[4]_i_2_n_5 ,\last_counter_out_reg[4]_i_2_n_6 ,\last_counter_out_reg[4]_i_2_n_7 }),
        .S(delayed_trigger_counter_reg[4:1]));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[5] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[5]),
        .Q(last_counter[5]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[6] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[6]),
        .Q(last_counter[6]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[7] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[7]),
        .Q(last_counter[7]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[8] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[8]),
        .Q(last_counter[8]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \last_counter_out_reg[8]_i_2 
       (.CI(\last_counter_out_reg[4]_i_2_n_0 ),
        .CO({\last_counter_out_reg[8]_i_2_n_0 ,\last_counter_out_reg[8]_i_2_n_1 ,\last_counter_out_reg[8]_i_2_n_2 ,\last_counter_out_reg[8]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\last_counter_out_reg[8]_i_2_n_4 ,\last_counter_out_reg[8]_i_2_n_5 ,\last_counter_out_reg[8]_i_2_n_6 ,\last_counter_out_reg[8]_i_2_n_7 }),
        .S(delayed_trigger_counter_reg[8:5]));
  FDRE #(
    .INIT(1'b0)) 
    \last_counter_out_reg[9] 
       (.C(clk),
        .CE(\last_counter_out[31]_i_2_n_0 ),
        .D(p_2_in[9]),
        .Q(last_counter[9]),
        .R(\last_counter_out[31]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'hE200)) 
    last_sign_i_1
       (.I0(last_sign),
        .I1(source_select[4]),
        .I2(p_0_in),
        .I3(enable),
        .O(last_sign_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    last_sign_reg
       (.C(clk),
        .CE(1'b1),
        .D(last_sign_i_1_n_0),
        .Q(last_sign),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h00000000BAAA0000)) 
    trigger_armed_int_i_1
       (.I0(trigger_armed_int_reg_0),
        .I1(trigger_out2),
        .I2(trigger_armed_int_pre_reg_n_0),
        .I3(trigger_armed_int1),
        .I4(enable),
        .I5(trigger_reset),
        .O(trigger_armed_int_i_1_n_0));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    trigger_armed_int_i_2
       (.I0(trigger_armed_int_i_3_n_0),
        .I1(last_counter[17]),
        .I2(last_counter[16]),
        .I3(trigger_armed_int_i_4_n_0),
        .I4(trigger_armed_int_i_5_n_0),
        .O(trigger_armed_int1));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    trigger_armed_int_i_3
       (.I0(trigger_armed_int_i_6_n_0),
        .I1(last_counter[26]),
        .I2(last_counter[27]),
        .I3(last_counter[28]),
        .I4(last_counter[29]),
        .O(trigger_armed_int_i_3_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    trigger_armed_int_i_4
       (.I0(trigger_armed_int_i_7_n_0),
        .I1(trigger_armed_int_i_8_n_0),
        .I2(last_counter[3]),
        .I3(last_counter[2]),
        .I4(last_counter[14]),
        .I5(trigger_armed_int_i_9_n_0),
        .O(trigger_armed_int_i_4_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    trigger_armed_int_i_5
       (.I0(last_counter[25]),
        .I1(last_counter[24]),
        .I2(last_counter[23]),
        .I3(last_counter[22]),
        .O(trigger_armed_int_i_5_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    trigger_armed_int_i_6
       (.I0(last_counter[18]),
        .I1(last_counter[19]),
        .I2(last_counter[20]),
        .I3(last_counter[21]),
        .I4(last_counter[31]),
        .I5(last_counter[30]),
        .O(trigger_armed_int_i_6_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    trigger_armed_int_i_7
       (.I0(last_counter[8]),
        .I1(last_counter[11]),
        .I2(last_counter[6]),
        .I3(last_counter[9]),
        .O(trigger_armed_int_i_7_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    trigger_armed_int_i_8
       (.I0(last_counter[12]),
        .I1(last_counter[15]),
        .I2(last_counter[10]),
        .I3(last_counter[13]),
        .O(trigger_armed_int_i_8_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    trigger_armed_int_i_9
       (.I0(last_counter[4]),
        .I1(last_counter[7]),
        .I2(last_counter[1]),
        .I3(last_counter[5]),
        .O(trigger_armed_int_i_9_n_0));
  LUT6 #(
    .INIT(64'h00000000BF800000)) 
    trigger_armed_int_pre_i_1
       (.I0(trigger_armed_int_pre_reg_n_0),
        .I1(trigger_out2),
        .I2(trigger_armed_int_reg_0),
        .I3(trigger_arm),
        .I4(enable),
        .I5(trigger_reset),
        .O(trigger_armed_int_pre_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    trigger_armed_int_pre_reg
       (.C(clk),
        .CE(1'b1),
        .D(trigger_armed_int_pre_i_1_n_0),
        .Q(trigger_armed_int_pre_reg_n_0),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    trigger_armed_int_reg
       (.C(clk),
        .CE(1'b1),
        .D(trigger_armed_int_i_1_n_0),
        .Q(trigger_armed_int_reg_0),
        .R(1'b0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 trigger_out2_carry
       (.CI(1'b0),
        .CO({trigger_out2_carry_n_0,trigger_out2_carry_n_1,trigger_out2_carry_n_2,trigger_out2_carry_n_3}),
        .CYINIT(1'b1),
        .DI({trigger_out2_carry_i_1_n_0,trigger_out2_carry_i_2_n_0,trigger_out2_carry_i_3_n_0,trigger_out2_carry_i_4_n_0}),
        .O(NLW_trigger_out2_carry_O_UNCONNECTED[3:0]),
        .S({trigger_out2_carry_i_5_n_0,trigger_out2_carry_i_6_n_0,trigger_out2_carry_i_7_n_0,trigger_out2_carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 trigger_out2_carry__0
       (.CI(trigger_out2_carry_n_0),
        .CO({trigger_out2_carry__0_n_0,trigger_out2_carry__0_n_1,trigger_out2_carry__0_n_2,trigger_out2_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({trigger_out2_carry__0_i_1_n_0,trigger_out2_carry__0_i_2_n_0,trigger_out2_carry__0_i_3_n_0,trigger_out2_carry__0_i_4_n_0}),
        .O(NLW_trigger_out2_carry__0_O_UNCONNECTED[3:0]),
        .S({trigger_out2_carry__0_i_5_n_0,trigger_out2_carry__0_i_6_n_0,trigger_out2_carry__0_i_7_n_0,trigger_out2_carry__0_i_8_n_0}));
  LUT4 #(
    .INIT(16'h2F02)) 
    trigger_out2_carry__0_i_1
       (.I0(delayed_trigger_counter_reg[14]),
        .I1(trigger_out3[14]),
        .I2(trigger_out3[15]),
        .I3(delayed_trigger_counter_reg[15]),
        .O(trigger_out2_carry__0_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    trigger_out2_carry__0_i_2
       (.I0(delayed_trigger_counter_reg[12]),
        .I1(trigger_out3[12]),
        .I2(trigger_out3[13]),
        .I3(delayed_trigger_counter_reg[13]),
        .O(trigger_out2_carry__0_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    trigger_out2_carry__0_i_3
       (.I0(delayed_trigger_counter_reg[10]),
        .I1(trigger_out3[10]),
        .I2(trigger_out3[11]),
        .I3(delayed_trigger_counter_reg[11]),
        .O(trigger_out2_carry__0_i_3_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    trigger_out2_carry__0_i_4
       (.I0(delayed_trigger_counter_reg[8]),
        .I1(trigger_out3[8]),
        .I2(trigger_out3[9]),
        .I3(delayed_trigger_counter_reg[9]),
        .O(trigger_out2_carry__0_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    trigger_out2_carry__0_i_5
       (.I0(trigger_out3[15]),
        .I1(delayed_trigger_counter_reg[15]),
        .I2(trigger_out3[14]),
        .I3(delayed_trigger_counter_reg[14]),
        .O(trigger_out2_carry__0_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    trigger_out2_carry__0_i_6
       (.I0(trigger_out3[13]),
        .I1(delayed_trigger_counter_reg[13]),
        .I2(trigger_out3[12]),
        .I3(delayed_trigger_counter_reg[12]),
        .O(trigger_out2_carry__0_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    trigger_out2_carry__0_i_7
       (.I0(trigger_out3[11]),
        .I1(delayed_trigger_counter_reg[11]),
        .I2(trigger_out3[10]),
        .I3(delayed_trigger_counter_reg[10]),
        .O(trigger_out2_carry__0_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    trigger_out2_carry__0_i_8
       (.I0(trigger_out3[9]),
        .I1(delayed_trigger_counter_reg[9]),
        .I2(trigger_out3[8]),
        .I3(delayed_trigger_counter_reg[8]),
        .O(trigger_out2_carry__0_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 trigger_out2_carry__1
       (.CI(trigger_out2_carry__0_n_0),
        .CO({trigger_out2_carry__1_n_0,trigger_out2_carry__1_n_1,trigger_out2_carry__1_n_2,trigger_out2_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({trigger_out2_carry__1_i_1_n_0,trigger_out2_carry__1_i_2_n_0,trigger_out2_carry__1_i_3_n_0,trigger_out2_carry__1_i_4_n_0}),
        .O(NLW_trigger_out2_carry__1_O_UNCONNECTED[3:0]),
        .S({trigger_out2_carry__1_i_5_n_0,trigger_out2_carry__1_i_6_n_0,trigger_out2_carry__1_i_7_n_0,trigger_out2_carry__1_i_8_n_0}));
  LUT4 #(
    .INIT(16'h2F02)) 
    trigger_out2_carry__1_i_1
       (.I0(delayed_trigger_counter_reg[22]),
        .I1(trigger_out3[22]),
        .I2(trigger_out3[23]),
        .I3(delayed_trigger_counter_reg[23]),
        .O(trigger_out2_carry__1_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    trigger_out2_carry__1_i_2
       (.I0(delayed_trigger_counter_reg[20]),
        .I1(trigger_out3[20]),
        .I2(trigger_out3[21]),
        .I3(delayed_trigger_counter_reg[21]),
        .O(trigger_out2_carry__1_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    trigger_out2_carry__1_i_3
       (.I0(delayed_trigger_counter_reg[18]),
        .I1(trigger_out3[18]),
        .I2(trigger_out3[19]),
        .I3(delayed_trigger_counter_reg[19]),
        .O(trigger_out2_carry__1_i_3_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    trigger_out2_carry__1_i_4
       (.I0(delayed_trigger_counter_reg[16]),
        .I1(trigger_out3[16]),
        .I2(trigger_out3[17]),
        .I3(delayed_trigger_counter_reg[17]),
        .O(trigger_out2_carry__1_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    trigger_out2_carry__1_i_5
       (.I0(trigger_out3[23]),
        .I1(delayed_trigger_counter_reg[23]),
        .I2(trigger_out3[22]),
        .I3(delayed_trigger_counter_reg[22]),
        .O(trigger_out2_carry__1_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    trigger_out2_carry__1_i_6
       (.I0(trigger_out3[21]),
        .I1(delayed_trigger_counter_reg[21]),
        .I2(trigger_out3[20]),
        .I3(delayed_trigger_counter_reg[20]),
        .O(trigger_out2_carry__1_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    trigger_out2_carry__1_i_7
       (.I0(trigger_out3[19]),
        .I1(delayed_trigger_counter_reg[19]),
        .I2(trigger_out3[18]),
        .I3(delayed_trigger_counter_reg[18]),
        .O(trigger_out2_carry__1_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    trigger_out2_carry__1_i_8
       (.I0(trigger_out3[17]),
        .I1(delayed_trigger_counter_reg[17]),
        .I2(trigger_out3[16]),
        .I3(delayed_trigger_counter_reg[16]),
        .O(trigger_out2_carry__1_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 trigger_out2_carry__2
       (.CI(trigger_out2_carry__1_n_0),
        .CO({trigger_out2,trigger_out2_carry__2_n_1,trigger_out2_carry__2_n_2,trigger_out2_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({trigger_out2_carry__2_i_1_n_0,trigger_out2_carry__2_i_2_n_0,trigger_out2_carry__2_i_3_n_0,trigger_out2_carry__2_i_4_n_0}),
        .O(NLW_trigger_out2_carry__2_O_UNCONNECTED[3:0]),
        .S({trigger_out2_carry__2_i_5_n_0,trigger_out2_carry__2_i_6_n_0,trigger_out2_carry__2_i_7_n_0,trigger_out2_carry__2_i_8_n_0}));
  LUT4 #(
    .INIT(16'h2F02)) 
    trigger_out2_carry__2_i_1
       (.I0(delayed_trigger_counter_reg[30]),
        .I1(trigger_out3[30]),
        .I2(trigger_out3[31]),
        .I3(delayed_trigger_counter_reg[31]),
        .O(trigger_out2_carry__2_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    trigger_out2_carry__2_i_2
       (.I0(delayed_trigger_counter_reg[28]),
        .I1(trigger_out3[28]),
        .I2(trigger_out3[29]),
        .I3(delayed_trigger_counter_reg[29]),
        .O(trigger_out2_carry__2_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    trigger_out2_carry__2_i_3
       (.I0(delayed_trigger_counter_reg[26]),
        .I1(trigger_out3[26]),
        .I2(trigger_out3[27]),
        .I3(delayed_trigger_counter_reg[27]),
        .O(trigger_out2_carry__2_i_3_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    trigger_out2_carry__2_i_4
       (.I0(delayed_trigger_counter_reg[24]),
        .I1(trigger_out3[24]),
        .I2(trigger_out3[25]),
        .I3(delayed_trigger_counter_reg[25]),
        .O(trigger_out2_carry__2_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    trigger_out2_carry__2_i_5
       (.I0(trigger_out3[31]),
        .I1(delayed_trigger_counter_reg[31]),
        .I2(trigger_out3[30]),
        .I3(delayed_trigger_counter_reg[30]),
        .O(trigger_out2_carry__2_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    trigger_out2_carry__2_i_6
       (.I0(trigger_out3[29]),
        .I1(delayed_trigger_counter_reg[29]),
        .I2(trigger_out3[28]),
        .I3(delayed_trigger_counter_reg[28]),
        .O(trigger_out2_carry__2_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    trigger_out2_carry__2_i_7
       (.I0(trigger_out3[27]),
        .I1(delayed_trigger_counter_reg[27]),
        .I2(trigger_out3[26]),
        .I3(delayed_trigger_counter_reg[26]),
        .O(trigger_out2_carry__2_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    trigger_out2_carry__2_i_8
       (.I0(trigger_out3[25]),
        .I1(delayed_trigger_counter_reg[25]),
        .I2(trigger_out3[24]),
        .I3(delayed_trigger_counter_reg[24]),
        .O(trigger_out2_carry__2_i_8_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    trigger_out2_carry_i_1
       (.I0(delayed_trigger_counter_reg[6]),
        .I1(trigger_out3[6]),
        .I2(trigger_out3[7]),
        .I3(delayed_trigger_counter_reg[7]),
        .O(trigger_out2_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    trigger_out2_carry_i_2
       (.I0(delayed_trigger_counter_reg[4]),
        .I1(trigger_out3[4]),
        .I2(trigger_out3[5]),
        .I3(delayed_trigger_counter_reg[5]),
        .O(trigger_out2_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    trigger_out2_carry_i_3
       (.I0(delayed_trigger_counter_reg[2]),
        .I1(trigger_out3[2]),
        .I2(trigger_out3[3]),
        .I3(delayed_trigger_counter_reg[3]),
        .O(trigger_out2_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    trigger_out2_carry_i_4
       (.I0(delayed_trigger_counter_reg[0]),
        .I1(trigger_out3[0]),
        .I2(trigger_out3[1]),
        .I3(delayed_trigger_counter_reg[1]),
        .O(trigger_out2_carry_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    trigger_out2_carry_i_5
       (.I0(trigger_out3[7]),
        .I1(delayed_trigger_counter_reg[7]),
        .I2(trigger_out3[6]),
        .I3(delayed_trigger_counter_reg[6]),
        .O(trigger_out2_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    trigger_out2_carry_i_6
       (.I0(trigger_out3[5]),
        .I1(delayed_trigger_counter_reg[5]),
        .I2(trigger_out3[4]),
        .I3(delayed_trigger_counter_reg[4]),
        .O(trigger_out2_carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    trigger_out2_carry_i_7
       (.I0(trigger_out3[3]),
        .I1(delayed_trigger_counter_reg[3]),
        .I2(trigger_out3[2]),
        .I3(delayed_trigger_counter_reg[2]),
        .O(trigger_out2_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    trigger_out2_carry_i_8
       (.I0(trigger_out3[1]),
        .I1(delayed_trigger_counter_reg[1]),
        .I2(trigger_out3[0]),
        .I3(delayed_trigger_counter_reg[0]),
        .O(trigger_out2_carry_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 trigger_out3_carry
       (.CI(1'b0),
        .CO({trigger_out3_carry_n_0,trigger_out3_carry_n_1,trigger_out3_carry_n_2,trigger_out3_carry_n_3}),
        .CYINIT(1'b0),
        .DI(reference_counter[3:0]),
        .O(trigger_out3[3:0]),
        .S({trigger_out3_carry_i_1_n_0,trigger_out3_carry_i_2_n_0,trigger_out3_carry_i_3_n_0,trigger_out3_carry_i_4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 trigger_out3_carry__0
       (.CI(trigger_out3_carry_n_0),
        .CO({trigger_out3_carry__0_n_0,trigger_out3_carry__0_n_1,trigger_out3_carry__0_n_2,trigger_out3_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(reference_counter[7:4]),
        .O(trigger_out3[7:4]),
        .S({trigger_out3_carry__0_i_1_n_0,trigger_out3_carry__0_i_2_n_0,trigger_out3_carry__0_i_3_n_0,trigger_out3_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry__0_i_1
       (.I0(reference_counter[7]),
        .I1(trigger_presamples[7]),
        .O(trigger_out3_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry__0_i_2
       (.I0(reference_counter[6]),
        .I1(trigger_presamples[6]),
        .O(trigger_out3_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry__0_i_3
       (.I0(reference_counter[5]),
        .I1(trigger_presamples[5]),
        .O(trigger_out3_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry__0_i_4
       (.I0(reference_counter[4]),
        .I1(trigger_presamples[4]),
        .O(trigger_out3_carry__0_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 trigger_out3_carry__1
       (.CI(trigger_out3_carry__0_n_0),
        .CO({trigger_out3_carry__1_n_0,trigger_out3_carry__1_n_1,trigger_out3_carry__1_n_2,trigger_out3_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(reference_counter[11:8]),
        .O(trigger_out3[11:8]),
        .S({trigger_out3_carry__1_i_1_n_0,trigger_out3_carry__1_i_2_n_0,trigger_out3_carry__1_i_3_n_0,trigger_out3_carry__1_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry__1_i_1
       (.I0(reference_counter[11]),
        .I1(trigger_presamples[11]),
        .O(trigger_out3_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry__1_i_2
       (.I0(reference_counter[10]),
        .I1(trigger_presamples[10]),
        .O(trigger_out3_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry__1_i_3
       (.I0(reference_counter[9]),
        .I1(trigger_presamples[9]),
        .O(trigger_out3_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry__1_i_4
       (.I0(reference_counter[8]),
        .I1(trigger_presamples[8]),
        .O(trigger_out3_carry__1_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 trigger_out3_carry__2
       (.CI(trigger_out3_carry__1_n_0),
        .CO({trigger_out3_carry__2_n_0,trigger_out3_carry__2_n_1,trigger_out3_carry__2_n_2,trigger_out3_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI(reference_counter[15:12]),
        .O(trigger_out3[15:12]),
        .S({trigger_out3_carry__2_i_1_n_0,trigger_out3_carry__2_i_2_n_0,trigger_out3_carry__2_i_3_n_0,trigger_out3_carry__2_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry__2_i_1
       (.I0(reference_counter[15]),
        .I1(trigger_presamples[15]),
        .O(trigger_out3_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry__2_i_2
       (.I0(reference_counter[14]),
        .I1(trigger_presamples[14]),
        .O(trigger_out3_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry__2_i_3
       (.I0(reference_counter[13]),
        .I1(trigger_presamples[13]),
        .O(trigger_out3_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry__2_i_4
       (.I0(reference_counter[12]),
        .I1(trigger_presamples[12]),
        .O(trigger_out3_carry__2_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 trigger_out3_carry__3
       (.CI(trigger_out3_carry__2_n_0),
        .CO({trigger_out3_carry__3_n_0,trigger_out3_carry__3_n_1,trigger_out3_carry__3_n_2,trigger_out3_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI(reference_counter[19:16]),
        .O(trigger_out3[19:16]),
        .S({trigger_out3_carry__3_i_1_n_0,trigger_out3_carry__3_i_2_n_0,trigger_out3_carry__3_i_3_n_0,trigger_out3_carry__3_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry__3_i_1
       (.I0(reference_counter[19]),
        .I1(trigger_presamples[19]),
        .O(trigger_out3_carry__3_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry__3_i_2
       (.I0(reference_counter[18]),
        .I1(trigger_presamples[18]),
        .O(trigger_out3_carry__3_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry__3_i_3
       (.I0(reference_counter[17]),
        .I1(trigger_presamples[17]),
        .O(trigger_out3_carry__3_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry__3_i_4
       (.I0(reference_counter[16]),
        .I1(trigger_presamples[16]),
        .O(trigger_out3_carry__3_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 trigger_out3_carry__4
       (.CI(trigger_out3_carry__3_n_0),
        .CO({trigger_out3_carry__4_n_0,trigger_out3_carry__4_n_1,trigger_out3_carry__4_n_2,trigger_out3_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI(reference_counter[23:20]),
        .O(trigger_out3[23:20]),
        .S({trigger_out3_carry__4_i_1_n_0,trigger_out3_carry__4_i_2_n_0,trigger_out3_carry__4_i_3_n_0,trigger_out3_carry__4_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry__4_i_1
       (.I0(reference_counter[23]),
        .I1(trigger_presamples[23]),
        .O(trigger_out3_carry__4_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry__4_i_2
       (.I0(reference_counter[22]),
        .I1(trigger_presamples[22]),
        .O(trigger_out3_carry__4_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry__4_i_3
       (.I0(reference_counter[21]),
        .I1(trigger_presamples[21]),
        .O(trigger_out3_carry__4_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry__4_i_4
       (.I0(reference_counter[20]),
        .I1(trigger_presamples[20]),
        .O(trigger_out3_carry__4_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 trigger_out3_carry__5
       (.CI(trigger_out3_carry__4_n_0),
        .CO({trigger_out3_carry__5_n_0,trigger_out3_carry__5_n_1,trigger_out3_carry__5_n_2,trigger_out3_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI(reference_counter[27:24]),
        .O(trigger_out3[27:24]),
        .S({trigger_out3_carry__5_i_1_n_0,trigger_out3_carry__5_i_2_n_0,trigger_out3_carry__5_i_3_n_0,trigger_out3_carry__5_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry__5_i_1
       (.I0(reference_counter[27]),
        .I1(trigger_presamples[27]),
        .O(trigger_out3_carry__5_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry__5_i_2
       (.I0(reference_counter[26]),
        .I1(trigger_presamples[26]),
        .O(trigger_out3_carry__5_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry__5_i_3
       (.I0(reference_counter[25]),
        .I1(trigger_presamples[25]),
        .O(trigger_out3_carry__5_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry__5_i_4
       (.I0(reference_counter[24]),
        .I1(trigger_presamples[24]),
        .O(trigger_out3_carry__5_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 trigger_out3_carry__6
       (.CI(trigger_out3_carry__5_n_0),
        .CO({NLW_trigger_out3_carry__6_CO_UNCONNECTED[3],trigger_out3_carry__6_n_1,trigger_out3_carry__6_n_2,trigger_out3_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,reference_counter[30:28]}),
        .O(trigger_out3[31:28]),
        .S({trigger_out3_carry__6_i_1_n_0,trigger_out3_carry__6_i_2_n_0,trigger_out3_carry__6_i_3_n_0,trigger_out3_carry__6_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry__6_i_1
       (.I0(reference_counter[31]),
        .I1(trigger_presamples[31]),
        .O(trigger_out3_carry__6_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry__6_i_2
       (.I0(reference_counter[30]),
        .I1(trigger_presamples[30]),
        .O(trigger_out3_carry__6_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry__6_i_3
       (.I0(reference_counter[29]),
        .I1(trigger_presamples[29]),
        .O(trigger_out3_carry__6_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry__6_i_4
       (.I0(reference_counter[28]),
        .I1(trigger_presamples[28]),
        .O(trigger_out3_carry__6_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry_i_1
       (.I0(reference_counter[3]),
        .I1(trigger_presamples[3]),
        .O(trigger_out3_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry_i_2
       (.I0(reference_counter[2]),
        .I1(trigger_presamples[2]),
        .O(trigger_out3_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry_i_3
       (.I0(reference_counter[1]),
        .I1(trigger_presamples[1]),
        .O(trigger_out3_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    trigger_out3_carry_i_4
       (.I0(reference_counter[0]),
        .I1(trigger_presamples[0]),
        .O(trigger_out3_carry_i_4_n_0));
  LUT5 #(
    .INIT(32'h75757555)) 
    trigger_out_i_1
       (.I0(enable),
        .I1(trigger_reset),
        .I2(trigger_armed_int_reg_0),
        .I3(trigger_out2),
        .I4(trigger),
        .O(trigger_out_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    trigger_out_reg
       (.C(clk),
        .CE(1'b1),
        .D(trigger_out_i_1_n_0),
        .Q(trigger),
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
