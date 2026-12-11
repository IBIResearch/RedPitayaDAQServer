//Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
//Date        : Tue Nov 24 07:24:04 2026
//Host        : Milu running 64-bit major release  (build 9200)
//Command     : generate_target system.bd
//Design      : system
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module DIO_imp_9MYCM6
   (Dout,
    aresetn,
    cfg_dac,
    cfg_in,
    clk,
    dio_data_clocked,
    enable_dac,
    ext_DIO2_N,
    ext_DIO3_N,
    ext_DIO4_N,
    ext_DIO5_N,
    ext_DIO6_N,
    ext_DIO6_P,
    ext_DIO7_N,
    ext_DIO7_P,
    resync);
  output [7:0]Dout;
  input aresetn;
  input [1663:0]cfg_dac;
  input [127:0]cfg_in;
  input clk;
  output [31:0]dio_data_clocked;
  input [1:0]enable_dac;
  inout ext_DIO2_N;
  inout ext_DIO3_N;
  inout ext_DIO4_N;
  inout ext_DIO5_N;
  inout ext_DIO6_N;
  inout ext_DIO6_P;
  inout ext_DIO7_N;
  inout ext_DIO7_P;
  input [1:0]resync;

  wire Net;
  wire Net1;
  wire Net2;
  wire Net3;
  wire Net4;
  wire Net5;
  wire Net6;
  wire Net7;
  wire aresetn_1;
  wire [31:0]c_counter_binary_0_Q;
  wire [1663:0]cfg_dac_1;
  wire clk_wiz_0_clk_internal;
  wire [1:0]enable_dac_1;
  wire [0:0]hbridgewaveform_0_H1out;
  wire [0:0]hbridgewaveform_0_H2out;
  wire [0:0]hbridgewaveform_1_H1out;
  wire [0:0]hbridgewaveform_1_H2out;
  wire [1:0]resync_1;
  wire rp_iobuf_2_val_in_clocked;
  wire rp_iobuf_3_val_in_clocked;
  wire rp_iobuf_4_val_in_clocked;
  wire rp_iobuf_5_val_in_clocked;
  wire rp_iobuf_6_val_in_clocked;
  wire rp_iobuf_7_val_in_clocked;
  wire rp_iobuf_8_val_in_clocked;
  wire rp_iobuf_9_val_in_clocked;
  wire [127:0]system_cfg_data1;
  wire util_reduced_logic_0_Res;
  wire [0:0]util_vector_logic_0_Res;
  wire [0:0]util_vector_logic_1_Res;
  wire [0:0]util_vector_logic_2_Res;
  wire [0:0]util_vector_logic_3_Res;
  wire [0:0]util_vector_logic_4_Res;
  wire [0:0]util_vector_logic_5_Res;
  wire [0:0]util_vector_logic_6_Res;
  wire [0:0]util_vector_logic_7_Res;
  wire [31:0]xlconcat_0_dout2;
  wire [23:0]xlconstant_1_dout;
  wire [0:0]xlslice_0_Dout;
  wire [0:0]xlslice_10_Dout;
  wire [0:0]xlslice_11_Dout;
  wire [0:0]xlslice_12_Dout;
  wire [0:0]xlslice_13_Dout;
  wire [0:0]xlslice_14_Dout;
  wire [0:0]xlslice_15_Dout;
  wire [0:0]xlslice_16_Dout;
  wire [0:0]xlslice_17_Dout;
  wire [0:0]xlslice_18_Dout;
  wire [47:0]xlslice_19_Dout;
  wire [0:0]xlslice_1_Dout;
  wire [47:0]xlslice_20_Dout;
  wire [15:0]xlslice_21_Dout;
  wire [0:0]xlslice_22_Dout;
  wire [7:0]xlslice_23_Dout;
  wire [0:0]xlslice_24_Dout;
  wire [0:0]xlslice_25_Dout;
  wire [47:0]xlslice_26_Dout;
  wire [47:0]xlslice_27_Dout;
  wire [15:0]xlslice_28_Dout;
  wire [0:0]xlslice_29_Dout;
  wire [0:0]xlslice_2_Dout;
  wire [831:0]xlslice_30_Dout;
  wire [831:0]xlslice_31_Dout;
  wire [0:0]xlslice_32_Dout;
  wire [0:0]xlslice_33_Dout;
  wire [0:0]xlslice_34_Dout;
  wire [0:0]xlslice_35_Dout;
  wire [0:0]xlslice_36_Dout;
  wire [0:0]xlslice_37_Dout;
  wire [31:0]xlslice_38_Dout;
  wire [0:0]xlslice_3_Dout;
  wire [7:0]xlslice_4_Dout;
  wire [7:0]xlslice_5_Dout;
  wire [0:0]xlslice_6_Dout;
  wire [0:0]xlslice_7_Dout;
  wire [0:0]xlslice_8_Dout;
  wire [0:0]xlslice_9_Dout;

  assign Dout[7:0] = xlslice_4_Dout;
  assign aresetn_1 = aresetn;
  assign cfg_dac_1 = cfg_dac[1663:0];
  assign clk_wiz_0_clk_internal = clk;
  assign dio_data_clocked[31:0] = xlconcat_0_dout2;
  assign enable_dac_1 = enable_dac[1:0];
  assign resync_1 = resync[1:0];
  assign system_cfg_data1 = cfg_in[127:0];
  hbridgewaveform_inst_0 hbridgewaveform_0
       (.H1out(hbridgewaveform_0_H1out),
        .H2out(hbridgewaveform_0_H2out),
        .aclk(clk_wiz_0_clk_internal),
        .aresetn(aresetn_1),
        .enable_All(xlslice_18_Dout),
        .enable_H1(xlslice_24_Dout),
        .enable_H2(xlslice_25_Dout),
        .freq(xlslice_19_Dout),
        .phase(xlslice_20_Dout),
        .pulswidth(xlslice_21_Dout),
        .resync(xlslice_22_Dout));
  hbridgewaveform_inst_1 hbridgewaveform_1
       (.H1out(hbridgewaveform_1_H1out),
        .H2out(hbridgewaveform_1_H2out),
        .aclk(clk_wiz_0_clk_internal),
        .aresetn(aresetn_1),
        .enable_All(xlslice_32_Dout),
        .enable_H1(xlslice_33_Dout),
        .enable_H2(xlslice_34_Dout),
        .freq(xlslice_26_Dout),
        .phase(xlslice_27_Dout),
        .pulswidth(xlslice_28_Dout),
        .resync(xlslice_29_Dout));
  system_rp_iobuf_2_0 rp_iobuf_2
       (.clk(clk_wiz_0_clk_internal),
        .direction(xlslice_1_Dout),
        .val_in_clocked(rp_iobuf_2_val_in_clocked),
        .val_out(util_vector_logic_4_Res),
        .val_tri(ext_DIO6_P));
  system_rp_iobuf_3_0 rp_iobuf_3
       (.clk(clk_wiz_0_clk_internal),
        .direction(xlslice_2_Dout),
        .val_in_clocked(rp_iobuf_3_val_in_clocked),
        .val_out(util_vector_logic_5_Res),
        .val_tri(ext_DIO6_N));
  system_rp_iobuf_4_0 rp_iobuf_4
       (.clk(clk_wiz_0_clk_internal),
        .direction(xlslice_3_Dout),
        .val_in_clocked(rp_iobuf_4_val_in_clocked),
        .val_out(xlslice_12_Dout),
        .val_tri(ext_DIO5_N));
  system_rp_iobuf_5_0 rp_iobuf_5
       (.clk(clk_wiz_0_clk_internal),
        .direction(xlslice_13_Dout),
        .val_in_clocked(rp_iobuf_5_val_in_clocked),
        .val_out(util_vector_logic_6_Res),
        .val_tri(ext_DIO4_N));
  system_rp_iobuf_6_0 rp_iobuf_6
       (.clk(clk_wiz_0_clk_internal),
        .direction(xlslice_14_Dout),
        .val_in_clocked(rp_iobuf_6_val_in_clocked),
        .val_out(util_vector_logic_1_Res),
        .val_tri(ext_DIO3_N));
  system_rp_iobuf_7_0 rp_iobuf_7
       (.clk(clk_wiz_0_clk_internal),
        .direction(xlslice_17_Dout),
        .val_in_clocked(rp_iobuf_7_val_in_clocked),
        .val_out(util_vector_logic_0_Res),
        .val_tri(ext_DIO2_N));
  system_rp_iobuf_8_0 rp_iobuf_8
       (.clk(clk_wiz_0_clk_internal),
        .direction(xlslice_7_Dout),
        .val_in_clocked(rp_iobuf_8_val_in_clocked),
        .val_out(util_vector_logic_2_Res),
        .val_tri(ext_DIO7_P));
  system_rp_iobuf_9_0 rp_iobuf_9
       (.clk(clk_wiz_0_clk_internal),
        .direction(xlslice_8_Dout),
        .val_in_clocked(rp_iobuf_9_val_in_clocked),
        .val_out(util_vector_logic_3_Res),
        .val_tri(ext_DIO7_N));
  system_sequence_stepper_0_0 sequence_stepper_0
       (.aresetn(util_vector_logic_7_Res),
        .clk(clk_wiz_0_clk_internal),
        .stepSize(xlslice_38_Dout),
        .step_counter(c_counter_binary_0_Q));
  system_util_reduced_logic_0_0 util_reduced_logic_0
       (.Op1(xlslice_38_Dout),
        .Res(util_reduced_logic_0_Res));
  system_util_vector_logic_0_0 util_vector_logic_0
       (.Op1(xlslice_35_Dout),
        .Op2(xlslice_16_Dout),
        .Res(util_vector_logic_0_Res));
  system_util_vector_logic_1_0 util_vector_logic_1
       (.Op1(xlslice_36_Dout),
        .Op2(xlslice_15_Dout),
        .Res(util_vector_logic_1_Res));
  system_util_vector_logic_2_0 util_vector_logic_2
       (.Op1(xlslice_0_Dout),
        .Op2(hbridgewaveform_0_H1out),
        .Res(util_vector_logic_2_Res));
  system_util_vector_logic_3_0 util_vector_logic_3
       (.Op1(xlslice_9_Dout),
        .Op2(hbridgewaveform_0_H2out),
        .Res(util_vector_logic_3_Res));
  system_util_vector_logic_4_0 util_vector_logic_4
       (.Op1(xlslice_10_Dout),
        .Op2(hbridgewaveform_1_H1out),
        .Res(util_vector_logic_4_Res));
  system_util_vector_logic_5_0 util_vector_logic_5
       (.Op1(xlslice_11_Dout),
        .Op2(hbridgewaveform_1_H2out),
        .Res(util_vector_logic_5_Res));
  system_util_vector_logic_6_0 util_vector_logic_6
       (.Op1(xlslice_37_Dout),
        .Op2(xlslice_6_Dout),
        .Res(util_vector_logic_6_Res));
  system_util_vector_logic_7_0 util_vector_logic_7
       (.Op1(aresetn_1),
        .Op2(util_reduced_logic_0_Res),
        .Res(util_vector_logic_7_Res));
  system_xlconcat_0_0 xlconcat_0
       (.In0(rp_iobuf_8_val_in_clocked),
        .In1(rp_iobuf_9_val_in_clocked),
        .In2(rp_iobuf_2_val_in_clocked),
        .In3(rp_iobuf_3_val_in_clocked),
        .In4(rp_iobuf_4_val_in_clocked),
        .In5(rp_iobuf_5_val_in_clocked),
        .In6(rp_iobuf_6_val_in_clocked),
        .In7(rp_iobuf_7_val_in_clocked),
        .In8(xlconstant_1_dout),
        .dout(xlconcat_0_dout2));
  system_xlconstant_1_0 xlconstant_1
       (.dout(xlconstant_1_dout));
  system_xlslice_0_0 xlslice_0
       (.Din(xlslice_4_Dout),
        .Dout(xlslice_0_Dout));
  system_xlslice_1_0 xlslice_1
       (.Din(xlslice_5_Dout),
        .Dout(xlslice_1_Dout));
  system_xlslice_10_0 xlslice_10
       (.Din(xlslice_4_Dout),
        .Dout(xlslice_10_Dout));
  system_xlslice_11_0 xlslice_11
       (.Din(xlslice_4_Dout),
        .Dout(xlslice_11_Dout));
  system_xlslice_12_0 xlslice_12
       (.Din(xlslice_4_Dout),
        .Dout(xlslice_12_Dout));
  system_xlslice_13_0 xlslice_13
       (.Din(xlslice_5_Dout),
        .Dout(xlslice_13_Dout));
  system_xlslice_14_0 xlslice_14
       (.Din(xlslice_5_Dout),
        .Dout(xlslice_14_Dout));
  system_xlslice_15_0 xlslice_15
       (.Din(xlslice_4_Dout),
        .Dout(xlslice_15_Dout));
  system_xlslice_16_0 xlslice_16
       (.Din(xlslice_4_Dout),
        .Dout(xlslice_16_Dout));
  system_xlslice_17_0 xlslice_17
       (.Din(xlslice_5_Dout),
        .Dout(xlslice_17_Dout));
  system_xlslice_18_0 xlslice_18
       (.Din(enable_dac_1),
        .Dout(xlslice_18_Dout));
  system_xlslice_19_0 xlslice_19
       (.Din(xlslice_31_Dout),
        .Dout(xlslice_19_Dout));
  system_xlslice_2_0 xlslice_2
       (.Din(xlslice_5_Dout),
        .Dout(xlslice_2_Dout));
  system_xlslice_20_0 xlslice_20
       (.Din(xlslice_31_Dout),
        .Dout(xlslice_20_Dout));
  system_xlslice_21_0 xlslice_21
       (.Din(xlslice_31_Dout),
        .Dout(xlslice_21_Dout));
  system_xlslice_22_0 xlslice_22
       (.Din(resync_1),
        .Dout(xlslice_22_Dout));
  system_xlslice_23_0 xlslice_23
       (.Din(system_cfg_data1),
        .Dout(xlslice_23_Dout));
  system_xlslice_24_0 xlslice_24
       (.Din(xlslice_23_Dout),
        .Dout(xlslice_24_Dout));
  system_xlslice_25_0 xlslice_25
       (.Din(xlslice_23_Dout),
        .Dout(xlslice_25_Dout));
  system_xlslice_26_0 xlslice_26
       (.Din(xlslice_30_Dout),
        .Dout(xlslice_26_Dout));
  system_xlslice_27_0 xlslice_27
       (.Din(xlslice_30_Dout),
        .Dout(xlslice_27_Dout));
  system_xlslice_28_0 xlslice_28
       (.Din(xlslice_30_Dout),
        .Dout(xlslice_28_Dout));
  system_xlslice_29_0 xlslice_29
       (.Din(resync_1),
        .Dout(xlslice_29_Dout));
  system_xlslice_3_0 xlslice_3
       (.Din(xlslice_5_Dout),
        .Dout(xlslice_3_Dout));
  system_xlslice_30_0 xlslice_30
       (.Din(cfg_dac_1),
        .Dout(xlslice_30_Dout));
  system_xlslice_31_0 xlslice_31
       (.Din(cfg_dac_1),
        .Dout(xlslice_31_Dout));
  system_xlslice_32_0 xlslice_32
       (.Din(enable_dac_1),
        .Dout(xlslice_32_Dout));
  system_xlslice_33_0 xlslice_33
       (.Din(xlslice_23_Dout),
        .Dout(xlslice_33_Dout));
  system_xlslice_34_0 xlslice_34
       (.Din(xlslice_23_Dout),
        .Dout(xlslice_34_Dout));
  system_xlslice_35_0 xlslice_35
       (.Din(c_counter_binary_0_Q),
        .Dout(xlslice_35_Dout));
  system_xlslice_36_0 xlslice_36
       (.Din(c_counter_binary_0_Q),
        .Dout(xlslice_36_Dout));
  system_xlslice_37_0 xlslice_37
       (.Din(c_counter_binary_0_Q),
        .Dout(xlslice_37_Dout));
  system_xlslice_38_0 xlslice_38
       (.Din(system_cfg_data1),
        .Dout(xlslice_38_Dout));
  system_xlslice_4_0 xlslice_4
       (.Din(system_cfg_data1),
        .Dout(xlslice_4_Dout));
  system_xlslice_5_0 xlslice_5
       (.Din(system_cfg_data1),
        .Dout(xlslice_5_Dout));
  system_xlslice_6_0 xlslice_6
       (.Din(xlslice_4_Dout),
        .Dout(xlslice_6_Dout));
  system_xlslice_7_0 xlslice_7
       (.Din(xlslice_5_Dout),
        .Dout(xlslice_7_Dout));
  system_xlslice_8_0 xlslice_8
       (.Din(xlslice_5_Dout),
        .Dout(xlslice_8_Dout));
  system_xlslice_9_0 xlslice_9
       (.Din(xlslice_4_Dout),
        .Dout(xlslice_9_Dout));
endmodule

module counter_trigger_imp_1365ASU
   (LED,
    adc0,
    adc1,
    clk,
    counter_trigger,
    counter_trigger_cfg,
    counter_trigger_sts,
    dios,
    triggerState);
  output [7:0]LED;
  input [15:0]adc0;
  input [15:0]adc1;
  input clk;
  output counter_trigger;
  input [95:0]counter_trigger_cfg;
  output [63:0]counter_trigger_sts;
  input [7:0]dios;
  input [0:0]triggerState;

  wire [15:0]adc0_1;
  wire [15:0]adc1_1;
  wire clk_1;
  wire [31:0]counter_delayed_trig_0_last_counter;
  wire counter_delayed_trig_0_trigger;
  wire counter_delayed_trig_0_trigger_armed;
  wire [7:0]dios_1;
  wire [0:0]master_trigger_in_1;
  wire [95:0]system_counter_trigger_cfg;
  wire [7:0]xlconcat_0_dout;
  wire [63:0]xlconcat_1_dout;
  wire [30:0]xlconstant_2_dout;
  wire [0:0]xlslice_0_Dout;
  wire [0:0]xlslice_10_Dout;
  wire [0:0]xlslice_1_Dout;
  wire [4:0]xlslice_2_Dout;
  wire [0:0]xlslice_3_Dout;
  wire [31:0]xlslice_7_Dout;
  wire [31:0]xlslice_8_Dout;
  wire [0:0]xlslice_9_Dout;

  assign LED[7:0] = xlconcat_0_dout;
  assign adc0_1 = adc0[15:0];
  assign adc1_1 = adc1[15:0];
  assign clk_1 = clk;
  assign counter_trigger = counter_delayed_trig_0_trigger;
  assign counter_trigger_sts[63:0] = xlconcat_1_dout;
  assign dios_1 = dios[7:0];
  assign master_trigger_in_1 = triggerState[0];
  assign system_counter_trigger_cfg = counter_trigger_cfg[95:0];
  system_counter_delayed_trig_0_0 counter_delayed_trig_0
       (.adc0(adc0_1),
        .adc1(adc1_1),
        .clk(clk_1),
        .dios(dios_1),
        .enable(xlslice_10_Dout),
        .last_counter(counter_delayed_trig_0_last_counter),
        .reference_counter(xlslice_7_Dout),
        .source_select(xlslice_2_Dout),
        .trigger(counter_delayed_trig_0_trigger),
        .trigger_arm(xlslice_9_Dout),
        .trigger_armed(counter_delayed_trig_0_trigger_armed),
        .trigger_presamples(xlslice_8_Dout),
        .trigger_reset(xlslice_0_Dout));
  system_xlconcat_0_1 xlconcat_0
       (.In0(xlslice_10_Dout),
        .In1(xlslice_9_Dout),
        .In2(xlslice_0_Dout),
        .In3(counter_delayed_trig_0_trigger),
        .In4(counter_delayed_trig_0_trigger_armed),
        .In5(xlslice_1_Dout),
        .In6(xlslice_3_Dout),
        .In7(master_trigger_in_1),
        .dout(xlconcat_0_dout));
  system_xlconcat_1_0 xlconcat_1
       (.In0(counter_delayed_trig_0_last_counter),
        .In1(counter_delayed_trig_0_trigger_armed),
        .In2(xlconstant_2_dout),
        .dout(xlconcat_1_dout));
  system_xlconstant_2_0 xlconstant_2
       (.dout(xlconstant_2_dout));
  system_xlslice_0_1 xlslice_0
       (.Din(system_counter_trigger_cfg),
        .Dout(xlslice_0_Dout));
  system_xlslice_1_1 xlslice_1
       (.Din(dios_1),
        .Dout(xlslice_1_Dout));
  system_xlslice_10_1 xlslice_10
       (.Din(system_counter_trigger_cfg),
        .Dout(xlslice_10_Dout));
  system_xlslice_2_1 xlslice_2
       (.Din(system_counter_trigger_cfg),
        .Dout(xlslice_2_Dout));
  system_xlslice_3_1 xlslice_3
       (.Din(xlslice_2_Dout),
        .Dout(xlslice_3_Dout));
  system_xlslice_7_1 xlslice_7
       (.Din(system_counter_trigger_cfg),
        .Dout(xlslice_7_Dout));
  system_xlslice_8_1 xlslice_8
       (.Din(system_counter_trigger_cfg),
        .Dout(xlslice_8_Dout));
  system_xlslice_9_1 xlslice_9
       (.Din(system_counter_trigger_cfg),
        .Dout(xlslice_9_Dout));
endmodule

module fourier_synth_standard_imp_11KZ6V9
   (aclk,
    aresetn,
    awg_0_bram_araddr,
    awg_0_bram_arburst,
    awg_0_bram_arcache,
    awg_0_bram_arlen,
    awg_0_bram_arlock,
    awg_0_bram_arprot,
    awg_0_bram_arready,
    awg_0_bram_arsize,
    awg_0_bram_arvalid,
    awg_0_bram_awaddr,
    awg_0_bram_awburst,
    awg_0_bram_awcache,
    awg_0_bram_awlen,
    awg_0_bram_awlock,
    awg_0_bram_awprot,
    awg_0_bram_awready,
    awg_0_bram_awsize,
    awg_0_bram_awvalid,
    awg_0_bram_bready,
    awg_0_bram_bresp,
    awg_0_bram_bvalid,
    awg_0_bram_rdata,
    awg_0_bram_rlast,
    awg_0_bram_rready,
    awg_0_bram_rresp,
    awg_0_bram_rvalid,
    awg_0_bram_wdata,
    awg_0_bram_wlast,
    awg_0_bram_wready,
    awg_0_bram_wstrb,
    awg_0_bram_wvalid,
    awg_1_bram_araddr,
    awg_1_bram_arburst,
    awg_1_bram_arcache,
    awg_1_bram_arlen,
    awg_1_bram_arlock,
    awg_1_bram_arprot,
    awg_1_bram_arready,
    awg_1_bram_arsize,
    awg_1_bram_arvalid,
    awg_1_bram_awaddr,
    awg_1_bram_awburst,
    awg_1_bram_awcache,
    awg_1_bram_awlen,
    awg_1_bram_awlock,
    awg_1_bram_awprot,
    awg_1_bram_awready,
    awg_1_bram_awsize,
    awg_1_bram_awvalid,
    awg_1_bram_bready,
    awg_1_bram_bresp,
    awg_1_bram_bvalid,
    awg_1_bram_rdata,
    awg_1_bram_rlast,
    awg_1_bram_rready,
    awg_1_bram_rresp,
    awg_1_bram_rvalid,
    awg_1_bram_wdata,
    awg_1_bram_wlast,
    awg_1_bram_wready,
    awg_1_bram_wstrb,
    awg_1_bram_wvalid,
    bram_aresetn,
    cfg_data,
    enable_dac,
    enable_ramping,
    m_axis_0_tdata,
    m_axis_0_tvalid,
    meas_sts_0,
    oa_dac,
    ramp_state_0,
    ramp_state_1,
    resync_dac,
    seq_ramp_down,
    start_ramp_down,
    synth_tdata,
    synth_tvalid);
  input aclk;
  input [1:0]aresetn;
  input [14:0]awg_0_bram_araddr;
  input [1:0]awg_0_bram_arburst;
  input [3:0]awg_0_bram_arcache;
  input [7:0]awg_0_bram_arlen;
  input [0:0]awg_0_bram_arlock;
  input [2:0]awg_0_bram_arprot;
  output awg_0_bram_arready;
  input [2:0]awg_0_bram_arsize;
  input awg_0_bram_arvalid;
  input [14:0]awg_0_bram_awaddr;
  input [1:0]awg_0_bram_awburst;
  input [3:0]awg_0_bram_awcache;
  input [7:0]awg_0_bram_awlen;
  input [0:0]awg_0_bram_awlock;
  input [2:0]awg_0_bram_awprot;
  output awg_0_bram_awready;
  input [2:0]awg_0_bram_awsize;
  input awg_0_bram_awvalid;
  input awg_0_bram_bready;
  output [1:0]awg_0_bram_bresp;
  output awg_0_bram_bvalid;
  output [31:0]awg_0_bram_rdata;
  output awg_0_bram_rlast;
  input awg_0_bram_rready;
  output [1:0]awg_0_bram_rresp;
  output awg_0_bram_rvalid;
  input [31:0]awg_0_bram_wdata;
  input awg_0_bram_wlast;
  output awg_0_bram_wready;
  input [3:0]awg_0_bram_wstrb;
  input awg_0_bram_wvalid;
  input [14:0]awg_1_bram_araddr;
  input [1:0]awg_1_bram_arburst;
  input [3:0]awg_1_bram_arcache;
  input [7:0]awg_1_bram_arlen;
  input [0:0]awg_1_bram_arlock;
  input [2:0]awg_1_bram_arprot;
  output awg_1_bram_arready;
  input [2:0]awg_1_bram_arsize;
  input awg_1_bram_arvalid;
  input [14:0]awg_1_bram_awaddr;
  input [1:0]awg_1_bram_awburst;
  input [3:0]awg_1_bram_awcache;
  input [7:0]awg_1_bram_awlen;
  input [0:0]awg_1_bram_awlock;
  input [2:0]awg_1_bram_awprot;
  output awg_1_bram_awready;
  input [2:0]awg_1_bram_awsize;
  input awg_1_bram_awvalid;
  input awg_1_bram_bready;
  output [1:0]awg_1_bram_bresp;
  output awg_1_bram_bvalid;
  output [31:0]awg_1_bram_rdata;
  output awg_1_bram_rlast;
  input awg_1_bram_rready;
  output [1:0]awg_1_bram_rresp;
  output awg_1_bram_rvalid;
  input [31:0]awg_1_bram_wdata;
  input awg_1_bram_wlast;
  output awg_1_bram_wready;
  input [3:0]awg_1_bram_wstrb;
  input awg_1_bram_wvalid;
  input bram_aresetn;
  input [1663:0]cfg_data;
  input [1:0]enable_dac;
  input [1:0]enable_ramping;
  output [31:0]m_axis_0_tdata;
  output m_axis_0_tvalid;
  input [95:0]meas_sts_0;
  input [31:0]oa_dac;
  output [1:0]ramp_state_0;
  output [1:0]ramp_state_1;
  input [1:0]resync_dac;
  input [1:0]seq_ramp_down;
  input [1:0]start_ramp_down;
  output [31:0]synth_tdata;
  output [0:0]synth_tvalid;

  wire [31:0]Conn1_TDATA;
  wire Conn1_TVALID;
  wire [15:0]Din_1_1;
  wire aclk_1;
  wire [0:0]aresetn_1;
  wire [1:0]aresetn_2;
  wire [0:0]aresetn_3;
  wire [14:0]awg_0_bram_1_ARADDR;
  wire [1:0]awg_0_bram_1_ARBURST;
  wire [3:0]awg_0_bram_1_ARCACHE;
  wire [7:0]awg_0_bram_1_ARLEN;
  wire [0:0]awg_0_bram_1_ARLOCK;
  wire [2:0]awg_0_bram_1_ARPROT;
  wire awg_0_bram_1_ARREADY;
  wire [2:0]awg_0_bram_1_ARSIZE;
  wire awg_0_bram_1_ARVALID;
  wire [14:0]awg_0_bram_1_AWADDR;
  wire [1:0]awg_0_bram_1_AWBURST;
  wire [3:0]awg_0_bram_1_AWCACHE;
  wire [7:0]awg_0_bram_1_AWLEN;
  wire [0:0]awg_0_bram_1_AWLOCK;
  wire [2:0]awg_0_bram_1_AWPROT;
  wire awg_0_bram_1_AWREADY;
  wire [2:0]awg_0_bram_1_AWSIZE;
  wire awg_0_bram_1_AWVALID;
  wire awg_0_bram_1_BREADY;
  wire [1:0]awg_0_bram_1_BRESP;
  wire awg_0_bram_1_BVALID;
  wire [31:0]awg_0_bram_1_RDATA;
  wire awg_0_bram_1_RLAST;
  wire awg_0_bram_1_RREADY;
  wire [1:0]awg_0_bram_1_RRESP;
  wire awg_0_bram_1_RVALID;
  wire [31:0]awg_0_bram_1_WDATA;
  wire awg_0_bram_1_WLAST;
  wire awg_0_bram_1_WREADY;
  wire [3:0]awg_0_bram_1_WSTRB;
  wire awg_0_bram_1_WVALID;
  wire [14:0]awg_1_bram_1_ARADDR;
  wire [1:0]awg_1_bram_1_ARBURST;
  wire [3:0]awg_1_bram_1_ARCACHE;
  wire [7:0]awg_1_bram_1_ARLEN;
  wire [0:0]awg_1_bram_1_ARLOCK;
  wire [2:0]awg_1_bram_1_ARPROT;
  wire awg_1_bram_1_ARREADY;
  wire [2:0]awg_1_bram_1_ARSIZE;
  wire awg_1_bram_1_ARVALID;
  wire [14:0]awg_1_bram_1_AWADDR;
  wire [1:0]awg_1_bram_1_AWBURST;
  wire [3:0]awg_1_bram_1_AWCACHE;
  wire [7:0]awg_1_bram_1_AWLEN;
  wire [0:0]awg_1_bram_1_AWLOCK;
  wire [2:0]awg_1_bram_1_AWPROT;
  wire awg_1_bram_1_AWREADY;
  wire [2:0]awg_1_bram_1_AWSIZE;
  wire awg_1_bram_1_AWVALID;
  wire awg_1_bram_1_BREADY;
  wire [1:0]awg_1_bram_1_BRESP;
  wire awg_1_bram_1_BVALID;
  wire [31:0]awg_1_bram_1_RDATA;
  wire awg_1_bram_1_RLAST;
  wire awg_1_bram_1_RREADY;
  wire [1:0]awg_1_bram_1_RRESP;
  wire awg_1_bram_1_RVALID;
  wire [31:0]awg_1_bram_1_WDATA;
  wire awg_1_bram_1_WLAST;
  wire awg_1_bram_1_WREADY;
  wire [3:0]awg_1_bram_1_WSTRB;
  wire awg_1_bram_1_WVALID;
  wire bram_aresetn_1;
  wire [1663:0]cfg_data_1;
  wire [1:0]enable_dac_1;
  wire [1:0]enable_ramping_1;
  wire enable_ramping_slice_0_enable_ramping_0;
  wire enable_ramping_slice_0_enable_ramping_1;
  wire enable_ramping_slice_0_start_ramp_down_0;
  wire enable_ramping_slice_0_start_ramp_down_1;
  wire [95:0]meas_sts_0_1;
  wire [31:0]oa_dac_1;
  wire [1:0]resync_dac_1;
  wire [1:0]seq_ramp_down_1;
  wire [15:0]signal_compose1_S;
  wire [0:0]signal_compose1_m_axis_data_tvalid_1;
  wire [1:0]signal_compose1_ramp_state_1;
  wire [15:0]signal_compose_S;
  wire [1:0]signal_compose_ramp_state_0;
  wire [0:0]signal_gen_m_axis_data_tvalid_1;
  wire [1:0]start_ramp_down_1;
  wire [0:0]util_vector_logic_1_Res;
  wire [1:0]util_vector_logic_2_Res;
  wire [31:0]xlconcat_2_dout;
  wire [831:0]xlslice_0_Dout;
  wire [831:0]xlslice_1_Dout;
  wire [15:0]xlslice_3_Dout;
  wire [0:0]xlslice_4_Dout;
  wire [0:0]xlslice_5_Dout;
  wire [0:0]xlslice_6_Dout;
  wire [0:0]xlslice_7_Dout;

  assign aclk_1 = aclk;
  assign aresetn_2 = aresetn[1:0];
  assign awg_0_bram_1_ARADDR = awg_0_bram_araddr[14:0];
  assign awg_0_bram_1_ARBURST = awg_0_bram_arburst[1:0];
  assign awg_0_bram_1_ARCACHE = awg_0_bram_arcache[3:0];
  assign awg_0_bram_1_ARLEN = awg_0_bram_arlen[7:0];
  assign awg_0_bram_1_ARLOCK = awg_0_bram_arlock[0];
  assign awg_0_bram_1_ARPROT = awg_0_bram_arprot[2:0];
  assign awg_0_bram_1_ARSIZE = awg_0_bram_arsize[2:0];
  assign awg_0_bram_1_ARVALID = awg_0_bram_arvalid;
  assign awg_0_bram_1_AWADDR = awg_0_bram_awaddr[14:0];
  assign awg_0_bram_1_AWBURST = awg_0_bram_awburst[1:0];
  assign awg_0_bram_1_AWCACHE = awg_0_bram_awcache[3:0];
  assign awg_0_bram_1_AWLEN = awg_0_bram_awlen[7:0];
  assign awg_0_bram_1_AWLOCK = awg_0_bram_awlock[0];
  assign awg_0_bram_1_AWPROT = awg_0_bram_awprot[2:0];
  assign awg_0_bram_1_AWSIZE = awg_0_bram_awsize[2:0];
  assign awg_0_bram_1_AWVALID = awg_0_bram_awvalid;
  assign awg_0_bram_1_BREADY = awg_0_bram_bready;
  assign awg_0_bram_1_RREADY = awg_0_bram_rready;
  assign awg_0_bram_1_WDATA = awg_0_bram_wdata[31:0];
  assign awg_0_bram_1_WLAST = awg_0_bram_wlast;
  assign awg_0_bram_1_WSTRB = awg_0_bram_wstrb[3:0];
  assign awg_0_bram_1_WVALID = awg_0_bram_wvalid;
  assign awg_0_bram_arready = awg_0_bram_1_ARREADY;
  assign awg_0_bram_awready = awg_0_bram_1_AWREADY;
  assign awg_0_bram_bresp[1:0] = awg_0_bram_1_BRESP;
  assign awg_0_bram_bvalid = awg_0_bram_1_BVALID;
  assign awg_0_bram_rdata[31:0] = awg_0_bram_1_RDATA;
  assign awg_0_bram_rlast = awg_0_bram_1_RLAST;
  assign awg_0_bram_rresp[1:0] = awg_0_bram_1_RRESP;
  assign awg_0_bram_rvalid = awg_0_bram_1_RVALID;
  assign awg_0_bram_wready = awg_0_bram_1_WREADY;
  assign awg_1_bram_1_ARADDR = awg_1_bram_araddr[14:0];
  assign awg_1_bram_1_ARBURST = awg_1_bram_arburst[1:0];
  assign awg_1_bram_1_ARCACHE = awg_1_bram_arcache[3:0];
  assign awg_1_bram_1_ARLEN = awg_1_bram_arlen[7:0];
  assign awg_1_bram_1_ARLOCK = awg_1_bram_arlock[0];
  assign awg_1_bram_1_ARPROT = awg_1_bram_arprot[2:0];
  assign awg_1_bram_1_ARSIZE = awg_1_bram_arsize[2:0];
  assign awg_1_bram_1_ARVALID = awg_1_bram_arvalid;
  assign awg_1_bram_1_AWADDR = awg_1_bram_awaddr[14:0];
  assign awg_1_bram_1_AWBURST = awg_1_bram_awburst[1:0];
  assign awg_1_bram_1_AWCACHE = awg_1_bram_awcache[3:0];
  assign awg_1_bram_1_AWLEN = awg_1_bram_awlen[7:0];
  assign awg_1_bram_1_AWLOCK = awg_1_bram_awlock[0];
  assign awg_1_bram_1_AWPROT = awg_1_bram_awprot[2:0];
  assign awg_1_bram_1_AWSIZE = awg_1_bram_awsize[2:0];
  assign awg_1_bram_1_AWVALID = awg_1_bram_awvalid;
  assign awg_1_bram_1_BREADY = awg_1_bram_bready;
  assign awg_1_bram_1_RREADY = awg_1_bram_rready;
  assign awg_1_bram_1_WDATA = awg_1_bram_wdata[31:0];
  assign awg_1_bram_1_WLAST = awg_1_bram_wlast;
  assign awg_1_bram_1_WSTRB = awg_1_bram_wstrb[3:0];
  assign awg_1_bram_1_WVALID = awg_1_bram_wvalid;
  assign awg_1_bram_arready = awg_1_bram_1_ARREADY;
  assign awg_1_bram_awready = awg_1_bram_1_AWREADY;
  assign awg_1_bram_bresp[1:0] = awg_1_bram_1_BRESP;
  assign awg_1_bram_bvalid = awg_1_bram_1_BVALID;
  assign awg_1_bram_rdata[31:0] = awg_1_bram_1_RDATA;
  assign awg_1_bram_rlast = awg_1_bram_1_RLAST;
  assign awg_1_bram_rresp[1:0] = awg_1_bram_1_RRESP;
  assign awg_1_bram_rvalid = awg_1_bram_1_RVALID;
  assign awg_1_bram_wready = awg_1_bram_1_WREADY;
  assign bram_aresetn_1 = bram_aresetn;
  assign cfg_data_1 = cfg_data[1663:0];
  assign enable_dac_1 = enable_dac[1:0];
  assign enable_ramping_1 = enable_ramping[1:0];
  assign m_axis_0_tdata[31:0] = Conn1_TDATA;
  assign m_axis_0_tvalid = Conn1_TVALID;
  assign meas_sts_0_1 = meas_sts_0[95:0];
  assign oa_dac_1 = oa_dac[31:0];
  assign ramp_state_0[1:0] = signal_compose_ramp_state_0;
  assign ramp_state_1[1:0] = signal_compose1_ramp_state_1;
  assign resync_dac_1 = resync_dac[1:0];
  assign seq_ramp_down_1 = seq_ramp_down[1:0];
  assign start_ramp_down_1 = start_ramp_down[1:0];
  assign synth_tdata[31:0] = xlconcat_2_dout;
  assign synth_tvalid[0] = util_vector_logic_1_Res;
  system_enable_ramping_slice_0_0 enable_ramping_slice_0
       (.enable_ramping(enable_ramping_1),
        .enable_ramping_0(enable_ramping_slice_0_enable_ramping_0),
        .enable_ramping_1(enable_ramping_slice_0_enable_ramping_1),
        .seq_ramp_down(seq_ramp_down_1),
        .start_ramp_down(start_ramp_down_1),
        .start_ramp_down_0(enable_ramping_slice_0_start_ramp_down_0),
        .start_ramp_down_1(enable_ramping_slice_0_start_ramp_down_1));
  signal_compose_imp_13TA3JO signal_compose
       (.Din(xlslice_0_Dout),
        .S(signal_compose_S),
        .aclk(aclk_1),
        .aresetn(aresetn_3),
        .awg_bram_araddr(awg_0_bram_1_ARADDR),
        .awg_bram_arburst(awg_0_bram_1_ARBURST),
        .awg_bram_arcache(awg_0_bram_1_ARCACHE),
        .awg_bram_arlen(awg_0_bram_1_ARLEN),
        .awg_bram_arlock(awg_0_bram_1_ARLOCK),
        .awg_bram_arprot(awg_0_bram_1_ARPROT),
        .awg_bram_arready(awg_0_bram_1_ARREADY),
        .awg_bram_arsize(awg_0_bram_1_ARSIZE),
        .awg_bram_arvalid(awg_0_bram_1_ARVALID),
        .awg_bram_awaddr(awg_0_bram_1_AWADDR),
        .awg_bram_awburst(awg_0_bram_1_AWBURST),
        .awg_bram_awcache(awg_0_bram_1_AWCACHE),
        .awg_bram_awlen(awg_0_bram_1_AWLEN),
        .awg_bram_awlock(awg_0_bram_1_AWLOCK),
        .awg_bram_awprot(awg_0_bram_1_AWPROT),
        .awg_bram_awready(awg_0_bram_1_AWREADY),
        .awg_bram_awsize(awg_0_bram_1_AWSIZE),
        .awg_bram_awvalid(awg_0_bram_1_AWVALID),
        .awg_bram_bready(awg_0_bram_1_BREADY),
        .awg_bram_bresp(awg_0_bram_1_BRESP),
        .awg_bram_bvalid(awg_0_bram_1_BVALID),
        .awg_bram_rdata(awg_0_bram_1_RDATA),
        .awg_bram_rlast(awg_0_bram_1_RLAST),
        .awg_bram_rready(awg_0_bram_1_RREADY),
        .awg_bram_rresp(awg_0_bram_1_RRESP),
        .awg_bram_rvalid(awg_0_bram_1_RVALID),
        .awg_bram_wdata(awg_0_bram_1_WDATA),
        .awg_bram_wlast(awg_0_bram_1_WLAST),
        .awg_bram_wready(awg_0_bram_1_WREADY),
        .awg_bram_wstrb(awg_0_bram_1_WSTRB),
        .awg_bram_wvalid(awg_0_bram_1_WVALID),
        .bram_aresetn(bram_aresetn_1),
        .disable_dac(xlslice_4_Dout),
        .enable_ramping(enable_ramping_slice_0_enable_ramping_0),
        .m_axis_0_tdata(Conn1_TDATA),
        .m_axis_0_tvalid(Conn1_TVALID),
        .m_axis_data_tvalid_1(signal_gen_m_axis_data_tvalid_1),
        .meas_sts_0(meas_sts_0_1),
        .offset(xlslice_3_Dout),
        .ramp_state_0(signal_compose_ramp_state_0),
        .resync_dac(xlslice_6_Dout),
        .start_ramp_down(enable_ramping_slice_0_start_ramp_down_0));
  signal_compose1_imp_1J4R7ET signal_compose1
       (.Din(xlslice_1_Dout),
        .S(signal_compose1_S),
        .aclk(aclk_1),
        .aresetn(aresetn_1),
        .awg_bram_araddr(awg_1_bram_1_ARADDR),
        .awg_bram_arburst(awg_1_bram_1_ARBURST),
        .awg_bram_arcache(awg_1_bram_1_ARCACHE),
        .awg_bram_arlen(awg_1_bram_1_ARLEN),
        .awg_bram_arlock(awg_1_bram_1_ARLOCK),
        .awg_bram_arprot(awg_1_bram_1_ARPROT),
        .awg_bram_arready(awg_1_bram_1_ARREADY),
        .awg_bram_arsize(awg_1_bram_1_ARSIZE),
        .awg_bram_arvalid(awg_1_bram_1_ARVALID),
        .awg_bram_awaddr(awg_1_bram_1_AWADDR),
        .awg_bram_awburst(awg_1_bram_1_AWBURST),
        .awg_bram_awcache(awg_1_bram_1_AWCACHE),
        .awg_bram_awlen(awg_1_bram_1_AWLEN),
        .awg_bram_awlock(awg_1_bram_1_AWLOCK),
        .awg_bram_awprot(awg_1_bram_1_AWPROT),
        .awg_bram_awready(awg_1_bram_1_AWREADY),
        .awg_bram_awsize(awg_1_bram_1_AWSIZE),
        .awg_bram_awvalid(awg_1_bram_1_AWVALID),
        .awg_bram_bready(awg_1_bram_1_BREADY),
        .awg_bram_bresp(awg_1_bram_1_BRESP),
        .awg_bram_bvalid(awg_1_bram_1_BVALID),
        .awg_bram_rdata(awg_1_bram_1_RDATA),
        .awg_bram_rlast(awg_1_bram_1_RLAST),
        .awg_bram_rready(awg_1_bram_1_RREADY),
        .awg_bram_rresp(awg_1_bram_1_RRESP),
        .awg_bram_rvalid(awg_1_bram_1_RVALID),
        .awg_bram_wdata(awg_1_bram_1_WDATA),
        .awg_bram_wlast(awg_1_bram_1_WLAST),
        .awg_bram_wready(awg_1_bram_1_WREADY),
        .awg_bram_wstrb(awg_1_bram_1_WSTRB),
        .awg_bram_wvalid(awg_1_bram_1_WVALID),
        .bram_aresetn(bram_aresetn_1),
        .disable_dac(xlslice_5_Dout),
        .enable_ramping(enable_ramping_slice_0_enable_ramping_1),
        .m_axis_data_tvalid_1(signal_compose1_m_axis_data_tvalid_1),
        .offset(Din_1_1),
        .ramp_state_1(signal_compose1_ramp_state_1),
        .resync_dac(xlslice_7_Dout),
        .start_ramp_down(enable_ramping_slice_0_start_ramp_down_1));
  system_util_vector_logic_1_1 util_vector_logic_1
       (.Op1(signal_gen_m_axis_data_tvalid_1),
        .Op2(signal_compose1_m_axis_data_tvalid_1),
        .Res(util_vector_logic_1_Res));
  system_util_vector_logic_2_1 util_vector_logic_2
       (.Op1(enable_dac_1),
        .Res(util_vector_logic_2_Res));
  system_xlconcat_2_0 xlconcat_2
       (.In0(signal_compose_S),
        .In1(signal_compose1_S),
        .dout(xlconcat_2_dout));
  system_xlslice_0_2 xlslice_0
       (.Din(cfg_data_1),
        .Dout(xlslice_0_Dout));
  system_xlslice_1_2 xlslice_1
       (.Din(cfg_data_1),
        .Dout(xlslice_1_Dout));
  system_xlslice_2_2 xlslice_2
       (.Din(oa_dac_1),
        .Dout(Din_1_1));
  system_xlslice_3_2 xlslice_3
       (.Din(oa_dac_1),
        .Dout(xlslice_3_Dout));
  system_xlslice_4_1 xlslice_4
       (.Din(util_vector_logic_2_Res),
        .Dout(xlslice_4_Dout));
  system_xlslice_5_1 xlslice_5
       (.Din(util_vector_logic_2_Res),
        .Dout(xlslice_5_Dout));
  system_xlslice_6_1 xlslice_6
       (.Din(resync_dac_1),
        .Dout(xlslice_6_Dout));
  system_xlslice_7_2 xlslice_7
       (.Din(resync_dac_1),
        .Dout(xlslice_7_Dout));
  system_xlslice_8_2 xlslice_8
       (.Din(aresetn_2),
        .Dout(aresetn_1));
  system_xlslice_9_2 xlslice_9
       (.Din(aresetn_2),
        .Dout(aresetn_3));
endmodule

module m00_couplers_imp_57Q4WH
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [31:0]M_AXI_araddr;
  input [0:0]M_AXI_arready;
  output [0:0]M_AXI_arvalid;
  output [31:0]M_AXI_awaddr;
  input [0:0]M_AXI_awready;
  output [0:0]M_AXI_awvalid;
  output [0:0]M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input [0:0]M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output [0:0]M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input [0:0]M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input [0:0]M_AXI_wready;
  output [3:0]M_AXI_wstrb;
  output [0:0]M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [31:0]S_AXI_araddr;
  output [0:0]S_AXI_arready;
  input [0:0]S_AXI_arvalid;
  input [31:0]S_AXI_awaddr;
  output [0:0]S_AXI_awready;
  input [0:0]S_AXI_awvalid;
  input [0:0]S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output [0:0]S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input [0:0]S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output [0:0]S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output [0:0]S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input [0:0]S_AXI_wvalid;

  wire [31:0]m00_couplers_to_m00_couplers_ARADDR;
  wire [0:0]m00_couplers_to_m00_couplers_ARREADY;
  wire [0:0]m00_couplers_to_m00_couplers_ARVALID;
  wire [31:0]m00_couplers_to_m00_couplers_AWADDR;
  wire [0:0]m00_couplers_to_m00_couplers_AWREADY;
  wire [0:0]m00_couplers_to_m00_couplers_AWVALID;
  wire [0:0]m00_couplers_to_m00_couplers_BREADY;
  wire [1:0]m00_couplers_to_m00_couplers_BRESP;
  wire [0:0]m00_couplers_to_m00_couplers_BVALID;
  wire [31:0]m00_couplers_to_m00_couplers_RDATA;
  wire [0:0]m00_couplers_to_m00_couplers_RREADY;
  wire [1:0]m00_couplers_to_m00_couplers_RRESP;
  wire [0:0]m00_couplers_to_m00_couplers_RVALID;
  wire [31:0]m00_couplers_to_m00_couplers_WDATA;
  wire [0:0]m00_couplers_to_m00_couplers_WREADY;
  wire [3:0]m00_couplers_to_m00_couplers_WSTRB;
  wire [0:0]m00_couplers_to_m00_couplers_WVALID;

  assign M_AXI_araddr[31:0] = m00_couplers_to_m00_couplers_ARADDR;
  assign M_AXI_arvalid[0] = m00_couplers_to_m00_couplers_ARVALID;
  assign M_AXI_awaddr[31:0] = m00_couplers_to_m00_couplers_AWADDR;
  assign M_AXI_awvalid[0] = m00_couplers_to_m00_couplers_AWVALID;
  assign M_AXI_bready[0] = m00_couplers_to_m00_couplers_BREADY;
  assign M_AXI_rready[0] = m00_couplers_to_m00_couplers_RREADY;
  assign M_AXI_wdata[31:0] = m00_couplers_to_m00_couplers_WDATA;
  assign M_AXI_wstrb[3:0] = m00_couplers_to_m00_couplers_WSTRB;
  assign M_AXI_wvalid[0] = m00_couplers_to_m00_couplers_WVALID;
  assign S_AXI_arready[0] = m00_couplers_to_m00_couplers_ARREADY;
  assign S_AXI_awready[0] = m00_couplers_to_m00_couplers_AWREADY;
  assign S_AXI_bresp[1:0] = m00_couplers_to_m00_couplers_BRESP;
  assign S_AXI_bvalid[0] = m00_couplers_to_m00_couplers_BVALID;
  assign S_AXI_rdata[31:0] = m00_couplers_to_m00_couplers_RDATA;
  assign S_AXI_rresp[1:0] = m00_couplers_to_m00_couplers_RRESP;
  assign S_AXI_rvalid[0] = m00_couplers_to_m00_couplers_RVALID;
  assign S_AXI_wready[0] = m00_couplers_to_m00_couplers_WREADY;
  assign m00_couplers_to_m00_couplers_ARADDR = S_AXI_araddr[31:0];
  assign m00_couplers_to_m00_couplers_ARREADY = M_AXI_arready[0];
  assign m00_couplers_to_m00_couplers_ARVALID = S_AXI_arvalid[0];
  assign m00_couplers_to_m00_couplers_AWADDR = S_AXI_awaddr[31:0];
  assign m00_couplers_to_m00_couplers_AWREADY = M_AXI_awready[0];
  assign m00_couplers_to_m00_couplers_AWVALID = S_AXI_awvalid[0];
  assign m00_couplers_to_m00_couplers_BREADY = S_AXI_bready[0];
  assign m00_couplers_to_m00_couplers_BRESP = M_AXI_bresp[1:0];
  assign m00_couplers_to_m00_couplers_BVALID = M_AXI_bvalid[0];
  assign m00_couplers_to_m00_couplers_RDATA = M_AXI_rdata[31:0];
  assign m00_couplers_to_m00_couplers_RREADY = S_AXI_rready[0];
  assign m00_couplers_to_m00_couplers_RRESP = M_AXI_rresp[1:0];
  assign m00_couplers_to_m00_couplers_RVALID = M_AXI_rvalid[0];
  assign m00_couplers_to_m00_couplers_WDATA = S_AXI_wdata[31:0];
  assign m00_couplers_to_m00_couplers_WREADY = M_AXI_wready[0];
  assign m00_couplers_to_m00_couplers_WSTRB = S_AXI_wstrb[3:0];
  assign m00_couplers_to_m00_couplers_WVALID = S_AXI_wvalid[0];
endmodule

module m00_couplers_imp_X7DCT3
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arburst,
    M_AXI_arcache,
    M_AXI_arlen,
    M_AXI_arlock,
    M_AXI_arprot,
    M_AXI_arready,
    M_AXI_arsize,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awburst,
    M_AXI_awcache,
    M_AXI_awlen,
    M_AXI_awlock,
    M_AXI_awprot,
    M_AXI_awready,
    M_AXI_awsize,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rlast,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wlast,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arburst,
    S_AXI_arcache,
    S_AXI_arlen,
    S_AXI_arlock,
    S_AXI_arprot,
    S_AXI_arready,
    S_AXI_arsize,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awburst,
    S_AXI_awcache,
    S_AXI_awlen,
    S_AXI_awlock,
    S_AXI_awprot,
    S_AXI_awready,
    S_AXI_awsize,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rlast,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wlast,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [31:0]M_AXI_araddr;
  output [1:0]M_AXI_arburst;
  output [3:0]M_AXI_arcache;
  output [7:0]M_AXI_arlen;
  output [0:0]M_AXI_arlock;
  output [2:0]M_AXI_arprot;
  input [0:0]M_AXI_arready;
  output [2:0]M_AXI_arsize;
  output [0:0]M_AXI_arvalid;
  output [31:0]M_AXI_awaddr;
  output [1:0]M_AXI_awburst;
  output [3:0]M_AXI_awcache;
  output [7:0]M_AXI_awlen;
  output [0:0]M_AXI_awlock;
  output [2:0]M_AXI_awprot;
  input [0:0]M_AXI_awready;
  output [2:0]M_AXI_awsize;
  output [0:0]M_AXI_awvalid;
  output [0:0]M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input [0:0]M_AXI_bvalid;
  input [127:0]M_AXI_rdata;
  input [0:0]M_AXI_rlast;
  output [0:0]M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input [0:0]M_AXI_rvalid;
  output [127:0]M_AXI_wdata;
  output [0:0]M_AXI_wlast;
  input [0:0]M_AXI_wready;
  output [15:0]M_AXI_wstrb;
  output [0:0]M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [31:0]S_AXI_araddr;
  input [1:0]S_AXI_arburst;
  input [3:0]S_AXI_arcache;
  input [7:0]S_AXI_arlen;
  input [0:0]S_AXI_arlock;
  input [2:0]S_AXI_arprot;
  output [0:0]S_AXI_arready;
  input [2:0]S_AXI_arsize;
  input [0:0]S_AXI_arvalid;
  input [31:0]S_AXI_awaddr;
  input [1:0]S_AXI_awburst;
  input [3:0]S_AXI_awcache;
  input [7:0]S_AXI_awlen;
  input [0:0]S_AXI_awlock;
  input [2:0]S_AXI_awprot;
  output [0:0]S_AXI_awready;
  input [2:0]S_AXI_awsize;
  input [0:0]S_AXI_awvalid;
  input [0:0]S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output [0:0]S_AXI_bvalid;
  output [127:0]S_AXI_rdata;
  output [0:0]S_AXI_rlast;
  input [0:0]S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output [0:0]S_AXI_rvalid;
  input [127:0]S_AXI_wdata;
  input [0:0]S_AXI_wlast;
  output [0:0]S_AXI_wready;
  input [15:0]S_AXI_wstrb;
  input [0:0]S_AXI_wvalid;

  wire [31:0]m00_couplers_to_m00_couplers_ARADDR;
  wire [1:0]m00_couplers_to_m00_couplers_ARBURST;
  wire [3:0]m00_couplers_to_m00_couplers_ARCACHE;
  wire [7:0]m00_couplers_to_m00_couplers_ARLEN;
  wire [0:0]m00_couplers_to_m00_couplers_ARLOCK;
  wire [2:0]m00_couplers_to_m00_couplers_ARPROT;
  wire [0:0]m00_couplers_to_m00_couplers_ARREADY;
  wire [2:0]m00_couplers_to_m00_couplers_ARSIZE;
  wire [0:0]m00_couplers_to_m00_couplers_ARVALID;
  wire [31:0]m00_couplers_to_m00_couplers_AWADDR;
  wire [1:0]m00_couplers_to_m00_couplers_AWBURST;
  wire [3:0]m00_couplers_to_m00_couplers_AWCACHE;
  wire [7:0]m00_couplers_to_m00_couplers_AWLEN;
  wire [0:0]m00_couplers_to_m00_couplers_AWLOCK;
  wire [2:0]m00_couplers_to_m00_couplers_AWPROT;
  wire [0:0]m00_couplers_to_m00_couplers_AWREADY;
  wire [2:0]m00_couplers_to_m00_couplers_AWSIZE;
  wire [0:0]m00_couplers_to_m00_couplers_AWVALID;
  wire [0:0]m00_couplers_to_m00_couplers_BREADY;
  wire [1:0]m00_couplers_to_m00_couplers_BRESP;
  wire [0:0]m00_couplers_to_m00_couplers_BVALID;
  wire [127:0]m00_couplers_to_m00_couplers_RDATA;
  wire [0:0]m00_couplers_to_m00_couplers_RLAST;
  wire [0:0]m00_couplers_to_m00_couplers_RREADY;
  wire [1:0]m00_couplers_to_m00_couplers_RRESP;
  wire [0:0]m00_couplers_to_m00_couplers_RVALID;
  wire [127:0]m00_couplers_to_m00_couplers_WDATA;
  wire [0:0]m00_couplers_to_m00_couplers_WLAST;
  wire [0:0]m00_couplers_to_m00_couplers_WREADY;
  wire [15:0]m00_couplers_to_m00_couplers_WSTRB;
  wire [0:0]m00_couplers_to_m00_couplers_WVALID;

  assign M_AXI_araddr[31:0] = m00_couplers_to_m00_couplers_ARADDR;
  assign M_AXI_arburst[1:0] = m00_couplers_to_m00_couplers_ARBURST;
  assign M_AXI_arcache[3:0] = m00_couplers_to_m00_couplers_ARCACHE;
  assign M_AXI_arlen[7:0] = m00_couplers_to_m00_couplers_ARLEN;
  assign M_AXI_arlock[0] = m00_couplers_to_m00_couplers_ARLOCK;
  assign M_AXI_arprot[2:0] = m00_couplers_to_m00_couplers_ARPROT;
  assign M_AXI_arsize[2:0] = m00_couplers_to_m00_couplers_ARSIZE;
  assign M_AXI_arvalid[0] = m00_couplers_to_m00_couplers_ARVALID;
  assign M_AXI_awaddr[31:0] = m00_couplers_to_m00_couplers_AWADDR;
  assign M_AXI_awburst[1:0] = m00_couplers_to_m00_couplers_AWBURST;
  assign M_AXI_awcache[3:0] = m00_couplers_to_m00_couplers_AWCACHE;
  assign M_AXI_awlen[7:0] = m00_couplers_to_m00_couplers_AWLEN;
  assign M_AXI_awlock[0] = m00_couplers_to_m00_couplers_AWLOCK;
  assign M_AXI_awprot[2:0] = m00_couplers_to_m00_couplers_AWPROT;
  assign M_AXI_awsize[2:0] = m00_couplers_to_m00_couplers_AWSIZE;
  assign M_AXI_awvalid[0] = m00_couplers_to_m00_couplers_AWVALID;
  assign M_AXI_bready[0] = m00_couplers_to_m00_couplers_BREADY;
  assign M_AXI_rready[0] = m00_couplers_to_m00_couplers_RREADY;
  assign M_AXI_wdata[127:0] = m00_couplers_to_m00_couplers_WDATA;
  assign M_AXI_wlast[0] = m00_couplers_to_m00_couplers_WLAST;
  assign M_AXI_wstrb[15:0] = m00_couplers_to_m00_couplers_WSTRB;
  assign M_AXI_wvalid[0] = m00_couplers_to_m00_couplers_WVALID;
  assign S_AXI_arready[0] = m00_couplers_to_m00_couplers_ARREADY;
  assign S_AXI_awready[0] = m00_couplers_to_m00_couplers_AWREADY;
  assign S_AXI_bresp[1:0] = m00_couplers_to_m00_couplers_BRESP;
  assign S_AXI_bvalid[0] = m00_couplers_to_m00_couplers_BVALID;
  assign S_AXI_rdata[127:0] = m00_couplers_to_m00_couplers_RDATA;
  assign S_AXI_rlast[0] = m00_couplers_to_m00_couplers_RLAST;
  assign S_AXI_rresp[1:0] = m00_couplers_to_m00_couplers_RRESP;
  assign S_AXI_rvalid[0] = m00_couplers_to_m00_couplers_RVALID;
  assign S_AXI_wready[0] = m00_couplers_to_m00_couplers_WREADY;
  assign m00_couplers_to_m00_couplers_ARADDR = S_AXI_araddr[31:0];
  assign m00_couplers_to_m00_couplers_ARBURST = S_AXI_arburst[1:0];
  assign m00_couplers_to_m00_couplers_ARCACHE = S_AXI_arcache[3:0];
  assign m00_couplers_to_m00_couplers_ARLEN = S_AXI_arlen[7:0];
  assign m00_couplers_to_m00_couplers_ARLOCK = S_AXI_arlock[0];
  assign m00_couplers_to_m00_couplers_ARPROT = S_AXI_arprot[2:0];
  assign m00_couplers_to_m00_couplers_ARREADY = M_AXI_arready[0];
  assign m00_couplers_to_m00_couplers_ARSIZE = S_AXI_arsize[2:0];
  assign m00_couplers_to_m00_couplers_ARVALID = S_AXI_arvalid[0];
  assign m00_couplers_to_m00_couplers_AWADDR = S_AXI_awaddr[31:0];
  assign m00_couplers_to_m00_couplers_AWBURST = S_AXI_awburst[1:0];
  assign m00_couplers_to_m00_couplers_AWCACHE = S_AXI_awcache[3:0];
  assign m00_couplers_to_m00_couplers_AWLEN = S_AXI_awlen[7:0];
  assign m00_couplers_to_m00_couplers_AWLOCK = S_AXI_awlock[0];
  assign m00_couplers_to_m00_couplers_AWPROT = S_AXI_awprot[2:0];
  assign m00_couplers_to_m00_couplers_AWREADY = M_AXI_awready[0];
  assign m00_couplers_to_m00_couplers_AWSIZE = S_AXI_awsize[2:0];
  assign m00_couplers_to_m00_couplers_AWVALID = S_AXI_awvalid[0];
  assign m00_couplers_to_m00_couplers_BREADY = S_AXI_bready[0];
  assign m00_couplers_to_m00_couplers_BRESP = M_AXI_bresp[1:0];
  assign m00_couplers_to_m00_couplers_BVALID = M_AXI_bvalid[0];
  assign m00_couplers_to_m00_couplers_RDATA = M_AXI_rdata[127:0];
  assign m00_couplers_to_m00_couplers_RLAST = M_AXI_rlast[0];
  assign m00_couplers_to_m00_couplers_RREADY = S_AXI_rready[0];
  assign m00_couplers_to_m00_couplers_RRESP = M_AXI_rresp[1:0];
  assign m00_couplers_to_m00_couplers_RVALID = M_AXI_rvalid[0];
  assign m00_couplers_to_m00_couplers_WDATA = S_AXI_wdata[127:0];
  assign m00_couplers_to_m00_couplers_WLAST = S_AXI_wlast[0];
  assign m00_couplers_to_m00_couplers_WREADY = M_AXI_wready[0];
  assign m00_couplers_to_m00_couplers_WSTRB = S_AXI_wstrb[15:0];
  assign m00_couplers_to_m00_couplers_WVALID = S_AXI_wvalid[0];
endmodule

module m01_couplers_imp_1GC9JNK
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [31:0]M_AXI_araddr;
  input M_AXI_arready;
  output M_AXI_arvalid;
  output [31:0]M_AXI_awaddr;
  input M_AXI_awready;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input M_AXI_wready;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [31:0]S_AXI_araddr;
  output S_AXI_arready;
  input S_AXI_arvalid;
  input [31:0]S_AXI_awaddr;
  output S_AXI_awready;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output S_AXI_wready;
  input S_AXI_wvalid;

  wire [31:0]m01_couplers_to_m01_couplers_ARADDR;
  wire m01_couplers_to_m01_couplers_ARREADY;
  wire m01_couplers_to_m01_couplers_ARVALID;
  wire [31:0]m01_couplers_to_m01_couplers_AWADDR;
  wire m01_couplers_to_m01_couplers_AWREADY;
  wire m01_couplers_to_m01_couplers_AWVALID;
  wire m01_couplers_to_m01_couplers_BREADY;
  wire [1:0]m01_couplers_to_m01_couplers_BRESP;
  wire m01_couplers_to_m01_couplers_BVALID;
  wire [31:0]m01_couplers_to_m01_couplers_RDATA;
  wire m01_couplers_to_m01_couplers_RREADY;
  wire [1:0]m01_couplers_to_m01_couplers_RRESP;
  wire m01_couplers_to_m01_couplers_RVALID;
  wire [31:0]m01_couplers_to_m01_couplers_WDATA;
  wire m01_couplers_to_m01_couplers_WREADY;
  wire m01_couplers_to_m01_couplers_WVALID;

  assign M_AXI_araddr[31:0] = m01_couplers_to_m01_couplers_ARADDR;
  assign M_AXI_arvalid = m01_couplers_to_m01_couplers_ARVALID;
  assign M_AXI_awaddr[31:0] = m01_couplers_to_m01_couplers_AWADDR;
  assign M_AXI_awvalid = m01_couplers_to_m01_couplers_AWVALID;
  assign M_AXI_bready = m01_couplers_to_m01_couplers_BREADY;
  assign M_AXI_rready = m01_couplers_to_m01_couplers_RREADY;
  assign M_AXI_wdata[31:0] = m01_couplers_to_m01_couplers_WDATA;
  assign M_AXI_wvalid = m01_couplers_to_m01_couplers_WVALID;
  assign S_AXI_arready = m01_couplers_to_m01_couplers_ARREADY;
  assign S_AXI_awready = m01_couplers_to_m01_couplers_AWREADY;
  assign S_AXI_bresp[1:0] = m01_couplers_to_m01_couplers_BRESP;
  assign S_AXI_bvalid = m01_couplers_to_m01_couplers_BVALID;
  assign S_AXI_rdata[31:0] = m01_couplers_to_m01_couplers_RDATA;
  assign S_AXI_rresp[1:0] = m01_couplers_to_m01_couplers_RRESP;
  assign S_AXI_rvalid = m01_couplers_to_m01_couplers_RVALID;
  assign S_AXI_wready = m01_couplers_to_m01_couplers_WREADY;
  assign m01_couplers_to_m01_couplers_ARADDR = S_AXI_araddr[31:0];
  assign m01_couplers_to_m01_couplers_ARREADY = M_AXI_arready;
  assign m01_couplers_to_m01_couplers_ARVALID = S_AXI_arvalid;
  assign m01_couplers_to_m01_couplers_AWADDR = S_AXI_awaddr[31:0];
  assign m01_couplers_to_m01_couplers_AWREADY = M_AXI_awready;
  assign m01_couplers_to_m01_couplers_AWVALID = S_AXI_awvalid;
  assign m01_couplers_to_m01_couplers_BREADY = S_AXI_bready;
  assign m01_couplers_to_m01_couplers_BRESP = M_AXI_bresp[1:0];
  assign m01_couplers_to_m01_couplers_BVALID = M_AXI_bvalid;
  assign m01_couplers_to_m01_couplers_RDATA = M_AXI_rdata[31:0];
  assign m01_couplers_to_m01_couplers_RREADY = S_AXI_rready;
  assign m01_couplers_to_m01_couplers_RRESP = M_AXI_rresp[1:0];
  assign m01_couplers_to_m01_couplers_RVALID = M_AXI_rvalid;
  assign m01_couplers_to_m01_couplers_WDATA = S_AXI_wdata[31:0];
  assign m01_couplers_to_m01_couplers_WREADY = M_AXI_wready;
  assign m01_couplers_to_m01_couplers_WVALID = S_AXI_wvalid;
endmodule

module m01_couplers_imp_1OF829Y
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arburst,
    M_AXI_arcache,
    M_AXI_arlen,
    M_AXI_arlock,
    M_AXI_arprot,
    M_AXI_arready,
    M_AXI_arsize,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awburst,
    M_AXI_awcache,
    M_AXI_awlen,
    M_AXI_awlock,
    M_AXI_awprot,
    M_AXI_awready,
    M_AXI_awsize,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rlast,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wlast,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arburst,
    S_AXI_arcache,
    S_AXI_arlen,
    S_AXI_arlock,
    S_AXI_arprot,
    S_AXI_arqos,
    S_AXI_arready,
    S_AXI_arregion,
    S_AXI_arsize,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awburst,
    S_AXI_awcache,
    S_AXI_awlen,
    S_AXI_awlock,
    S_AXI_awprot,
    S_AXI_awqos,
    S_AXI_awready,
    S_AXI_awregion,
    S_AXI_awsize,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rlast,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wlast,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [14:0]M_AXI_araddr;
  output [1:0]M_AXI_arburst;
  output [3:0]M_AXI_arcache;
  output [7:0]M_AXI_arlen;
  output [0:0]M_AXI_arlock;
  output [2:0]M_AXI_arprot;
  input M_AXI_arready;
  output [2:0]M_AXI_arsize;
  output M_AXI_arvalid;
  output [14:0]M_AXI_awaddr;
  output [1:0]M_AXI_awburst;
  output [3:0]M_AXI_awcache;
  output [7:0]M_AXI_awlen;
  output [0:0]M_AXI_awlock;
  output [2:0]M_AXI_awprot;
  input M_AXI_awready;
  output [2:0]M_AXI_awsize;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  input M_AXI_rlast;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  output M_AXI_wlast;
  input M_AXI_wready;
  output [3:0]M_AXI_wstrb;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [31:0]S_AXI_araddr;
  input [1:0]S_AXI_arburst;
  input [3:0]S_AXI_arcache;
  input [7:0]S_AXI_arlen;
  input [0:0]S_AXI_arlock;
  input [2:0]S_AXI_arprot;
  input [3:0]S_AXI_arqos;
  output S_AXI_arready;
  input [3:0]S_AXI_arregion;
  input [2:0]S_AXI_arsize;
  input S_AXI_arvalid;
  input [31:0]S_AXI_awaddr;
  input [1:0]S_AXI_awburst;
  input [3:0]S_AXI_awcache;
  input [7:0]S_AXI_awlen;
  input [0:0]S_AXI_awlock;
  input [2:0]S_AXI_awprot;
  input [3:0]S_AXI_awqos;
  output S_AXI_awready;
  input [3:0]S_AXI_awregion;
  input [2:0]S_AXI_awsize;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [127:0]S_AXI_rdata;
  output S_AXI_rlast;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [127:0]S_AXI_wdata;
  input S_AXI_wlast;
  output S_AXI_wready;
  input [15:0]S_AXI_wstrb;
  input S_AXI_wvalid;

  wire S_ACLK_1;
  wire S_ARESETN_1;
  wire [14:0]auto_ds_to_m01_couplers_ARADDR;
  wire [1:0]auto_ds_to_m01_couplers_ARBURST;
  wire [3:0]auto_ds_to_m01_couplers_ARCACHE;
  wire [7:0]auto_ds_to_m01_couplers_ARLEN;
  wire [0:0]auto_ds_to_m01_couplers_ARLOCK;
  wire [2:0]auto_ds_to_m01_couplers_ARPROT;
  wire auto_ds_to_m01_couplers_ARREADY;
  wire [2:0]auto_ds_to_m01_couplers_ARSIZE;
  wire auto_ds_to_m01_couplers_ARVALID;
  wire [14:0]auto_ds_to_m01_couplers_AWADDR;
  wire [1:0]auto_ds_to_m01_couplers_AWBURST;
  wire [3:0]auto_ds_to_m01_couplers_AWCACHE;
  wire [7:0]auto_ds_to_m01_couplers_AWLEN;
  wire [0:0]auto_ds_to_m01_couplers_AWLOCK;
  wire [2:0]auto_ds_to_m01_couplers_AWPROT;
  wire auto_ds_to_m01_couplers_AWREADY;
  wire [2:0]auto_ds_to_m01_couplers_AWSIZE;
  wire auto_ds_to_m01_couplers_AWVALID;
  wire auto_ds_to_m01_couplers_BREADY;
  wire [1:0]auto_ds_to_m01_couplers_BRESP;
  wire auto_ds_to_m01_couplers_BVALID;
  wire [31:0]auto_ds_to_m01_couplers_RDATA;
  wire auto_ds_to_m01_couplers_RLAST;
  wire auto_ds_to_m01_couplers_RREADY;
  wire [1:0]auto_ds_to_m01_couplers_RRESP;
  wire auto_ds_to_m01_couplers_RVALID;
  wire [31:0]auto_ds_to_m01_couplers_WDATA;
  wire auto_ds_to_m01_couplers_WLAST;
  wire auto_ds_to_m01_couplers_WREADY;
  wire [3:0]auto_ds_to_m01_couplers_WSTRB;
  wire auto_ds_to_m01_couplers_WVALID;
  wire [31:0]m01_couplers_to_m01_data_fifo_ARADDR;
  wire [1:0]m01_couplers_to_m01_data_fifo_ARBURST;
  wire [3:0]m01_couplers_to_m01_data_fifo_ARCACHE;
  wire [7:0]m01_couplers_to_m01_data_fifo_ARLEN;
  wire [0:0]m01_couplers_to_m01_data_fifo_ARLOCK;
  wire [2:0]m01_couplers_to_m01_data_fifo_ARPROT;
  wire [3:0]m01_couplers_to_m01_data_fifo_ARQOS;
  wire m01_couplers_to_m01_data_fifo_ARREADY;
  wire [3:0]m01_couplers_to_m01_data_fifo_ARREGION;
  wire [2:0]m01_couplers_to_m01_data_fifo_ARSIZE;
  wire m01_couplers_to_m01_data_fifo_ARVALID;
  wire [31:0]m01_couplers_to_m01_data_fifo_AWADDR;
  wire [1:0]m01_couplers_to_m01_data_fifo_AWBURST;
  wire [3:0]m01_couplers_to_m01_data_fifo_AWCACHE;
  wire [7:0]m01_couplers_to_m01_data_fifo_AWLEN;
  wire [0:0]m01_couplers_to_m01_data_fifo_AWLOCK;
  wire [2:0]m01_couplers_to_m01_data_fifo_AWPROT;
  wire [3:0]m01_couplers_to_m01_data_fifo_AWQOS;
  wire m01_couplers_to_m01_data_fifo_AWREADY;
  wire [3:0]m01_couplers_to_m01_data_fifo_AWREGION;
  wire [2:0]m01_couplers_to_m01_data_fifo_AWSIZE;
  wire m01_couplers_to_m01_data_fifo_AWVALID;
  wire m01_couplers_to_m01_data_fifo_BREADY;
  wire [1:0]m01_couplers_to_m01_data_fifo_BRESP;
  wire m01_couplers_to_m01_data_fifo_BVALID;
  wire [127:0]m01_couplers_to_m01_data_fifo_RDATA;
  wire m01_couplers_to_m01_data_fifo_RLAST;
  wire m01_couplers_to_m01_data_fifo_RREADY;
  wire [1:0]m01_couplers_to_m01_data_fifo_RRESP;
  wire m01_couplers_to_m01_data_fifo_RVALID;
  wire [127:0]m01_couplers_to_m01_data_fifo_WDATA;
  wire m01_couplers_to_m01_data_fifo_WLAST;
  wire m01_couplers_to_m01_data_fifo_WREADY;
  wire [15:0]m01_couplers_to_m01_data_fifo_WSTRB;
  wire m01_couplers_to_m01_data_fifo_WVALID;
  wire [14:0]m01_data_fifo_to_auto_ds_ARADDR;
  wire [1:0]m01_data_fifo_to_auto_ds_ARBURST;
  wire [3:0]m01_data_fifo_to_auto_ds_ARCACHE;
  wire [7:0]m01_data_fifo_to_auto_ds_ARLEN;
  wire [0:0]m01_data_fifo_to_auto_ds_ARLOCK;
  wire [2:0]m01_data_fifo_to_auto_ds_ARPROT;
  wire [3:0]m01_data_fifo_to_auto_ds_ARQOS;
  wire m01_data_fifo_to_auto_ds_ARREADY;
  wire [3:0]m01_data_fifo_to_auto_ds_ARREGION;
  wire [2:0]m01_data_fifo_to_auto_ds_ARSIZE;
  wire m01_data_fifo_to_auto_ds_ARVALID;
  wire [14:0]m01_data_fifo_to_auto_ds_AWADDR;
  wire [1:0]m01_data_fifo_to_auto_ds_AWBURST;
  wire [3:0]m01_data_fifo_to_auto_ds_AWCACHE;
  wire [7:0]m01_data_fifo_to_auto_ds_AWLEN;
  wire [0:0]m01_data_fifo_to_auto_ds_AWLOCK;
  wire [2:0]m01_data_fifo_to_auto_ds_AWPROT;
  wire [3:0]m01_data_fifo_to_auto_ds_AWQOS;
  wire m01_data_fifo_to_auto_ds_AWREADY;
  wire [3:0]m01_data_fifo_to_auto_ds_AWREGION;
  wire [2:0]m01_data_fifo_to_auto_ds_AWSIZE;
  wire m01_data_fifo_to_auto_ds_AWVALID;
  wire m01_data_fifo_to_auto_ds_BREADY;
  wire [1:0]m01_data_fifo_to_auto_ds_BRESP;
  wire m01_data_fifo_to_auto_ds_BVALID;
  wire [127:0]m01_data_fifo_to_auto_ds_RDATA;
  wire m01_data_fifo_to_auto_ds_RLAST;
  wire m01_data_fifo_to_auto_ds_RREADY;
  wire [1:0]m01_data_fifo_to_auto_ds_RRESP;
  wire m01_data_fifo_to_auto_ds_RVALID;
  wire [127:0]m01_data_fifo_to_auto_ds_WDATA;
  wire m01_data_fifo_to_auto_ds_WLAST;
  wire m01_data_fifo_to_auto_ds_WREADY;
  wire [15:0]m01_data_fifo_to_auto_ds_WSTRB;
  wire m01_data_fifo_to_auto_ds_WVALID;

  assign M_AXI_araddr[14:0] = auto_ds_to_m01_couplers_ARADDR;
  assign M_AXI_arburst[1:0] = auto_ds_to_m01_couplers_ARBURST;
  assign M_AXI_arcache[3:0] = auto_ds_to_m01_couplers_ARCACHE;
  assign M_AXI_arlen[7:0] = auto_ds_to_m01_couplers_ARLEN;
  assign M_AXI_arlock[0] = auto_ds_to_m01_couplers_ARLOCK;
  assign M_AXI_arprot[2:0] = auto_ds_to_m01_couplers_ARPROT;
  assign M_AXI_arsize[2:0] = auto_ds_to_m01_couplers_ARSIZE;
  assign M_AXI_arvalid = auto_ds_to_m01_couplers_ARVALID;
  assign M_AXI_awaddr[14:0] = auto_ds_to_m01_couplers_AWADDR;
  assign M_AXI_awburst[1:0] = auto_ds_to_m01_couplers_AWBURST;
  assign M_AXI_awcache[3:0] = auto_ds_to_m01_couplers_AWCACHE;
  assign M_AXI_awlen[7:0] = auto_ds_to_m01_couplers_AWLEN;
  assign M_AXI_awlock[0] = auto_ds_to_m01_couplers_AWLOCK;
  assign M_AXI_awprot[2:0] = auto_ds_to_m01_couplers_AWPROT;
  assign M_AXI_awsize[2:0] = auto_ds_to_m01_couplers_AWSIZE;
  assign M_AXI_awvalid = auto_ds_to_m01_couplers_AWVALID;
  assign M_AXI_bready = auto_ds_to_m01_couplers_BREADY;
  assign M_AXI_rready = auto_ds_to_m01_couplers_RREADY;
  assign M_AXI_wdata[31:0] = auto_ds_to_m01_couplers_WDATA;
  assign M_AXI_wlast = auto_ds_to_m01_couplers_WLAST;
  assign M_AXI_wstrb[3:0] = auto_ds_to_m01_couplers_WSTRB;
  assign M_AXI_wvalid = auto_ds_to_m01_couplers_WVALID;
  assign S_ACLK_1 = S_ACLK;
  assign S_ARESETN_1 = S_ARESETN;
  assign S_AXI_arready = m01_couplers_to_m01_data_fifo_ARREADY;
  assign S_AXI_awready = m01_couplers_to_m01_data_fifo_AWREADY;
  assign S_AXI_bresp[1:0] = m01_couplers_to_m01_data_fifo_BRESP;
  assign S_AXI_bvalid = m01_couplers_to_m01_data_fifo_BVALID;
  assign S_AXI_rdata[127:0] = m01_couplers_to_m01_data_fifo_RDATA;
  assign S_AXI_rlast = m01_couplers_to_m01_data_fifo_RLAST;
  assign S_AXI_rresp[1:0] = m01_couplers_to_m01_data_fifo_RRESP;
  assign S_AXI_rvalid = m01_couplers_to_m01_data_fifo_RVALID;
  assign S_AXI_wready = m01_couplers_to_m01_data_fifo_WREADY;
  assign auto_ds_to_m01_couplers_ARREADY = M_AXI_arready;
  assign auto_ds_to_m01_couplers_AWREADY = M_AXI_awready;
  assign auto_ds_to_m01_couplers_BRESP = M_AXI_bresp[1:0];
  assign auto_ds_to_m01_couplers_BVALID = M_AXI_bvalid;
  assign auto_ds_to_m01_couplers_RDATA = M_AXI_rdata[31:0];
  assign auto_ds_to_m01_couplers_RLAST = M_AXI_rlast;
  assign auto_ds_to_m01_couplers_RRESP = M_AXI_rresp[1:0];
  assign auto_ds_to_m01_couplers_RVALID = M_AXI_rvalid;
  assign auto_ds_to_m01_couplers_WREADY = M_AXI_wready;
  assign m01_couplers_to_m01_data_fifo_ARADDR = S_AXI_araddr[31:0];
  assign m01_couplers_to_m01_data_fifo_ARBURST = S_AXI_arburst[1:0];
  assign m01_couplers_to_m01_data_fifo_ARCACHE = S_AXI_arcache[3:0];
  assign m01_couplers_to_m01_data_fifo_ARLEN = S_AXI_arlen[7:0];
  assign m01_couplers_to_m01_data_fifo_ARLOCK = S_AXI_arlock[0];
  assign m01_couplers_to_m01_data_fifo_ARPROT = S_AXI_arprot[2:0];
  assign m01_couplers_to_m01_data_fifo_ARQOS = S_AXI_arqos[3:0];
  assign m01_couplers_to_m01_data_fifo_ARREGION = S_AXI_arregion[3:0];
  assign m01_couplers_to_m01_data_fifo_ARSIZE = S_AXI_arsize[2:0];
  assign m01_couplers_to_m01_data_fifo_ARVALID = S_AXI_arvalid;
  assign m01_couplers_to_m01_data_fifo_AWADDR = S_AXI_awaddr[31:0];
  assign m01_couplers_to_m01_data_fifo_AWBURST = S_AXI_awburst[1:0];
  assign m01_couplers_to_m01_data_fifo_AWCACHE = S_AXI_awcache[3:0];
  assign m01_couplers_to_m01_data_fifo_AWLEN = S_AXI_awlen[7:0];
  assign m01_couplers_to_m01_data_fifo_AWLOCK = S_AXI_awlock[0];
  assign m01_couplers_to_m01_data_fifo_AWPROT = S_AXI_awprot[2:0];
  assign m01_couplers_to_m01_data_fifo_AWQOS = S_AXI_awqos[3:0];
  assign m01_couplers_to_m01_data_fifo_AWREGION = S_AXI_awregion[3:0];
  assign m01_couplers_to_m01_data_fifo_AWSIZE = S_AXI_awsize[2:0];
  assign m01_couplers_to_m01_data_fifo_AWVALID = S_AXI_awvalid;
  assign m01_couplers_to_m01_data_fifo_BREADY = S_AXI_bready;
  assign m01_couplers_to_m01_data_fifo_RREADY = S_AXI_rready;
  assign m01_couplers_to_m01_data_fifo_WDATA = S_AXI_wdata[127:0];
  assign m01_couplers_to_m01_data_fifo_WLAST = S_AXI_wlast;
  assign m01_couplers_to_m01_data_fifo_WSTRB = S_AXI_wstrb[15:0];
  assign m01_couplers_to_m01_data_fifo_WVALID = S_AXI_wvalid;
  system_auto_ds_0 auto_ds
       (.m_axi_araddr(auto_ds_to_m01_couplers_ARADDR),
        .m_axi_arburst(auto_ds_to_m01_couplers_ARBURST),
        .m_axi_arcache(auto_ds_to_m01_couplers_ARCACHE),
        .m_axi_arlen(auto_ds_to_m01_couplers_ARLEN),
        .m_axi_arlock(auto_ds_to_m01_couplers_ARLOCK),
        .m_axi_arprot(auto_ds_to_m01_couplers_ARPROT),
        .m_axi_arready(auto_ds_to_m01_couplers_ARREADY),
        .m_axi_arsize(auto_ds_to_m01_couplers_ARSIZE),
        .m_axi_arvalid(auto_ds_to_m01_couplers_ARVALID),
        .m_axi_awaddr(auto_ds_to_m01_couplers_AWADDR),
        .m_axi_awburst(auto_ds_to_m01_couplers_AWBURST),
        .m_axi_awcache(auto_ds_to_m01_couplers_AWCACHE),
        .m_axi_awlen(auto_ds_to_m01_couplers_AWLEN),
        .m_axi_awlock(auto_ds_to_m01_couplers_AWLOCK),
        .m_axi_awprot(auto_ds_to_m01_couplers_AWPROT),
        .m_axi_awready(auto_ds_to_m01_couplers_AWREADY),
        .m_axi_awsize(auto_ds_to_m01_couplers_AWSIZE),
        .m_axi_awvalid(auto_ds_to_m01_couplers_AWVALID),
        .m_axi_bready(auto_ds_to_m01_couplers_BREADY),
        .m_axi_bresp(auto_ds_to_m01_couplers_BRESP),
        .m_axi_bvalid(auto_ds_to_m01_couplers_BVALID),
        .m_axi_rdata(auto_ds_to_m01_couplers_RDATA),
        .m_axi_rlast(auto_ds_to_m01_couplers_RLAST),
        .m_axi_rready(auto_ds_to_m01_couplers_RREADY),
        .m_axi_rresp(auto_ds_to_m01_couplers_RRESP),
        .m_axi_rvalid(auto_ds_to_m01_couplers_RVALID),
        .m_axi_wdata(auto_ds_to_m01_couplers_WDATA),
        .m_axi_wlast(auto_ds_to_m01_couplers_WLAST),
        .m_axi_wready(auto_ds_to_m01_couplers_WREADY),
        .m_axi_wstrb(auto_ds_to_m01_couplers_WSTRB),
        .m_axi_wvalid(auto_ds_to_m01_couplers_WVALID),
        .s_axi_aclk(S_ACLK_1),
        .s_axi_araddr(m01_data_fifo_to_auto_ds_ARADDR),
        .s_axi_arburst(m01_data_fifo_to_auto_ds_ARBURST),
        .s_axi_arcache(m01_data_fifo_to_auto_ds_ARCACHE),
        .s_axi_aresetn(S_ARESETN_1),
        .s_axi_arlen(m01_data_fifo_to_auto_ds_ARLEN),
        .s_axi_arlock(m01_data_fifo_to_auto_ds_ARLOCK),
        .s_axi_arprot(m01_data_fifo_to_auto_ds_ARPROT),
        .s_axi_arqos(m01_data_fifo_to_auto_ds_ARQOS),
        .s_axi_arready(m01_data_fifo_to_auto_ds_ARREADY),
        .s_axi_arregion(m01_data_fifo_to_auto_ds_ARREGION),
        .s_axi_arsize(m01_data_fifo_to_auto_ds_ARSIZE),
        .s_axi_arvalid(m01_data_fifo_to_auto_ds_ARVALID),
        .s_axi_awaddr(m01_data_fifo_to_auto_ds_AWADDR),
        .s_axi_awburst(m01_data_fifo_to_auto_ds_AWBURST),
        .s_axi_awcache(m01_data_fifo_to_auto_ds_AWCACHE),
        .s_axi_awlen(m01_data_fifo_to_auto_ds_AWLEN),
        .s_axi_awlock(m01_data_fifo_to_auto_ds_AWLOCK),
        .s_axi_awprot(m01_data_fifo_to_auto_ds_AWPROT),
        .s_axi_awqos(m01_data_fifo_to_auto_ds_AWQOS),
        .s_axi_awready(m01_data_fifo_to_auto_ds_AWREADY),
        .s_axi_awregion(m01_data_fifo_to_auto_ds_AWREGION),
        .s_axi_awsize(m01_data_fifo_to_auto_ds_AWSIZE),
        .s_axi_awvalid(m01_data_fifo_to_auto_ds_AWVALID),
        .s_axi_bready(m01_data_fifo_to_auto_ds_BREADY),
        .s_axi_bresp(m01_data_fifo_to_auto_ds_BRESP),
        .s_axi_bvalid(m01_data_fifo_to_auto_ds_BVALID),
        .s_axi_rdata(m01_data_fifo_to_auto_ds_RDATA),
        .s_axi_rlast(m01_data_fifo_to_auto_ds_RLAST),
        .s_axi_rready(m01_data_fifo_to_auto_ds_RREADY),
        .s_axi_rresp(m01_data_fifo_to_auto_ds_RRESP),
        .s_axi_rvalid(m01_data_fifo_to_auto_ds_RVALID),
        .s_axi_wdata(m01_data_fifo_to_auto_ds_WDATA),
        .s_axi_wlast(m01_data_fifo_to_auto_ds_WLAST),
        .s_axi_wready(m01_data_fifo_to_auto_ds_WREADY),
        .s_axi_wstrb(m01_data_fifo_to_auto_ds_WSTRB),
        .s_axi_wvalid(m01_data_fifo_to_auto_ds_WVALID));
  system_m01_data_fifo_0 m01_data_fifo
       (.aclk(S_ACLK_1),
        .aresetn(S_ARESETN_1),
        .m_axi_araddr(m01_data_fifo_to_auto_ds_ARADDR),
        .m_axi_arburst(m01_data_fifo_to_auto_ds_ARBURST),
        .m_axi_arcache(m01_data_fifo_to_auto_ds_ARCACHE),
        .m_axi_arlen(m01_data_fifo_to_auto_ds_ARLEN),
        .m_axi_arlock(m01_data_fifo_to_auto_ds_ARLOCK),
        .m_axi_arprot(m01_data_fifo_to_auto_ds_ARPROT),
        .m_axi_arqos(m01_data_fifo_to_auto_ds_ARQOS),
        .m_axi_arready(m01_data_fifo_to_auto_ds_ARREADY),
        .m_axi_arregion(m01_data_fifo_to_auto_ds_ARREGION),
        .m_axi_arsize(m01_data_fifo_to_auto_ds_ARSIZE),
        .m_axi_arvalid(m01_data_fifo_to_auto_ds_ARVALID),
        .m_axi_awaddr(m01_data_fifo_to_auto_ds_AWADDR),
        .m_axi_awburst(m01_data_fifo_to_auto_ds_AWBURST),
        .m_axi_awcache(m01_data_fifo_to_auto_ds_AWCACHE),
        .m_axi_awlen(m01_data_fifo_to_auto_ds_AWLEN),
        .m_axi_awlock(m01_data_fifo_to_auto_ds_AWLOCK),
        .m_axi_awprot(m01_data_fifo_to_auto_ds_AWPROT),
        .m_axi_awqos(m01_data_fifo_to_auto_ds_AWQOS),
        .m_axi_awready(m01_data_fifo_to_auto_ds_AWREADY),
        .m_axi_awregion(m01_data_fifo_to_auto_ds_AWREGION),
        .m_axi_awsize(m01_data_fifo_to_auto_ds_AWSIZE),
        .m_axi_awvalid(m01_data_fifo_to_auto_ds_AWVALID),
        .m_axi_bready(m01_data_fifo_to_auto_ds_BREADY),
        .m_axi_bresp(m01_data_fifo_to_auto_ds_BRESP),
        .m_axi_bvalid(m01_data_fifo_to_auto_ds_BVALID),
        .m_axi_rdata(m01_data_fifo_to_auto_ds_RDATA),
        .m_axi_rlast(m01_data_fifo_to_auto_ds_RLAST),
        .m_axi_rready(m01_data_fifo_to_auto_ds_RREADY),
        .m_axi_rresp(m01_data_fifo_to_auto_ds_RRESP),
        .m_axi_rvalid(m01_data_fifo_to_auto_ds_RVALID),
        .m_axi_wdata(m01_data_fifo_to_auto_ds_WDATA),
        .m_axi_wlast(m01_data_fifo_to_auto_ds_WLAST),
        .m_axi_wready(m01_data_fifo_to_auto_ds_WREADY),
        .m_axi_wstrb(m01_data_fifo_to_auto_ds_WSTRB),
        .m_axi_wvalid(m01_data_fifo_to_auto_ds_WVALID),
        .s_axi_araddr(m01_couplers_to_m01_data_fifo_ARADDR[14:0]),
        .s_axi_arburst(m01_couplers_to_m01_data_fifo_ARBURST),
        .s_axi_arcache(m01_couplers_to_m01_data_fifo_ARCACHE),
        .s_axi_arlen(m01_couplers_to_m01_data_fifo_ARLEN),
        .s_axi_arlock(m01_couplers_to_m01_data_fifo_ARLOCK),
        .s_axi_arprot(m01_couplers_to_m01_data_fifo_ARPROT),
        .s_axi_arqos(m01_couplers_to_m01_data_fifo_ARQOS),
        .s_axi_arready(m01_couplers_to_m01_data_fifo_ARREADY),
        .s_axi_arregion(m01_couplers_to_m01_data_fifo_ARREGION),
        .s_axi_arsize(m01_couplers_to_m01_data_fifo_ARSIZE),
        .s_axi_arvalid(m01_couplers_to_m01_data_fifo_ARVALID),
        .s_axi_awaddr(m01_couplers_to_m01_data_fifo_AWADDR[14:0]),
        .s_axi_awburst(m01_couplers_to_m01_data_fifo_AWBURST),
        .s_axi_awcache(m01_couplers_to_m01_data_fifo_AWCACHE),
        .s_axi_awlen(m01_couplers_to_m01_data_fifo_AWLEN),
        .s_axi_awlock(m01_couplers_to_m01_data_fifo_AWLOCK),
        .s_axi_awprot(m01_couplers_to_m01_data_fifo_AWPROT),
        .s_axi_awqos(m01_couplers_to_m01_data_fifo_AWQOS),
        .s_axi_awready(m01_couplers_to_m01_data_fifo_AWREADY),
        .s_axi_awregion(m01_couplers_to_m01_data_fifo_AWREGION),
        .s_axi_awsize(m01_couplers_to_m01_data_fifo_AWSIZE),
        .s_axi_awvalid(m01_couplers_to_m01_data_fifo_AWVALID),
        .s_axi_bready(m01_couplers_to_m01_data_fifo_BREADY),
        .s_axi_bresp(m01_couplers_to_m01_data_fifo_BRESP),
        .s_axi_bvalid(m01_couplers_to_m01_data_fifo_BVALID),
        .s_axi_rdata(m01_couplers_to_m01_data_fifo_RDATA),
        .s_axi_rlast(m01_couplers_to_m01_data_fifo_RLAST),
        .s_axi_rready(m01_couplers_to_m01_data_fifo_RREADY),
        .s_axi_rresp(m01_couplers_to_m01_data_fifo_RRESP),
        .s_axi_rvalid(m01_couplers_to_m01_data_fifo_RVALID),
        .s_axi_wdata(m01_couplers_to_m01_data_fifo_WDATA),
        .s_axi_wlast(m01_couplers_to_m01_data_fifo_WLAST),
        .s_axi_wready(m01_couplers_to_m01_data_fifo_WREADY),
        .s_axi_wstrb(m01_couplers_to_m01_data_fifo_WSTRB),
        .s_axi_wvalid(m01_couplers_to_m01_data_fifo_WVALID));
endmodule

module m02_couplers_imp_15GHWKY
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [31:0]M_AXI_araddr;
  input M_AXI_arready;
  output M_AXI_arvalid;
  output [31:0]M_AXI_awaddr;
  input M_AXI_awready;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input M_AXI_wready;
  output [3:0]M_AXI_wstrb;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [31:0]S_AXI_araddr;
  output S_AXI_arready;
  input S_AXI_arvalid;
  input [31:0]S_AXI_awaddr;
  output S_AXI_awready;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input S_AXI_wvalid;

  wire [31:0]m02_couplers_to_m02_couplers_ARADDR;
  wire m02_couplers_to_m02_couplers_ARREADY;
  wire m02_couplers_to_m02_couplers_ARVALID;
  wire [31:0]m02_couplers_to_m02_couplers_AWADDR;
  wire m02_couplers_to_m02_couplers_AWREADY;
  wire m02_couplers_to_m02_couplers_AWVALID;
  wire m02_couplers_to_m02_couplers_BREADY;
  wire [1:0]m02_couplers_to_m02_couplers_BRESP;
  wire m02_couplers_to_m02_couplers_BVALID;
  wire [31:0]m02_couplers_to_m02_couplers_RDATA;
  wire m02_couplers_to_m02_couplers_RREADY;
  wire [1:0]m02_couplers_to_m02_couplers_RRESP;
  wire m02_couplers_to_m02_couplers_RVALID;
  wire [31:0]m02_couplers_to_m02_couplers_WDATA;
  wire m02_couplers_to_m02_couplers_WREADY;
  wire [3:0]m02_couplers_to_m02_couplers_WSTRB;
  wire m02_couplers_to_m02_couplers_WVALID;

  assign M_AXI_araddr[31:0] = m02_couplers_to_m02_couplers_ARADDR;
  assign M_AXI_arvalid = m02_couplers_to_m02_couplers_ARVALID;
  assign M_AXI_awaddr[31:0] = m02_couplers_to_m02_couplers_AWADDR;
  assign M_AXI_awvalid = m02_couplers_to_m02_couplers_AWVALID;
  assign M_AXI_bready = m02_couplers_to_m02_couplers_BREADY;
  assign M_AXI_rready = m02_couplers_to_m02_couplers_RREADY;
  assign M_AXI_wdata[31:0] = m02_couplers_to_m02_couplers_WDATA;
  assign M_AXI_wstrb[3:0] = m02_couplers_to_m02_couplers_WSTRB;
  assign M_AXI_wvalid = m02_couplers_to_m02_couplers_WVALID;
  assign S_AXI_arready = m02_couplers_to_m02_couplers_ARREADY;
  assign S_AXI_awready = m02_couplers_to_m02_couplers_AWREADY;
  assign S_AXI_bresp[1:0] = m02_couplers_to_m02_couplers_BRESP;
  assign S_AXI_bvalid = m02_couplers_to_m02_couplers_BVALID;
  assign S_AXI_rdata[31:0] = m02_couplers_to_m02_couplers_RDATA;
  assign S_AXI_rresp[1:0] = m02_couplers_to_m02_couplers_RRESP;
  assign S_AXI_rvalid = m02_couplers_to_m02_couplers_RVALID;
  assign S_AXI_wready = m02_couplers_to_m02_couplers_WREADY;
  assign m02_couplers_to_m02_couplers_ARADDR = S_AXI_araddr[31:0];
  assign m02_couplers_to_m02_couplers_ARREADY = M_AXI_arready;
  assign m02_couplers_to_m02_couplers_ARVALID = S_AXI_arvalid;
  assign m02_couplers_to_m02_couplers_AWADDR = S_AXI_awaddr[31:0];
  assign m02_couplers_to_m02_couplers_AWREADY = M_AXI_awready;
  assign m02_couplers_to_m02_couplers_AWVALID = S_AXI_awvalid;
  assign m02_couplers_to_m02_couplers_BREADY = S_AXI_bready;
  assign m02_couplers_to_m02_couplers_BRESP = M_AXI_bresp[1:0];
  assign m02_couplers_to_m02_couplers_BVALID = M_AXI_bvalid;
  assign m02_couplers_to_m02_couplers_RDATA = M_AXI_rdata[31:0];
  assign m02_couplers_to_m02_couplers_RREADY = S_AXI_rready;
  assign m02_couplers_to_m02_couplers_RRESP = M_AXI_rresp[1:0];
  assign m02_couplers_to_m02_couplers_RVALID = M_AXI_rvalid;
  assign m02_couplers_to_m02_couplers_WDATA = S_AXI_wdata[31:0];
  assign m02_couplers_to_m02_couplers_WREADY = M_AXI_wready;
  assign m02_couplers_to_m02_couplers_WSTRB = S_AXI_wstrb[3:0];
  assign m02_couplers_to_m02_couplers_WVALID = S_AXI_wvalid;
endmodule

module m02_couplers_imp_1ULRMNO
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arburst,
    M_AXI_arcache,
    M_AXI_arlen,
    M_AXI_arlock,
    M_AXI_arprot,
    M_AXI_arready,
    M_AXI_arsize,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awburst,
    M_AXI_awcache,
    M_AXI_awlen,
    M_AXI_awlock,
    M_AXI_awprot,
    M_AXI_awready,
    M_AXI_awsize,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rlast,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wlast,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arburst,
    S_AXI_arcache,
    S_AXI_arlen,
    S_AXI_arlock,
    S_AXI_arprot,
    S_AXI_arqos,
    S_AXI_arready,
    S_AXI_arregion,
    S_AXI_arsize,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awburst,
    S_AXI_awcache,
    S_AXI_awlen,
    S_AXI_awlock,
    S_AXI_awprot,
    S_AXI_awqos,
    S_AXI_awready,
    S_AXI_awregion,
    S_AXI_awsize,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rlast,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wlast,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [14:0]M_AXI_araddr;
  output [1:0]M_AXI_arburst;
  output [3:0]M_AXI_arcache;
  output [7:0]M_AXI_arlen;
  output [0:0]M_AXI_arlock;
  output [2:0]M_AXI_arprot;
  input M_AXI_arready;
  output [2:0]M_AXI_arsize;
  output M_AXI_arvalid;
  output [14:0]M_AXI_awaddr;
  output [1:0]M_AXI_awburst;
  output [3:0]M_AXI_awcache;
  output [7:0]M_AXI_awlen;
  output [0:0]M_AXI_awlock;
  output [2:0]M_AXI_awprot;
  input M_AXI_awready;
  output [2:0]M_AXI_awsize;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  input M_AXI_rlast;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  output M_AXI_wlast;
  input M_AXI_wready;
  output [3:0]M_AXI_wstrb;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [31:0]S_AXI_araddr;
  input [1:0]S_AXI_arburst;
  input [3:0]S_AXI_arcache;
  input [7:0]S_AXI_arlen;
  input [0:0]S_AXI_arlock;
  input [2:0]S_AXI_arprot;
  input [3:0]S_AXI_arqos;
  output S_AXI_arready;
  input [3:0]S_AXI_arregion;
  input [2:0]S_AXI_arsize;
  input S_AXI_arvalid;
  input [31:0]S_AXI_awaddr;
  input [1:0]S_AXI_awburst;
  input [3:0]S_AXI_awcache;
  input [7:0]S_AXI_awlen;
  input [0:0]S_AXI_awlock;
  input [2:0]S_AXI_awprot;
  input [3:0]S_AXI_awqos;
  output S_AXI_awready;
  input [3:0]S_AXI_awregion;
  input [2:0]S_AXI_awsize;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [127:0]S_AXI_rdata;
  output S_AXI_rlast;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [127:0]S_AXI_wdata;
  input S_AXI_wlast;
  output S_AXI_wready;
  input [15:0]S_AXI_wstrb;
  input S_AXI_wvalid;

  wire S_ACLK_1;
  wire S_ARESETN_1;
  wire [14:0]auto_ds_to_m02_couplers_ARADDR;
  wire [1:0]auto_ds_to_m02_couplers_ARBURST;
  wire [3:0]auto_ds_to_m02_couplers_ARCACHE;
  wire [7:0]auto_ds_to_m02_couplers_ARLEN;
  wire [0:0]auto_ds_to_m02_couplers_ARLOCK;
  wire [2:0]auto_ds_to_m02_couplers_ARPROT;
  wire auto_ds_to_m02_couplers_ARREADY;
  wire [2:0]auto_ds_to_m02_couplers_ARSIZE;
  wire auto_ds_to_m02_couplers_ARVALID;
  wire [14:0]auto_ds_to_m02_couplers_AWADDR;
  wire [1:0]auto_ds_to_m02_couplers_AWBURST;
  wire [3:0]auto_ds_to_m02_couplers_AWCACHE;
  wire [7:0]auto_ds_to_m02_couplers_AWLEN;
  wire [0:0]auto_ds_to_m02_couplers_AWLOCK;
  wire [2:0]auto_ds_to_m02_couplers_AWPROT;
  wire auto_ds_to_m02_couplers_AWREADY;
  wire [2:0]auto_ds_to_m02_couplers_AWSIZE;
  wire auto_ds_to_m02_couplers_AWVALID;
  wire auto_ds_to_m02_couplers_BREADY;
  wire [1:0]auto_ds_to_m02_couplers_BRESP;
  wire auto_ds_to_m02_couplers_BVALID;
  wire [31:0]auto_ds_to_m02_couplers_RDATA;
  wire auto_ds_to_m02_couplers_RLAST;
  wire auto_ds_to_m02_couplers_RREADY;
  wire [1:0]auto_ds_to_m02_couplers_RRESP;
  wire auto_ds_to_m02_couplers_RVALID;
  wire [31:0]auto_ds_to_m02_couplers_WDATA;
  wire auto_ds_to_m02_couplers_WLAST;
  wire auto_ds_to_m02_couplers_WREADY;
  wire [3:0]auto_ds_to_m02_couplers_WSTRB;
  wire auto_ds_to_m02_couplers_WVALID;
  wire [31:0]m02_couplers_to_m02_data_fifo_ARADDR;
  wire [1:0]m02_couplers_to_m02_data_fifo_ARBURST;
  wire [3:0]m02_couplers_to_m02_data_fifo_ARCACHE;
  wire [7:0]m02_couplers_to_m02_data_fifo_ARLEN;
  wire [0:0]m02_couplers_to_m02_data_fifo_ARLOCK;
  wire [2:0]m02_couplers_to_m02_data_fifo_ARPROT;
  wire [3:0]m02_couplers_to_m02_data_fifo_ARQOS;
  wire m02_couplers_to_m02_data_fifo_ARREADY;
  wire [3:0]m02_couplers_to_m02_data_fifo_ARREGION;
  wire [2:0]m02_couplers_to_m02_data_fifo_ARSIZE;
  wire m02_couplers_to_m02_data_fifo_ARVALID;
  wire [31:0]m02_couplers_to_m02_data_fifo_AWADDR;
  wire [1:0]m02_couplers_to_m02_data_fifo_AWBURST;
  wire [3:0]m02_couplers_to_m02_data_fifo_AWCACHE;
  wire [7:0]m02_couplers_to_m02_data_fifo_AWLEN;
  wire [0:0]m02_couplers_to_m02_data_fifo_AWLOCK;
  wire [2:0]m02_couplers_to_m02_data_fifo_AWPROT;
  wire [3:0]m02_couplers_to_m02_data_fifo_AWQOS;
  wire m02_couplers_to_m02_data_fifo_AWREADY;
  wire [3:0]m02_couplers_to_m02_data_fifo_AWREGION;
  wire [2:0]m02_couplers_to_m02_data_fifo_AWSIZE;
  wire m02_couplers_to_m02_data_fifo_AWVALID;
  wire m02_couplers_to_m02_data_fifo_BREADY;
  wire [1:0]m02_couplers_to_m02_data_fifo_BRESP;
  wire m02_couplers_to_m02_data_fifo_BVALID;
  wire [127:0]m02_couplers_to_m02_data_fifo_RDATA;
  wire m02_couplers_to_m02_data_fifo_RLAST;
  wire m02_couplers_to_m02_data_fifo_RREADY;
  wire [1:0]m02_couplers_to_m02_data_fifo_RRESP;
  wire m02_couplers_to_m02_data_fifo_RVALID;
  wire [127:0]m02_couplers_to_m02_data_fifo_WDATA;
  wire m02_couplers_to_m02_data_fifo_WLAST;
  wire m02_couplers_to_m02_data_fifo_WREADY;
  wire [15:0]m02_couplers_to_m02_data_fifo_WSTRB;
  wire m02_couplers_to_m02_data_fifo_WVALID;
  wire [14:0]m02_data_fifo_to_auto_ds_ARADDR;
  wire [1:0]m02_data_fifo_to_auto_ds_ARBURST;
  wire [3:0]m02_data_fifo_to_auto_ds_ARCACHE;
  wire [7:0]m02_data_fifo_to_auto_ds_ARLEN;
  wire [0:0]m02_data_fifo_to_auto_ds_ARLOCK;
  wire [2:0]m02_data_fifo_to_auto_ds_ARPROT;
  wire [3:0]m02_data_fifo_to_auto_ds_ARQOS;
  wire m02_data_fifo_to_auto_ds_ARREADY;
  wire [3:0]m02_data_fifo_to_auto_ds_ARREGION;
  wire [2:0]m02_data_fifo_to_auto_ds_ARSIZE;
  wire m02_data_fifo_to_auto_ds_ARVALID;
  wire [14:0]m02_data_fifo_to_auto_ds_AWADDR;
  wire [1:0]m02_data_fifo_to_auto_ds_AWBURST;
  wire [3:0]m02_data_fifo_to_auto_ds_AWCACHE;
  wire [7:0]m02_data_fifo_to_auto_ds_AWLEN;
  wire [0:0]m02_data_fifo_to_auto_ds_AWLOCK;
  wire [2:0]m02_data_fifo_to_auto_ds_AWPROT;
  wire [3:0]m02_data_fifo_to_auto_ds_AWQOS;
  wire m02_data_fifo_to_auto_ds_AWREADY;
  wire [3:0]m02_data_fifo_to_auto_ds_AWREGION;
  wire [2:0]m02_data_fifo_to_auto_ds_AWSIZE;
  wire m02_data_fifo_to_auto_ds_AWVALID;
  wire m02_data_fifo_to_auto_ds_BREADY;
  wire [1:0]m02_data_fifo_to_auto_ds_BRESP;
  wire m02_data_fifo_to_auto_ds_BVALID;
  wire [127:0]m02_data_fifo_to_auto_ds_RDATA;
  wire m02_data_fifo_to_auto_ds_RLAST;
  wire m02_data_fifo_to_auto_ds_RREADY;
  wire [1:0]m02_data_fifo_to_auto_ds_RRESP;
  wire m02_data_fifo_to_auto_ds_RVALID;
  wire [127:0]m02_data_fifo_to_auto_ds_WDATA;
  wire m02_data_fifo_to_auto_ds_WLAST;
  wire m02_data_fifo_to_auto_ds_WREADY;
  wire [15:0]m02_data_fifo_to_auto_ds_WSTRB;
  wire m02_data_fifo_to_auto_ds_WVALID;

  assign M_AXI_araddr[14:0] = auto_ds_to_m02_couplers_ARADDR;
  assign M_AXI_arburst[1:0] = auto_ds_to_m02_couplers_ARBURST;
  assign M_AXI_arcache[3:0] = auto_ds_to_m02_couplers_ARCACHE;
  assign M_AXI_arlen[7:0] = auto_ds_to_m02_couplers_ARLEN;
  assign M_AXI_arlock[0] = auto_ds_to_m02_couplers_ARLOCK;
  assign M_AXI_arprot[2:0] = auto_ds_to_m02_couplers_ARPROT;
  assign M_AXI_arsize[2:0] = auto_ds_to_m02_couplers_ARSIZE;
  assign M_AXI_arvalid = auto_ds_to_m02_couplers_ARVALID;
  assign M_AXI_awaddr[14:0] = auto_ds_to_m02_couplers_AWADDR;
  assign M_AXI_awburst[1:0] = auto_ds_to_m02_couplers_AWBURST;
  assign M_AXI_awcache[3:0] = auto_ds_to_m02_couplers_AWCACHE;
  assign M_AXI_awlen[7:0] = auto_ds_to_m02_couplers_AWLEN;
  assign M_AXI_awlock[0] = auto_ds_to_m02_couplers_AWLOCK;
  assign M_AXI_awprot[2:0] = auto_ds_to_m02_couplers_AWPROT;
  assign M_AXI_awsize[2:0] = auto_ds_to_m02_couplers_AWSIZE;
  assign M_AXI_awvalid = auto_ds_to_m02_couplers_AWVALID;
  assign M_AXI_bready = auto_ds_to_m02_couplers_BREADY;
  assign M_AXI_rready = auto_ds_to_m02_couplers_RREADY;
  assign M_AXI_wdata[31:0] = auto_ds_to_m02_couplers_WDATA;
  assign M_AXI_wlast = auto_ds_to_m02_couplers_WLAST;
  assign M_AXI_wstrb[3:0] = auto_ds_to_m02_couplers_WSTRB;
  assign M_AXI_wvalid = auto_ds_to_m02_couplers_WVALID;
  assign S_ACLK_1 = S_ACLK;
  assign S_ARESETN_1 = S_ARESETN;
  assign S_AXI_arready = m02_couplers_to_m02_data_fifo_ARREADY;
  assign S_AXI_awready = m02_couplers_to_m02_data_fifo_AWREADY;
  assign S_AXI_bresp[1:0] = m02_couplers_to_m02_data_fifo_BRESP;
  assign S_AXI_bvalid = m02_couplers_to_m02_data_fifo_BVALID;
  assign S_AXI_rdata[127:0] = m02_couplers_to_m02_data_fifo_RDATA;
  assign S_AXI_rlast = m02_couplers_to_m02_data_fifo_RLAST;
  assign S_AXI_rresp[1:0] = m02_couplers_to_m02_data_fifo_RRESP;
  assign S_AXI_rvalid = m02_couplers_to_m02_data_fifo_RVALID;
  assign S_AXI_wready = m02_couplers_to_m02_data_fifo_WREADY;
  assign auto_ds_to_m02_couplers_ARREADY = M_AXI_arready;
  assign auto_ds_to_m02_couplers_AWREADY = M_AXI_awready;
  assign auto_ds_to_m02_couplers_BRESP = M_AXI_bresp[1:0];
  assign auto_ds_to_m02_couplers_BVALID = M_AXI_bvalid;
  assign auto_ds_to_m02_couplers_RDATA = M_AXI_rdata[31:0];
  assign auto_ds_to_m02_couplers_RLAST = M_AXI_rlast;
  assign auto_ds_to_m02_couplers_RRESP = M_AXI_rresp[1:0];
  assign auto_ds_to_m02_couplers_RVALID = M_AXI_rvalid;
  assign auto_ds_to_m02_couplers_WREADY = M_AXI_wready;
  assign m02_couplers_to_m02_data_fifo_ARADDR = S_AXI_araddr[31:0];
  assign m02_couplers_to_m02_data_fifo_ARBURST = S_AXI_arburst[1:0];
  assign m02_couplers_to_m02_data_fifo_ARCACHE = S_AXI_arcache[3:0];
  assign m02_couplers_to_m02_data_fifo_ARLEN = S_AXI_arlen[7:0];
  assign m02_couplers_to_m02_data_fifo_ARLOCK = S_AXI_arlock[0];
  assign m02_couplers_to_m02_data_fifo_ARPROT = S_AXI_arprot[2:0];
  assign m02_couplers_to_m02_data_fifo_ARQOS = S_AXI_arqos[3:0];
  assign m02_couplers_to_m02_data_fifo_ARREGION = S_AXI_arregion[3:0];
  assign m02_couplers_to_m02_data_fifo_ARSIZE = S_AXI_arsize[2:0];
  assign m02_couplers_to_m02_data_fifo_ARVALID = S_AXI_arvalid;
  assign m02_couplers_to_m02_data_fifo_AWADDR = S_AXI_awaddr[31:0];
  assign m02_couplers_to_m02_data_fifo_AWBURST = S_AXI_awburst[1:0];
  assign m02_couplers_to_m02_data_fifo_AWCACHE = S_AXI_awcache[3:0];
  assign m02_couplers_to_m02_data_fifo_AWLEN = S_AXI_awlen[7:0];
  assign m02_couplers_to_m02_data_fifo_AWLOCK = S_AXI_awlock[0];
  assign m02_couplers_to_m02_data_fifo_AWPROT = S_AXI_awprot[2:0];
  assign m02_couplers_to_m02_data_fifo_AWQOS = S_AXI_awqos[3:0];
  assign m02_couplers_to_m02_data_fifo_AWREGION = S_AXI_awregion[3:0];
  assign m02_couplers_to_m02_data_fifo_AWSIZE = S_AXI_awsize[2:0];
  assign m02_couplers_to_m02_data_fifo_AWVALID = S_AXI_awvalid;
  assign m02_couplers_to_m02_data_fifo_BREADY = S_AXI_bready;
  assign m02_couplers_to_m02_data_fifo_RREADY = S_AXI_rready;
  assign m02_couplers_to_m02_data_fifo_WDATA = S_AXI_wdata[127:0];
  assign m02_couplers_to_m02_data_fifo_WLAST = S_AXI_wlast;
  assign m02_couplers_to_m02_data_fifo_WSTRB = S_AXI_wstrb[15:0];
  assign m02_couplers_to_m02_data_fifo_WVALID = S_AXI_wvalid;
  system_auto_ds_1 auto_ds
       (.m_axi_araddr(auto_ds_to_m02_couplers_ARADDR),
        .m_axi_arburst(auto_ds_to_m02_couplers_ARBURST),
        .m_axi_arcache(auto_ds_to_m02_couplers_ARCACHE),
        .m_axi_arlen(auto_ds_to_m02_couplers_ARLEN),
        .m_axi_arlock(auto_ds_to_m02_couplers_ARLOCK),
        .m_axi_arprot(auto_ds_to_m02_couplers_ARPROT),
        .m_axi_arready(auto_ds_to_m02_couplers_ARREADY),
        .m_axi_arsize(auto_ds_to_m02_couplers_ARSIZE),
        .m_axi_arvalid(auto_ds_to_m02_couplers_ARVALID),
        .m_axi_awaddr(auto_ds_to_m02_couplers_AWADDR),
        .m_axi_awburst(auto_ds_to_m02_couplers_AWBURST),
        .m_axi_awcache(auto_ds_to_m02_couplers_AWCACHE),
        .m_axi_awlen(auto_ds_to_m02_couplers_AWLEN),
        .m_axi_awlock(auto_ds_to_m02_couplers_AWLOCK),
        .m_axi_awprot(auto_ds_to_m02_couplers_AWPROT),
        .m_axi_awready(auto_ds_to_m02_couplers_AWREADY),
        .m_axi_awsize(auto_ds_to_m02_couplers_AWSIZE),
        .m_axi_awvalid(auto_ds_to_m02_couplers_AWVALID),
        .m_axi_bready(auto_ds_to_m02_couplers_BREADY),
        .m_axi_bresp(auto_ds_to_m02_couplers_BRESP),
        .m_axi_bvalid(auto_ds_to_m02_couplers_BVALID),
        .m_axi_rdata(auto_ds_to_m02_couplers_RDATA),
        .m_axi_rlast(auto_ds_to_m02_couplers_RLAST),
        .m_axi_rready(auto_ds_to_m02_couplers_RREADY),
        .m_axi_rresp(auto_ds_to_m02_couplers_RRESP),
        .m_axi_rvalid(auto_ds_to_m02_couplers_RVALID),
        .m_axi_wdata(auto_ds_to_m02_couplers_WDATA),
        .m_axi_wlast(auto_ds_to_m02_couplers_WLAST),
        .m_axi_wready(auto_ds_to_m02_couplers_WREADY),
        .m_axi_wstrb(auto_ds_to_m02_couplers_WSTRB),
        .m_axi_wvalid(auto_ds_to_m02_couplers_WVALID),
        .s_axi_aclk(S_ACLK_1),
        .s_axi_araddr(m02_data_fifo_to_auto_ds_ARADDR),
        .s_axi_arburst(m02_data_fifo_to_auto_ds_ARBURST),
        .s_axi_arcache(m02_data_fifo_to_auto_ds_ARCACHE),
        .s_axi_aresetn(S_ARESETN_1),
        .s_axi_arlen(m02_data_fifo_to_auto_ds_ARLEN),
        .s_axi_arlock(m02_data_fifo_to_auto_ds_ARLOCK),
        .s_axi_arprot(m02_data_fifo_to_auto_ds_ARPROT),
        .s_axi_arqos(m02_data_fifo_to_auto_ds_ARQOS),
        .s_axi_arready(m02_data_fifo_to_auto_ds_ARREADY),
        .s_axi_arregion(m02_data_fifo_to_auto_ds_ARREGION),
        .s_axi_arsize(m02_data_fifo_to_auto_ds_ARSIZE),
        .s_axi_arvalid(m02_data_fifo_to_auto_ds_ARVALID),
        .s_axi_awaddr(m02_data_fifo_to_auto_ds_AWADDR),
        .s_axi_awburst(m02_data_fifo_to_auto_ds_AWBURST),
        .s_axi_awcache(m02_data_fifo_to_auto_ds_AWCACHE),
        .s_axi_awlen(m02_data_fifo_to_auto_ds_AWLEN),
        .s_axi_awlock(m02_data_fifo_to_auto_ds_AWLOCK),
        .s_axi_awprot(m02_data_fifo_to_auto_ds_AWPROT),
        .s_axi_awqos(m02_data_fifo_to_auto_ds_AWQOS),
        .s_axi_awready(m02_data_fifo_to_auto_ds_AWREADY),
        .s_axi_awregion(m02_data_fifo_to_auto_ds_AWREGION),
        .s_axi_awsize(m02_data_fifo_to_auto_ds_AWSIZE),
        .s_axi_awvalid(m02_data_fifo_to_auto_ds_AWVALID),
        .s_axi_bready(m02_data_fifo_to_auto_ds_BREADY),
        .s_axi_bresp(m02_data_fifo_to_auto_ds_BRESP),
        .s_axi_bvalid(m02_data_fifo_to_auto_ds_BVALID),
        .s_axi_rdata(m02_data_fifo_to_auto_ds_RDATA),
        .s_axi_rlast(m02_data_fifo_to_auto_ds_RLAST),
        .s_axi_rready(m02_data_fifo_to_auto_ds_RREADY),
        .s_axi_rresp(m02_data_fifo_to_auto_ds_RRESP),
        .s_axi_rvalid(m02_data_fifo_to_auto_ds_RVALID),
        .s_axi_wdata(m02_data_fifo_to_auto_ds_WDATA),
        .s_axi_wlast(m02_data_fifo_to_auto_ds_WLAST),
        .s_axi_wready(m02_data_fifo_to_auto_ds_WREADY),
        .s_axi_wstrb(m02_data_fifo_to_auto_ds_WSTRB),
        .s_axi_wvalid(m02_data_fifo_to_auto_ds_WVALID));
  system_m02_data_fifo_0 m02_data_fifo
       (.aclk(S_ACLK_1),
        .aresetn(S_ARESETN_1),
        .m_axi_araddr(m02_data_fifo_to_auto_ds_ARADDR),
        .m_axi_arburst(m02_data_fifo_to_auto_ds_ARBURST),
        .m_axi_arcache(m02_data_fifo_to_auto_ds_ARCACHE),
        .m_axi_arlen(m02_data_fifo_to_auto_ds_ARLEN),
        .m_axi_arlock(m02_data_fifo_to_auto_ds_ARLOCK),
        .m_axi_arprot(m02_data_fifo_to_auto_ds_ARPROT),
        .m_axi_arqos(m02_data_fifo_to_auto_ds_ARQOS),
        .m_axi_arready(m02_data_fifo_to_auto_ds_ARREADY),
        .m_axi_arregion(m02_data_fifo_to_auto_ds_ARREGION),
        .m_axi_arsize(m02_data_fifo_to_auto_ds_ARSIZE),
        .m_axi_arvalid(m02_data_fifo_to_auto_ds_ARVALID),
        .m_axi_awaddr(m02_data_fifo_to_auto_ds_AWADDR),
        .m_axi_awburst(m02_data_fifo_to_auto_ds_AWBURST),
        .m_axi_awcache(m02_data_fifo_to_auto_ds_AWCACHE),
        .m_axi_awlen(m02_data_fifo_to_auto_ds_AWLEN),
        .m_axi_awlock(m02_data_fifo_to_auto_ds_AWLOCK),
        .m_axi_awprot(m02_data_fifo_to_auto_ds_AWPROT),
        .m_axi_awqos(m02_data_fifo_to_auto_ds_AWQOS),
        .m_axi_awready(m02_data_fifo_to_auto_ds_AWREADY),
        .m_axi_awregion(m02_data_fifo_to_auto_ds_AWREGION),
        .m_axi_awsize(m02_data_fifo_to_auto_ds_AWSIZE),
        .m_axi_awvalid(m02_data_fifo_to_auto_ds_AWVALID),
        .m_axi_bready(m02_data_fifo_to_auto_ds_BREADY),
        .m_axi_bresp(m02_data_fifo_to_auto_ds_BRESP),
        .m_axi_bvalid(m02_data_fifo_to_auto_ds_BVALID),
        .m_axi_rdata(m02_data_fifo_to_auto_ds_RDATA),
        .m_axi_rlast(m02_data_fifo_to_auto_ds_RLAST),
        .m_axi_rready(m02_data_fifo_to_auto_ds_RREADY),
        .m_axi_rresp(m02_data_fifo_to_auto_ds_RRESP),
        .m_axi_rvalid(m02_data_fifo_to_auto_ds_RVALID),
        .m_axi_wdata(m02_data_fifo_to_auto_ds_WDATA),
        .m_axi_wlast(m02_data_fifo_to_auto_ds_WLAST),
        .m_axi_wready(m02_data_fifo_to_auto_ds_WREADY),
        .m_axi_wstrb(m02_data_fifo_to_auto_ds_WSTRB),
        .m_axi_wvalid(m02_data_fifo_to_auto_ds_WVALID),
        .s_axi_araddr(m02_couplers_to_m02_data_fifo_ARADDR[14:0]),
        .s_axi_arburst(m02_couplers_to_m02_data_fifo_ARBURST),
        .s_axi_arcache(m02_couplers_to_m02_data_fifo_ARCACHE),
        .s_axi_arlen(m02_couplers_to_m02_data_fifo_ARLEN),
        .s_axi_arlock(m02_couplers_to_m02_data_fifo_ARLOCK),
        .s_axi_arprot(m02_couplers_to_m02_data_fifo_ARPROT),
        .s_axi_arqos(m02_couplers_to_m02_data_fifo_ARQOS),
        .s_axi_arready(m02_couplers_to_m02_data_fifo_ARREADY),
        .s_axi_arregion(m02_couplers_to_m02_data_fifo_ARREGION),
        .s_axi_arsize(m02_couplers_to_m02_data_fifo_ARSIZE),
        .s_axi_arvalid(m02_couplers_to_m02_data_fifo_ARVALID),
        .s_axi_awaddr(m02_couplers_to_m02_data_fifo_AWADDR[14:0]),
        .s_axi_awburst(m02_couplers_to_m02_data_fifo_AWBURST),
        .s_axi_awcache(m02_couplers_to_m02_data_fifo_AWCACHE),
        .s_axi_awlen(m02_couplers_to_m02_data_fifo_AWLEN),
        .s_axi_awlock(m02_couplers_to_m02_data_fifo_AWLOCK),
        .s_axi_awprot(m02_couplers_to_m02_data_fifo_AWPROT),
        .s_axi_awqos(m02_couplers_to_m02_data_fifo_AWQOS),
        .s_axi_awready(m02_couplers_to_m02_data_fifo_AWREADY),
        .s_axi_awregion(m02_couplers_to_m02_data_fifo_AWREGION),
        .s_axi_awsize(m02_couplers_to_m02_data_fifo_AWSIZE),
        .s_axi_awvalid(m02_couplers_to_m02_data_fifo_AWVALID),
        .s_axi_bready(m02_couplers_to_m02_data_fifo_BREADY),
        .s_axi_bresp(m02_couplers_to_m02_data_fifo_BRESP),
        .s_axi_bvalid(m02_couplers_to_m02_data_fifo_BVALID),
        .s_axi_rdata(m02_couplers_to_m02_data_fifo_RDATA),
        .s_axi_rlast(m02_couplers_to_m02_data_fifo_RLAST),
        .s_axi_rready(m02_couplers_to_m02_data_fifo_RREADY),
        .s_axi_rresp(m02_couplers_to_m02_data_fifo_RRESP),
        .s_axi_rvalid(m02_couplers_to_m02_data_fifo_RVALID),
        .s_axi_wdata(m02_couplers_to_m02_data_fifo_WDATA),
        .s_axi_wlast(m02_couplers_to_m02_data_fifo_WLAST),
        .s_axi_wready(m02_couplers_to_m02_data_fifo_WREADY),
        .s_axi_wstrb(m02_couplers_to_m02_data_fifo_WSTRB),
        .s_axi_wvalid(m02_couplers_to_m02_data_fifo_WVALID));
endmodule

module m03_couplers_imp_GDGZ37
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [31:0]M_AXI_araddr;
  input M_AXI_arready;
  output M_AXI_arvalid;
  output [31:0]M_AXI_awaddr;
  input M_AXI_awready;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input M_AXI_wready;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [31:0]S_AXI_araddr;
  output S_AXI_arready;
  input S_AXI_arvalid;
  input [31:0]S_AXI_awaddr;
  output S_AXI_awready;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output S_AXI_wready;
  input S_AXI_wvalid;

  wire [31:0]m03_couplers_to_m03_couplers_ARADDR;
  wire m03_couplers_to_m03_couplers_ARREADY;
  wire m03_couplers_to_m03_couplers_ARVALID;
  wire [31:0]m03_couplers_to_m03_couplers_AWADDR;
  wire m03_couplers_to_m03_couplers_AWREADY;
  wire m03_couplers_to_m03_couplers_AWVALID;
  wire m03_couplers_to_m03_couplers_BREADY;
  wire [1:0]m03_couplers_to_m03_couplers_BRESP;
  wire m03_couplers_to_m03_couplers_BVALID;
  wire [31:0]m03_couplers_to_m03_couplers_RDATA;
  wire m03_couplers_to_m03_couplers_RREADY;
  wire [1:0]m03_couplers_to_m03_couplers_RRESP;
  wire m03_couplers_to_m03_couplers_RVALID;
  wire [31:0]m03_couplers_to_m03_couplers_WDATA;
  wire m03_couplers_to_m03_couplers_WREADY;
  wire m03_couplers_to_m03_couplers_WVALID;

  assign M_AXI_araddr[31:0] = m03_couplers_to_m03_couplers_ARADDR;
  assign M_AXI_arvalid = m03_couplers_to_m03_couplers_ARVALID;
  assign M_AXI_awaddr[31:0] = m03_couplers_to_m03_couplers_AWADDR;
  assign M_AXI_awvalid = m03_couplers_to_m03_couplers_AWVALID;
  assign M_AXI_bready = m03_couplers_to_m03_couplers_BREADY;
  assign M_AXI_rready = m03_couplers_to_m03_couplers_RREADY;
  assign M_AXI_wdata[31:0] = m03_couplers_to_m03_couplers_WDATA;
  assign M_AXI_wvalid = m03_couplers_to_m03_couplers_WVALID;
  assign S_AXI_arready = m03_couplers_to_m03_couplers_ARREADY;
  assign S_AXI_awready = m03_couplers_to_m03_couplers_AWREADY;
  assign S_AXI_bresp[1:0] = m03_couplers_to_m03_couplers_BRESP;
  assign S_AXI_bvalid = m03_couplers_to_m03_couplers_BVALID;
  assign S_AXI_rdata[31:0] = m03_couplers_to_m03_couplers_RDATA;
  assign S_AXI_rresp[1:0] = m03_couplers_to_m03_couplers_RRESP;
  assign S_AXI_rvalid = m03_couplers_to_m03_couplers_RVALID;
  assign S_AXI_wready = m03_couplers_to_m03_couplers_WREADY;
  assign m03_couplers_to_m03_couplers_ARADDR = S_AXI_araddr[31:0];
  assign m03_couplers_to_m03_couplers_ARREADY = M_AXI_arready;
  assign m03_couplers_to_m03_couplers_ARVALID = S_AXI_arvalid;
  assign m03_couplers_to_m03_couplers_AWADDR = S_AXI_awaddr[31:0];
  assign m03_couplers_to_m03_couplers_AWREADY = M_AXI_awready;
  assign m03_couplers_to_m03_couplers_AWVALID = S_AXI_awvalid;
  assign m03_couplers_to_m03_couplers_BREADY = S_AXI_bready;
  assign m03_couplers_to_m03_couplers_BRESP = M_AXI_bresp[1:0];
  assign m03_couplers_to_m03_couplers_BVALID = M_AXI_bvalid;
  assign m03_couplers_to_m03_couplers_RDATA = M_AXI_rdata[31:0];
  assign m03_couplers_to_m03_couplers_RREADY = S_AXI_rready;
  assign m03_couplers_to_m03_couplers_RRESP = M_AXI_rresp[1:0];
  assign m03_couplers_to_m03_couplers_RVALID = M_AXI_rvalid;
  assign m03_couplers_to_m03_couplers_WDATA = S_AXI_wdata[31:0];
  assign m03_couplers_to_m03_couplers_WREADY = M_AXI_wready;
  assign m03_couplers_to_m03_couplers_WVALID = S_AXI_wvalid;
endmodule

module m04_couplers_imp_1J7JG0M
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [31:0]M_AXI_araddr;
  input M_AXI_arready;
  output M_AXI_arvalid;
  output [31:0]M_AXI_awaddr;
  input M_AXI_awready;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input M_AXI_wready;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [31:0]S_AXI_araddr;
  output S_AXI_arready;
  input S_AXI_arvalid;
  input [31:0]S_AXI_awaddr;
  output S_AXI_awready;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output S_AXI_wready;
  input S_AXI_wvalid;

  wire [31:0]m04_couplers_to_m04_couplers_ARADDR;
  wire m04_couplers_to_m04_couplers_ARREADY;
  wire m04_couplers_to_m04_couplers_ARVALID;
  wire [31:0]m04_couplers_to_m04_couplers_AWADDR;
  wire m04_couplers_to_m04_couplers_AWREADY;
  wire m04_couplers_to_m04_couplers_AWVALID;
  wire m04_couplers_to_m04_couplers_BREADY;
  wire [1:0]m04_couplers_to_m04_couplers_BRESP;
  wire m04_couplers_to_m04_couplers_BVALID;
  wire [31:0]m04_couplers_to_m04_couplers_RDATA;
  wire m04_couplers_to_m04_couplers_RREADY;
  wire [1:0]m04_couplers_to_m04_couplers_RRESP;
  wire m04_couplers_to_m04_couplers_RVALID;
  wire [31:0]m04_couplers_to_m04_couplers_WDATA;
  wire m04_couplers_to_m04_couplers_WREADY;
  wire m04_couplers_to_m04_couplers_WVALID;

  assign M_AXI_araddr[31:0] = m04_couplers_to_m04_couplers_ARADDR;
  assign M_AXI_arvalid = m04_couplers_to_m04_couplers_ARVALID;
  assign M_AXI_awaddr[31:0] = m04_couplers_to_m04_couplers_AWADDR;
  assign M_AXI_awvalid = m04_couplers_to_m04_couplers_AWVALID;
  assign M_AXI_bready = m04_couplers_to_m04_couplers_BREADY;
  assign M_AXI_rready = m04_couplers_to_m04_couplers_RREADY;
  assign M_AXI_wdata[31:0] = m04_couplers_to_m04_couplers_WDATA;
  assign M_AXI_wvalid = m04_couplers_to_m04_couplers_WVALID;
  assign S_AXI_arready = m04_couplers_to_m04_couplers_ARREADY;
  assign S_AXI_awready = m04_couplers_to_m04_couplers_AWREADY;
  assign S_AXI_bresp[1:0] = m04_couplers_to_m04_couplers_BRESP;
  assign S_AXI_bvalid = m04_couplers_to_m04_couplers_BVALID;
  assign S_AXI_rdata[31:0] = m04_couplers_to_m04_couplers_RDATA;
  assign S_AXI_rresp[1:0] = m04_couplers_to_m04_couplers_RRESP;
  assign S_AXI_rvalid = m04_couplers_to_m04_couplers_RVALID;
  assign S_AXI_wready = m04_couplers_to_m04_couplers_WREADY;
  assign m04_couplers_to_m04_couplers_ARADDR = S_AXI_araddr[31:0];
  assign m04_couplers_to_m04_couplers_ARREADY = M_AXI_arready;
  assign m04_couplers_to_m04_couplers_ARVALID = S_AXI_arvalid;
  assign m04_couplers_to_m04_couplers_AWADDR = S_AXI_awaddr[31:0];
  assign m04_couplers_to_m04_couplers_AWREADY = M_AXI_awready;
  assign m04_couplers_to_m04_couplers_AWVALID = S_AXI_awvalid;
  assign m04_couplers_to_m04_couplers_BREADY = S_AXI_bready;
  assign m04_couplers_to_m04_couplers_BRESP = M_AXI_bresp[1:0];
  assign m04_couplers_to_m04_couplers_BVALID = M_AXI_bvalid;
  assign m04_couplers_to_m04_couplers_RDATA = M_AXI_rdata[31:0];
  assign m04_couplers_to_m04_couplers_RREADY = S_AXI_rready;
  assign m04_couplers_to_m04_couplers_RRESP = M_AXI_rresp[1:0];
  assign m04_couplers_to_m04_couplers_RVALID = M_AXI_rvalid;
  assign m04_couplers_to_m04_couplers_WDATA = S_AXI_wdata[31:0];
  assign m04_couplers_to_m04_couplers_WREADY = M_AXI_wready;
  assign m04_couplers_to_m04_couplers_WVALID = S_AXI_wvalid;
endmodule

module m05_couplers_imp_T0K56V
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [31:0]M_AXI_araddr;
  input [0:0]M_AXI_arready;
  output [0:0]M_AXI_arvalid;
  output [31:0]M_AXI_awaddr;
  input [0:0]M_AXI_awready;
  output [0:0]M_AXI_awvalid;
  output [0:0]M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input [0:0]M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output [0:0]M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input [0:0]M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input [0:0]M_AXI_wready;
  output [3:0]M_AXI_wstrb;
  output [0:0]M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [31:0]S_AXI_araddr;
  output [0:0]S_AXI_arready;
  input [0:0]S_AXI_arvalid;
  input [31:0]S_AXI_awaddr;
  output [0:0]S_AXI_awready;
  input [0:0]S_AXI_awvalid;
  input [0:0]S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output [0:0]S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input [0:0]S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output [0:0]S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output [0:0]S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input [0:0]S_AXI_wvalid;

  wire [31:0]m05_couplers_to_m05_couplers_ARADDR;
  wire [0:0]m05_couplers_to_m05_couplers_ARREADY;
  wire [0:0]m05_couplers_to_m05_couplers_ARVALID;
  wire [31:0]m05_couplers_to_m05_couplers_AWADDR;
  wire [0:0]m05_couplers_to_m05_couplers_AWREADY;
  wire [0:0]m05_couplers_to_m05_couplers_AWVALID;
  wire [0:0]m05_couplers_to_m05_couplers_BREADY;
  wire [1:0]m05_couplers_to_m05_couplers_BRESP;
  wire [0:0]m05_couplers_to_m05_couplers_BVALID;
  wire [31:0]m05_couplers_to_m05_couplers_RDATA;
  wire [0:0]m05_couplers_to_m05_couplers_RREADY;
  wire [1:0]m05_couplers_to_m05_couplers_RRESP;
  wire [0:0]m05_couplers_to_m05_couplers_RVALID;
  wire [31:0]m05_couplers_to_m05_couplers_WDATA;
  wire [0:0]m05_couplers_to_m05_couplers_WREADY;
  wire [3:0]m05_couplers_to_m05_couplers_WSTRB;
  wire [0:0]m05_couplers_to_m05_couplers_WVALID;

  assign M_AXI_araddr[31:0] = m05_couplers_to_m05_couplers_ARADDR;
  assign M_AXI_arvalid[0] = m05_couplers_to_m05_couplers_ARVALID;
  assign M_AXI_awaddr[31:0] = m05_couplers_to_m05_couplers_AWADDR;
  assign M_AXI_awvalid[0] = m05_couplers_to_m05_couplers_AWVALID;
  assign M_AXI_bready[0] = m05_couplers_to_m05_couplers_BREADY;
  assign M_AXI_rready[0] = m05_couplers_to_m05_couplers_RREADY;
  assign M_AXI_wdata[31:0] = m05_couplers_to_m05_couplers_WDATA;
  assign M_AXI_wstrb[3:0] = m05_couplers_to_m05_couplers_WSTRB;
  assign M_AXI_wvalid[0] = m05_couplers_to_m05_couplers_WVALID;
  assign S_AXI_arready[0] = m05_couplers_to_m05_couplers_ARREADY;
  assign S_AXI_awready[0] = m05_couplers_to_m05_couplers_AWREADY;
  assign S_AXI_bresp[1:0] = m05_couplers_to_m05_couplers_BRESP;
  assign S_AXI_bvalid[0] = m05_couplers_to_m05_couplers_BVALID;
  assign S_AXI_rdata[31:0] = m05_couplers_to_m05_couplers_RDATA;
  assign S_AXI_rresp[1:0] = m05_couplers_to_m05_couplers_RRESP;
  assign S_AXI_rvalid[0] = m05_couplers_to_m05_couplers_RVALID;
  assign S_AXI_wready[0] = m05_couplers_to_m05_couplers_WREADY;
  assign m05_couplers_to_m05_couplers_ARADDR = S_AXI_araddr[31:0];
  assign m05_couplers_to_m05_couplers_ARREADY = M_AXI_arready[0];
  assign m05_couplers_to_m05_couplers_ARVALID = S_AXI_arvalid[0];
  assign m05_couplers_to_m05_couplers_AWADDR = S_AXI_awaddr[31:0];
  assign m05_couplers_to_m05_couplers_AWREADY = M_AXI_awready[0];
  assign m05_couplers_to_m05_couplers_AWVALID = S_AXI_awvalid[0];
  assign m05_couplers_to_m05_couplers_BREADY = S_AXI_bready[0];
  assign m05_couplers_to_m05_couplers_BRESP = M_AXI_bresp[1:0];
  assign m05_couplers_to_m05_couplers_BVALID = M_AXI_bvalid[0];
  assign m05_couplers_to_m05_couplers_RDATA = M_AXI_rdata[31:0];
  assign m05_couplers_to_m05_couplers_RREADY = S_AXI_rready[0];
  assign m05_couplers_to_m05_couplers_RRESP = M_AXI_rresp[1:0];
  assign m05_couplers_to_m05_couplers_RVALID = M_AXI_rvalid[0];
  assign m05_couplers_to_m05_couplers_WDATA = S_AXI_wdata[31:0];
  assign m05_couplers_to_m05_couplers_WREADY = M_AXI_wready[0];
  assign m05_couplers_to_m05_couplers_WSTRB = S_AXI_wstrb[3:0];
  assign m05_couplers_to_m05_couplers_WVALID = S_AXI_wvalid[0];
endmodule

module m06_couplers_imp_I4SJW5
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [31:0]M_AXI_araddr;
  input M_AXI_arready;
  output M_AXI_arvalid;
  output [31:0]M_AXI_awaddr;
  input M_AXI_awready;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input M_AXI_wready;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [31:0]S_AXI_araddr;
  output S_AXI_arready;
  input S_AXI_arvalid;
  input [31:0]S_AXI_awaddr;
  output S_AXI_awready;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output S_AXI_wready;
  input S_AXI_wvalid;

  wire [31:0]m06_couplers_to_m06_couplers_ARADDR;
  wire m06_couplers_to_m06_couplers_ARREADY;
  wire m06_couplers_to_m06_couplers_ARVALID;
  wire [31:0]m06_couplers_to_m06_couplers_AWADDR;
  wire m06_couplers_to_m06_couplers_AWREADY;
  wire m06_couplers_to_m06_couplers_AWVALID;
  wire m06_couplers_to_m06_couplers_BREADY;
  wire [1:0]m06_couplers_to_m06_couplers_BRESP;
  wire m06_couplers_to_m06_couplers_BVALID;
  wire [31:0]m06_couplers_to_m06_couplers_RDATA;
  wire m06_couplers_to_m06_couplers_RREADY;
  wire [1:0]m06_couplers_to_m06_couplers_RRESP;
  wire m06_couplers_to_m06_couplers_RVALID;
  wire [31:0]m06_couplers_to_m06_couplers_WDATA;
  wire m06_couplers_to_m06_couplers_WREADY;
  wire m06_couplers_to_m06_couplers_WVALID;

  assign M_AXI_araddr[31:0] = m06_couplers_to_m06_couplers_ARADDR;
  assign M_AXI_arvalid = m06_couplers_to_m06_couplers_ARVALID;
  assign M_AXI_awaddr[31:0] = m06_couplers_to_m06_couplers_AWADDR;
  assign M_AXI_awvalid = m06_couplers_to_m06_couplers_AWVALID;
  assign M_AXI_bready = m06_couplers_to_m06_couplers_BREADY;
  assign M_AXI_rready = m06_couplers_to_m06_couplers_RREADY;
  assign M_AXI_wdata[31:0] = m06_couplers_to_m06_couplers_WDATA;
  assign M_AXI_wvalid = m06_couplers_to_m06_couplers_WVALID;
  assign S_AXI_arready = m06_couplers_to_m06_couplers_ARREADY;
  assign S_AXI_awready = m06_couplers_to_m06_couplers_AWREADY;
  assign S_AXI_bresp[1:0] = m06_couplers_to_m06_couplers_BRESP;
  assign S_AXI_bvalid = m06_couplers_to_m06_couplers_BVALID;
  assign S_AXI_rdata[31:0] = m06_couplers_to_m06_couplers_RDATA;
  assign S_AXI_rresp[1:0] = m06_couplers_to_m06_couplers_RRESP;
  assign S_AXI_rvalid = m06_couplers_to_m06_couplers_RVALID;
  assign S_AXI_wready = m06_couplers_to_m06_couplers_WREADY;
  assign m06_couplers_to_m06_couplers_ARADDR = S_AXI_araddr[31:0];
  assign m06_couplers_to_m06_couplers_ARREADY = M_AXI_arready;
  assign m06_couplers_to_m06_couplers_ARVALID = S_AXI_arvalid;
  assign m06_couplers_to_m06_couplers_AWADDR = S_AXI_awaddr[31:0];
  assign m06_couplers_to_m06_couplers_AWREADY = M_AXI_awready;
  assign m06_couplers_to_m06_couplers_AWVALID = S_AXI_awvalid;
  assign m06_couplers_to_m06_couplers_BREADY = S_AXI_bready;
  assign m06_couplers_to_m06_couplers_BRESP = M_AXI_bresp[1:0];
  assign m06_couplers_to_m06_couplers_BVALID = M_AXI_bvalid;
  assign m06_couplers_to_m06_couplers_RDATA = M_AXI_rdata[31:0];
  assign m06_couplers_to_m06_couplers_RREADY = S_AXI_rready;
  assign m06_couplers_to_m06_couplers_RRESP = M_AXI_rresp[1:0];
  assign m06_couplers_to_m06_couplers_RVALID = M_AXI_rvalid;
  assign m06_couplers_to_m06_couplers_WDATA = S_AXI_wdata[31:0];
  assign m06_couplers_to_m06_couplers_WREADY = M_AXI_wready;
  assign m06_couplers_to_m06_couplers_WVALID = S_AXI_wvalid;
endmodule

module m07_couplers_imp_1UDABL0
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [31:0]M_AXI_araddr;
  input M_AXI_arready;
  output M_AXI_arvalid;
  output [31:0]M_AXI_awaddr;
  input M_AXI_awready;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input M_AXI_wready;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [31:0]S_AXI_araddr;
  output S_AXI_arready;
  input S_AXI_arvalid;
  input [31:0]S_AXI_awaddr;
  output S_AXI_awready;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output S_AXI_wready;
  input S_AXI_wvalid;

  wire [31:0]m07_couplers_to_m07_couplers_ARADDR;
  wire m07_couplers_to_m07_couplers_ARREADY;
  wire m07_couplers_to_m07_couplers_ARVALID;
  wire [31:0]m07_couplers_to_m07_couplers_AWADDR;
  wire m07_couplers_to_m07_couplers_AWREADY;
  wire m07_couplers_to_m07_couplers_AWVALID;
  wire m07_couplers_to_m07_couplers_BREADY;
  wire [1:0]m07_couplers_to_m07_couplers_BRESP;
  wire m07_couplers_to_m07_couplers_BVALID;
  wire [31:0]m07_couplers_to_m07_couplers_RDATA;
  wire m07_couplers_to_m07_couplers_RREADY;
  wire [1:0]m07_couplers_to_m07_couplers_RRESP;
  wire m07_couplers_to_m07_couplers_RVALID;
  wire [31:0]m07_couplers_to_m07_couplers_WDATA;
  wire m07_couplers_to_m07_couplers_WREADY;
  wire m07_couplers_to_m07_couplers_WVALID;

  assign M_AXI_araddr[31:0] = m07_couplers_to_m07_couplers_ARADDR;
  assign M_AXI_arvalid = m07_couplers_to_m07_couplers_ARVALID;
  assign M_AXI_awaddr[31:0] = m07_couplers_to_m07_couplers_AWADDR;
  assign M_AXI_awvalid = m07_couplers_to_m07_couplers_AWVALID;
  assign M_AXI_bready = m07_couplers_to_m07_couplers_BREADY;
  assign M_AXI_rready = m07_couplers_to_m07_couplers_RREADY;
  assign M_AXI_wdata[31:0] = m07_couplers_to_m07_couplers_WDATA;
  assign M_AXI_wvalid = m07_couplers_to_m07_couplers_WVALID;
  assign S_AXI_arready = m07_couplers_to_m07_couplers_ARREADY;
  assign S_AXI_awready = m07_couplers_to_m07_couplers_AWREADY;
  assign S_AXI_bresp[1:0] = m07_couplers_to_m07_couplers_BRESP;
  assign S_AXI_bvalid = m07_couplers_to_m07_couplers_BVALID;
  assign S_AXI_rdata[31:0] = m07_couplers_to_m07_couplers_RDATA;
  assign S_AXI_rresp[1:0] = m07_couplers_to_m07_couplers_RRESP;
  assign S_AXI_rvalid = m07_couplers_to_m07_couplers_RVALID;
  assign S_AXI_wready = m07_couplers_to_m07_couplers_WREADY;
  assign m07_couplers_to_m07_couplers_ARADDR = S_AXI_araddr[31:0];
  assign m07_couplers_to_m07_couplers_ARREADY = M_AXI_arready;
  assign m07_couplers_to_m07_couplers_ARVALID = S_AXI_arvalid;
  assign m07_couplers_to_m07_couplers_AWADDR = S_AXI_awaddr[31:0];
  assign m07_couplers_to_m07_couplers_AWREADY = M_AXI_awready;
  assign m07_couplers_to_m07_couplers_AWVALID = S_AXI_awvalid;
  assign m07_couplers_to_m07_couplers_BREADY = S_AXI_bready;
  assign m07_couplers_to_m07_couplers_BRESP = M_AXI_bresp[1:0];
  assign m07_couplers_to_m07_couplers_BVALID = M_AXI_bvalid;
  assign m07_couplers_to_m07_couplers_RDATA = M_AXI_rdata[31:0];
  assign m07_couplers_to_m07_couplers_RREADY = S_AXI_rready;
  assign m07_couplers_to_m07_couplers_RRESP = M_AXI_rresp[1:0];
  assign m07_couplers_to_m07_couplers_RVALID = M_AXI_rvalid;
  assign m07_couplers_to_m07_couplers_WDATA = S_AXI_wdata[31:0];
  assign m07_couplers_to_m07_couplers_WREADY = M_AXI_wready;
  assign m07_couplers_to_m07_couplers_WVALID = S_AXI_wvalid;
endmodule

module m08_couplers_imp_R5CY72
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [31:0]M_AXI_araddr;
  input [0:0]M_AXI_arready;
  output [0:0]M_AXI_arvalid;
  output [31:0]M_AXI_awaddr;
  input [0:0]M_AXI_awready;
  output [0:0]M_AXI_awvalid;
  output [0:0]M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input [0:0]M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output [0:0]M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input [0:0]M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input [0:0]M_AXI_wready;
  output [3:0]M_AXI_wstrb;
  output [0:0]M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [31:0]S_AXI_araddr;
  output [0:0]S_AXI_arready;
  input [0:0]S_AXI_arvalid;
  input [31:0]S_AXI_awaddr;
  output [0:0]S_AXI_awready;
  input [0:0]S_AXI_awvalid;
  input [0:0]S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output [0:0]S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input [0:0]S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output [0:0]S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output [0:0]S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input [0:0]S_AXI_wvalid;

  wire [31:0]m08_couplers_to_m08_couplers_ARADDR;
  wire [0:0]m08_couplers_to_m08_couplers_ARREADY;
  wire [0:0]m08_couplers_to_m08_couplers_ARVALID;
  wire [31:0]m08_couplers_to_m08_couplers_AWADDR;
  wire [0:0]m08_couplers_to_m08_couplers_AWREADY;
  wire [0:0]m08_couplers_to_m08_couplers_AWVALID;
  wire [0:0]m08_couplers_to_m08_couplers_BREADY;
  wire [1:0]m08_couplers_to_m08_couplers_BRESP;
  wire [0:0]m08_couplers_to_m08_couplers_BVALID;
  wire [31:0]m08_couplers_to_m08_couplers_RDATA;
  wire [0:0]m08_couplers_to_m08_couplers_RREADY;
  wire [1:0]m08_couplers_to_m08_couplers_RRESP;
  wire [0:0]m08_couplers_to_m08_couplers_RVALID;
  wire [31:0]m08_couplers_to_m08_couplers_WDATA;
  wire [0:0]m08_couplers_to_m08_couplers_WREADY;
  wire [3:0]m08_couplers_to_m08_couplers_WSTRB;
  wire [0:0]m08_couplers_to_m08_couplers_WVALID;

  assign M_AXI_araddr[31:0] = m08_couplers_to_m08_couplers_ARADDR;
  assign M_AXI_arvalid[0] = m08_couplers_to_m08_couplers_ARVALID;
  assign M_AXI_awaddr[31:0] = m08_couplers_to_m08_couplers_AWADDR;
  assign M_AXI_awvalid[0] = m08_couplers_to_m08_couplers_AWVALID;
  assign M_AXI_bready[0] = m08_couplers_to_m08_couplers_BREADY;
  assign M_AXI_rready[0] = m08_couplers_to_m08_couplers_RREADY;
  assign M_AXI_wdata[31:0] = m08_couplers_to_m08_couplers_WDATA;
  assign M_AXI_wstrb[3:0] = m08_couplers_to_m08_couplers_WSTRB;
  assign M_AXI_wvalid[0] = m08_couplers_to_m08_couplers_WVALID;
  assign S_AXI_arready[0] = m08_couplers_to_m08_couplers_ARREADY;
  assign S_AXI_awready[0] = m08_couplers_to_m08_couplers_AWREADY;
  assign S_AXI_bresp[1:0] = m08_couplers_to_m08_couplers_BRESP;
  assign S_AXI_bvalid[0] = m08_couplers_to_m08_couplers_BVALID;
  assign S_AXI_rdata[31:0] = m08_couplers_to_m08_couplers_RDATA;
  assign S_AXI_rresp[1:0] = m08_couplers_to_m08_couplers_RRESP;
  assign S_AXI_rvalid[0] = m08_couplers_to_m08_couplers_RVALID;
  assign S_AXI_wready[0] = m08_couplers_to_m08_couplers_WREADY;
  assign m08_couplers_to_m08_couplers_ARADDR = S_AXI_araddr[31:0];
  assign m08_couplers_to_m08_couplers_ARREADY = M_AXI_arready[0];
  assign m08_couplers_to_m08_couplers_ARVALID = S_AXI_arvalid[0];
  assign m08_couplers_to_m08_couplers_AWADDR = S_AXI_awaddr[31:0];
  assign m08_couplers_to_m08_couplers_AWREADY = M_AXI_awready[0];
  assign m08_couplers_to_m08_couplers_AWVALID = S_AXI_awvalid[0];
  assign m08_couplers_to_m08_couplers_BREADY = S_AXI_bready[0];
  assign m08_couplers_to_m08_couplers_BRESP = M_AXI_bresp[1:0];
  assign m08_couplers_to_m08_couplers_BVALID = M_AXI_bvalid[0];
  assign m08_couplers_to_m08_couplers_RDATA = M_AXI_rdata[31:0];
  assign m08_couplers_to_m08_couplers_RREADY = S_AXI_rready[0];
  assign m08_couplers_to_m08_couplers_RRESP = M_AXI_rresp[1:0];
  assign m08_couplers_to_m08_couplers_RVALID = M_AXI_rvalid[0];
  assign m08_couplers_to_m08_couplers_WDATA = S_AXI_wdata[31:0];
  assign m08_couplers_to_m08_couplers_WREADY = M_AXI_wready[0];
  assign m08_couplers_to_m08_couplers_WSTRB = S_AXI_wstrb[3:0];
  assign m08_couplers_to_m08_couplers_WVALID = S_AXI_wvalid[0];
endmodule

module m09_couplers_imp_1LMJHCF
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arready,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awready,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wready,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [31:0]M_AXI_araddr;
  input M_AXI_arready;
  output M_AXI_arvalid;
  output [31:0]M_AXI_awaddr;
  input M_AXI_awready;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input M_AXI_wready;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [31:0]S_AXI_araddr;
  output S_AXI_arready;
  input S_AXI_arvalid;
  input [31:0]S_AXI_awaddr;
  output S_AXI_awready;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  output S_AXI_wready;
  input S_AXI_wvalid;

  wire [31:0]m09_couplers_to_m09_couplers_ARADDR;
  wire m09_couplers_to_m09_couplers_ARREADY;
  wire m09_couplers_to_m09_couplers_ARVALID;
  wire [31:0]m09_couplers_to_m09_couplers_AWADDR;
  wire m09_couplers_to_m09_couplers_AWREADY;
  wire m09_couplers_to_m09_couplers_AWVALID;
  wire m09_couplers_to_m09_couplers_BREADY;
  wire [1:0]m09_couplers_to_m09_couplers_BRESP;
  wire m09_couplers_to_m09_couplers_BVALID;
  wire [31:0]m09_couplers_to_m09_couplers_RDATA;
  wire m09_couplers_to_m09_couplers_RREADY;
  wire [1:0]m09_couplers_to_m09_couplers_RRESP;
  wire m09_couplers_to_m09_couplers_RVALID;
  wire [31:0]m09_couplers_to_m09_couplers_WDATA;
  wire m09_couplers_to_m09_couplers_WREADY;
  wire m09_couplers_to_m09_couplers_WVALID;

  assign M_AXI_araddr[31:0] = m09_couplers_to_m09_couplers_ARADDR;
  assign M_AXI_arvalid = m09_couplers_to_m09_couplers_ARVALID;
  assign M_AXI_awaddr[31:0] = m09_couplers_to_m09_couplers_AWADDR;
  assign M_AXI_awvalid = m09_couplers_to_m09_couplers_AWVALID;
  assign M_AXI_bready = m09_couplers_to_m09_couplers_BREADY;
  assign M_AXI_rready = m09_couplers_to_m09_couplers_RREADY;
  assign M_AXI_wdata[31:0] = m09_couplers_to_m09_couplers_WDATA;
  assign M_AXI_wvalid = m09_couplers_to_m09_couplers_WVALID;
  assign S_AXI_arready = m09_couplers_to_m09_couplers_ARREADY;
  assign S_AXI_awready = m09_couplers_to_m09_couplers_AWREADY;
  assign S_AXI_bresp[1:0] = m09_couplers_to_m09_couplers_BRESP;
  assign S_AXI_bvalid = m09_couplers_to_m09_couplers_BVALID;
  assign S_AXI_rdata[31:0] = m09_couplers_to_m09_couplers_RDATA;
  assign S_AXI_rresp[1:0] = m09_couplers_to_m09_couplers_RRESP;
  assign S_AXI_rvalid = m09_couplers_to_m09_couplers_RVALID;
  assign S_AXI_wready = m09_couplers_to_m09_couplers_WREADY;
  assign m09_couplers_to_m09_couplers_ARADDR = S_AXI_araddr[31:0];
  assign m09_couplers_to_m09_couplers_ARREADY = M_AXI_arready;
  assign m09_couplers_to_m09_couplers_ARVALID = S_AXI_arvalid;
  assign m09_couplers_to_m09_couplers_AWADDR = S_AXI_awaddr[31:0];
  assign m09_couplers_to_m09_couplers_AWREADY = M_AXI_awready;
  assign m09_couplers_to_m09_couplers_AWVALID = S_AXI_awvalid;
  assign m09_couplers_to_m09_couplers_BREADY = S_AXI_bready;
  assign m09_couplers_to_m09_couplers_BRESP = M_AXI_bresp[1:0];
  assign m09_couplers_to_m09_couplers_BVALID = M_AXI_bvalid;
  assign m09_couplers_to_m09_couplers_RDATA = M_AXI_rdata[31:0];
  assign m09_couplers_to_m09_couplers_RREADY = S_AXI_rready;
  assign m09_couplers_to_m09_couplers_RRESP = M_AXI_rresp[1:0];
  assign m09_couplers_to_m09_couplers_RVALID = M_AXI_rvalid;
  assign m09_couplers_to_m09_couplers_WDATA = S_AXI_wdata[31:0];
  assign m09_couplers_to_m09_couplers_WREADY = M_AXI_wready;
  assign m09_couplers_to_m09_couplers_WVALID = S_AXI_wvalid;
endmodule

module new_write_to_ram_imp_XHAFDQ
   (Din,
    S_AXIS_REF_0_0_tdata,
    S_AXIS_REF_0_0_tvalid,
    aclk,
    adc_out_A,
    adc_out_B,
    aresetn,
    decimation,
    enableFIR,
    iq_sts,
    keep_alive_aresetn,
    m_axi_awaddr,
    m_axi_awburst,
    m_axi_awcache,
    m_axi_awid,
    m_axi_awlen,
    m_axi_awready,
    m_axi_awsize,
    m_axi_awvalid,
    m_axi_bready,
    m_axi_bvalid,
    m_axi_wdata,
    m_axi_wid,
    m_axi_wlast,
    m_axi_wready,
    m_axi_wstrb,
    m_axi_wvalid,
    s_axis_data_tvalid,
    sts_data);
  input [31:0]Din;
  input [31:0]S_AXIS_REF_0_0_tdata;
  input S_AXIS_REF_0_0_tvalid;
  input aclk;
  output [15:0]adc_out_A;
  output [15:0]adc_out_B;
  input aresetn;
  input [15:0]decimation;
  input enableFIR;
  output [95:0]iq_sts;
  input keep_alive_aresetn;
  output [31:0]m_axi_awaddr;
  output [1:0]m_axi_awburst;
  output [3:0]m_axi_awcache;
  output [5:0]m_axi_awid;
  output [3:0]m_axi_awlen;
  input m_axi_awready;
  output [2:0]m_axi_awsize;
  output m_axi_awvalid;
  output m_axi_bready;
  input m_axi_bvalid;
  output [63:0]m_axi_wdata;
  output [5:0]m_axi_wid;
  output m_axi_wlast;
  input m_axi_wready;
  output [7:0]m_axi_wstrb;
  output m_axi_wvalid;
  input s_axis_data_tvalid;
  output [63:0]sts_data;

  wire [31:0]Conn1_TDATA;
  wire Conn1_TVALID;
  wire [13:0]In0_1;
  wire aresetn3_1;
  wire [63:0]axis_dwidth_converter_0_M_AXIS_TDATA;
  wire axis_dwidth_converter_0_M_AXIS_TREADY;
  wire axis_dwidth_converter_0_M_AXIS_TVALID;
  wire [31:0]axis_ram_writer_1_M_AXI_AWADDR;
  wire [1:0]axis_ram_writer_1_M_AXI_AWBURST;
  wire [3:0]axis_ram_writer_1_M_AXI_AWCACHE;
  wire [5:0]axis_ram_writer_1_M_AXI_AWID;
  wire [3:0]axis_ram_writer_1_M_AXI_AWLEN;
  wire axis_ram_writer_1_M_AXI_AWREADY;
  wire [2:0]axis_ram_writer_1_M_AXI_AWSIZE;
  wire axis_ram_writer_1_M_AXI_AWVALID;
  wire axis_ram_writer_1_M_AXI_BREADY;
  wire axis_ram_writer_1_M_AXI_BVALID;
  wire [63:0]axis_ram_writer_1_M_AXI_WDATA;
  wire [5:0]axis_ram_writer_1_M_AXI_WID;
  wire axis_ram_writer_1_M_AXI_WLAST;
  wire axis_ram_writer_1_M_AXI_WREADY;
  wire [7:0]axis_ram_writer_1_M_AXI_WSTRB;
  wire axis_ram_writer_1_M_AXI_WVALID;
  wire [63:0]axis_ram_writer_1_sts_total_data;
  wire [31:0]axis_red_pitaya_adc_1_m_axis_tdata;
  wire axis_red_pitaya_adc_1_m_axis_tvalid;
  wire [23:0]axis_subset_converter_0_M_AXIS_TDATA;
  wire axis_subset_converter_0_M_AXIS_TVALID;
  wire [15:0]axis_variable_2_M_AXIS_TDATA;
  wire axis_variable_2_M_AXIS_TREADY;
  wire axis_variable_2_M_AXIS_TVALID;
  wire [15:0]axis_variable_decimation_B_M_AXIS_TDATA;
  wire axis_variable_decimation_B_M_AXIS_TREADY;
  wire axis_variable_decimation_B_M_AXIS_TVALID;
  wire [0:0]bypass_multiplexer_1_outsignal;
  wire [15:0]cic_compiler_A_m_axis_data_tdata;
  wire cic_compiler_A_m_axis_data_tvalid;
  wire [15:0]cic_compiler_B_m_axis_data_tdata;
  wire cic_compiler_B_m_axis_data_tvalid;
  wire clk_wiz_0_clk_internal;
  wire [23:0]dc_block_0_m_axis_TDATA;
  wire dc_block_0_m_axis_TVALID;
  wire [15:0]decimation_1;
  wire enableFIR_1;
  wire [47:0]fir_compiler_1_m_axis_data_tdata;
  wire fir_compiler_1_m_axis_data_tvalid;
  wire [31:0]fir_out_sat_0_dout;
  wire [47:0]iq_demod_0_M_AXIS_DOUT_0_TDATA;
  wire iq_demod_0_M_AXIS_DOUT_0_TVALID;
  wire [95:0]iq_result_hold_0_sts_data;
  wire rst_ps7_0_125M_peripheral_aresetn;
  wire [15:0]sign_extend_A_dout;
  wire [15:0]sign_extend_B_dout;
  wire [0:0]util_vector_logic_0_Res;
  wire [7:0]util_vector_logic_1_Res;
  wire [31:0]xlconcat_1_dout;
  wire [31:0]xlconcat_3_dout;
  wire [31:0]xlconstant_2_dout;
  wire [13:0]xlslice_B_Dout;
  wire [15:0]xlslice_out_A_Dout;
  wire [15:0]xlslice_out_B_Dout;

  assign Conn1_TDATA = S_AXIS_REF_0_0_tdata[31:0];
  assign Conn1_TVALID = S_AXIS_REF_0_0_tvalid;
  assign adc_out_A[15:0] = xlslice_out_A_Dout;
  assign adc_out_B[15:0] = xlslice_out_B_Dout;
  assign aresetn3_1 = keep_alive_aresetn;
  assign axis_ram_writer_1_M_AXI_AWREADY = m_axi_awready;
  assign axis_ram_writer_1_M_AXI_BVALID = m_axi_bvalid;
  assign axis_ram_writer_1_M_AXI_WREADY = m_axi_wready;
  assign axis_red_pitaya_adc_1_m_axis_tdata = Din[31:0];
  assign axis_red_pitaya_adc_1_m_axis_tvalid = s_axis_data_tvalid;
  assign clk_wiz_0_clk_internal = aclk;
  assign decimation_1 = decimation[15:0];
  assign enableFIR_1 = enableFIR;
  assign iq_sts[95:0] = iq_result_hold_0_sts_data;
  assign m_axi_awaddr[31:0] = axis_ram_writer_1_M_AXI_AWADDR;
  assign m_axi_awburst[1:0] = axis_ram_writer_1_M_AXI_AWBURST;
  assign m_axi_awcache[3:0] = axis_ram_writer_1_M_AXI_AWCACHE;
  assign m_axi_awid[5:0] = axis_ram_writer_1_M_AXI_AWID;
  assign m_axi_awlen[3:0] = axis_ram_writer_1_M_AXI_AWLEN;
  assign m_axi_awsize[2:0] = axis_ram_writer_1_M_AXI_AWSIZE;
  assign m_axi_awvalid = axis_ram_writer_1_M_AXI_AWVALID;
  assign m_axi_bready = axis_ram_writer_1_M_AXI_BREADY;
  assign m_axi_wdata[63:0] = axis_ram_writer_1_M_AXI_WDATA;
  assign m_axi_wid[5:0] = axis_ram_writer_1_M_AXI_WID;
  assign m_axi_wlast = axis_ram_writer_1_M_AXI_WLAST;
  assign m_axi_wstrb[7:0] = axis_ram_writer_1_M_AXI_WSTRB;
  assign m_axi_wvalid = axis_ram_writer_1_M_AXI_WVALID;
  assign rst_ps7_0_125M_peripheral_aresetn = aresetn;
  assign sts_data[63:0] = axis_ram_writer_1_sts_total_data;
  system_axis_dwidth_converter_0_3 axis_dwidth_converter_0
       (.aclk(clk_wiz_0_clk_internal),
        .aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .m_axis_tdata(axis_dwidth_converter_0_M_AXIS_TDATA),
        .m_axis_tready(axis_dwidth_converter_0_M_AXIS_TREADY),
        .m_axis_tvalid(axis_dwidth_converter_0_M_AXIS_TVALID),
        .s_axis_tdata(xlconcat_3_dout),
        .s_axis_tvalid(bypass_multiplexer_1_outsignal));
  system_axis_ram_writer_1_3 axis_ram_writer_1
       (.aclk(clk_wiz_0_clk_internal),
        .aresetn(util_vector_logic_1_Res[0]),
        .cfg_data(xlconstant_2_dout),
        .m_axi_awaddr(axis_ram_writer_1_M_AXI_AWADDR),
        .m_axi_awburst(axis_ram_writer_1_M_AXI_AWBURST),
        .m_axi_awcache(axis_ram_writer_1_M_AXI_AWCACHE),
        .m_axi_awid(axis_ram_writer_1_M_AXI_AWID),
        .m_axi_awlen(axis_ram_writer_1_M_AXI_AWLEN),
        .m_axi_awready(axis_ram_writer_1_M_AXI_AWREADY),
        .m_axi_awsize(axis_ram_writer_1_M_AXI_AWSIZE),
        .m_axi_awvalid(axis_ram_writer_1_M_AXI_AWVALID),
        .m_axi_bready(axis_ram_writer_1_M_AXI_BREADY),
        .m_axi_bvalid(axis_ram_writer_1_M_AXI_BVALID),
        .m_axi_wdata(axis_ram_writer_1_M_AXI_WDATA),
        .m_axi_wid(axis_ram_writer_1_M_AXI_WID),
        .m_axi_wlast(axis_ram_writer_1_M_AXI_WLAST),
        .m_axi_wready(axis_ram_writer_1_M_AXI_WREADY),
        .m_axi_wstrb(axis_ram_writer_1_M_AXI_WSTRB),
        .m_axi_wvalid(axis_ram_writer_1_M_AXI_WVALID),
        .s_axis_tdata(axis_dwidth_converter_0_M_AXIS_TDATA),
        .s_axis_tready(axis_dwidth_converter_0_M_AXIS_TREADY),
        .s_axis_tvalid(axis_dwidth_converter_0_M_AXIS_TVALID),
        .sts_total_data(axis_ram_writer_1_sts_total_data));
  system_axis_subset_converter_0_2 axis_subset_converter_0
       (.aclk(clk_wiz_0_clk_internal),
        .aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .m_axis_tdata(axis_subset_converter_0_M_AXIS_TDATA),
        .m_axis_tvalid(axis_subset_converter_0_M_AXIS_TVALID),
        .s_axis_tdata(fir_compiler_1_m_axis_data_tdata),
        .s_axis_tvalid(fir_compiler_1_m_axis_data_tvalid));
  system_axis_variable_decimation_A_3 axis_variable_decimation_A
       (.aclk(clk_wiz_0_clk_internal),
        .aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .cfg_data(decimation_1),
        .m_axis_tdata(axis_variable_2_M_AXIS_TDATA),
        .m_axis_tready(axis_variable_2_M_AXIS_TREADY),
        .m_axis_tvalid(axis_variable_2_M_AXIS_TVALID));
  system_axis_variable_decimation_B_3 axis_variable_decimation_B
       (.aclk(clk_wiz_0_clk_internal),
        .aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .cfg_data(decimation_1),
        .m_axis_tdata(axis_variable_decimation_B_M_AXIS_TDATA),
        .m_axis_tready(axis_variable_decimation_B_M_AXIS_TREADY),
        .m_axis_tvalid(axis_variable_decimation_B_M_AXIS_TVALID));
  system_bypass_multiplexer_0_3 bypass_multiplexer_0
       (.aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .clk(clk_wiz_0_clk_internal),
        .idx(enableFIR_1),
        .insignal0(fir_out_sat_0_dout),
        .insignal1(xlconcat_1_dout),
        .outsignal(xlconcat_3_dout));
  system_bypass_multiplexer_1_3 bypass_multiplexer_1
       (.aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .clk(clk_wiz_0_clk_internal),
        .idx(enableFIR_1),
        .insignal0(fir_compiler_1_m_axis_data_tvalid),
        .insignal1(util_vector_logic_0_Res),
        .outsignal(bypass_multiplexer_1_outsignal));
  system_cic_compiler_A_3 cic_compiler_A
       (.aclk(clk_wiz_0_clk_internal),
        .aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .m_axis_data_tdata(cic_compiler_A_m_axis_data_tdata),
        .m_axis_data_tvalid(cic_compiler_A_m_axis_data_tvalid),
        .s_axis_config_tdata(axis_variable_2_M_AXIS_TDATA),
        .s_axis_config_tready(axis_variable_2_M_AXIS_TREADY),
        .s_axis_config_tvalid(axis_variable_2_M_AXIS_TVALID),
        .s_axis_data_tdata(sign_extend_A_dout),
        .s_axis_data_tvalid(axis_red_pitaya_adc_1_m_axis_tvalid));
  system_cic_compiler_B_3 cic_compiler_B
       (.aclk(clk_wiz_0_clk_internal),
        .aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .m_axis_data_tdata(cic_compiler_B_m_axis_data_tdata),
        .m_axis_data_tvalid(cic_compiler_B_m_axis_data_tvalid),
        .s_axis_config_tdata(axis_variable_decimation_B_M_AXIS_TDATA),
        .s_axis_config_tready(axis_variable_decimation_B_M_AXIS_TREADY),
        .s_axis_config_tvalid(axis_variable_decimation_B_M_AXIS_TVALID),
        .s_axis_data_tdata(sign_extend_B_dout),
        .s_axis_data_tvalid(axis_red_pitaya_adc_1_m_axis_tvalid));
  system_dc_block_0_0 dc_block_0
       (.aclk(clk_wiz_0_clk_internal),
        .aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .m_axis_tdata(dc_block_0_m_axis_TDATA),
        .m_axis_tvalid(dc_block_0_m_axis_TVALID),
        .s_axis_tdata(axis_subset_converter_0_M_AXIS_TDATA),
        .s_axis_tvalid(axis_subset_converter_0_M_AXIS_TVALID));
  system_fir_compiler_1_3 fir_compiler_1
       (.aclk(clk_wiz_0_clk_internal),
        .aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .m_axis_data_tdata(fir_compiler_1_m_axis_data_tdata),
        .m_axis_data_tvalid(fir_compiler_1_m_axis_data_tvalid),
        .s_axis_data_tdata(xlconcat_1_dout),
        .s_axis_data_tvalid(util_vector_logic_0_Res));
  system_fir_out_sat_0_2 fir_out_sat_0
       (.dout(fir_out_sat_0_dout),
        .fir_tdata(fir_compiler_1_m_axis_data_tdata));
  iq_demod_inst_2 iq_demod_0
       (.M_AXIS_DOUT_0_tdata(iq_demod_0_M_AXIS_DOUT_0_TDATA),
        .M_AXIS_DOUT_0_tvalid(iq_demod_0_M_AXIS_DOUT_0_TVALID),
        .S_AXIS_DATA_0_tdata(dc_block_0_m_axis_TDATA),
        .S_AXIS_DATA_0_tvalid(dc_block_0_m_axis_TVALID),
        .S_AXIS_REF_0_tdata(Conn1_TDATA),
        .S_AXIS_REF_0_tvalid(Conn1_TVALID),
        .aclk_0(clk_wiz_0_clk_internal),
        .aresetn_0(rst_ps7_0_125M_peripheral_aresetn));
  system_iq_result_hold_0_2 iq_result_hold_0
       (.aclk(clk_wiz_0_clk_internal),
        .aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .s_axis_tdata(iq_demod_0_M_AXIS_DOUT_0_TDATA),
        .s_axis_tvalid(iq_demod_0_M_AXIS_DOUT_0_TVALID),
        .sts_data(iq_result_hold_0_sts_data));
  sign_extend_A_imp_ZIVB98 sign_extend_A
       (.In0(In0_1),
        .dout(sign_extend_A_dout));
  sign_extend_B_imp_1DCQVJ5 sign_extend_B
       (.In0(xlslice_B_Dout),
        .dout(sign_extend_B_dout));
  system_util_vector_logic_0_6 util_vector_logic_0
       (.Op1(cic_compiler_A_m_axis_data_tvalid),
        .Op2(cic_compiler_B_m_axis_data_tvalid),
        .Res(util_vector_logic_0_Res));
  system_util_vector_logic_1_6 util_vector_logic_1
       (.Op1({rst_ps7_0_125M_peripheral_aresetn,rst_ps7_0_125M_peripheral_aresetn,rst_ps7_0_125M_peripheral_aresetn,rst_ps7_0_125M_peripheral_aresetn,rst_ps7_0_125M_peripheral_aresetn,rst_ps7_0_125M_peripheral_aresetn,rst_ps7_0_125M_peripheral_aresetn,rst_ps7_0_125M_peripheral_aresetn}),
        .Op2({aresetn3_1,aresetn3_1,aresetn3_1,aresetn3_1,aresetn3_1,aresetn3_1,aresetn3_1,aresetn3_1}),
        .Res(util_vector_logic_1_Res));
  system_xlconcat_1_5 xlconcat_1
       (.In0(cic_compiler_A_m_axis_data_tdata),
        .In1(cic_compiler_B_m_axis_data_tdata),
        .dout(xlconcat_1_dout));
  system_xlconstant_2_4 xlconstant_2
       (.dout(xlconstant_2_dout));
  system_xlslice_A_3 xlslice_A
       (.Din(axis_red_pitaya_adc_1_m_axis_tdata),
        .Dout(In0_1));
  system_xlslice_B_3 xlslice_B
       (.Din(axis_red_pitaya_adc_1_m_axis_tdata),
        .Dout(xlslice_B_Dout));
  system_xlslice_out_A_3 xlslice_out_A
       (.Din(xlconcat_3_dout),
        .Dout(xlslice_out_A_Dout));
  system_xlslice_out_B_3 xlslice_out_B
       (.Din(xlconcat_3_dout),
        .Dout(xlslice_out_B_Dout));
endmodule

module s00_couplers_imp_ACAK74
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arprot,
    M_AXI_arready,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awprot,
    M_AXI_awready,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arburst,
    S_AXI_arcache,
    S_AXI_arid,
    S_AXI_arlen,
    S_AXI_arlock,
    S_AXI_arprot,
    S_AXI_arqos,
    S_AXI_arready,
    S_AXI_arsize,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awburst,
    S_AXI_awcache,
    S_AXI_awid,
    S_AXI_awlen,
    S_AXI_awlock,
    S_AXI_awprot,
    S_AXI_awqos,
    S_AXI_awready,
    S_AXI_awsize,
    S_AXI_awvalid,
    S_AXI_bid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rid,
    S_AXI_rlast,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wid,
    S_AXI_wlast,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [31:0]M_AXI_araddr;
  output [2:0]M_AXI_arprot;
  input M_AXI_arready;
  output M_AXI_arvalid;
  output [31:0]M_AXI_awaddr;
  output [2:0]M_AXI_awprot;
  input M_AXI_awready;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [31:0]M_AXI_rdata;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [31:0]M_AXI_wdata;
  input M_AXI_wready;
  output [3:0]M_AXI_wstrb;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [31:0]S_AXI_araddr;
  input [1:0]S_AXI_arburst;
  input [3:0]S_AXI_arcache;
  input [11:0]S_AXI_arid;
  input [3:0]S_AXI_arlen;
  input [1:0]S_AXI_arlock;
  input [2:0]S_AXI_arprot;
  input [3:0]S_AXI_arqos;
  output S_AXI_arready;
  input [2:0]S_AXI_arsize;
  input S_AXI_arvalid;
  input [31:0]S_AXI_awaddr;
  input [1:0]S_AXI_awburst;
  input [3:0]S_AXI_awcache;
  input [11:0]S_AXI_awid;
  input [3:0]S_AXI_awlen;
  input [1:0]S_AXI_awlock;
  input [2:0]S_AXI_awprot;
  input [3:0]S_AXI_awqos;
  output S_AXI_awready;
  input [2:0]S_AXI_awsize;
  input S_AXI_awvalid;
  output [11:0]S_AXI_bid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  output [11:0]S_AXI_rid;
  output S_AXI_rlast;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  input [11:0]S_AXI_wid;
  input S_AXI_wlast;
  output S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input S_AXI_wvalid;

  wire S_ACLK_1;
  wire S_ARESETN_1;
  wire [31:0]auto_pc_to_s00_couplers_ARADDR;
  wire [2:0]auto_pc_to_s00_couplers_ARPROT;
  wire auto_pc_to_s00_couplers_ARREADY;
  wire auto_pc_to_s00_couplers_ARVALID;
  wire [31:0]auto_pc_to_s00_couplers_AWADDR;
  wire [2:0]auto_pc_to_s00_couplers_AWPROT;
  wire auto_pc_to_s00_couplers_AWREADY;
  wire auto_pc_to_s00_couplers_AWVALID;
  wire auto_pc_to_s00_couplers_BREADY;
  wire [1:0]auto_pc_to_s00_couplers_BRESP;
  wire auto_pc_to_s00_couplers_BVALID;
  wire [31:0]auto_pc_to_s00_couplers_RDATA;
  wire auto_pc_to_s00_couplers_RREADY;
  wire [1:0]auto_pc_to_s00_couplers_RRESP;
  wire auto_pc_to_s00_couplers_RVALID;
  wire [31:0]auto_pc_to_s00_couplers_WDATA;
  wire auto_pc_to_s00_couplers_WREADY;
  wire [3:0]auto_pc_to_s00_couplers_WSTRB;
  wire auto_pc_to_s00_couplers_WVALID;
  wire [31:0]s00_couplers_to_auto_pc_ARADDR;
  wire [1:0]s00_couplers_to_auto_pc_ARBURST;
  wire [3:0]s00_couplers_to_auto_pc_ARCACHE;
  wire [11:0]s00_couplers_to_auto_pc_ARID;
  wire [3:0]s00_couplers_to_auto_pc_ARLEN;
  wire [1:0]s00_couplers_to_auto_pc_ARLOCK;
  wire [2:0]s00_couplers_to_auto_pc_ARPROT;
  wire [3:0]s00_couplers_to_auto_pc_ARQOS;
  wire s00_couplers_to_auto_pc_ARREADY;
  wire [2:0]s00_couplers_to_auto_pc_ARSIZE;
  wire s00_couplers_to_auto_pc_ARVALID;
  wire [31:0]s00_couplers_to_auto_pc_AWADDR;
  wire [1:0]s00_couplers_to_auto_pc_AWBURST;
  wire [3:0]s00_couplers_to_auto_pc_AWCACHE;
  wire [11:0]s00_couplers_to_auto_pc_AWID;
  wire [3:0]s00_couplers_to_auto_pc_AWLEN;
  wire [1:0]s00_couplers_to_auto_pc_AWLOCK;
  wire [2:0]s00_couplers_to_auto_pc_AWPROT;
  wire [3:0]s00_couplers_to_auto_pc_AWQOS;
  wire s00_couplers_to_auto_pc_AWREADY;
  wire [2:0]s00_couplers_to_auto_pc_AWSIZE;
  wire s00_couplers_to_auto_pc_AWVALID;
  wire [11:0]s00_couplers_to_auto_pc_BID;
  wire s00_couplers_to_auto_pc_BREADY;
  wire [1:0]s00_couplers_to_auto_pc_BRESP;
  wire s00_couplers_to_auto_pc_BVALID;
  wire [31:0]s00_couplers_to_auto_pc_RDATA;
  wire [11:0]s00_couplers_to_auto_pc_RID;
  wire s00_couplers_to_auto_pc_RLAST;
  wire s00_couplers_to_auto_pc_RREADY;
  wire [1:0]s00_couplers_to_auto_pc_RRESP;
  wire s00_couplers_to_auto_pc_RVALID;
  wire [31:0]s00_couplers_to_auto_pc_WDATA;
  wire [11:0]s00_couplers_to_auto_pc_WID;
  wire s00_couplers_to_auto_pc_WLAST;
  wire s00_couplers_to_auto_pc_WREADY;
  wire [3:0]s00_couplers_to_auto_pc_WSTRB;
  wire s00_couplers_to_auto_pc_WVALID;

  assign M_AXI_araddr[31:0] = auto_pc_to_s00_couplers_ARADDR;
  assign M_AXI_arprot[2:0] = auto_pc_to_s00_couplers_ARPROT;
  assign M_AXI_arvalid = auto_pc_to_s00_couplers_ARVALID;
  assign M_AXI_awaddr[31:0] = auto_pc_to_s00_couplers_AWADDR;
  assign M_AXI_awprot[2:0] = auto_pc_to_s00_couplers_AWPROT;
  assign M_AXI_awvalid = auto_pc_to_s00_couplers_AWVALID;
  assign M_AXI_bready = auto_pc_to_s00_couplers_BREADY;
  assign M_AXI_rready = auto_pc_to_s00_couplers_RREADY;
  assign M_AXI_wdata[31:0] = auto_pc_to_s00_couplers_WDATA;
  assign M_AXI_wstrb[3:0] = auto_pc_to_s00_couplers_WSTRB;
  assign M_AXI_wvalid = auto_pc_to_s00_couplers_WVALID;
  assign S_ACLK_1 = S_ACLK;
  assign S_ARESETN_1 = S_ARESETN;
  assign S_AXI_arready = s00_couplers_to_auto_pc_ARREADY;
  assign S_AXI_awready = s00_couplers_to_auto_pc_AWREADY;
  assign S_AXI_bid[11:0] = s00_couplers_to_auto_pc_BID;
  assign S_AXI_bresp[1:0] = s00_couplers_to_auto_pc_BRESP;
  assign S_AXI_bvalid = s00_couplers_to_auto_pc_BVALID;
  assign S_AXI_rdata[31:0] = s00_couplers_to_auto_pc_RDATA;
  assign S_AXI_rid[11:0] = s00_couplers_to_auto_pc_RID;
  assign S_AXI_rlast = s00_couplers_to_auto_pc_RLAST;
  assign S_AXI_rresp[1:0] = s00_couplers_to_auto_pc_RRESP;
  assign S_AXI_rvalid = s00_couplers_to_auto_pc_RVALID;
  assign S_AXI_wready = s00_couplers_to_auto_pc_WREADY;
  assign auto_pc_to_s00_couplers_ARREADY = M_AXI_arready;
  assign auto_pc_to_s00_couplers_AWREADY = M_AXI_awready;
  assign auto_pc_to_s00_couplers_BRESP = M_AXI_bresp[1:0];
  assign auto_pc_to_s00_couplers_BVALID = M_AXI_bvalid;
  assign auto_pc_to_s00_couplers_RDATA = M_AXI_rdata[31:0];
  assign auto_pc_to_s00_couplers_RRESP = M_AXI_rresp[1:0];
  assign auto_pc_to_s00_couplers_RVALID = M_AXI_rvalid;
  assign auto_pc_to_s00_couplers_WREADY = M_AXI_wready;
  assign s00_couplers_to_auto_pc_ARADDR = S_AXI_araddr[31:0];
  assign s00_couplers_to_auto_pc_ARBURST = S_AXI_arburst[1:0];
  assign s00_couplers_to_auto_pc_ARCACHE = S_AXI_arcache[3:0];
  assign s00_couplers_to_auto_pc_ARID = S_AXI_arid[11:0];
  assign s00_couplers_to_auto_pc_ARLEN = S_AXI_arlen[3:0];
  assign s00_couplers_to_auto_pc_ARLOCK = S_AXI_arlock[1:0];
  assign s00_couplers_to_auto_pc_ARPROT = S_AXI_arprot[2:0];
  assign s00_couplers_to_auto_pc_ARQOS = S_AXI_arqos[3:0];
  assign s00_couplers_to_auto_pc_ARSIZE = S_AXI_arsize[2:0];
  assign s00_couplers_to_auto_pc_ARVALID = S_AXI_arvalid;
  assign s00_couplers_to_auto_pc_AWADDR = S_AXI_awaddr[31:0];
  assign s00_couplers_to_auto_pc_AWBURST = S_AXI_awburst[1:0];
  assign s00_couplers_to_auto_pc_AWCACHE = S_AXI_awcache[3:0];
  assign s00_couplers_to_auto_pc_AWID = S_AXI_awid[11:0];
  assign s00_couplers_to_auto_pc_AWLEN = S_AXI_awlen[3:0];
  assign s00_couplers_to_auto_pc_AWLOCK = S_AXI_awlock[1:0];
  assign s00_couplers_to_auto_pc_AWPROT = S_AXI_awprot[2:0];
  assign s00_couplers_to_auto_pc_AWQOS = S_AXI_awqos[3:0];
  assign s00_couplers_to_auto_pc_AWSIZE = S_AXI_awsize[2:0];
  assign s00_couplers_to_auto_pc_AWVALID = S_AXI_awvalid;
  assign s00_couplers_to_auto_pc_BREADY = S_AXI_bready;
  assign s00_couplers_to_auto_pc_RREADY = S_AXI_rready;
  assign s00_couplers_to_auto_pc_WDATA = S_AXI_wdata[31:0];
  assign s00_couplers_to_auto_pc_WID = S_AXI_wid[11:0];
  assign s00_couplers_to_auto_pc_WLAST = S_AXI_wlast;
  assign s00_couplers_to_auto_pc_WSTRB = S_AXI_wstrb[3:0];
  assign s00_couplers_to_auto_pc_WVALID = S_AXI_wvalid;
  system_auto_pc_0 auto_pc
       (.aclk(S_ACLK_1),
        .aresetn(S_ARESETN_1),
        .m_axi_araddr(auto_pc_to_s00_couplers_ARADDR),
        .m_axi_arprot(auto_pc_to_s00_couplers_ARPROT),
        .m_axi_arready(auto_pc_to_s00_couplers_ARREADY),
        .m_axi_arvalid(auto_pc_to_s00_couplers_ARVALID),
        .m_axi_awaddr(auto_pc_to_s00_couplers_AWADDR),
        .m_axi_awprot(auto_pc_to_s00_couplers_AWPROT),
        .m_axi_awready(auto_pc_to_s00_couplers_AWREADY),
        .m_axi_awvalid(auto_pc_to_s00_couplers_AWVALID),
        .m_axi_bready(auto_pc_to_s00_couplers_BREADY),
        .m_axi_bresp(auto_pc_to_s00_couplers_BRESP),
        .m_axi_bvalid(auto_pc_to_s00_couplers_BVALID),
        .m_axi_rdata(auto_pc_to_s00_couplers_RDATA),
        .m_axi_rready(auto_pc_to_s00_couplers_RREADY),
        .m_axi_rresp(auto_pc_to_s00_couplers_RRESP),
        .m_axi_rvalid(auto_pc_to_s00_couplers_RVALID),
        .m_axi_wdata(auto_pc_to_s00_couplers_WDATA),
        .m_axi_wready(auto_pc_to_s00_couplers_WREADY),
        .m_axi_wstrb(auto_pc_to_s00_couplers_WSTRB),
        .m_axi_wvalid(auto_pc_to_s00_couplers_WVALID),
        .s_axi_araddr(s00_couplers_to_auto_pc_ARADDR),
        .s_axi_arburst(s00_couplers_to_auto_pc_ARBURST),
        .s_axi_arcache(s00_couplers_to_auto_pc_ARCACHE),
        .s_axi_arid(s00_couplers_to_auto_pc_ARID),
        .s_axi_arlen(s00_couplers_to_auto_pc_ARLEN),
        .s_axi_arlock(s00_couplers_to_auto_pc_ARLOCK),
        .s_axi_arprot(s00_couplers_to_auto_pc_ARPROT),
        .s_axi_arqos(s00_couplers_to_auto_pc_ARQOS),
        .s_axi_arready(s00_couplers_to_auto_pc_ARREADY),
        .s_axi_arsize(s00_couplers_to_auto_pc_ARSIZE),
        .s_axi_arvalid(s00_couplers_to_auto_pc_ARVALID),
        .s_axi_awaddr(s00_couplers_to_auto_pc_AWADDR),
        .s_axi_awburst(s00_couplers_to_auto_pc_AWBURST),
        .s_axi_awcache(s00_couplers_to_auto_pc_AWCACHE),
        .s_axi_awid(s00_couplers_to_auto_pc_AWID),
        .s_axi_awlen(s00_couplers_to_auto_pc_AWLEN),
        .s_axi_awlock(s00_couplers_to_auto_pc_AWLOCK),
        .s_axi_awprot(s00_couplers_to_auto_pc_AWPROT),
        .s_axi_awqos(s00_couplers_to_auto_pc_AWQOS),
        .s_axi_awready(s00_couplers_to_auto_pc_AWREADY),
        .s_axi_awsize(s00_couplers_to_auto_pc_AWSIZE),
        .s_axi_awvalid(s00_couplers_to_auto_pc_AWVALID),
        .s_axi_bid(s00_couplers_to_auto_pc_BID),
        .s_axi_bready(s00_couplers_to_auto_pc_BREADY),
        .s_axi_bresp(s00_couplers_to_auto_pc_BRESP),
        .s_axi_bvalid(s00_couplers_to_auto_pc_BVALID),
        .s_axi_rdata(s00_couplers_to_auto_pc_RDATA),
        .s_axi_rid(s00_couplers_to_auto_pc_RID),
        .s_axi_rlast(s00_couplers_to_auto_pc_RLAST),
        .s_axi_rready(s00_couplers_to_auto_pc_RREADY),
        .s_axi_rresp(s00_couplers_to_auto_pc_RRESP),
        .s_axi_rvalid(s00_couplers_to_auto_pc_RVALID),
        .s_axi_wdata(s00_couplers_to_auto_pc_WDATA),
        .s_axi_wid(s00_couplers_to_auto_pc_WID),
        .s_axi_wlast(s00_couplers_to_auto_pc_WLAST),
        .s_axi_wready(s00_couplers_to_auto_pc_WREADY),
        .s_axi_wstrb(s00_couplers_to_auto_pc_WSTRB),
        .s_axi_wvalid(s00_couplers_to_auto_pc_WVALID));
endmodule

module s00_couplers_imp_HSM552
   (M_ACLK,
    M_ARESETN,
    M_AXI_araddr,
    M_AXI_arburst,
    M_AXI_arcache,
    M_AXI_arlen,
    M_AXI_arlock,
    M_AXI_arprot,
    M_AXI_arqos,
    M_AXI_arready,
    M_AXI_arsize,
    M_AXI_arvalid,
    M_AXI_awaddr,
    M_AXI_awburst,
    M_AXI_awcache,
    M_AXI_awlen,
    M_AXI_awlock,
    M_AXI_awprot,
    M_AXI_awqos,
    M_AXI_awready,
    M_AXI_awsize,
    M_AXI_awvalid,
    M_AXI_bready,
    M_AXI_bresp,
    M_AXI_bvalid,
    M_AXI_rdata,
    M_AXI_rlast,
    M_AXI_rready,
    M_AXI_rresp,
    M_AXI_rvalid,
    M_AXI_wdata,
    M_AXI_wlast,
    M_AXI_wready,
    M_AXI_wstrb,
    M_AXI_wvalid,
    S_ACLK,
    S_ARESETN,
    S_AXI_araddr,
    S_AXI_arburst,
    S_AXI_arcache,
    S_AXI_arid,
    S_AXI_arlen,
    S_AXI_arlock,
    S_AXI_arprot,
    S_AXI_arqos,
    S_AXI_arready,
    S_AXI_arsize,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awburst,
    S_AXI_awcache,
    S_AXI_awid,
    S_AXI_awlen,
    S_AXI_awlock,
    S_AXI_awprot,
    S_AXI_awqos,
    S_AXI_awready,
    S_AXI_awsize,
    S_AXI_awvalid,
    S_AXI_bid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rid,
    S_AXI_rlast,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wid,
    S_AXI_wlast,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid);
  input M_ACLK;
  input M_ARESETN;
  output [31:0]M_AXI_araddr;
  output [1:0]M_AXI_arburst;
  output [3:0]M_AXI_arcache;
  output [7:0]M_AXI_arlen;
  output [0:0]M_AXI_arlock;
  output [2:0]M_AXI_arprot;
  output [3:0]M_AXI_arqos;
  input M_AXI_arready;
  output [2:0]M_AXI_arsize;
  output M_AXI_arvalid;
  output [31:0]M_AXI_awaddr;
  output [1:0]M_AXI_awburst;
  output [3:0]M_AXI_awcache;
  output [7:0]M_AXI_awlen;
  output [0:0]M_AXI_awlock;
  output [2:0]M_AXI_awprot;
  output [3:0]M_AXI_awqos;
  input M_AXI_awready;
  output [2:0]M_AXI_awsize;
  output M_AXI_awvalid;
  output M_AXI_bready;
  input [1:0]M_AXI_bresp;
  input M_AXI_bvalid;
  input [127:0]M_AXI_rdata;
  input M_AXI_rlast;
  output M_AXI_rready;
  input [1:0]M_AXI_rresp;
  input M_AXI_rvalid;
  output [127:0]M_AXI_wdata;
  output M_AXI_wlast;
  input M_AXI_wready;
  output [15:0]M_AXI_wstrb;
  output M_AXI_wvalid;
  input S_ACLK;
  input S_ARESETN;
  input [31:0]S_AXI_araddr;
  input [1:0]S_AXI_arburst;
  input [3:0]S_AXI_arcache;
  input [11:0]S_AXI_arid;
  input [3:0]S_AXI_arlen;
  input [1:0]S_AXI_arlock;
  input [2:0]S_AXI_arprot;
  input [3:0]S_AXI_arqos;
  output S_AXI_arready;
  input [2:0]S_AXI_arsize;
  input S_AXI_arvalid;
  input [31:0]S_AXI_awaddr;
  input [1:0]S_AXI_awburst;
  input [3:0]S_AXI_awcache;
  input [11:0]S_AXI_awid;
  input [3:0]S_AXI_awlen;
  input [1:0]S_AXI_awlock;
  input [2:0]S_AXI_awprot;
  input [3:0]S_AXI_awqos;
  output S_AXI_awready;
  input [2:0]S_AXI_awsize;
  input S_AXI_awvalid;
  output [11:0]S_AXI_bid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  output [11:0]S_AXI_rid;
  output S_AXI_rlast;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  input [11:0]S_AXI_wid;
  input S_AXI_wlast;
  output S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input S_AXI_wvalid;

  wire M_ACLK_1;
  wire M_ARESETN_1;
  wire S_ACLK_1;
  wire S_ARESETN_1;
  wire [31:0]auto_pc_to_auto_us_df_ARADDR;
  wire [1:0]auto_pc_to_auto_us_df_ARBURST;
  wire [3:0]auto_pc_to_auto_us_df_ARCACHE;
  wire [11:0]auto_pc_to_auto_us_df_ARID;
  wire [7:0]auto_pc_to_auto_us_df_ARLEN;
  wire [0:0]auto_pc_to_auto_us_df_ARLOCK;
  wire [2:0]auto_pc_to_auto_us_df_ARPROT;
  wire [3:0]auto_pc_to_auto_us_df_ARQOS;
  wire auto_pc_to_auto_us_df_ARREADY;
  wire [3:0]auto_pc_to_auto_us_df_ARREGION;
  wire [2:0]auto_pc_to_auto_us_df_ARSIZE;
  wire auto_pc_to_auto_us_df_ARVALID;
  wire [31:0]auto_pc_to_auto_us_df_AWADDR;
  wire [1:0]auto_pc_to_auto_us_df_AWBURST;
  wire [3:0]auto_pc_to_auto_us_df_AWCACHE;
  wire [11:0]auto_pc_to_auto_us_df_AWID;
  wire [7:0]auto_pc_to_auto_us_df_AWLEN;
  wire [0:0]auto_pc_to_auto_us_df_AWLOCK;
  wire [2:0]auto_pc_to_auto_us_df_AWPROT;
  wire [3:0]auto_pc_to_auto_us_df_AWQOS;
  wire auto_pc_to_auto_us_df_AWREADY;
  wire [3:0]auto_pc_to_auto_us_df_AWREGION;
  wire [2:0]auto_pc_to_auto_us_df_AWSIZE;
  wire auto_pc_to_auto_us_df_AWVALID;
  wire [11:0]auto_pc_to_auto_us_df_BID;
  wire auto_pc_to_auto_us_df_BREADY;
  wire [1:0]auto_pc_to_auto_us_df_BRESP;
  wire auto_pc_to_auto_us_df_BVALID;
  wire [31:0]auto_pc_to_auto_us_df_RDATA;
  wire [11:0]auto_pc_to_auto_us_df_RID;
  wire auto_pc_to_auto_us_df_RLAST;
  wire auto_pc_to_auto_us_df_RREADY;
  wire [1:0]auto_pc_to_auto_us_df_RRESP;
  wire auto_pc_to_auto_us_df_RVALID;
  wire [31:0]auto_pc_to_auto_us_df_WDATA;
  wire auto_pc_to_auto_us_df_WLAST;
  wire auto_pc_to_auto_us_df_WREADY;
  wire [3:0]auto_pc_to_auto_us_df_WSTRB;
  wire auto_pc_to_auto_us_df_WVALID;
  wire [31:0]auto_us_df_to_s00_couplers_ARADDR;
  wire [1:0]auto_us_df_to_s00_couplers_ARBURST;
  wire [3:0]auto_us_df_to_s00_couplers_ARCACHE;
  wire [7:0]auto_us_df_to_s00_couplers_ARLEN;
  wire [0:0]auto_us_df_to_s00_couplers_ARLOCK;
  wire [2:0]auto_us_df_to_s00_couplers_ARPROT;
  wire [3:0]auto_us_df_to_s00_couplers_ARQOS;
  wire auto_us_df_to_s00_couplers_ARREADY;
  wire [2:0]auto_us_df_to_s00_couplers_ARSIZE;
  wire auto_us_df_to_s00_couplers_ARVALID;
  wire [31:0]auto_us_df_to_s00_couplers_AWADDR;
  wire [1:0]auto_us_df_to_s00_couplers_AWBURST;
  wire [3:0]auto_us_df_to_s00_couplers_AWCACHE;
  wire [7:0]auto_us_df_to_s00_couplers_AWLEN;
  wire [0:0]auto_us_df_to_s00_couplers_AWLOCK;
  wire [2:0]auto_us_df_to_s00_couplers_AWPROT;
  wire [3:0]auto_us_df_to_s00_couplers_AWQOS;
  wire auto_us_df_to_s00_couplers_AWREADY;
  wire [2:0]auto_us_df_to_s00_couplers_AWSIZE;
  wire auto_us_df_to_s00_couplers_AWVALID;
  wire auto_us_df_to_s00_couplers_BREADY;
  wire [1:0]auto_us_df_to_s00_couplers_BRESP;
  wire auto_us_df_to_s00_couplers_BVALID;
  wire [127:0]auto_us_df_to_s00_couplers_RDATA;
  wire auto_us_df_to_s00_couplers_RLAST;
  wire auto_us_df_to_s00_couplers_RREADY;
  wire [1:0]auto_us_df_to_s00_couplers_RRESP;
  wire auto_us_df_to_s00_couplers_RVALID;
  wire [127:0]auto_us_df_to_s00_couplers_WDATA;
  wire auto_us_df_to_s00_couplers_WLAST;
  wire auto_us_df_to_s00_couplers_WREADY;
  wire [15:0]auto_us_df_to_s00_couplers_WSTRB;
  wire auto_us_df_to_s00_couplers_WVALID;
  wire [31:0]s00_couplers_to_auto_pc_ARADDR;
  wire [1:0]s00_couplers_to_auto_pc_ARBURST;
  wire [3:0]s00_couplers_to_auto_pc_ARCACHE;
  wire [11:0]s00_couplers_to_auto_pc_ARID;
  wire [3:0]s00_couplers_to_auto_pc_ARLEN;
  wire [1:0]s00_couplers_to_auto_pc_ARLOCK;
  wire [2:0]s00_couplers_to_auto_pc_ARPROT;
  wire [3:0]s00_couplers_to_auto_pc_ARQOS;
  wire s00_couplers_to_auto_pc_ARREADY;
  wire [2:0]s00_couplers_to_auto_pc_ARSIZE;
  wire s00_couplers_to_auto_pc_ARVALID;
  wire [31:0]s00_couplers_to_auto_pc_AWADDR;
  wire [1:0]s00_couplers_to_auto_pc_AWBURST;
  wire [3:0]s00_couplers_to_auto_pc_AWCACHE;
  wire [11:0]s00_couplers_to_auto_pc_AWID;
  wire [3:0]s00_couplers_to_auto_pc_AWLEN;
  wire [1:0]s00_couplers_to_auto_pc_AWLOCK;
  wire [2:0]s00_couplers_to_auto_pc_AWPROT;
  wire [3:0]s00_couplers_to_auto_pc_AWQOS;
  wire s00_couplers_to_auto_pc_AWREADY;
  wire [2:0]s00_couplers_to_auto_pc_AWSIZE;
  wire s00_couplers_to_auto_pc_AWVALID;
  wire [11:0]s00_couplers_to_auto_pc_BID;
  wire s00_couplers_to_auto_pc_BREADY;
  wire [1:0]s00_couplers_to_auto_pc_BRESP;
  wire s00_couplers_to_auto_pc_BVALID;
  wire [31:0]s00_couplers_to_auto_pc_RDATA;
  wire [11:0]s00_couplers_to_auto_pc_RID;
  wire s00_couplers_to_auto_pc_RLAST;
  wire s00_couplers_to_auto_pc_RREADY;
  wire [1:0]s00_couplers_to_auto_pc_RRESP;
  wire s00_couplers_to_auto_pc_RVALID;
  wire [31:0]s00_couplers_to_auto_pc_WDATA;
  wire [11:0]s00_couplers_to_auto_pc_WID;
  wire s00_couplers_to_auto_pc_WLAST;
  wire s00_couplers_to_auto_pc_WREADY;
  wire [3:0]s00_couplers_to_auto_pc_WSTRB;
  wire s00_couplers_to_auto_pc_WVALID;

  assign M_ACLK_1 = M_ACLK;
  assign M_ARESETN_1 = M_ARESETN;
  assign M_AXI_araddr[31:0] = auto_us_df_to_s00_couplers_ARADDR;
  assign M_AXI_arburst[1:0] = auto_us_df_to_s00_couplers_ARBURST;
  assign M_AXI_arcache[3:0] = auto_us_df_to_s00_couplers_ARCACHE;
  assign M_AXI_arlen[7:0] = auto_us_df_to_s00_couplers_ARLEN;
  assign M_AXI_arlock[0] = auto_us_df_to_s00_couplers_ARLOCK;
  assign M_AXI_arprot[2:0] = auto_us_df_to_s00_couplers_ARPROT;
  assign M_AXI_arqos[3:0] = auto_us_df_to_s00_couplers_ARQOS;
  assign M_AXI_arsize[2:0] = auto_us_df_to_s00_couplers_ARSIZE;
  assign M_AXI_arvalid = auto_us_df_to_s00_couplers_ARVALID;
  assign M_AXI_awaddr[31:0] = auto_us_df_to_s00_couplers_AWADDR;
  assign M_AXI_awburst[1:0] = auto_us_df_to_s00_couplers_AWBURST;
  assign M_AXI_awcache[3:0] = auto_us_df_to_s00_couplers_AWCACHE;
  assign M_AXI_awlen[7:0] = auto_us_df_to_s00_couplers_AWLEN;
  assign M_AXI_awlock[0] = auto_us_df_to_s00_couplers_AWLOCK;
  assign M_AXI_awprot[2:0] = auto_us_df_to_s00_couplers_AWPROT;
  assign M_AXI_awqos[3:0] = auto_us_df_to_s00_couplers_AWQOS;
  assign M_AXI_awsize[2:0] = auto_us_df_to_s00_couplers_AWSIZE;
  assign M_AXI_awvalid = auto_us_df_to_s00_couplers_AWVALID;
  assign M_AXI_bready = auto_us_df_to_s00_couplers_BREADY;
  assign M_AXI_rready = auto_us_df_to_s00_couplers_RREADY;
  assign M_AXI_wdata[127:0] = auto_us_df_to_s00_couplers_WDATA;
  assign M_AXI_wlast = auto_us_df_to_s00_couplers_WLAST;
  assign M_AXI_wstrb[15:0] = auto_us_df_to_s00_couplers_WSTRB;
  assign M_AXI_wvalid = auto_us_df_to_s00_couplers_WVALID;
  assign S_ACLK_1 = S_ACLK;
  assign S_ARESETN_1 = S_ARESETN;
  assign S_AXI_arready = s00_couplers_to_auto_pc_ARREADY;
  assign S_AXI_awready = s00_couplers_to_auto_pc_AWREADY;
  assign S_AXI_bid[11:0] = s00_couplers_to_auto_pc_BID;
  assign S_AXI_bresp[1:0] = s00_couplers_to_auto_pc_BRESP;
  assign S_AXI_bvalid = s00_couplers_to_auto_pc_BVALID;
  assign S_AXI_rdata[31:0] = s00_couplers_to_auto_pc_RDATA;
  assign S_AXI_rid[11:0] = s00_couplers_to_auto_pc_RID;
  assign S_AXI_rlast = s00_couplers_to_auto_pc_RLAST;
  assign S_AXI_rresp[1:0] = s00_couplers_to_auto_pc_RRESP;
  assign S_AXI_rvalid = s00_couplers_to_auto_pc_RVALID;
  assign S_AXI_wready = s00_couplers_to_auto_pc_WREADY;
  assign auto_us_df_to_s00_couplers_ARREADY = M_AXI_arready;
  assign auto_us_df_to_s00_couplers_AWREADY = M_AXI_awready;
  assign auto_us_df_to_s00_couplers_BRESP = M_AXI_bresp[1:0];
  assign auto_us_df_to_s00_couplers_BVALID = M_AXI_bvalid;
  assign auto_us_df_to_s00_couplers_RDATA = M_AXI_rdata[127:0];
  assign auto_us_df_to_s00_couplers_RLAST = M_AXI_rlast;
  assign auto_us_df_to_s00_couplers_RRESP = M_AXI_rresp[1:0];
  assign auto_us_df_to_s00_couplers_RVALID = M_AXI_rvalid;
  assign auto_us_df_to_s00_couplers_WREADY = M_AXI_wready;
  assign s00_couplers_to_auto_pc_ARADDR = S_AXI_araddr[31:0];
  assign s00_couplers_to_auto_pc_ARBURST = S_AXI_arburst[1:0];
  assign s00_couplers_to_auto_pc_ARCACHE = S_AXI_arcache[3:0];
  assign s00_couplers_to_auto_pc_ARID = S_AXI_arid[11:0];
  assign s00_couplers_to_auto_pc_ARLEN = S_AXI_arlen[3:0];
  assign s00_couplers_to_auto_pc_ARLOCK = S_AXI_arlock[1:0];
  assign s00_couplers_to_auto_pc_ARPROT = S_AXI_arprot[2:0];
  assign s00_couplers_to_auto_pc_ARQOS = S_AXI_arqos[3:0];
  assign s00_couplers_to_auto_pc_ARSIZE = S_AXI_arsize[2:0];
  assign s00_couplers_to_auto_pc_ARVALID = S_AXI_arvalid;
  assign s00_couplers_to_auto_pc_AWADDR = S_AXI_awaddr[31:0];
  assign s00_couplers_to_auto_pc_AWBURST = S_AXI_awburst[1:0];
  assign s00_couplers_to_auto_pc_AWCACHE = S_AXI_awcache[3:0];
  assign s00_couplers_to_auto_pc_AWID = S_AXI_awid[11:0];
  assign s00_couplers_to_auto_pc_AWLEN = S_AXI_awlen[3:0];
  assign s00_couplers_to_auto_pc_AWLOCK = S_AXI_awlock[1:0];
  assign s00_couplers_to_auto_pc_AWPROT = S_AXI_awprot[2:0];
  assign s00_couplers_to_auto_pc_AWQOS = S_AXI_awqos[3:0];
  assign s00_couplers_to_auto_pc_AWSIZE = S_AXI_awsize[2:0];
  assign s00_couplers_to_auto_pc_AWVALID = S_AXI_awvalid;
  assign s00_couplers_to_auto_pc_BREADY = S_AXI_bready;
  assign s00_couplers_to_auto_pc_RREADY = S_AXI_rready;
  assign s00_couplers_to_auto_pc_WDATA = S_AXI_wdata[31:0];
  assign s00_couplers_to_auto_pc_WID = S_AXI_wid[11:0];
  assign s00_couplers_to_auto_pc_WLAST = S_AXI_wlast;
  assign s00_couplers_to_auto_pc_WSTRB = S_AXI_wstrb[3:0];
  assign s00_couplers_to_auto_pc_WVALID = S_AXI_wvalid;
  system_auto_pc_1 auto_pc
       (.aclk(S_ACLK_1),
        .aresetn(S_ARESETN_1),
        .m_axi_araddr(auto_pc_to_auto_us_df_ARADDR),
        .m_axi_arburst(auto_pc_to_auto_us_df_ARBURST),
        .m_axi_arcache(auto_pc_to_auto_us_df_ARCACHE),
        .m_axi_arid(auto_pc_to_auto_us_df_ARID),
        .m_axi_arlen(auto_pc_to_auto_us_df_ARLEN),
        .m_axi_arlock(auto_pc_to_auto_us_df_ARLOCK),
        .m_axi_arprot(auto_pc_to_auto_us_df_ARPROT),
        .m_axi_arqos(auto_pc_to_auto_us_df_ARQOS),
        .m_axi_arready(auto_pc_to_auto_us_df_ARREADY),
        .m_axi_arregion(auto_pc_to_auto_us_df_ARREGION),
        .m_axi_arsize(auto_pc_to_auto_us_df_ARSIZE),
        .m_axi_arvalid(auto_pc_to_auto_us_df_ARVALID),
        .m_axi_awaddr(auto_pc_to_auto_us_df_AWADDR),
        .m_axi_awburst(auto_pc_to_auto_us_df_AWBURST),
        .m_axi_awcache(auto_pc_to_auto_us_df_AWCACHE),
        .m_axi_awid(auto_pc_to_auto_us_df_AWID),
        .m_axi_awlen(auto_pc_to_auto_us_df_AWLEN),
        .m_axi_awlock(auto_pc_to_auto_us_df_AWLOCK),
        .m_axi_awprot(auto_pc_to_auto_us_df_AWPROT),
        .m_axi_awqos(auto_pc_to_auto_us_df_AWQOS),
        .m_axi_awready(auto_pc_to_auto_us_df_AWREADY),
        .m_axi_awregion(auto_pc_to_auto_us_df_AWREGION),
        .m_axi_awsize(auto_pc_to_auto_us_df_AWSIZE),
        .m_axi_awvalid(auto_pc_to_auto_us_df_AWVALID),
        .m_axi_bid(auto_pc_to_auto_us_df_BID),
        .m_axi_bready(auto_pc_to_auto_us_df_BREADY),
        .m_axi_bresp(auto_pc_to_auto_us_df_BRESP),
        .m_axi_bvalid(auto_pc_to_auto_us_df_BVALID),
        .m_axi_rdata(auto_pc_to_auto_us_df_RDATA),
        .m_axi_rid(auto_pc_to_auto_us_df_RID),
        .m_axi_rlast(auto_pc_to_auto_us_df_RLAST),
        .m_axi_rready(auto_pc_to_auto_us_df_RREADY),
        .m_axi_rresp(auto_pc_to_auto_us_df_RRESP),
        .m_axi_rvalid(auto_pc_to_auto_us_df_RVALID),
        .m_axi_wdata(auto_pc_to_auto_us_df_WDATA),
        .m_axi_wlast(auto_pc_to_auto_us_df_WLAST),
        .m_axi_wready(auto_pc_to_auto_us_df_WREADY),
        .m_axi_wstrb(auto_pc_to_auto_us_df_WSTRB),
        .m_axi_wvalid(auto_pc_to_auto_us_df_WVALID),
        .s_axi_araddr(s00_couplers_to_auto_pc_ARADDR),
        .s_axi_arburst(s00_couplers_to_auto_pc_ARBURST),
        .s_axi_arcache(s00_couplers_to_auto_pc_ARCACHE),
        .s_axi_arid(s00_couplers_to_auto_pc_ARID),
        .s_axi_arlen(s00_couplers_to_auto_pc_ARLEN),
        .s_axi_arlock(s00_couplers_to_auto_pc_ARLOCK),
        .s_axi_arprot(s00_couplers_to_auto_pc_ARPROT),
        .s_axi_arqos(s00_couplers_to_auto_pc_ARQOS),
        .s_axi_arready(s00_couplers_to_auto_pc_ARREADY),
        .s_axi_arsize(s00_couplers_to_auto_pc_ARSIZE),
        .s_axi_arvalid(s00_couplers_to_auto_pc_ARVALID),
        .s_axi_awaddr(s00_couplers_to_auto_pc_AWADDR),
        .s_axi_awburst(s00_couplers_to_auto_pc_AWBURST),
        .s_axi_awcache(s00_couplers_to_auto_pc_AWCACHE),
        .s_axi_awid(s00_couplers_to_auto_pc_AWID),
        .s_axi_awlen(s00_couplers_to_auto_pc_AWLEN),
        .s_axi_awlock(s00_couplers_to_auto_pc_AWLOCK),
        .s_axi_awprot(s00_couplers_to_auto_pc_AWPROT),
        .s_axi_awqos(s00_couplers_to_auto_pc_AWQOS),
        .s_axi_awready(s00_couplers_to_auto_pc_AWREADY),
        .s_axi_awsize(s00_couplers_to_auto_pc_AWSIZE),
        .s_axi_awvalid(s00_couplers_to_auto_pc_AWVALID),
        .s_axi_bid(s00_couplers_to_auto_pc_BID),
        .s_axi_bready(s00_couplers_to_auto_pc_BREADY),
        .s_axi_bresp(s00_couplers_to_auto_pc_BRESP),
        .s_axi_bvalid(s00_couplers_to_auto_pc_BVALID),
        .s_axi_rdata(s00_couplers_to_auto_pc_RDATA),
        .s_axi_rid(s00_couplers_to_auto_pc_RID),
        .s_axi_rlast(s00_couplers_to_auto_pc_RLAST),
        .s_axi_rready(s00_couplers_to_auto_pc_RREADY),
        .s_axi_rresp(s00_couplers_to_auto_pc_RRESP),
        .s_axi_rvalid(s00_couplers_to_auto_pc_RVALID),
        .s_axi_wdata(s00_couplers_to_auto_pc_WDATA),
        .s_axi_wid(s00_couplers_to_auto_pc_WID),
        .s_axi_wlast(s00_couplers_to_auto_pc_WLAST),
        .s_axi_wready(s00_couplers_to_auto_pc_WREADY),
        .s_axi_wstrb(s00_couplers_to_auto_pc_WSTRB),
        .s_axi_wvalid(s00_couplers_to_auto_pc_WVALID));
  system_auto_us_df_0 auto_us_df
       (.m_axi_araddr(auto_us_df_to_s00_couplers_ARADDR),
        .m_axi_arburst(auto_us_df_to_s00_couplers_ARBURST),
        .m_axi_arcache(auto_us_df_to_s00_couplers_ARCACHE),
        .m_axi_arlen(auto_us_df_to_s00_couplers_ARLEN),
        .m_axi_arlock(auto_us_df_to_s00_couplers_ARLOCK),
        .m_axi_arprot(auto_us_df_to_s00_couplers_ARPROT),
        .m_axi_arqos(auto_us_df_to_s00_couplers_ARQOS),
        .m_axi_arready(auto_us_df_to_s00_couplers_ARREADY),
        .m_axi_arsize(auto_us_df_to_s00_couplers_ARSIZE),
        .m_axi_arvalid(auto_us_df_to_s00_couplers_ARVALID),
        .m_axi_awaddr(auto_us_df_to_s00_couplers_AWADDR),
        .m_axi_awburst(auto_us_df_to_s00_couplers_AWBURST),
        .m_axi_awcache(auto_us_df_to_s00_couplers_AWCACHE),
        .m_axi_awlen(auto_us_df_to_s00_couplers_AWLEN),
        .m_axi_awlock(auto_us_df_to_s00_couplers_AWLOCK),
        .m_axi_awprot(auto_us_df_to_s00_couplers_AWPROT),
        .m_axi_awqos(auto_us_df_to_s00_couplers_AWQOS),
        .m_axi_awready(auto_us_df_to_s00_couplers_AWREADY),
        .m_axi_awsize(auto_us_df_to_s00_couplers_AWSIZE),
        .m_axi_awvalid(auto_us_df_to_s00_couplers_AWVALID),
        .m_axi_bready(auto_us_df_to_s00_couplers_BREADY),
        .m_axi_bresp(auto_us_df_to_s00_couplers_BRESP),
        .m_axi_bvalid(auto_us_df_to_s00_couplers_BVALID),
        .m_axi_rdata(auto_us_df_to_s00_couplers_RDATA),
        .m_axi_rlast(auto_us_df_to_s00_couplers_RLAST),
        .m_axi_rready(auto_us_df_to_s00_couplers_RREADY),
        .m_axi_rresp(auto_us_df_to_s00_couplers_RRESP),
        .m_axi_rvalid(auto_us_df_to_s00_couplers_RVALID),
        .m_axi_wdata(auto_us_df_to_s00_couplers_WDATA),
        .m_axi_wlast(auto_us_df_to_s00_couplers_WLAST),
        .m_axi_wready(auto_us_df_to_s00_couplers_WREADY),
        .m_axi_wstrb(auto_us_df_to_s00_couplers_WSTRB),
        .m_axi_wvalid(auto_us_df_to_s00_couplers_WVALID),
        .s_axi_aclk(S_ACLK_1),
        .s_axi_araddr(auto_pc_to_auto_us_df_ARADDR),
        .s_axi_arburst(auto_pc_to_auto_us_df_ARBURST),
        .s_axi_arcache(auto_pc_to_auto_us_df_ARCACHE),
        .s_axi_aresetn(S_ARESETN_1),
        .s_axi_arid(auto_pc_to_auto_us_df_ARID),
        .s_axi_arlen(auto_pc_to_auto_us_df_ARLEN),
        .s_axi_arlock(auto_pc_to_auto_us_df_ARLOCK),
        .s_axi_arprot(auto_pc_to_auto_us_df_ARPROT),
        .s_axi_arqos(auto_pc_to_auto_us_df_ARQOS),
        .s_axi_arready(auto_pc_to_auto_us_df_ARREADY),
        .s_axi_arregion(auto_pc_to_auto_us_df_ARREGION),
        .s_axi_arsize(auto_pc_to_auto_us_df_ARSIZE),
        .s_axi_arvalid(auto_pc_to_auto_us_df_ARVALID),
        .s_axi_awaddr(auto_pc_to_auto_us_df_AWADDR),
        .s_axi_awburst(auto_pc_to_auto_us_df_AWBURST),
        .s_axi_awcache(auto_pc_to_auto_us_df_AWCACHE),
        .s_axi_awid(auto_pc_to_auto_us_df_AWID),
        .s_axi_awlen(auto_pc_to_auto_us_df_AWLEN),
        .s_axi_awlock(auto_pc_to_auto_us_df_AWLOCK),
        .s_axi_awprot(auto_pc_to_auto_us_df_AWPROT),
        .s_axi_awqos(auto_pc_to_auto_us_df_AWQOS),
        .s_axi_awready(auto_pc_to_auto_us_df_AWREADY),
        .s_axi_awregion(auto_pc_to_auto_us_df_AWREGION),
        .s_axi_awsize(auto_pc_to_auto_us_df_AWSIZE),
        .s_axi_awvalid(auto_pc_to_auto_us_df_AWVALID),
        .s_axi_bid(auto_pc_to_auto_us_df_BID),
        .s_axi_bready(auto_pc_to_auto_us_df_BREADY),
        .s_axi_bresp(auto_pc_to_auto_us_df_BRESP),
        .s_axi_bvalid(auto_pc_to_auto_us_df_BVALID),
        .s_axi_rdata(auto_pc_to_auto_us_df_RDATA),
        .s_axi_rid(auto_pc_to_auto_us_df_RID),
        .s_axi_rlast(auto_pc_to_auto_us_df_RLAST),
        .s_axi_rready(auto_pc_to_auto_us_df_RREADY),
        .s_axi_rresp(auto_pc_to_auto_us_df_RRESP),
        .s_axi_rvalid(auto_pc_to_auto_us_df_RVALID),
        .s_axi_wdata(auto_pc_to_auto_us_df_WDATA),
        .s_axi_wlast(auto_pc_to_auto_us_df_WLAST),
        .s_axi_wready(auto_pc_to_auto_us_df_WREADY),
        .s_axi_wstrb(auto_pc_to_auto_us_df_WSTRB),
        .s_axi_wvalid(auto_pc_to_auto_us_df_WVALID));
endmodule

module sequencer_imp_18TKSAZ
   (aclk,
    aresetn,
    bram_aresetn,
    cfg_data,
    ddr_clk,
    dout,
    enable_dac,
    keep_alive_aresetn,
    oa_dac,
    output_on,
    pdm_sts,
    resync_dac,
    seq_bram_araddr,
    seq_bram_arburst,
    seq_bram_arcache,
    seq_bram_arlen,
    seq_bram_arlock,
    seq_bram_arprot,
    seq_bram_arready,
    seq_bram_arsize,
    seq_bram_arvalid,
    seq_bram_awaddr,
    seq_bram_awburst,
    seq_bram_awcache,
    seq_bram_awlen,
    seq_bram_awlock,
    seq_bram_awprot,
    seq_bram_awready,
    seq_bram_awsize,
    seq_bram_awvalid,
    seq_bram_bready,
    seq_bram_bresp,
    seq_bram_bvalid,
    seq_bram_rdata,
    seq_bram_rlast,
    seq_bram_rready,
    seq_bram_rresp,
    seq_bram_rvalid,
    seq_bram_wdata,
    seq_bram_wlast,
    seq_bram_wready,
    seq_bram_wstrb,
    seq_bram_wvalid,
    seq_ramp_down);
  input aclk;
  input aresetn;
  input bram_aresetn;
  input [31:0]cfg_data;
  input ddr_clk;
  output [3:0]dout;
  output [1:0]enable_dac;
  input keep_alive_aresetn;
  output [31:0]oa_dac;
  input [3:0]output_on;
  output [31:0]pdm_sts;
  output [1:0]resync_dac;
  input [31:0]seq_bram_araddr;
  input [1:0]seq_bram_arburst;
  input [3:0]seq_bram_arcache;
  input [7:0]seq_bram_arlen;
  input [0:0]seq_bram_arlock;
  input [2:0]seq_bram_arprot;
  output [0:0]seq_bram_arready;
  input [2:0]seq_bram_arsize;
  input [0:0]seq_bram_arvalid;
  input [31:0]seq_bram_awaddr;
  input [1:0]seq_bram_awburst;
  input [3:0]seq_bram_awcache;
  input [7:0]seq_bram_awlen;
  input [0:0]seq_bram_awlock;
  input [2:0]seq_bram_awprot;
  output [0:0]seq_bram_awready;
  input [2:0]seq_bram_awsize;
  input [0:0]seq_bram_awvalid;
  input [0:0]seq_bram_bready;
  output [1:0]seq_bram_bresp;
  output [0:0]seq_bram_bvalid;
  output [127:0]seq_bram_rdata;
  output [0:0]seq_bram_rlast;
  input [0:0]seq_bram_rready;
  output [1:0]seq_bram_rresp;
  output [0:0]seq_bram_rvalid;
  input [127:0]seq_bram_wdata;
  input [0:0]seq_bram_wlast;
  output [0:0]seq_bram_wready;
  input [15:0]seq_bram_wstrb;
  input [0:0]seq_bram_wvalid;
  output [1:0]seq_ramp_down;

  wire aclk_1;
  wire aresetn3_1;
  wire [16:0]axi_bram_ctrl_0_BRAM_PORTA_ADDR;
  wire axi_bram_ctrl_0_BRAM_PORTA_CLK;
  wire [127:0]axi_bram_ctrl_0_BRAM_PORTA_DIN;
  wire [127:0]axi_bram_ctrl_0_BRAM_PORTA_DOUT;
  wire axi_bram_ctrl_0_BRAM_PORTA_EN;
  wire axi_bram_ctrl_0_BRAM_PORTA_RST;
  wire [15:0]axi_bram_ctrl_0_BRAM_PORTA_WE;
  wire [127:0]blk_mem_gen_0_doutb;
  wire bram_aresetn_1;
  wire [12:0]bram_element_slice_Dout;
  wire [31:0]cfg_data_1;
  wire [31:0]concat_element_addr_dout;
  wire ddr_clk_1;
  wire [3:0]output_on_1;
  wire pdm_1_dout;
  wire pdm_2_dout;
  wire pdm_3_dout;
  wire pdm_4_dout;
  wire rst_ps7_0_125M_peripheral_aresetn;
  wire [31:0]seq_bram_1_ARADDR;
  wire [1:0]seq_bram_1_ARBURST;
  wire [3:0]seq_bram_1_ARCACHE;
  wire [7:0]seq_bram_1_ARLEN;
  wire [0:0]seq_bram_1_ARLOCK;
  wire [2:0]seq_bram_1_ARPROT;
  wire seq_bram_1_ARREADY;
  wire [2:0]seq_bram_1_ARSIZE;
  wire [0:0]seq_bram_1_ARVALID;
  wire [31:0]seq_bram_1_AWADDR;
  wire [1:0]seq_bram_1_AWBURST;
  wire [3:0]seq_bram_1_AWCACHE;
  wire [7:0]seq_bram_1_AWLEN;
  wire [0:0]seq_bram_1_AWLOCK;
  wire [2:0]seq_bram_1_AWPROT;
  wire seq_bram_1_AWREADY;
  wire [2:0]seq_bram_1_AWSIZE;
  wire [0:0]seq_bram_1_AWVALID;
  wire [0:0]seq_bram_1_BREADY;
  wire [1:0]seq_bram_1_BRESP;
  wire seq_bram_1_BVALID;
  wire [127:0]seq_bram_1_RDATA;
  wire seq_bram_1_RLAST;
  wire [0:0]seq_bram_1_RREADY;
  wire [1:0]seq_bram_1_RRESP;
  wire seq_bram_1_RVALID;
  wire [127:0]seq_bram_1_WDATA;
  wire [0:0]seq_bram_1_WLAST;
  wire seq_bram_1_WREADY;
  wire [15:0]seq_bram_1_WSTRB;
  wire [0:0]seq_bram_1_WVALID;
  wire [15:0]sequence_slice_0_dac_value_0;
  wire [15:0]sequence_slice_0_dac_value_1;
  wire [1:0]sequence_slice_0_enable_dac;
  wire [1:0]sequence_slice_0_enable_dac_ramp_down;
  wire [3:0]sequence_slice_0_enable_pdm;
  wire [10:0]sequence_slice_0_pdm_value_0;
  wire [10:0]sequence_slice_0_pdm_value_1;
  wire [10:0]sequence_slice_0_pdm_value_2;
  wire [10:0]sequence_slice_0_pdm_value_3;
  wire [1:0]sequence_slice_0_resync_dac;
  wire [3:0]util_vector_logic_7_Res;
  wire [3:0]util_vector_logic_8_Res;
  wire [3:0]xlconcat_0_dout;
  wire [31:0]xlconcat_1_dout;
  wire [0:0]xlconstant_0_dout;
  wire [31:0]xlslice_1_Dout;
  wire [3:0]zero_constant1_dout;
  wire [14:0]zero_constant_dout;

  assign aclk_1 = aclk;
  assign aresetn3_1 = keep_alive_aresetn;
  assign bram_aresetn_1 = bram_aresetn;
  assign cfg_data_1 = cfg_data[31:0];
  assign ddr_clk_1 = ddr_clk;
  assign dout[3:0] = util_vector_logic_7_Res;
  assign enable_dac[1:0] = sequence_slice_0_enable_dac;
  assign oa_dac[31:0] = xlconcat_1_dout;
  assign output_on_1 = output_on[3:0];
  assign pdm_sts[31:0] = xlslice_1_Dout;
  assign resync_dac[1:0] = sequence_slice_0_resync_dac;
  assign rst_ps7_0_125M_peripheral_aresetn = aresetn;
  assign seq_bram_1_ARADDR = seq_bram_araddr[31:0];
  assign seq_bram_1_ARBURST = seq_bram_arburst[1:0];
  assign seq_bram_1_ARCACHE = seq_bram_arcache[3:0];
  assign seq_bram_1_ARLEN = seq_bram_arlen[7:0];
  assign seq_bram_1_ARLOCK = seq_bram_arlock[0];
  assign seq_bram_1_ARPROT = seq_bram_arprot[2:0];
  assign seq_bram_1_ARSIZE = seq_bram_arsize[2:0];
  assign seq_bram_1_ARVALID = seq_bram_arvalid[0];
  assign seq_bram_1_AWADDR = seq_bram_awaddr[31:0];
  assign seq_bram_1_AWBURST = seq_bram_awburst[1:0];
  assign seq_bram_1_AWCACHE = seq_bram_awcache[3:0];
  assign seq_bram_1_AWLEN = seq_bram_awlen[7:0];
  assign seq_bram_1_AWLOCK = seq_bram_awlock[0];
  assign seq_bram_1_AWPROT = seq_bram_awprot[2:0];
  assign seq_bram_1_AWSIZE = seq_bram_awsize[2:0];
  assign seq_bram_1_AWVALID = seq_bram_awvalid[0];
  assign seq_bram_1_BREADY = seq_bram_bready[0];
  assign seq_bram_1_RREADY = seq_bram_rready[0];
  assign seq_bram_1_WDATA = seq_bram_wdata[127:0];
  assign seq_bram_1_WLAST = seq_bram_wlast[0];
  assign seq_bram_1_WSTRB = seq_bram_wstrb[15:0];
  assign seq_bram_1_WVALID = seq_bram_wvalid[0];
  assign seq_bram_arready[0] = seq_bram_1_ARREADY;
  assign seq_bram_awready[0] = seq_bram_1_AWREADY;
  assign seq_bram_bresp[1:0] = seq_bram_1_BRESP;
  assign seq_bram_bvalid[0] = seq_bram_1_BVALID;
  assign seq_bram_rdata[127:0] = seq_bram_1_RDATA;
  assign seq_bram_rlast[0] = seq_bram_1_RLAST;
  assign seq_bram_rresp[1:0] = seq_bram_1_RRESP;
  assign seq_bram_rvalid[0] = seq_bram_1_RVALID;
  assign seq_bram_wready[0] = seq_bram_1_WREADY;
  assign seq_ramp_down[1:0] = sequence_slice_0_enable_dac_ramp_down;
  (* BMM_INFO_ADDRESS_SPACE = "byte  0x80000000 128 > system sequencer/blk_mem_gen_0" *) 
  (* KEEP_HIERARCHY = "yes" *) 
  system_axi_bram_ctrl_0_2 axi_bram_ctrl_0
       (.bram_addr_a(axi_bram_ctrl_0_BRAM_PORTA_ADDR),
        .bram_clk_a(axi_bram_ctrl_0_BRAM_PORTA_CLK),
        .bram_en_a(axi_bram_ctrl_0_BRAM_PORTA_EN),
        .bram_rddata_a(axi_bram_ctrl_0_BRAM_PORTA_DOUT),
        .bram_rst_a(axi_bram_ctrl_0_BRAM_PORTA_RST),
        .bram_we_a(axi_bram_ctrl_0_BRAM_PORTA_WE),
        .bram_wrdata_a(axi_bram_ctrl_0_BRAM_PORTA_DIN),
        .s_axi_aclk(aclk_1),
        .s_axi_araddr(seq_bram_1_ARADDR[16:0]),
        .s_axi_arburst(seq_bram_1_ARBURST),
        .s_axi_arcache(seq_bram_1_ARCACHE),
        .s_axi_aresetn(bram_aresetn_1),
        .s_axi_arlen(seq_bram_1_ARLEN),
        .s_axi_arlock(seq_bram_1_ARLOCK),
        .s_axi_arprot(seq_bram_1_ARPROT),
        .s_axi_arready(seq_bram_1_ARREADY),
        .s_axi_arsize(seq_bram_1_ARSIZE),
        .s_axi_arvalid(seq_bram_1_ARVALID),
        .s_axi_awaddr(seq_bram_1_AWADDR[16:0]),
        .s_axi_awburst(seq_bram_1_AWBURST),
        .s_axi_awcache(seq_bram_1_AWCACHE),
        .s_axi_awlen(seq_bram_1_AWLEN),
        .s_axi_awlock(seq_bram_1_AWLOCK),
        .s_axi_awprot(seq_bram_1_AWPROT),
        .s_axi_awready(seq_bram_1_AWREADY),
        .s_axi_awsize(seq_bram_1_AWSIZE),
        .s_axi_awvalid(seq_bram_1_AWVALID),
        .s_axi_bready(seq_bram_1_BREADY),
        .s_axi_bresp(seq_bram_1_BRESP),
        .s_axi_bvalid(seq_bram_1_BVALID),
        .s_axi_rdata(seq_bram_1_RDATA),
        .s_axi_rlast(seq_bram_1_RLAST),
        .s_axi_rready(seq_bram_1_RREADY),
        .s_axi_rresp(seq_bram_1_RRESP),
        .s_axi_rvalid(seq_bram_1_RVALID),
        .s_axi_wdata(seq_bram_1_WDATA),
        .s_axi_wlast(seq_bram_1_WLAST),
        .s_axi_wready(seq_bram_1_WREADY),
        .s_axi_wstrb(seq_bram_1_WSTRB),
        .s_axi_wvalid(seq_bram_1_WVALID));
  system_blk_mem_gen_0_2 blk_mem_gen_0
       (.addra({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,axi_bram_ctrl_0_BRAM_PORTA_ADDR}),
        .addrb(concat_element_addr_dout),
        .clka(axi_bram_ctrl_0_BRAM_PORTA_CLK),
        .clkb(aclk_1),
        .dina(axi_bram_ctrl_0_BRAM_PORTA_DIN),
        .dinb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0}),
        .douta(axi_bram_ctrl_0_BRAM_PORTA_DOUT),
        .doutb(blk_mem_gen_0_doutb),
        .ena(axi_bram_ctrl_0_BRAM_PORTA_EN),
        .enb(xlconstant_0_dout),
        .rsta(axi_bram_ctrl_0_BRAM_PORTA_RST),
        .rstb(1'b0),
        .wea(axi_bram_ctrl_0_BRAM_PORTA_WE),
        .web({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
  system_bram_element_slice_0 bram_element_slice
       (.Din(xlslice_1_Dout),
        .Dout(bram_element_slice_Dout));
  system_concat_element_addr_0 concat_element_addr
       (.In0(zero_constant1_dout),
        .In1(bram_element_slice_Dout),
        .In2(zero_constant_dout),
        .dout(concat_element_addr_dout));
  system_pdm_1_0 pdm_1
       (.aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .clk(ddr_clk_1),
        .din(sequence_slice_0_pdm_value_0),
        .dout(pdm_1_dout));
  system_pdm_2_0 pdm_2
       (.aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .clk(ddr_clk_1),
        .din(sequence_slice_0_pdm_value_1),
        .dout(pdm_2_dout));
  system_pdm_3_0 pdm_3
       (.aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .clk(ddr_clk_1),
        .din(sequence_slice_0_pdm_value_2),
        .dout(pdm_3_dout));
  system_pdm_4_0 pdm_4
       (.aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .clk(ddr_clk_1),
        .din(sequence_slice_0_pdm_value_3),
        .dout(pdm_4_dout));
  system_sequence_slice_0_0 sequence_slice_0
       (.aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .clk(aclk_1),
        .dac_value_0(sequence_slice_0_dac_value_0),
        .dac_value_1(sequence_slice_0_dac_value_1),
        .enable_dac(sequence_slice_0_enable_dac),
        .enable_dac_ramp_down(sequence_slice_0_enable_dac_ramp_down),
        .enable_pdm(sequence_slice_0_enable_pdm),
        .pdm_value_0(sequence_slice_0_pdm_value_0),
        .pdm_value_1(sequence_slice_0_pdm_value_1),
        .pdm_value_2(sequence_slice_0_pdm_value_2),
        .pdm_value_3(sequence_slice_0_pdm_value_3),
        .resync_dac(sequence_slice_0_resync_dac),
        .seq_data(blk_mem_gen_0_doutb));
  system_sequence_stepper_0_1 sequence_stepper_0
       (.aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .clk(aclk_1),
        .stepSize(cfg_data_1),
        .step_counter(xlslice_1_Dout));
  system_util_vector_logic_0_1 util_vector_logic_0
       (.Op1(rst_ps7_0_125M_peripheral_aresetn),
        .Op2(aresetn3_1));
  system_util_vector_logic_7_1 util_vector_logic_7
       (.Op1(xlconcat_0_dout),
        .Op2(util_vector_logic_8_Res),
        .Res(util_vector_logic_7_Res));
  system_util_vector_logic_8_0 util_vector_logic_8
       (.Op1(output_on_1),
        .Op2(sequence_slice_0_enable_pdm),
        .Res(util_vector_logic_8_Res));
  system_xlconcat_0_4 xlconcat_0
       (.In0(pdm_1_dout),
        .In1(pdm_2_dout),
        .In2(pdm_3_dout),
        .In3(pdm_4_dout),
        .dout(xlconcat_0_dout));
  system_xlconcat_1_1 xlconcat_1
       (.In0(sequence_slice_0_dac_value_0),
        .In1(sequence_slice_0_dac_value_1),
        .dout(xlconcat_1_dout));
  system_xlconstant_0_4 xlconstant_0
       (.dout(xlconstant_0_dout));
  system_zero_constant_0 zero_constant
       (.dout(zero_constant_dout));
  system_zero_constant1_0 zero_constant1
       (.dout(zero_constant1_dout));
endmodule

module sign_extend_A_imp_ZIVB98
   (In0,
    dout);
  input [13:0]In0;
  output [15:0]dout;

  wire [13:0]red_pitaya_dfilt1_A_adc_dat_o;
  wire [15:0]xlconcat_2_dout;
  wire [0:0]xlslice_2_Dout;

  assign dout[15:0] = xlconcat_2_dout;
  assign red_pitaya_dfilt1_A_adc_dat_o = In0[13:0];
  system_xlconcat_2_7 xlconcat_2
       (.In0(red_pitaya_dfilt1_A_adc_dat_o),
        .In1(xlslice_2_Dout),
        .In2(xlslice_2_Dout),
        .dout(xlconcat_2_dout));
  system_xlslice_2_10 xlslice_2
       (.Din(red_pitaya_dfilt1_A_adc_dat_o),
        .Dout(xlslice_2_Dout));
endmodule

module sign_extend_B_imp_1DCQVJ5
   (In0,
    dout);
  input [13:0]In0;
  output [15:0]dout;

  wire [13:0]red_pitaya_dfilt1_A_adc_dat_o;
  wire [15:0]xlconcat_2_dout;
  wire [0:0]xlslice_2_Dout;

  assign dout[15:0] = xlconcat_2_dout;
  assign red_pitaya_dfilt1_A_adc_dat_o = In0[13:0];
  system_xlconcat_2_8 xlconcat_2
       (.In0(red_pitaya_dfilt1_A_adc_dat_o),
        .In1(xlslice_2_Dout),
        .In2(xlslice_2_Dout),
        .dout(xlconcat_2_dout));
  system_xlslice_2_11 xlslice_2
       (.Din(red_pitaya_dfilt1_A_adc_dat_o),
        .Dout(xlslice_2_Dout));
endmodule

module signal_compose1_imp_1J4R7ET
   (Din,
    S,
    aclk,
    aresetn,
    awg_bram_araddr,
    awg_bram_arburst,
    awg_bram_arcache,
    awg_bram_arlen,
    awg_bram_arlock,
    awg_bram_arprot,
    awg_bram_arready,
    awg_bram_arsize,
    awg_bram_arvalid,
    awg_bram_awaddr,
    awg_bram_awburst,
    awg_bram_awcache,
    awg_bram_awlen,
    awg_bram_awlock,
    awg_bram_awprot,
    awg_bram_awready,
    awg_bram_awsize,
    awg_bram_awvalid,
    awg_bram_bready,
    awg_bram_bresp,
    awg_bram_bvalid,
    awg_bram_rdata,
    awg_bram_rlast,
    awg_bram_rready,
    awg_bram_rresp,
    awg_bram_rvalid,
    awg_bram_wdata,
    awg_bram_wlast,
    awg_bram_wready,
    awg_bram_wstrb,
    awg_bram_wvalid,
    bram_aresetn,
    disable_dac,
    enable_ramping,
    m_axis_data_tvalid_1,
    offset,
    ramp_state_1,
    resync_dac,
    start_ramp_down);
  input [831:0]Din;
  output [15:0]S;
  input aclk;
  input aresetn;
  input [14:0]awg_bram_araddr;
  input [1:0]awg_bram_arburst;
  input [3:0]awg_bram_arcache;
  input [7:0]awg_bram_arlen;
  input [0:0]awg_bram_arlock;
  input [2:0]awg_bram_arprot;
  output awg_bram_arready;
  input [2:0]awg_bram_arsize;
  input awg_bram_arvalid;
  input [14:0]awg_bram_awaddr;
  input [1:0]awg_bram_awburst;
  input [3:0]awg_bram_awcache;
  input [7:0]awg_bram_awlen;
  input [0:0]awg_bram_awlock;
  input [2:0]awg_bram_awprot;
  output awg_bram_awready;
  input [2:0]awg_bram_awsize;
  input awg_bram_awvalid;
  input awg_bram_bready;
  output [1:0]awg_bram_bresp;
  output awg_bram_bvalid;
  output [31:0]awg_bram_rdata;
  output awg_bram_rlast;
  input awg_bram_rready;
  output [1:0]awg_bram_rresp;
  output awg_bram_rvalid;
  input [31:0]awg_bram_wdata;
  input awg_bram_wlast;
  output awg_bram_wready;
  input [3:0]awg_bram_wstrb;
  input awg_bram_wvalid;
  input bram_aresetn;
  input disable_dac;
  input enable_ramping;
  output [0:0]m_axis_data_tvalid_1;
  input [15:0]offset;
  output [1:0]ramp_state_1;
  input resync_dac;
  input start_ramp_down;

  wire [831:0]Din_1;
  wire [15:0]amplitude_1;
  wire [15:0]amplitude_2;
  wire [15:0]amplitude_3;
  wire [14:0]awg_bram_1_ARADDR;
  wire [1:0]awg_bram_1_ARBURST;
  wire [3:0]awg_bram_1_ARCACHE;
  wire [7:0]awg_bram_1_ARLEN;
  wire [0:0]awg_bram_1_ARLOCK;
  wire [2:0]awg_bram_1_ARPROT;
  wire awg_bram_1_ARREADY;
  wire [2:0]awg_bram_1_ARSIZE;
  wire awg_bram_1_ARVALID;
  wire [14:0]awg_bram_1_AWADDR;
  wire [1:0]awg_bram_1_AWBURST;
  wire [3:0]awg_bram_1_AWCACHE;
  wire [7:0]awg_bram_1_AWLEN;
  wire [0:0]awg_bram_1_AWLOCK;
  wire [2:0]awg_bram_1_AWPROT;
  wire awg_bram_1_AWREADY;
  wire [2:0]awg_bram_1_AWSIZE;
  wire awg_bram_1_AWVALID;
  wire awg_bram_1_BREADY;
  wire [1:0]awg_bram_1_BRESP;
  wire awg_bram_1_BVALID;
  wire [31:0]awg_bram_1_RDATA;
  wire awg_bram_1_RLAST;
  wire awg_bram_1_RREADY;
  wire [1:0]awg_bram_1_RRESP;
  wire awg_bram_1_RVALID;
  wire [31:0]awg_bram_1_WDATA;
  wire awg_bram_1_WLAST;
  wire awg_bram_1_WREADY;
  wire [3:0]awg_bram_1_WSTRB;
  wire awg_bram_1_WVALID;
  wire bram_aresetn_1;
  wire [47:0]cfg_data_1;
  wire [47:0]cfg_data_2;
  wire [47:0]cfg_data_3;
  wire clk_wiz_0_clk_internal;
  wire disable_dac_1;
  wire enable_ramping_1;
  wire [47:0]freq_1;
  wire [47:0]freq_2;
  wire [47:0]freq_3;
  wire [15:0]offset_1;
  wire [47:0]phase_1;
  wire [47:0]phase_2;
  wire [47:0]phase_3;
  wire resync_dac_1;
  wire rst_ps7_0_125M_peripheral_aresetn;
  wire [15:0]signal_calib_0_signal_out;
  wire [15:0]signal_cfg_slice_0_calib_limit_lower;
  wire [15:0]signal_cfg_slice_0_calib_limit_upper;
  wire [15:0]signal_cfg_slice_0_calib_offset;
  wire [15:0]signal_cfg_slice_0_calib_scale;
  wire [47:0]signal_cfg_slice_0_comp_3_freq;
  wire [47:0]signal_cfg_slice_0_comp_3_phase;
  wire [15:0]signal_cfg_slice_0_offset;
  wire [47:0]signal_cfg_slice_0_ramp_freq;
  wire [18:0]signal_composer_0_signal_out;
  wire signal_composer_0_signal_valid;
  wire [1:0]signal_ramp_0_ramp_state;
  wire [18:0]signal_ramp_0_signal_out;
  wire start_ramp_down_1;
  wire [15:0]waveform_awg1_S;
  wire waveform_gen_0_m_axis_data_tvalid_1;
  wire [15:0]waveform_gen_0_wave;
  wire waveform_gen_1_m_axis_data_tvalid_1;
  wire [15:0]waveform_gen_1_wave;
  wire waveform_gen_2_m_axis_data_tvalid_1;
  wire [15:0]waveform_gen_2_wave;
  wire [0:0]xlconstant_0_dout;

  assign Din_1 = Din[831:0];
  assign S[15:0] = signal_calib_0_signal_out;
  assign awg_bram_1_ARADDR = awg_bram_araddr[14:0];
  assign awg_bram_1_ARBURST = awg_bram_arburst[1:0];
  assign awg_bram_1_ARCACHE = awg_bram_arcache[3:0];
  assign awg_bram_1_ARLEN = awg_bram_arlen[7:0];
  assign awg_bram_1_ARLOCK = awg_bram_arlock[0];
  assign awg_bram_1_ARPROT = awg_bram_arprot[2:0];
  assign awg_bram_1_ARSIZE = awg_bram_arsize[2:0];
  assign awg_bram_1_ARVALID = awg_bram_arvalid;
  assign awg_bram_1_AWADDR = awg_bram_awaddr[14:0];
  assign awg_bram_1_AWBURST = awg_bram_awburst[1:0];
  assign awg_bram_1_AWCACHE = awg_bram_awcache[3:0];
  assign awg_bram_1_AWLEN = awg_bram_awlen[7:0];
  assign awg_bram_1_AWLOCK = awg_bram_awlock[0];
  assign awg_bram_1_AWPROT = awg_bram_awprot[2:0];
  assign awg_bram_1_AWSIZE = awg_bram_awsize[2:0];
  assign awg_bram_1_AWVALID = awg_bram_awvalid;
  assign awg_bram_1_BREADY = awg_bram_bready;
  assign awg_bram_1_RREADY = awg_bram_rready;
  assign awg_bram_1_WDATA = awg_bram_wdata[31:0];
  assign awg_bram_1_WLAST = awg_bram_wlast;
  assign awg_bram_1_WSTRB = awg_bram_wstrb[3:0];
  assign awg_bram_1_WVALID = awg_bram_wvalid;
  assign awg_bram_arready = awg_bram_1_ARREADY;
  assign awg_bram_awready = awg_bram_1_AWREADY;
  assign awg_bram_bresp[1:0] = awg_bram_1_BRESP;
  assign awg_bram_bvalid = awg_bram_1_BVALID;
  assign awg_bram_rdata[31:0] = awg_bram_1_RDATA;
  assign awg_bram_rlast = awg_bram_1_RLAST;
  assign awg_bram_rresp[1:0] = awg_bram_1_RRESP;
  assign awg_bram_rvalid = awg_bram_1_RVALID;
  assign awg_bram_wready = awg_bram_1_WREADY;
  assign bram_aresetn_1 = bram_aresetn;
  assign clk_wiz_0_clk_internal = aclk;
  assign disable_dac_1 = disable_dac;
  assign enable_ramping_1 = enable_ramping;
  assign m_axis_data_tvalid_1[0] = signal_composer_0_signal_valid;
  assign offset_1 = offset[15:0];
  assign ramp_state_1[1:0] = signal_ramp_0_ramp_state;
  assign resync_dac_1 = resync_dac;
  assign rst_ps7_0_125M_peripheral_aresetn = aresetn;
  assign start_ramp_down_1 = start_ramp_down;
  signal_calib_inst_1 signal_calib_0
       (.aclk(clk_wiz_0_clk_internal),
        .calib_offset(signal_cfg_slice_0_calib_offset),
        .limit_lower(signal_cfg_slice_0_calib_limit_lower),
        .limit_upper(signal_cfg_slice_0_calib_limit_upper),
        .signal_in(signal_ramp_0_signal_out),
        .signal_out(signal_calib_0_signal_out));
  system_signal_cfg_slice_0_1 signal_cfg_slice_0
       (.calib_limit_lower(signal_cfg_slice_0_calib_limit_lower),
        .calib_limit_upper(signal_cfg_slice_0_calib_limit_upper),
        .calib_offset(signal_cfg_slice_0_calib_offset),
        .calib_scale(signal_cfg_slice_0_calib_scale),
        .cfg_data(Din_1),
        .comp_0_amp(amplitude_1),
        .comp_0_freq(freq_1),
        .comp_0_phase(phase_1),
        .comp_1_amp(amplitude_2),
        .comp_1_cfg(cfg_data_1),
        .comp_1_freq(freq_2),
        .comp_1_phase(phase_2),
        .comp_2_amp(amplitude_3),
        .comp_2_cfg(cfg_data_2),
        .comp_2_freq(freq_3),
        .comp_2_phase(phase_3),
        .comp_3_cfg(cfg_data_3),
        .comp_3_freq(signal_cfg_slice_0_comp_3_freq),
        .comp_3_phase(signal_cfg_slice_0_comp_3_phase),
        .offset(signal_cfg_slice_0_offset),
        .ramp_freq(signal_cfg_slice_0_ramp_freq));
  system_signal_composer_0_1 signal_composer_0
       (.clk(clk_wiz_0_clk_internal),
        .disable_dac(disable_dac_1),
        .offset(signal_cfg_slice_0_offset),
        .seq(offset_1),
        .signal_out(signal_composer_0_signal_out),
        .signal_valid(signal_composer_0_signal_valid),
        .valid0(waveform_gen_0_m_axis_data_tvalid_1),
        .valid1(waveform_gen_1_m_axis_data_tvalid_1),
        .valid2(waveform_gen_2_m_axis_data_tvalid_1),
        .valid3(xlconstant_0_dout),
        .wave0(waveform_gen_0_wave),
        .wave1(waveform_gen_1_wave),
        .wave2(waveform_gen_2_wave),
        .wave3(waveform_awg1_S));
  signal_ramp_inst_1 signal_ramp_0
       (.aclk(clk_wiz_0_clk_internal),
        .aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .enableRamping(enable_ramping_1),
        .freq(signal_cfg_slice_0_ramp_freq),
        .ramp_state(signal_ramp_0_ramp_state),
        .signal_in(signal_composer_0_signal_out),
        .signal_out(signal_ramp_0_signal_out),
        .startRampDown(start_ramp_down_1));
  waveform_awg1_imp_1X2IPCG waveform_awg1
       (.S(waveform_awg1_S),
        .S_AXI_araddr(awg_bram_1_ARADDR),
        .S_AXI_arburst(awg_bram_1_ARBURST),
        .S_AXI_arcache(awg_bram_1_ARCACHE),
        .S_AXI_arlen(awg_bram_1_ARLEN),
        .S_AXI_arlock(awg_bram_1_ARLOCK),
        .S_AXI_arprot(awg_bram_1_ARPROT),
        .S_AXI_arready(awg_bram_1_ARREADY),
        .S_AXI_arsize(awg_bram_1_ARSIZE),
        .S_AXI_arvalid(awg_bram_1_ARVALID),
        .S_AXI_awaddr(awg_bram_1_AWADDR),
        .S_AXI_awburst(awg_bram_1_AWBURST),
        .S_AXI_awcache(awg_bram_1_AWCACHE),
        .S_AXI_awlen(awg_bram_1_AWLEN),
        .S_AXI_awlock(awg_bram_1_AWLOCK),
        .S_AXI_awprot(awg_bram_1_AWPROT),
        .S_AXI_awready(awg_bram_1_AWREADY),
        .S_AXI_awsize(awg_bram_1_AWSIZE),
        .S_AXI_awvalid(awg_bram_1_AWVALID),
        .S_AXI_bready(awg_bram_1_BREADY),
        .S_AXI_bresp(awg_bram_1_BRESP),
        .S_AXI_bvalid(awg_bram_1_BVALID),
        .S_AXI_rdata(awg_bram_1_RDATA),
        .S_AXI_rlast(awg_bram_1_RLAST),
        .S_AXI_rready(awg_bram_1_RREADY),
        .S_AXI_rresp(awg_bram_1_RRESP),
        .S_AXI_rvalid(awg_bram_1_RVALID),
        .S_AXI_wdata(awg_bram_1_WDATA),
        .S_AXI_wlast(awg_bram_1_WLAST),
        .S_AXI_wready(awg_bram_1_WREADY),
        .S_AXI_wstrb(awg_bram_1_WSTRB),
        .S_AXI_wvalid(awg_bram_1_WVALID),
        .aclk(clk_wiz_0_clk_internal),
        .aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .bram_aresetn(bram_aresetn_1),
        .freq(signal_cfg_slice_0_comp_3_freq),
        .phase(signal_cfg_slice_0_comp_3_phase));
  waveform_gen_inst_0 waveform_gen_0
       (.aclk(clk_wiz_0_clk_internal),
        .amplitude(amplitude_1),
        .aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .cfg_data(cfg_data_1),
        .freq(freq_1),
        .m_axis_data_tvalid_1(waveform_gen_0_m_axis_data_tvalid_1),
        .phase(phase_1),
        .resync(resync_dac_1),
        .wave(waveform_gen_0_wave));
  waveform_gen_inst_1 waveform_gen_1
       (.aclk(clk_wiz_0_clk_internal),
        .amplitude(amplitude_2),
        .aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .cfg_data(cfg_data_2),
        .freq(freq_2),
        .m_axis_data_tvalid_1(waveform_gen_1_m_axis_data_tvalid_1),
        .phase(phase_2),
        .resync(resync_dac_1),
        .wave(waveform_gen_1_wave));
  waveform_gen_inst_2 waveform_gen_2
       (.aclk(clk_wiz_0_clk_internal),
        .amplitude(amplitude_3),
        .aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .cfg_data(cfg_data_3),
        .freq(freq_3),
        .m_axis_data_tvalid_1(waveform_gen_2_m_axis_data_tvalid_1),
        .phase(phase_3),
        .resync(resync_dac_1),
        .wave(waveform_gen_2_wave));
  system_xlconstant_0_3 xlconstant_0
       (.dout(xlconstant_0_dout));
endmodule

module signal_compose_imp_13TA3JO
   (Din,
    S,
    aclk,
    aresetn,
    awg_bram_araddr,
    awg_bram_arburst,
    awg_bram_arcache,
    awg_bram_arlen,
    awg_bram_arlock,
    awg_bram_arprot,
    awg_bram_arready,
    awg_bram_arsize,
    awg_bram_arvalid,
    awg_bram_awaddr,
    awg_bram_awburst,
    awg_bram_awcache,
    awg_bram_awlen,
    awg_bram_awlock,
    awg_bram_awprot,
    awg_bram_awready,
    awg_bram_awsize,
    awg_bram_awvalid,
    awg_bram_bready,
    awg_bram_bresp,
    awg_bram_bvalid,
    awg_bram_rdata,
    awg_bram_rlast,
    awg_bram_rready,
    awg_bram_rresp,
    awg_bram_rvalid,
    awg_bram_wdata,
    awg_bram_wlast,
    awg_bram_wready,
    awg_bram_wstrb,
    awg_bram_wvalid,
    bram_aresetn,
    disable_dac,
    enable_ramping,
    m_axis_0_tdata,
    m_axis_0_tvalid,
    m_axis_data_tvalid_1,
    meas_sts_0,
    offset,
    ramp_state_0,
    resync_dac,
    start_ramp_down);
  input [831:0]Din;
  output [15:0]S;
  input aclk;
  input aresetn;
  input [14:0]awg_bram_araddr;
  input [1:0]awg_bram_arburst;
  input [3:0]awg_bram_arcache;
  input [7:0]awg_bram_arlen;
  input [0:0]awg_bram_arlock;
  input [2:0]awg_bram_arprot;
  output awg_bram_arready;
  input [2:0]awg_bram_arsize;
  input awg_bram_arvalid;
  input [14:0]awg_bram_awaddr;
  input [1:0]awg_bram_awburst;
  input [3:0]awg_bram_awcache;
  input [7:0]awg_bram_awlen;
  input [0:0]awg_bram_awlock;
  input [2:0]awg_bram_awprot;
  output awg_bram_awready;
  input [2:0]awg_bram_awsize;
  input awg_bram_awvalid;
  input awg_bram_bready;
  output [1:0]awg_bram_bresp;
  output awg_bram_bvalid;
  output [31:0]awg_bram_rdata;
  output awg_bram_rlast;
  input awg_bram_rready;
  output [1:0]awg_bram_rresp;
  output awg_bram_rvalid;
  input [31:0]awg_bram_wdata;
  input awg_bram_wlast;
  output awg_bram_wready;
  input [3:0]awg_bram_wstrb;
  input awg_bram_wvalid;
  input bram_aresetn;
  input disable_dac;
  input enable_ramping;
  output [31:0]m_axis_0_tdata;
  output m_axis_0_tvalid;
  output [0:0]m_axis_data_tvalid_1;
  input [95:0]meas_sts_0;
  input [15:0]offset;
  output [1:0]ramp_state_0;
  input resync_dac;
  input start_ramp_down;

  wire [31:0]Conn1_TDATA;
  wire Conn1_TVALID;
  wire [831:0]Din_1;
  wire aclk_1;
  wire [15:0]amp_phase_ctrl_0_amp_out;
  wire [47:0]amp_phase_ctrl_0_phase_out;
  wire [15:0]amplitude_1;
  wire [15:0]amplitude_2;
  wire aresetn_1;
  wire [14:0]awg_bram_1_ARADDR;
  wire [1:0]awg_bram_1_ARBURST;
  wire [3:0]awg_bram_1_ARCACHE;
  wire [7:0]awg_bram_1_ARLEN;
  wire [0:0]awg_bram_1_ARLOCK;
  wire [2:0]awg_bram_1_ARPROT;
  wire awg_bram_1_ARREADY;
  wire [2:0]awg_bram_1_ARSIZE;
  wire awg_bram_1_ARVALID;
  wire [14:0]awg_bram_1_AWADDR;
  wire [1:0]awg_bram_1_AWBURST;
  wire [3:0]awg_bram_1_AWCACHE;
  wire [7:0]awg_bram_1_AWLEN;
  wire [0:0]awg_bram_1_AWLOCK;
  wire [2:0]awg_bram_1_AWPROT;
  wire awg_bram_1_AWREADY;
  wire [2:0]awg_bram_1_AWSIZE;
  wire awg_bram_1_AWVALID;
  wire awg_bram_1_BREADY;
  wire [1:0]awg_bram_1_BRESP;
  wire awg_bram_1_BVALID;
  wire [31:0]awg_bram_1_RDATA;
  wire awg_bram_1_RLAST;
  wire awg_bram_1_RREADY;
  wire [1:0]awg_bram_1_RRESP;
  wire awg_bram_1_RVALID;
  wire [31:0]awg_bram_1_WDATA;
  wire awg_bram_1_WLAST;
  wire awg_bram_1_WREADY;
  wire [3:0]awg_bram_1_WSTRB;
  wire awg_bram_1_WVALID;
  wire bram_aresetn_1;
  wire disable_dac_1;
  wire [47:0]freq_1;
  wire [47:0]freq_2;
  wire [47:0]freq_3;
  wire [95:0]meas_sts_0_1;
  wire [31:0]new_waveform_gen_0_M01_AXIS_0_TDATA;
  wire [0:0]new_waveform_gen_0_M01_AXIS_0_TVALID;
  wire [15:0]new_waveform_gen_0_M_AXIS_DOUT_0_tdata;
  wire new_waveform_gen_0_M_AXIS_DOUT_0_tvalid;
  wire [31:0]new_waveform_gen_1_M01_AXIS_0_TDATA;
  wire [0:0]new_waveform_gen_1_M01_AXIS_0_TVALID;
  wire [15:0]new_waveform_gen_1_M_AXIS_DOUT_0_tdata;
  wire new_waveform_gen_1_M_AXIS_DOUT_0_tvalid;
  wire [31:0]new_waveform_gen_2_M01_AXIS_0_TDATA;
  wire [0:0]new_waveform_gen_2_M01_AXIS_0_TVALID;
  wire [15:0]new_waveform_gen_2_M_AXIS_DOUT_0_tdata;
  wire new_waveform_gen_2_M_AXIS_DOUT_0_tvalid;
  wire [15:0]offset_1;
  wire [47:0]phase_1;
  wire [47:0]phase_2;
  wire ramping_enable_1;
  wire resync_dac_1;
  wire [15:0]signal_calib_0_signal_out;
  wire [15:0]signal_cfg_slice_0_calib_limit_lower;
  wire [15:0]signal_cfg_slice_0_calib_limit_upper;
  wire [15:0]signal_cfg_slice_0_calib_offset;
  wire [15:0]signal_cfg_slice_0_calib_scale;
  wire [15:0]signal_cfg_slice_0_comp_0_amp;
  wire [47:0]signal_cfg_slice_0_comp_0_phase;
  wire [47:0]signal_cfg_slice_0_comp_3_freq;
  wire [47:0]signal_cfg_slice_0_comp_3_phase;
  wire [15:0]signal_cfg_slice_0_offset;
  wire [47:0]signal_cfg_slice_0_ramp_freq;
  wire [18:0]signal_composer_0_signal_out;
  wire signal_composer_0_signal_valid;
  wire [1:0]signal_ramp_ramp_state;
  wire [18:0]signal_ramp_signal_out;
  wire start_ramp_down_1;
  wire [15:0]waveform_awg_S;
  wire [0:0]xlconstant_0_dout;
  wire [1:0]xlconstant_1_dout;

  assign Din_1 = Din[831:0];
  assign S[15:0] = signal_calib_0_signal_out;
  assign aclk_1 = aclk;
  assign aresetn_1 = aresetn;
  assign awg_bram_1_ARADDR = awg_bram_araddr[14:0];
  assign awg_bram_1_ARBURST = awg_bram_arburst[1:0];
  assign awg_bram_1_ARCACHE = awg_bram_arcache[3:0];
  assign awg_bram_1_ARLEN = awg_bram_arlen[7:0];
  assign awg_bram_1_ARLOCK = awg_bram_arlock[0];
  assign awg_bram_1_ARPROT = awg_bram_arprot[2:0];
  assign awg_bram_1_ARSIZE = awg_bram_arsize[2:0];
  assign awg_bram_1_ARVALID = awg_bram_arvalid;
  assign awg_bram_1_AWADDR = awg_bram_awaddr[14:0];
  assign awg_bram_1_AWBURST = awg_bram_awburst[1:0];
  assign awg_bram_1_AWCACHE = awg_bram_awcache[3:0];
  assign awg_bram_1_AWLEN = awg_bram_awlen[7:0];
  assign awg_bram_1_AWLOCK = awg_bram_awlock[0];
  assign awg_bram_1_AWPROT = awg_bram_awprot[2:0];
  assign awg_bram_1_AWSIZE = awg_bram_awsize[2:0];
  assign awg_bram_1_AWVALID = awg_bram_awvalid;
  assign awg_bram_1_BREADY = awg_bram_bready;
  assign awg_bram_1_RREADY = awg_bram_rready;
  assign awg_bram_1_WDATA = awg_bram_wdata[31:0];
  assign awg_bram_1_WLAST = awg_bram_wlast;
  assign awg_bram_1_WSTRB = awg_bram_wstrb[3:0];
  assign awg_bram_1_WVALID = awg_bram_wvalid;
  assign awg_bram_arready = awg_bram_1_ARREADY;
  assign awg_bram_awready = awg_bram_1_AWREADY;
  assign awg_bram_bresp[1:0] = awg_bram_1_BRESP;
  assign awg_bram_bvalid = awg_bram_1_BVALID;
  assign awg_bram_rdata[31:0] = awg_bram_1_RDATA;
  assign awg_bram_rlast = awg_bram_1_RLAST;
  assign awg_bram_rresp[1:0] = awg_bram_1_RRESP;
  assign awg_bram_rvalid = awg_bram_1_RVALID;
  assign awg_bram_wready = awg_bram_1_WREADY;
  assign bram_aresetn_1 = bram_aresetn;
  assign disable_dac_1 = disable_dac;
  assign m_axis_0_tdata[31:0] = Conn1_TDATA;
  assign m_axis_0_tvalid = Conn1_TVALID;
  assign m_axis_data_tvalid_1[0] = signal_composer_0_signal_valid;
  assign meas_sts_0_1 = meas_sts_0[95:0];
  assign offset_1 = offset[15:0];
  assign ramp_state_0[1:0] = signal_ramp_ramp_state;
  assign ramping_enable_1 = enable_ramping;
  assign resync_dac_1 = resync_dac;
  assign start_ramp_down_1 = start_ramp_down;
  system_amp_phase_ctrl_0_0 amp_phase_ctrl_0
       (.amp_out(amp_phase_ctrl_0_amp_out),
        .amp_set(signal_cfg_slice_0_comp_0_amp),
        .aresetn(aresetn_1),
        .clk(aclk_1),
        .ctrl_cfg(phase_1),
        .meas_sts(meas_sts_0_1),
        .phase_out(amp_phase_ctrl_0_phase_out),
        .phase_set(signal_cfg_slice_0_comp_0_phase),
        .target_cfg(freq_1));
  new_waveform_gen_inst_0 new_waveform_gen_0
       (.M01_AXIS_0_tdata(new_waveform_gen_0_M01_AXIS_0_TDATA),
        .M01_AXIS_0_tvalid(new_waveform_gen_0_M01_AXIS_0_TVALID),
        .M_AXIS_DOUT_0_tdata(new_waveform_gen_0_M_AXIS_DOUT_0_tdata),
        .aclk_0(aclk_1),
        .amplitude(amp_phase_ctrl_0_amp_out),
        .aresetn(aresetn_1),
        .freq(freq_3),
        .m_axis_dout_tvalid_0(new_waveform_gen_0_M_AXIS_DOUT_0_tvalid),
        .phase(amp_phase_ctrl_0_phase_out),
        .resync(resync_dac_1));
  new_waveform_gen_inst_8 new_waveform_gen_1
       (.M01_AXIS_0_tdata(new_waveform_gen_1_M01_AXIS_0_TDATA),
        .M01_AXIS_0_tvalid(new_waveform_gen_1_M01_AXIS_0_TVALID),
        .M_AXIS_DOUT_0_tdata(new_waveform_gen_1_M_AXIS_DOUT_0_tdata),
        .aclk_0(aclk_1),
        .amplitude(amplitude_1),
        .aresetn(aresetn_1),
        .freq(freq_1),
        .m_axis_dout_tvalid_0(new_waveform_gen_1_M_AXIS_DOUT_0_tvalid),
        .phase(phase_1),
        .resync(resync_dac_1));
  new_waveform_gen_inst_1 new_waveform_gen_2
       (.M01_AXIS_0_tdata(new_waveform_gen_2_M01_AXIS_0_TDATA),
        .M01_AXIS_0_tvalid(new_waveform_gen_2_M01_AXIS_0_TVALID),
        .M_AXIS_DOUT_0_tdata(new_waveform_gen_2_M_AXIS_DOUT_0_tdata),
        .aclk_0(aclk_1),
        .amplitude(amplitude_2),
        .aresetn(aresetn_1),
        .freq(freq_2),
        .m_axis_dout_tvalid_0(new_waveform_gen_2_M_AXIS_DOUT_0_tvalid),
        .phase(phase_2),
        .resync(resync_dac_1));
  system_ref_mux_0_0 ref_mux_0
       (.aclk(aclk_1),
        .aresetn(aresetn_1),
        .m_axis_tdata(Conn1_TDATA),
        .m_axis_tvalid(Conn1_TVALID),
        .s00_axis_tdata(new_waveform_gen_0_M01_AXIS_0_TDATA),
        .s00_axis_tvalid(new_waveform_gen_0_M01_AXIS_0_TVALID),
        .s01_axis_tdata(new_waveform_gen_1_M01_AXIS_0_TDATA),
        .s01_axis_tvalid(new_waveform_gen_1_M01_AXIS_0_TVALID),
        .s02_axis_tdata(new_waveform_gen_2_M01_AXIS_0_TDATA),
        .s02_axis_tvalid(new_waveform_gen_2_M01_AXIS_0_TVALID),
        .sel(xlconstant_1_dout));
  signal_calib_inst_0 signal_calib_0
       (.aclk(aclk_1),
        .calib_offset(signal_cfg_slice_0_calib_offset),
        .limit_lower(signal_cfg_slice_0_calib_limit_lower),
        .limit_upper(signal_cfg_slice_0_calib_limit_upper),
        .signal_in(signal_ramp_signal_out),
        .signal_out(signal_calib_0_signal_out));
  system_signal_cfg_slice_0_0 signal_cfg_slice_0
       (.calib_limit_lower(signal_cfg_slice_0_calib_limit_lower),
        .calib_limit_upper(signal_cfg_slice_0_calib_limit_upper),
        .calib_offset(signal_cfg_slice_0_calib_offset),
        .calib_scale(signal_cfg_slice_0_calib_scale),
        .cfg_data(Din_1),
        .comp_0_amp(signal_cfg_slice_0_comp_0_amp),
        .comp_0_freq(freq_3),
        .comp_0_phase(signal_cfg_slice_0_comp_0_phase),
        .comp_1_amp(amplitude_1),
        .comp_1_freq(freq_1),
        .comp_1_phase(phase_1),
        .comp_2_amp(amplitude_2),
        .comp_2_freq(freq_2),
        .comp_2_phase(phase_2),
        .comp_3_freq(signal_cfg_slice_0_comp_3_freq),
        .comp_3_phase(signal_cfg_slice_0_comp_3_phase),
        .offset(signal_cfg_slice_0_offset),
        .ramp_freq(signal_cfg_slice_0_ramp_freq));
  system_signal_composer_0_0 signal_composer_0
       (.clk(aclk_1),
        .disable_dac(disable_dac_1),
        .offset(signal_cfg_slice_0_offset),
        .seq(offset_1),
        .signal_out(signal_composer_0_signal_out),
        .signal_valid(signal_composer_0_signal_valid),
        .valid0(new_waveform_gen_0_M_AXIS_DOUT_0_tvalid),
        .valid1(new_waveform_gen_1_M_AXIS_DOUT_0_tvalid),
        .valid2(new_waveform_gen_2_M_AXIS_DOUT_0_tvalid),
        .valid3(xlconstant_0_dout),
        .wave0(new_waveform_gen_0_M_AXIS_DOUT_0_tdata),
        .wave1(new_waveform_gen_1_M_AXIS_DOUT_0_tdata),
        .wave2(new_waveform_gen_2_M_AXIS_DOUT_0_tdata),
        .wave3(waveform_awg_S));
  signal_ramp_inst_0 signal_ramp
       (.aclk(aclk_1),
        .aresetn(aresetn_1),
        .enableRamping(ramping_enable_1),
        .freq(signal_cfg_slice_0_ramp_freq),
        .ramp_state(signal_ramp_ramp_state),
        .signal_in(signal_composer_0_signal_out),
        .signal_out(signal_ramp_signal_out),
        .startRampDown(start_ramp_down_1));
  waveform_awg_imp_1AIBZ32 waveform_awg
       (.S(waveform_awg_S),
        .S_AXI_araddr(awg_bram_1_ARADDR),
        .S_AXI_arburst(awg_bram_1_ARBURST),
        .S_AXI_arcache(awg_bram_1_ARCACHE),
        .S_AXI_arlen(awg_bram_1_ARLEN),
        .S_AXI_arlock(awg_bram_1_ARLOCK),
        .S_AXI_arprot(awg_bram_1_ARPROT),
        .S_AXI_arready(awg_bram_1_ARREADY),
        .S_AXI_arsize(awg_bram_1_ARSIZE),
        .S_AXI_arvalid(awg_bram_1_ARVALID),
        .S_AXI_awaddr(awg_bram_1_AWADDR),
        .S_AXI_awburst(awg_bram_1_AWBURST),
        .S_AXI_awcache(awg_bram_1_AWCACHE),
        .S_AXI_awlen(awg_bram_1_AWLEN),
        .S_AXI_awlock(awg_bram_1_AWLOCK),
        .S_AXI_awprot(awg_bram_1_AWPROT),
        .S_AXI_awready(awg_bram_1_AWREADY),
        .S_AXI_awsize(awg_bram_1_AWSIZE),
        .S_AXI_awvalid(awg_bram_1_AWVALID),
        .S_AXI_bready(awg_bram_1_BREADY),
        .S_AXI_bresp(awg_bram_1_BRESP),
        .S_AXI_bvalid(awg_bram_1_BVALID),
        .S_AXI_rdata(awg_bram_1_RDATA),
        .S_AXI_rlast(awg_bram_1_RLAST),
        .S_AXI_rready(awg_bram_1_RREADY),
        .S_AXI_rresp(awg_bram_1_RRESP),
        .S_AXI_rvalid(awg_bram_1_RVALID),
        .S_AXI_wdata(awg_bram_1_WDATA),
        .S_AXI_wlast(awg_bram_1_WLAST),
        .S_AXI_wready(awg_bram_1_WREADY),
        .S_AXI_wstrb(awg_bram_1_WSTRB),
        .S_AXI_wvalid(awg_bram_1_WVALID),
        .aclk(aclk_1),
        .aresetn(aresetn_1),
        .bram_aresetn(bram_aresetn_1),
        .freq(signal_cfg_slice_0_comp_3_freq),
        .phase(signal_cfg_slice_0_comp_3_phase));
  system_xlconstant_0_1 xlconstant_0
       (.dout(xlconstant_0_dout));
  system_xlconstant_1_3 xlconstant_1
       (.dout(xlconstant_1_dout));
endmodule

(* CORE_GENERATION_INFO = "system,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=system,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=349,numReposBlks=307,numNonXlnxBlks=36,numHierBlks=42,maxHierDepth=3,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=37,numPkgbdBlks=13,bdsource=USER,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "system.hwdef" *) 
module system
   (DDR_addr,
    DDR_ba,
    DDR_cas_n,
    DDR_ck_n,
    DDR_ck_p,
    DDR_cke,
    DDR_cs_n,
    DDR_dm,
    DDR_dq,
    DDR_dqs_n,
    DDR_dqs_p,
    DDR_odt,
    DDR_ras_n,
    DDR_reset_n,
    DDR_we_n,
    FIXED_IO_ddr_vrn,
    FIXED_IO_ddr_vrp,
    FIXED_IO_mio,
    FIXED_IO_ps_clk,
    FIXED_IO_ps_porb,
    FIXED_IO_ps_srstb,
    Vaux0_v_n,
    Vaux0_v_p,
    Vaux1_v_n,
    Vaux1_v_p,
    Vaux8_v_n,
    Vaux8_v_p,
    Vaux9_v_n,
    Vaux9_v_p,
    Vp_Vn_v_n,
    Vp_Vn_v_p,
    adc_clk_n_i,
    adc_clk_p_i,
    adc_csn_o,
    adc_dat_a_i,
    adc_dat_b_i,
    adc_enc_n_o,
    adc_enc_p_o,
    dac_clk_o,
    dac_dat_o,
    dac_pwm_o,
    dac_rst_o,
    dac_sel_o,
    dac_wrt_o,
    daisy_clk_i_clk_n,
    daisy_clk_i_clk_p,
    daisy_clk_o_clk_n,
    daisy_clk_o_clk_p,
    daisy_n_i,
    daisy_n_o,
    daisy_p_i,
    daisy_p_o,
    ext_DIO0_N,
    ext_DIO0_P,
    ext_DIO1_N,
    ext_DIO1_P,
    ext_DIO2_N,
    ext_DIO2_P,
    ext_DIO3_N,
    ext_DIO3_P,
    ext_DIO4_N,
    ext_DIO4_P,
    ext_DIO5_N,
    ext_DIO5_P,
    ext_DIO6_N,
    ext_DIO6_P,
    ext_DIO7_N,
    ext_DIO7_P,
    led_o);
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR ADDR" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DDR, AXI_ARBITRATION_SCHEME TDM, BURST_LENGTH 8, CAN_DEBUG false, CAS_LATENCY 11, CAS_WRITE_LATENCY 11, CS_ENABLED true, DATA_MASK_ENABLED true, DATA_WIDTH 8, MEMORY_TYPE COMPONENTS, MEM_ADDR_MAP ROW_COLUMN_BANK, SLOT Single, TIMEPERIOD_PS 1250" *) inout [14:0]DDR_addr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR BA" *) inout [2:0]DDR_ba;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CAS_N" *) inout DDR_cas_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CK_N" *) inout DDR_ck_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CK_P" *) inout DDR_ck_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CKE" *) inout DDR_cke;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CS_N" *) inout DDR_cs_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR DM" *) inout [3:0]DDR_dm;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR DQ" *) inout [31:0]DDR_dq;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR DQS_N" *) inout [3:0]DDR_dqs_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR DQS_P" *) inout [3:0]DDR_dqs_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR ODT" *) inout DDR_odt;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR RAS_N" *) inout DDR_ras_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR RESET_N" *) inout DDR_reset_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR WE_N" *) inout DDR_we_n;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO DDR_VRN" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FIXED_IO, CAN_DEBUG false" *) inout FIXED_IO_ddr_vrn;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO DDR_VRP" *) inout FIXED_IO_ddr_vrp;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO MIO" *) inout [53:0]FIXED_IO_mio;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO PS_CLK" *) inout FIXED_IO_ps_clk;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO PS_PORB" *) inout FIXED_IO_ps_porb;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO PS_SRSTB" *) inout FIXED_IO_ps_srstb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_analog_io:1.0 Vaux0 V_N" *) input Vaux0_v_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_analog_io:1.0 Vaux0 V_P" *) input Vaux0_v_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_analog_io:1.0 Vaux1 V_N" *) input Vaux1_v_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_analog_io:1.0 Vaux1 V_P" *) input Vaux1_v_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_analog_io:1.0 Vaux8 V_N" *) input Vaux8_v_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_analog_io:1.0 Vaux8 V_P" *) input Vaux8_v_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_analog_io:1.0 Vaux9 V_N" *) input Vaux9_v_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_analog_io:1.0 Vaux9 V_P" *) input Vaux9_v_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_analog_io:1.0 Vp_Vn V_N" *) input Vp_Vn_v_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_analog_io:1.0 Vp_Vn V_P" *) input Vp_Vn_v_p;
  input adc_clk_n_i;
  input adc_clk_p_i;
  output adc_csn_o;
  input [13:0]adc_dat_a_i;
  input [13:0]adc_dat_b_i;
  output [0:0]adc_enc_n_o;
  output [0:0]adc_enc_p_o;
  output dac_clk_o;
  output [13:0]dac_dat_o;
  output [3:0]dac_pwm_o;
  output dac_rst_o;
  output dac_sel_o;
  output dac_wrt_o;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 daisy_clk_i CLK_N" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME daisy_clk_i, CAN_DEBUG false, FREQ_HZ 125000000" *) input daisy_clk_i_clk_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 daisy_clk_i CLK_P" *) input daisy_clk_i_clk_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 daisy_clk_o CLK_N" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME daisy_clk_o, CAN_DEBUG false, FREQ_HZ 125000000" *) output daisy_clk_o_clk_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 daisy_clk_o CLK_P" *) output daisy_clk_o_clk_p;
  input daisy_n_i;
  output [0:0]daisy_n_o;
  input daisy_p_i;
  output [0:0]daisy_p_o;
  input ext_DIO0_N;
  inout ext_DIO0_P;
  output [0:0]ext_DIO1_N;
  inout ext_DIO1_P;
  inout ext_DIO2_N;
  inout ext_DIO2_P;
  inout ext_DIO3_N;
  inout ext_DIO3_P;
  inout ext_DIO4_N;
  inout ext_DIO4_P;
  inout ext_DIO5_N;
  inout ext_DIO5_P;
  inout ext_DIO6_N;
  inout ext_DIO6_P;
  inout ext_DIO7_N;
  inout ext_DIO7_P;
  output [7:0]led_o;

  wire [31:0]DIO_dio_data_clocked;
  wire [31:0]Din_1;
  wire Net;
  wire Net1;
  wire Net10;
  wire Net11;
  wire Net12;
  wire Net13;
  wire Net2;
  wire Net3;
  wire Net4;
  wire Net5;
  wire Net6;
  wire Net7;
  wire Net8;
  wire Net9;
  wire Vaux0_1_V_N;
  wire Vaux0_1_V_P;
  wire Vaux1_1_V_N;
  wire Vaux1_1_V_P;
  wire Vaux8_1_V_N;
  wire Vaux8_1_V_P;
  wire Vaux9_1_V_N;
  wire Vaux9_1_V_P;
  wire Vp_Vn_1_V_N;
  wire Vp_Vn_1_V_P;
  wire adc_clk_n_i_1;
  wire adc_clk_p_i_1;
  wire [13:0]adc_dat_a_i_1;
  wire [13:0]adc_dat_b_i_1;
  wire [0:0]aresetn_1;
  wire [31:0]axis_ram_writer_0_m_axi_AWADDR;
  wire [1:0]axis_ram_writer_0_m_axi_AWBURST;
  wire [3:0]axis_ram_writer_0_m_axi_AWCACHE;
  wire [5:0]axis_ram_writer_0_m_axi_AWID;
  wire [3:0]axis_ram_writer_0_m_axi_AWLEN;
  wire axis_ram_writer_0_m_axi_AWREADY;
  wire [2:0]axis_ram_writer_0_m_axi_AWSIZE;
  wire axis_ram_writer_0_m_axi_AWVALID;
  wire axis_ram_writer_0_m_axi_BREADY;
  wire axis_ram_writer_0_m_axi_BVALID;
  wire [63:0]axis_ram_writer_0_m_axi_WDATA;
  wire [5:0]axis_ram_writer_0_m_axi_WID;
  wire axis_ram_writer_0_m_axi_WLAST;
  wire axis_ram_writer_0_m_axi_WREADY;
  wire [7:0]axis_ram_writer_0_m_axi_WSTRB;
  wire axis_ram_writer_0_m_axi_WVALID;
  wire axis_red_pitaya_adc_0_adc_clk;
  wire axis_red_pitaya_adc_0_adc_csn;
  wire axis_red_pitaya_adc_0_m_axis_tvalid;
  wire axis_red_pitaya_dac_0_dac_clk;
  wire [13:0]axis_red_pitaya_dac_0_dac_dat;
  wire axis_red_pitaya_dac_0_dac_rst;
  wire axis_red_pitaya_dac_0_dac_sel;
  wire axis_red_pitaya_dac_0_dac_wrt;
  wire [31:0]cfg_data_1;
  wire clk_wiz_0_clk_ddr;
  wire clk_wiz_0_clk_internal;
  wire clk_wiz_0_locked;
  wire clk_wiz_1_clk_out1;
  wire [7:0]counter_trigger_LED;
  wire counter_trigger_counter_trigger;
  wire daisy_clk_i_1_CLK_N;
  wire daisy_clk_i_1_CLK_P;
  wire daisy_n_i_1;
  wire daisy_p_i_1;
  wire [15:0]decimation_1;
  wire [0:0]enableFIR_1;
  wire ext_DIO0_N_1;
  wire [31:0]fourier_synth_standard_m_axis_0_TDATA;
  wire fourier_synth_standard_m_axis_0_TVALID;
  wire [1:0]fourier_synth_standard_ramp_state_0;
  wire [1:0]fourier_synth_standard_ramp_state_1;
  wire [31:0]fourier_synth_standard_synth_tdata;
  wire [0:0]fourier_synth_standard_synth_tvalid;
  wire [0:0]master_trigger_in_1;
  wire [15:0]new_write_to_ram_adc_out_A;
  wire [15:0]new_write_to_ram_adc_out_B;
  wire [95:0]new_write_to_ram_iq_sts;
  wire [63:0]new_write_to_ram_sts_data;
  wire [3:0]output_on_1;
  wire [31:0]pdm_oa_dac;
  wire [31:0]pdm_pdm_sts;
  wire [0:0]proc_sys_reset_bram_peripheral_aresetn;
  wire [0:0]proc_sys_reset_fourier_synth1_peripheral_aresetn;
  wire [0:0]proc_sys_reset_fourier_synth_peripheral_aresetn;
  wire [0:0]proc_sys_reset_pdm_peripheral_aresetn;
  wire [0:0]proc_sys_reset_xadc_peripheral_aresetn;
  wire [14:0]processing_system7_0_DDR_ADDR;
  wire [2:0]processing_system7_0_DDR_BA;
  wire processing_system7_0_DDR_CAS_N;
  wire processing_system7_0_DDR_CKE;
  wire processing_system7_0_DDR_CK_N;
  wire processing_system7_0_DDR_CK_P;
  wire processing_system7_0_DDR_CS_N;
  wire [3:0]processing_system7_0_DDR_DM;
  wire [31:0]processing_system7_0_DDR_DQ;
  wire [3:0]processing_system7_0_DDR_DQS_N;
  wire [3:0]processing_system7_0_DDR_DQS_P;
  wire processing_system7_0_DDR_ODT;
  wire processing_system7_0_DDR_RAS_N;
  wire processing_system7_0_DDR_RESET_N;
  wire processing_system7_0_DDR_WE_N;
  wire processing_system7_0_FIXED_IO_DDR_VRN;
  wire processing_system7_0_FIXED_IO_DDR_VRP;
  wire [53:0]processing_system7_0_FIXED_IO_MIO;
  wire processing_system7_0_FIXED_IO_PS_CLK;
  wire processing_system7_0_FIXED_IO_PS_PORB;
  wire processing_system7_0_FIXED_IO_PS_SRSTB;
  wire reset_manager_0_bram_aresetn;
  wire reset_manager_0_fourier_synth_aresetn;
  wire reset_manager_0_fourier_synth_aresetn_2;
  wire reset_manager_0_pdm_aresetn;
  wire [1:0]reset_manager_0_ramping_enable;
  wire [31:0]reset_manager_0_reset_sts;
  wire reset_manager_0_sata_out;
  wire [1:0]reset_manager_0_start_ramp_down;
  wire reset_manager_0_write_to_ram_aresetn;
  wire reset_manager_0_xadc_aresetn;
  wire [0:0]selectio_wiz_1_data_out_to_pins_n;
  wire [0:0]selectio_wiz_1_data_out_to_pins_p;
  wire selectio_wiz_1_diff_clk_to_pins_CLK_N;
  wire selectio_wiz_1_diff_clk_to_pins_CLK_P;
  wire selectio_wiz_2_clk_out;
  wire [0:0]selectio_wiz_2_data_in_to_device;
  wire [1:0]sequencer_enable_dac;
  wire [1:0]sequencer_resync_dac;
  wire [1:0]sequencer_seq_ramp_down;
  wire system_FCLK_RESET0_N;
  wire [31:0]system_M02_AXI_ARADDR;
  wire system_M02_AXI_ARREADY;
  wire system_M02_AXI_ARVALID;
  wire [31:0]system_M02_AXI_AWADDR;
  wire system_M02_AXI_AWREADY;
  wire system_M02_AXI_AWVALID;
  wire system_M02_AXI_BREADY;
  wire [1:0]system_M02_AXI_BRESP;
  wire system_M02_AXI_BVALID;
  wire [31:0]system_M02_AXI_RDATA;
  wire system_M02_AXI_RREADY;
  wire [1:0]system_M02_AXI_RRESP;
  wire system_M02_AXI_RVALID;
  wire [31:0]system_M02_AXI_WDATA;
  wire system_M02_AXI_WREADY;
  wire [3:0]system_M02_AXI_WSTRB;
  wire system_M02_AXI_WVALID;
  wire [14:0]system_awg_0_bram_ARADDR;
  wire [1:0]system_awg_0_bram_ARBURST;
  wire [3:0]system_awg_0_bram_ARCACHE;
  wire [7:0]system_awg_0_bram_ARLEN;
  wire [0:0]system_awg_0_bram_ARLOCK;
  wire [2:0]system_awg_0_bram_ARPROT;
  wire system_awg_0_bram_ARREADY;
  wire [2:0]system_awg_0_bram_ARSIZE;
  wire system_awg_0_bram_ARVALID;
  wire [14:0]system_awg_0_bram_AWADDR;
  wire [1:0]system_awg_0_bram_AWBURST;
  wire [3:0]system_awg_0_bram_AWCACHE;
  wire [7:0]system_awg_0_bram_AWLEN;
  wire [0:0]system_awg_0_bram_AWLOCK;
  wire [2:0]system_awg_0_bram_AWPROT;
  wire system_awg_0_bram_AWREADY;
  wire [2:0]system_awg_0_bram_AWSIZE;
  wire system_awg_0_bram_AWVALID;
  wire system_awg_0_bram_BREADY;
  wire [1:0]system_awg_0_bram_BRESP;
  wire system_awg_0_bram_BVALID;
  wire [31:0]system_awg_0_bram_RDATA;
  wire system_awg_0_bram_RLAST;
  wire system_awg_0_bram_RREADY;
  wire [1:0]system_awg_0_bram_RRESP;
  wire system_awg_0_bram_RVALID;
  wire [31:0]system_awg_0_bram_WDATA;
  wire system_awg_0_bram_WLAST;
  wire system_awg_0_bram_WREADY;
  wire [3:0]system_awg_0_bram_WSTRB;
  wire system_awg_0_bram_WVALID;
  wire [14:0]system_awg_1_bram_ARADDR;
  wire [1:0]system_awg_1_bram_ARBURST;
  wire [3:0]system_awg_1_bram_ARCACHE;
  wire [7:0]system_awg_1_bram_ARLEN;
  wire [0:0]system_awg_1_bram_ARLOCK;
  wire [2:0]system_awg_1_bram_ARPROT;
  wire system_awg_1_bram_ARREADY;
  wire [2:0]system_awg_1_bram_ARSIZE;
  wire system_awg_1_bram_ARVALID;
  wire [14:0]system_awg_1_bram_AWADDR;
  wire [1:0]system_awg_1_bram_AWBURST;
  wire [3:0]system_awg_1_bram_AWCACHE;
  wire [7:0]system_awg_1_bram_AWLEN;
  wire [0:0]system_awg_1_bram_AWLOCK;
  wire [2:0]system_awg_1_bram_AWPROT;
  wire system_awg_1_bram_AWREADY;
  wire [2:0]system_awg_1_bram_AWSIZE;
  wire system_awg_1_bram_AWVALID;
  wire system_awg_1_bram_BREADY;
  wire [1:0]system_awg_1_bram_BRESP;
  wire system_awg_1_bram_BVALID;
  wire [31:0]system_awg_1_bram_RDATA;
  wire system_awg_1_bram_RLAST;
  wire system_awg_1_bram_RREADY;
  wire [1:0]system_awg_1_bram_RRESP;
  wire system_awg_1_bram_RVALID;
  wire [31:0]system_awg_1_bram_WDATA;
  wire system_awg_1_bram_WLAST;
  wire system_awg_1_bram_WREADY;
  wire [3:0]system_awg_1_bram_WSTRB;
  wire system_awg_1_bram_WVALID;
  wire [1663:0]system_cfg_data;
  wire [127:0]system_cfg_data1;
  wire [95:0]system_counter_trigger_cfg;
  wire [0:0]system_peripheral_aresetn;
  wire [31:0]system_seq_bram_ARADDR;
  wire [1:0]system_seq_bram_ARBURST;
  wire [3:0]system_seq_bram_ARCACHE;
  wire [7:0]system_seq_bram_ARLEN;
  wire [0:0]system_seq_bram_ARLOCK;
  wire [2:0]system_seq_bram_ARPROT;
  wire [0:0]system_seq_bram_ARREADY;
  wire [2:0]system_seq_bram_ARSIZE;
  wire [0:0]system_seq_bram_ARVALID;
  wire [31:0]system_seq_bram_AWADDR;
  wire [1:0]system_seq_bram_AWBURST;
  wire [3:0]system_seq_bram_AWCACHE;
  wire [7:0]system_seq_bram_AWLEN;
  wire [0:0]system_seq_bram_AWLOCK;
  wire [2:0]system_seq_bram_AWPROT;
  wire [0:0]system_seq_bram_AWREADY;
  wire [2:0]system_seq_bram_AWSIZE;
  wire [0:0]system_seq_bram_AWVALID;
  wire [0:0]system_seq_bram_BREADY;
  wire [1:0]system_seq_bram_BRESP;
  wire [0:0]system_seq_bram_BVALID;
  wire [127:0]system_seq_bram_RDATA;
  wire [0:0]system_seq_bram_RLAST;
  wire [0:0]system_seq_bram_RREADY;
  wire [1:0]system_seq_bram_RRESP;
  wire [0:0]system_seq_bram_RVALID;
  wire [127:0]system_seq_bram_WDATA;
  wire [0:0]system_seq_bram_WLAST;
  wire [0:0]system_seq_bram_WREADY;
  wire [15:0]system_seq_bram_WSTRB;
  wire [0:0]system_seq_bram_WVALID;
  wire [0:0]util_ds_buf_0_OBUF_DS_N;
  wire [0:0]util_ds_buf_0_OBUF_DS_P;
  wire [0:0]util_vector_logic_0_Res;
  wire [3:0]xlconcat_0_dout1;
  wire [1:0]xlconcat_0_dout2;
  wire [63:0]xlconcat_1_dout;
  wire [127:0]xlconcat_1_dout1;
  wire [0:0]xlconstant_0_dout;
  wire [0:0]xlconstant_5_dout;
  wire [7:0]xlslice_0_Dout;
  wire xlslice_1_Dout;
  wire [7:0]xlslice_3_Dout;
  wire [7:0]xlslice_6_Dout;

  assign Vaux0_1_V_N = Vaux0_v_n;
  assign Vaux0_1_V_P = Vaux0_v_p;
  assign Vaux1_1_V_N = Vaux1_v_n;
  assign Vaux1_1_V_P = Vaux1_v_p;
  assign Vaux8_1_V_N = Vaux8_v_n;
  assign Vaux8_1_V_P = Vaux8_v_p;
  assign Vaux9_1_V_N = Vaux9_v_n;
  assign Vaux9_1_V_P = Vaux9_v_p;
  assign Vp_Vn_1_V_N = Vp_Vn_v_n;
  assign Vp_Vn_1_V_P = Vp_Vn_v_p;
  assign adc_clk_n_i_1 = adc_clk_n_i;
  assign adc_clk_p_i_1 = adc_clk_p_i;
  assign adc_csn_o = axis_red_pitaya_adc_0_adc_csn;
  assign adc_dat_a_i_1 = adc_dat_a_i[13:0];
  assign adc_dat_b_i_1 = adc_dat_b_i[13:0];
  assign adc_enc_n_o[0] = util_ds_buf_0_OBUF_DS_N;
  assign adc_enc_p_o[0] = util_ds_buf_0_OBUF_DS_P;
  assign dac_clk_o = axis_red_pitaya_dac_0_dac_clk;
  assign dac_dat_o[13:0] = axis_red_pitaya_dac_0_dac_dat;
  assign dac_pwm_o[3:0] = xlconcat_0_dout1;
  assign dac_rst_o = axis_red_pitaya_dac_0_dac_rst;
  assign dac_sel_o = axis_red_pitaya_dac_0_dac_sel;
  assign dac_wrt_o = axis_red_pitaya_dac_0_dac_wrt;
  assign daisy_clk_i_1_CLK_N = daisy_clk_i_clk_n;
  assign daisy_clk_i_1_CLK_P = daisy_clk_i_clk_p;
  assign daisy_clk_o_clk_n = selectio_wiz_1_diff_clk_to_pins_CLK_N;
  assign daisy_clk_o_clk_p = selectio_wiz_1_diff_clk_to_pins_CLK_P;
  assign daisy_n_i_1 = daisy_n_i;
  assign daisy_n_o[0] = selectio_wiz_1_data_out_to_pins_n;
  assign daisy_p_i_1 = daisy_p_i;
  assign daisy_p_o[0] = selectio_wiz_1_data_out_to_pins_p;
  assign ext_DIO0_N_1 = ext_DIO0_N;
  assign ext_DIO1_N[0] = xlconstant_0_dout;
  assign led_o[7:0] = counter_trigger_LED;
  DIO_imp_9MYCM6 DIO
       (.aresetn(proc_sys_reset_pdm_peripheral_aresetn),
        .cfg_dac(system_cfg_data),
        .cfg_in(system_cfg_data1),
        .clk(clk_wiz_0_clk_internal),
        .dio_data_clocked(DIO_dio_data_clocked),
        .enable_dac(sequencer_enable_dac),
        .ext_DIO2_N(ext_DIO2_N),
        .ext_DIO3_N(ext_DIO3_N),
        .ext_DIO4_N(ext_DIO4_N),
        .ext_DIO5_N(ext_DIO5_N),
        .ext_DIO6_N(ext_DIO6_N),
        .ext_DIO6_P(ext_DIO6_P),
        .ext_DIO7_N(ext_DIO7_N),
        .ext_DIO7_P(ext_DIO7_P),
        .resync(sequencer_resync_dac));
  system_axis_red_pitaya_adc_0_0 axis_red_pitaya_adc_0
       (.adc_clk(axis_red_pitaya_adc_0_adc_clk),
        .adc_clk_n(adc_clk_n_i_1),
        .adc_clk_p(adc_clk_p_i_1),
        .adc_csn(axis_red_pitaya_adc_0_adc_csn),
        .adc_dat_a(adc_dat_a_i_1),
        .adc_dat_b(adc_dat_b_i_1),
        .m_axis_tdata(Din_1),
        .m_axis_tvalid(axis_red_pitaya_adc_0_m_axis_tvalid));
  system_axis_red_pitaya_dac_0_0 axis_red_pitaya_dac_0
       (.aclk(clk_wiz_0_clk_internal),
        .dac_clk(axis_red_pitaya_dac_0_dac_clk),
        .dac_dat(axis_red_pitaya_dac_0_dac_dat),
        .dac_rst(axis_red_pitaya_dac_0_dac_rst),
        .dac_sel(axis_red_pitaya_dac_0_dac_sel),
        .dac_wrt(axis_red_pitaya_dac_0_dac_wrt),
        .ddr_clk(clk_wiz_0_clk_ddr),
        .locked(clk_wiz_0_locked),
        .s_axis_tdata(fourier_synth_standard_synth_tdata),
        .s_axis_tvalid(fourier_synth_standard_synth_tvalid));
  system_clk_wiz_0_0 clk_wiz_0
       (.clk_ddr(clk_wiz_0_clk_ddr),
        .clk_in1(axis_red_pitaya_adc_0_adc_clk),
        .clk_in2(clk_wiz_1_clk_out1),
        .clk_in_sel(util_vector_logic_0_Res),
        .clk_internal(clk_wiz_0_clk_internal),
        .locked(clk_wiz_0_locked),
        .reset(xlconstant_5_dout));
  system_clk_wiz_1_0 clk_wiz_1
       (.clk_in1(selectio_wiz_2_clk_out),
        .clk_out1(clk_wiz_1_clk_out1),
        .reset(xlconstant_5_dout));
  counter_trigger_imp_1365ASU counter_trigger
       (.LED(counter_trigger_LED),
        .adc0(new_write_to_ram_adc_out_A),
        .adc1(new_write_to_ram_adc_out_B),
        .clk(clk_wiz_0_clk_internal),
        .counter_trigger(counter_trigger_counter_trigger),
        .counter_trigger_cfg(system_counter_trigger_cfg),
        .counter_trigger_sts(xlconcat_1_dout),
        .dios(xlslice_0_Dout),
        .triggerState(master_trigger_in_1));
  fourier_synth_standard_imp_11KZ6V9 fourier_synth_standard
       (.aclk(clk_wiz_0_clk_internal),
        .aresetn(xlconcat_0_dout2),
        .awg_0_bram_araddr(system_awg_0_bram_ARADDR),
        .awg_0_bram_arburst(system_awg_0_bram_ARBURST),
        .awg_0_bram_arcache(system_awg_0_bram_ARCACHE),
        .awg_0_bram_arlen(system_awg_0_bram_ARLEN),
        .awg_0_bram_arlock(system_awg_0_bram_ARLOCK),
        .awg_0_bram_arprot(system_awg_0_bram_ARPROT),
        .awg_0_bram_arready(system_awg_0_bram_ARREADY),
        .awg_0_bram_arsize(system_awg_0_bram_ARSIZE),
        .awg_0_bram_arvalid(system_awg_0_bram_ARVALID),
        .awg_0_bram_awaddr(system_awg_0_bram_AWADDR),
        .awg_0_bram_awburst(system_awg_0_bram_AWBURST),
        .awg_0_bram_awcache(system_awg_0_bram_AWCACHE),
        .awg_0_bram_awlen(system_awg_0_bram_AWLEN),
        .awg_0_bram_awlock(system_awg_0_bram_AWLOCK),
        .awg_0_bram_awprot(system_awg_0_bram_AWPROT),
        .awg_0_bram_awready(system_awg_0_bram_AWREADY),
        .awg_0_bram_awsize(system_awg_0_bram_AWSIZE),
        .awg_0_bram_awvalid(system_awg_0_bram_AWVALID),
        .awg_0_bram_bready(system_awg_0_bram_BREADY),
        .awg_0_bram_bresp(system_awg_0_bram_BRESP),
        .awg_0_bram_bvalid(system_awg_0_bram_BVALID),
        .awg_0_bram_rdata(system_awg_0_bram_RDATA),
        .awg_0_bram_rlast(system_awg_0_bram_RLAST),
        .awg_0_bram_rready(system_awg_0_bram_RREADY),
        .awg_0_bram_rresp(system_awg_0_bram_RRESP),
        .awg_0_bram_rvalid(system_awg_0_bram_RVALID),
        .awg_0_bram_wdata(system_awg_0_bram_WDATA),
        .awg_0_bram_wlast(system_awg_0_bram_WLAST),
        .awg_0_bram_wready(system_awg_0_bram_WREADY),
        .awg_0_bram_wstrb(system_awg_0_bram_WSTRB),
        .awg_0_bram_wvalid(system_awg_0_bram_WVALID),
        .awg_1_bram_araddr(system_awg_1_bram_ARADDR),
        .awg_1_bram_arburst(system_awg_1_bram_ARBURST),
        .awg_1_bram_arcache(system_awg_1_bram_ARCACHE),
        .awg_1_bram_arlen(system_awg_1_bram_ARLEN),
        .awg_1_bram_arlock(system_awg_1_bram_ARLOCK),
        .awg_1_bram_arprot(system_awg_1_bram_ARPROT),
        .awg_1_bram_arready(system_awg_1_bram_ARREADY),
        .awg_1_bram_arsize(system_awg_1_bram_ARSIZE),
        .awg_1_bram_arvalid(system_awg_1_bram_ARVALID),
        .awg_1_bram_awaddr(system_awg_1_bram_AWADDR),
        .awg_1_bram_awburst(system_awg_1_bram_AWBURST),
        .awg_1_bram_awcache(system_awg_1_bram_AWCACHE),
        .awg_1_bram_awlen(system_awg_1_bram_AWLEN),
        .awg_1_bram_awlock(system_awg_1_bram_AWLOCK),
        .awg_1_bram_awprot(system_awg_1_bram_AWPROT),
        .awg_1_bram_awready(system_awg_1_bram_AWREADY),
        .awg_1_bram_awsize(system_awg_1_bram_AWSIZE),
        .awg_1_bram_awvalid(system_awg_1_bram_AWVALID),
        .awg_1_bram_bready(system_awg_1_bram_BREADY),
        .awg_1_bram_bresp(system_awg_1_bram_BRESP),
        .awg_1_bram_bvalid(system_awg_1_bram_BVALID),
        .awg_1_bram_rdata(system_awg_1_bram_RDATA),
        .awg_1_bram_rlast(system_awg_1_bram_RLAST),
        .awg_1_bram_rready(system_awg_1_bram_RREADY),
        .awg_1_bram_rresp(system_awg_1_bram_RRESP),
        .awg_1_bram_rvalid(system_awg_1_bram_RVALID),
        .awg_1_bram_wdata(system_awg_1_bram_WDATA),
        .awg_1_bram_wlast(system_awg_1_bram_WLAST),
        .awg_1_bram_wready(system_awg_1_bram_WREADY),
        .awg_1_bram_wstrb(system_awg_1_bram_WSTRB),
        .awg_1_bram_wvalid(system_awg_1_bram_WVALID),
        .bram_aresetn(proc_sys_reset_bram_peripheral_aresetn),
        .cfg_data(system_cfg_data),
        .enable_dac(sequencer_enable_dac),
        .enable_ramping(reset_manager_0_ramping_enable),
        .m_axis_0_tdata(fourier_synth_standard_m_axis_0_TDATA),
        .m_axis_0_tvalid(fourier_synth_standard_m_axis_0_TVALID),
        .meas_sts_0(new_write_to_ram_iq_sts),
        .oa_dac(pdm_oa_dac),
        .ramp_state_0(fourier_synth_standard_ramp_state_0),
        .ramp_state_1(fourier_synth_standard_ramp_state_1),
        .resync_dac(sequencer_resync_dac),
        .seq_ramp_down(sequencer_seq_ramp_down),
        .start_ramp_down(reset_manager_0_start_ramp_down),
        .synth_tdata(fourier_synth_standard_synth_tdata),
        .synth_tvalid(fourier_synth_standard_synth_tvalid));
  new_write_to_ram_imp_XHAFDQ new_write_to_ram
       (.Din(Din_1),
        .S_AXIS_REF_0_0_tdata(fourier_synth_standard_m_axis_0_TDATA),
        .S_AXIS_REF_0_0_tvalid(fourier_synth_standard_m_axis_0_TVALID),
        .aclk(clk_wiz_0_clk_internal),
        .adc_out_A(new_write_to_ram_adc_out_A),
        .adc_out_B(new_write_to_ram_adc_out_B),
        .aresetn(aresetn_1),
        .decimation(decimation_1),
        .enableFIR(enableFIR_1),
        .iq_sts(new_write_to_ram_iq_sts),
        .keep_alive_aresetn(xlslice_1_Dout),
        .m_axi_awaddr(axis_ram_writer_0_m_axi_AWADDR),
        .m_axi_awburst(axis_ram_writer_0_m_axi_AWBURST),
        .m_axi_awcache(axis_ram_writer_0_m_axi_AWCACHE),
        .m_axi_awid(axis_ram_writer_0_m_axi_AWID),
        .m_axi_awlen(axis_ram_writer_0_m_axi_AWLEN),
        .m_axi_awready(axis_ram_writer_0_m_axi_AWREADY),
        .m_axi_awsize(axis_ram_writer_0_m_axi_AWSIZE),
        .m_axi_awvalid(axis_ram_writer_0_m_axi_AWVALID),
        .m_axi_bready(axis_ram_writer_0_m_axi_BREADY),
        .m_axi_bvalid(axis_ram_writer_0_m_axi_BVALID),
        .m_axi_wdata(axis_ram_writer_0_m_axi_WDATA),
        .m_axi_wid(axis_ram_writer_0_m_axi_WID),
        .m_axi_wlast(axis_ram_writer_0_m_axi_WLAST),
        .m_axi_wready(axis_ram_writer_0_m_axi_WREADY),
        .m_axi_wstrb(axis_ram_writer_0_m_axi_WSTRB),
        .m_axi_wvalid(axis_ram_writer_0_m_axi_WVALID),
        .s_axis_data_tvalid(axis_red_pitaya_adc_0_m_axis_tvalid),
        .sts_data(new_write_to_ram_sts_data));
  system_proc_sys_reset_bram_0 proc_sys_reset_bram
       (.aux_reset_in(1'b1),
        .dcm_locked(1'b1),
        .ext_reset_in(reset_manager_0_bram_aresetn),
        .mb_debug_sys_rst(1'b0),
        .peripheral_aresetn(proc_sys_reset_bram_peripheral_aresetn),
        .slowest_sync_clk(clk_wiz_0_clk_internal));
  system_proc_sys_reset_fourier_synth_0 proc_sys_reset_fourier_synth
       (.aux_reset_in(1'b1),
        .dcm_locked(1'b1),
        .ext_reset_in(reset_manager_0_fourier_synth_aresetn),
        .mb_debug_sys_rst(1'b0),
        .peripheral_aresetn(proc_sys_reset_fourier_synth_peripheral_aresetn),
        .slowest_sync_clk(clk_wiz_0_clk_internal));
  system_proc_sys_reset_fourier_synth1_0 proc_sys_reset_fourier_synth1
       (.aux_reset_in(1'b1),
        .dcm_locked(1'b1),
        .ext_reset_in(reset_manager_0_fourier_synth_aresetn_2),
        .mb_debug_sys_rst(1'b0),
        .peripheral_aresetn(proc_sys_reset_fourier_synth1_peripheral_aresetn),
        .slowest_sync_clk(clk_wiz_0_clk_internal));
  system_proc_sys_reset_pdm_0 proc_sys_reset_pdm
       (.aux_reset_in(1'b1),
        .dcm_locked(1'b1),
        .ext_reset_in(reset_manager_0_pdm_aresetn),
        .mb_debug_sys_rst(1'b0),
        .peripheral_aresetn(proc_sys_reset_pdm_peripheral_aresetn),
        .slowest_sync_clk(clk_wiz_0_clk_internal));
  system_proc_sys_reset_write_to_ram_0 proc_sys_reset_write_to_ram
       (.aux_reset_in(1'b1),
        .dcm_locked(1'b1),
        .ext_reset_in(reset_manager_0_write_to_ram_aresetn),
        .mb_debug_sys_rst(1'b0),
        .peripheral_aresetn(aresetn_1),
        .slowest_sync_clk(clk_wiz_0_clk_internal));
  system_proc_sys_reset_xadc_0 proc_sys_reset_xadc
       (.aux_reset_in(1'b1),
        .dcm_locked(1'b1),
        .ext_reset_in(reset_manager_0_xadc_aresetn),
        .mb_debug_sys_rst(1'b0),
        .peripheral_aresetn(proc_sys_reset_xadc_peripheral_aresetn),
        .slowest_sync_clk(clk_wiz_0_clk_internal));
  system_reset_manager_0_0 reset_manager_0
       (.alive_signal(ext_DIO4_P),
        .bram_aresetn(reset_manager_0_bram_aresetn),
        .clk(clk_wiz_0_clk_internal),
        .counter_trigger(counter_trigger_counter_trigger),
        .fourier_synth_aresetn_1(reset_manager_0_fourier_synth_aresetn),
        .fourier_synth_aresetn_2(reset_manager_0_fourier_synth_aresetn_2),
        .instant_reset(ext_DIO3_P),
        .isMaster(util_vector_logic_0_Res),
        .keep_alive_aresetn(xlslice_1_Dout),
        .master_trigger(ext_DIO5_P),
        .pdm_aresetn(reset_manager_0_pdm_aresetn),
        .pdm_output_on(output_on_1),
        .peripheral_aresetn(system_peripheral_aresetn),
        .ramp_state_0(fourier_synth_standard_ramp_state_0),
        .ramp_state_1(fourier_synth_standard_ramp_state_1),
        .ramping_cfg(xlslice_6_Dout),
        .ramping_enable(reset_manager_0_ramping_enable),
        .reset_ack(ext_DIO2_P),
        .reset_cfg(xlslice_3_Dout),
        .reset_sts(reset_manager_0_reset_sts),
        .sata_out(reset_manager_0_sata_out),
        .sata_trigger(selectio_wiz_2_data_in_to_device),
        .start_ramp_down(reset_manager_0_start_ramp_down),
        .trigger(ext_DIO0_P),
        .watchdog(ext_DIO1_P),
        .write_to_ram_aresetn(reset_manager_0_write_to_ram_aresetn),
        .xadc_aresetn(reset_manager_0_xadc_aresetn));
  system_selectio_wiz_1_0 selectio_wiz_1
       (.clk_in(clk_wiz_0_clk_internal),
        .clk_reset(1'b0),
        .clk_to_pins_n(selectio_wiz_1_diff_clk_to_pins_CLK_N),
        .clk_to_pins_p(selectio_wiz_1_diff_clk_to_pins_CLK_P),
        .clock_enable(clk_wiz_0_locked),
        .data_out_from_device(reset_manager_0_sata_out),
        .data_out_to_pins_n(selectio_wiz_1_data_out_to_pins_n),
        .data_out_to_pins_p(selectio_wiz_1_data_out_to_pins_p),
        .io_reset(1'b0));
  system_selectio_wiz_2_0 selectio_wiz_2
       (.clk_in_n(daisy_clk_i_1_CLK_N),
        .clk_in_p(daisy_clk_i_1_CLK_P),
        .clk_out(selectio_wiz_2_clk_out),
        .data_in_from_pins_n(daisy_n_i_1),
        .data_in_from_pins_p(daisy_p_i_1),
        .data_in_to_device(selectio_wiz_2_data_in_to_device),
        .io_reset(1'b0));
  sequencer_imp_18TKSAZ sequencer
       (.aclk(clk_wiz_0_clk_internal),
        .aresetn(proc_sys_reset_pdm_peripheral_aresetn),
        .bram_aresetn(proc_sys_reset_bram_peripheral_aresetn),
        .cfg_data(cfg_data_1),
        .ddr_clk(clk_wiz_0_clk_ddr),
        .dout(xlconcat_0_dout1),
        .enable_dac(sequencer_enable_dac),
        .keep_alive_aresetn(xlslice_1_Dout),
        .oa_dac(pdm_oa_dac),
        .output_on(output_on_1),
        .pdm_sts(pdm_pdm_sts),
        .resync_dac(sequencer_resync_dac),
        .seq_bram_araddr(system_seq_bram_ARADDR),
        .seq_bram_arburst(system_seq_bram_ARBURST),
        .seq_bram_arcache(system_seq_bram_ARCACHE),
        .seq_bram_arlen(system_seq_bram_ARLEN),
        .seq_bram_arlock(system_seq_bram_ARLOCK),
        .seq_bram_arprot(system_seq_bram_ARPROT),
        .seq_bram_arready(system_seq_bram_ARREADY),
        .seq_bram_arsize(system_seq_bram_ARSIZE),
        .seq_bram_arvalid(system_seq_bram_ARVALID),
        .seq_bram_awaddr(system_seq_bram_AWADDR),
        .seq_bram_awburst(system_seq_bram_AWBURST),
        .seq_bram_awcache(system_seq_bram_AWCACHE),
        .seq_bram_awlen(system_seq_bram_AWLEN),
        .seq_bram_awlock(system_seq_bram_AWLOCK),
        .seq_bram_awprot(system_seq_bram_AWPROT),
        .seq_bram_awready(system_seq_bram_AWREADY),
        .seq_bram_awsize(system_seq_bram_AWSIZE),
        .seq_bram_awvalid(system_seq_bram_AWVALID),
        .seq_bram_bready(system_seq_bram_BREADY),
        .seq_bram_bresp(system_seq_bram_BRESP),
        .seq_bram_bvalid(system_seq_bram_BVALID),
        .seq_bram_rdata(system_seq_bram_RDATA),
        .seq_bram_rlast(system_seq_bram_RLAST),
        .seq_bram_rready(system_seq_bram_RREADY),
        .seq_bram_rresp(system_seq_bram_RRESP),
        .seq_bram_rvalid(system_seq_bram_RVALID),
        .seq_bram_wdata(system_seq_bram_WDATA),
        .seq_bram_wlast(system_seq_bram_WLAST),
        .seq_bram_wready(system_seq_bram_WREADY),
        .seq_bram_wstrb(system_seq_bram_WSTRB),
        .seq_bram_wvalid(system_seq_bram_WVALID),
        .seq_ramp_down(sequencer_seq_ramp_down));
  system_imp_1WK1VA8 system
       (.DDR_addr(DDR_addr[14:0]),
        .DDR_ba(DDR_ba[2:0]),
        .DDR_cas_n(DDR_cas_n),
        .DDR_ck_n(DDR_ck_n),
        .DDR_ck_p(DDR_ck_p),
        .DDR_cke(DDR_cke),
        .DDR_cs_n(DDR_cs_n),
        .DDR_dm(DDR_dm[3:0]),
        .DDR_dq(DDR_dq[31:0]),
        .DDR_dqs_n(DDR_dqs_n[3:0]),
        .DDR_dqs_p(DDR_dqs_p[3:0]),
        .DDR_odt(DDR_odt),
        .DDR_ras_n(DDR_ras_n),
        .DDR_reset_n(DDR_reset_n),
        .DDR_we_n(DDR_we_n),
        .FCLK_RESET0_N(system_FCLK_RESET0_N),
        .FIXED_IO_ddr_vrn(FIXED_IO_ddr_vrn),
        .FIXED_IO_ddr_vrp(FIXED_IO_ddr_vrp),
        .FIXED_IO_mio(FIXED_IO_mio[53:0]),
        .FIXED_IO_ps_clk(FIXED_IO_ps_clk),
        .FIXED_IO_ps_porb(FIXED_IO_ps_porb),
        .FIXED_IO_ps_srstb(FIXED_IO_ps_srstb),
        .M02_AXI_araddr(system_M02_AXI_ARADDR),
        .M02_AXI_arready(system_M02_AXI_ARREADY),
        .M02_AXI_arvalid(system_M02_AXI_ARVALID),
        .M02_AXI_awaddr(system_M02_AXI_AWADDR),
        .M02_AXI_awready(system_M02_AXI_AWREADY),
        .M02_AXI_awvalid(system_M02_AXI_AWVALID),
        .M02_AXI_bready(system_M02_AXI_BREADY),
        .M02_AXI_bresp(system_M02_AXI_BRESP),
        .M02_AXI_bvalid(system_M02_AXI_BVALID),
        .M02_AXI_rdata(system_M02_AXI_RDATA),
        .M02_AXI_rready(system_M02_AXI_RREADY),
        .M02_AXI_rresp(system_M02_AXI_RRESP),
        .M02_AXI_rvalid(system_M02_AXI_RVALID),
        .M02_AXI_wdata(system_M02_AXI_WDATA),
        .M02_AXI_wready(system_M02_AXI_WREADY),
        .M02_AXI_wstrb(system_M02_AXI_WSTRB),
        .M02_AXI_wvalid(system_M02_AXI_WVALID),
        .S_AXI_HP0_ACLK(clk_wiz_0_clk_internal),
        .S_AXI_HP0_awaddr(axis_ram_writer_0_m_axi_AWADDR),
        .S_AXI_HP0_awburst(axis_ram_writer_0_m_axi_AWBURST),
        .S_AXI_HP0_awcache(axis_ram_writer_0_m_axi_AWCACHE),
        .S_AXI_HP0_awid(axis_ram_writer_0_m_axi_AWID),
        .S_AXI_HP0_awlen(axis_ram_writer_0_m_axi_AWLEN),
        .S_AXI_HP0_awready(axis_ram_writer_0_m_axi_AWREADY),
        .S_AXI_HP0_awsize(axis_ram_writer_0_m_axi_AWSIZE),
        .S_AXI_HP0_awvalid(axis_ram_writer_0_m_axi_AWVALID),
        .S_AXI_HP0_bready(axis_ram_writer_0_m_axi_BREADY),
        .S_AXI_HP0_bvalid(axis_ram_writer_0_m_axi_BVALID),
        .S_AXI_HP0_wdata(axis_ram_writer_0_m_axi_WDATA),
        .S_AXI_HP0_wid(axis_ram_writer_0_m_axi_WID),
        .S_AXI_HP0_wlast(axis_ram_writer_0_m_axi_WLAST),
        .S_AXI_HP0_wready(axis_ram_writer_0_m_axi_WREADY),
        .S_AXI_HP0_wstrb(axis_ram_writer_0_m_axi_WSTRB),
        .S_AXI_HP0_wvalid(axis_ram_writer_0_m_axi_WVALID),
        .adc_sts(new_write_to_ram_sts_data),
        .awg_0_bram_araddr(system_awg_0_bram_ARADDR),
        .awg_0_bram_arburst(system_awg_0_bram_ARBURST),
        .awg_0_bram_arcache(system_awg_0_bram_ARCACHE),
        .awg_0_bram_arlen(system_awg_0_bram_ARLEN),
        .awg_0_bram_arlock(system_awg_0_bram_ARLOCK),
        .awg_0_bram_arprot(system_awg_0_bram_ARPROT),
        .awg_0_bram_arready(system_awg_0_bram_ARREADY),
        .awg_0_bram_arsize(system_awg_0_bram_ARSIZE),
        .awg_0_bram_arvalid(system_awg_0_bram_ARVALID),
        .awg_0_bram_awaddr(system_awg_0_bram_AWADDR),
        .awg_0_bram_awburst(system_awg_0_bram_AWBURST),
        .awg_0_bram_awcache(system_awg_0_bram_AWCACHE),
        .awg_0_bram_awlen(system_awg_0_bram_AWLEN),
        .awg_0_bram_awlock(system_awg_0_bram_AWLOCK),
        .awg_0_bram_awprot(system_awg_0_bram_AWPROT),
        .awg_0_bram_awready(system_awg_0_bram_AWREADY),
        .awg_0_bram_awsize(system_awg_0_bram_AWSIZE),
        .awg_0_bram_awvalid(system_awg_0_bram_AWVALID),
        .awg_0_bram_bready(system_awg_0_bram_BREADY),
        .awg_0_bram_bresp(system_awg_0_bram_BRESP),
        .awg_0_bram_bvalid(system_awg_0_bram_BVALID),
        .awg_0_bram_rdata(system_awg_0_bram_RDATA),
        .awg_0_bram_rlast(system_awg_0_bram_RLAST),
        .awg_0_bram_rready(system_awg_0_bram_RREADY),
        .awg_0_bram_rresp(system_awg_0_bram_RRESP),
        .awg_0_bram_rvalid(system_awg_0_bram_RVALID),
        .awg_0_bram_wdata(system_awg_0_bram_WDATA),
        .awg_0_bram_wlast(system_awg_0_bram_WLAST),
        .awg_0_bram_wready(system_awg_0_bram_WREADY),
        .awg_0_bram_wstrb(system_awg_0_bram_WSTRB),
        .awg_0_bram_wvalid(system_awg_0_bram_WVALID),
        .awg_1_bram_araddr(system_awg_1_bram_ARADDR),
        .awg_1_bram_arburst(system_awg_1_bram_ARBURST),
        .awg_1_bram_arcache(system_awg_1_bram_ARCACHE),
        .awg_1_bram_arlen(system_awg_1_bram_ARLEN),
        .awg_1_bram_arlock(system_awg_1_bram_ARLOCK),
        .awg_1_bram_arprot(system_awg_1_bram_ARPROT),
        .awg_1_bram_arready(system_awg_1_bram_ARREADY),
        .awg_1_bram_arsize(system_awg_1_bram_ARSIZE),
        .awg_1_bram_arvalid(system_awg_1_bram_ARVALID),
        .awg_1_bram_awaddr(system_awg_1_bram_AWADDR),
        .awg_1_bram_awburst(system_awg_1_bram_AWBURST),
        .awg_1_bram_awcache(system_awg_1_bram_AWCACHE),
        .awg_1_bram_awlen(system_awg_1_bram_AWLEN),
        .awg_1_bram_awlock(system_awg_1_bram_AWLOCK),
        .awg_1_bram_awprot(system_awg_1_bram_AWPROT),
        .awg_1_bram_awready(system_awg_1_bram_AWREADY),
        .awg_1_bram_awsize(system_awg_1_bram_AWSIZE),
        .awg_1_bram_awvalid(system_awg_1_bram_AWVALID),
        .awg_1_bram_bready(system_awg_1_bram_BREADY),
        .awg_1_bram_bresp(system_awg_1_bram_BRESP),
        .awg_1_bram_bvalid(system_awg_1_bram_BVALID),
        .awg_1_bram_rdata(system_awg_1_bram_RDATA),
        .awg_1_bram_rlast(system_awg_1_bram_RLAST),
        .awg_1_bram_rready(system_awg_1_bram_RREADY),
        .awg_1_bram_rresp(system_awg_1_bram_RRESP),
        .awg_1_bram_rvalid(system_awg_1_bram_RVALID),
        .awg_1_bram_wdata(system_awg_1_bram_WDATA),
        .awg_1_bram_wlast(system_awg_1_bram_WLAST),
        .awg_1_bram_wready(system_awg_1_bram_WREADY),
        .awg_1_bram_wstrb(system_awg_1_bram_WSTRB),
        .awg_1_bram_wvalid(system_awg_1_bram_WVALID),
        .cfg_data(system_cfg_data1),
        .counter_trigger_cfg(system_counter_trigger_cfg),
        .counter_trigger_sts(xlconcat_1_dout),
        .curr_pdm_values(pdm_pdm_sts),
        .dac_cfg(system_cfg_data),
        .dcm_locked(clk_wiz_0_locked),
        .peripheral_aresetn(system_peripheral_aresetn),
        .reset_sts(reset_manager_0_reset_sts),
        .seq_bram_araddr(system_seq_bram_ARADDR),
        .seq_bram_arburst(system_seq_bram_ARBURST),
        .seq_bram_arcache(system_seq_bram_ARCACHE),
        .seq_bram_arlen(system_seq_bram_ARLEN),
        .seq_bram_arlock(system_seq_bram_ARLOCK),
        .seq_bram_arprot(system_seq_bram_ARPROT),
        .seq_bram_arready(system_seq_bram_ARREADY),
        .seq_bram_arsize(system_seq_bram_ARSIZE),
        .seq_bram_arvalid(system_seq_bram_ARVALID),
        .seq_bram_awaddr(system_seq_bram_AWADDR),
        .seq_bram_awburst(system_seq_bram_AWBURST),
        .seq_bram_awcache(system_seq_bram_AWCACHE),
        .seq_bram_awlen(system_seq_bram_AWLEN),
        .seq_bram_awlock(system_seq_bram_AWLOCK),
        .seq_bram_awprot(system_seq_bram_AWPROT),
        .seq_bram_awready(system_seq_bram_AWREADY),
        .seq_bram_awsize(system_seq_bram_AWSIZE),
        .seq_bram_awvalid(system_seq_bram_AWVALID),
        .seq_bram_bready(system_seq_bram_BREADY),
        .seq_bram_bresp(system_seq_bram_BRESP),
        .seq_bram_bvalid(system_seq_bram_BVALID),
        .seq_bram_rdata(system_seq_bram_RDATA),
        .seq_bram_rlast(system_seq_bram_RLAST),
        .seq_bram_rready(system_seq_bram_RREADY),
        .seq_bram_rresp(system_seq_bram_RRESP),
        .seq_bram_rvalid(system_seq_bram_RVALID),
        .seq_bram_wdata(system_seq_bram_WDATA),
        .seq_bram_wlast(system_seq_bram_WLAST),
        .seq_bram_wready(system_seq_bram_WREADY),
        .seq_bram_wstrb(system_seq_bram_WSTRB),
        .seq_bram_wvalid(system_seq_bram_WVALID),
        .sts_data(xlconcat_1_dout1));
  system_util_ds_buf_0_0 util_ds_buf_0
       (.OBUF_DS_N(util_ds_buf_0_OBUF_DS_N),
        .OBUF_DS_P(util_ds_buf_0_OBUF_DS_P),
        .OBUF_IN(clk_wiz_0_clk_internal));
  system_util_vector_logic_0_2 util_vector_logic_0
       (.Op1(ext_DIO0_N_1),
        .Res(util_vector_logic_0_Res));
  system_util_vector_logic_1_2 util_vector_logic_1
       (.Op1(system_FCLK_RESET0_N),
        .Res(xlconstant_5_dout));
  system_xadc_wiz_0_0 xadc_wiz_0
       (.s_axi_aclk(clk_wiz_0_clk_internal),
        .s_axi_araddr(system_M02_AXI_ARADDR[10:0]),
        .s_axi_aresetn(proc_sys_reset_xadc_peripheral_aresetn),
        .s_axi_arready(system_M02_AXI_ARREADY),
        .s_axi_arvalid(system_M02_AXI_ARVALID),
        .s_axi_awaddr(system_M02_AXI_AWADDR[10:0]),
        .s_axi_awready(system_M02_AXI_AWREADY),
        .s_axi_awvalid(system_M02_AXI_AWVALID),
        .s_axi_bready(system_M02_AXI_BREADY),
        .s_axi_bresp(system_M02_AXI_BRESP),
        .s_axi_bvalid(system_M02_AXI_BVALID),
        .s_axi_rdata(system_M02_AXI_RDATA),
        .s_axi_rready(system_M02_AXI_RREADY),
        .s_axi_rresp(system_M02_AXI_RRESP),
        .s_axi_rvalid(system_M02_AXI_RVALID),
        .s_axi_wdata(system_M02_AXI_WDATA),
        .s_axi_wready(system_M02_AXI_WREADY),
        .s_axi_wstrb(system_M02_AXI_WSTRB),
        .s_axi_wvalid(system_M02_AXI_WVALID),
        .vauxn0(Vaux0_1_V_N),
        .vauxn1(Vaux1_1_V_N),
        .vauxn8(Vaux8_1_V_N),
        .vauxn9(Vaux9_1_V_N),
        .vauxp0(Vaux0_1_V_P),
        .vauxp1(Vaux1_1_V_P),
        .vauxp8(Vaux8_1_V_P),
        .vauxp9(Vaux9_1_V_P),
        .vn_in(Vp_Vn_1_V_N),
        .vp_in(Vp_Vn_1_V_P));
  system_xlconcat_0_5 xlconcat_0
       (.In0(proc_sys_reset_fourier_synth_peripheral_aresetn),
        .In1(proc_sys_reset_fourier_synth1_peripheral_aresetn),
        .dout(xlconcat_0_dout2));
  system_xlconcat_1_6 xlconcat_1
       (.In0(DIO_dio_data_clocked),
        .In1(new_write_to_ram_iq_sts),
        .dout(xlconcat_1_dout1));
  system_xlconstant_0_5 xlconstant_0
       (.dout(xlconstant_0_dout));
  system_xlslice_0_4 xlslice_0
       (.Din(DIO_dio_data_clocked),
        .Dout(xlslice_0_Dout));
  system_xlslice_1_4 xlslice_1
       (.Din(system_cfg_data1),
        .Dout(cfg_data_1));
  system_xlslice_2_5 xlslice_2
       (.Din(system_cfg_data1),
        .Dout(decimation_1));
  system_xlslice_3_3 xlslice_3
       (.Din(system_cfg_data1),
        .Dout(xlslice_3_Dout));
  system_xlslice_4_2 xlslice_4
       (.Din(system_cfg_data1),
        .Dout(enableFIR_1));
  system_xlslice_6_2 xlslice_6
       (.Din(system_cfg_data1),
        .Dout(xlslice_6_Dout));
  system_xlslice_triggerState_0 xlslice_triggerState
       (.Din(reset_manager_0_reset_sts),
        .Dout(master_trigger_in_1));
endmodule

module system_axi_interconnect_0_0
   (ACLK,
    ARESETN,
    M00_ACLK,
    M00_ARESETN,
    M00_AXI_araddr,
    M00_AXI_arready,
    M00_AXI_arvalid,
    M00_AXI_awaddr,
    M00_AXI_awready,
    M00_AXI_awvalid,
    M00_AXI_bready,
    M00_AXI_bresp,
    M00_AXI_bvalid,
    M00_AXI_rdata,
    M00_AXI_rready,
    M00_AXI_rresp,
    M00_AXI_rvalid,
    M00_AXI_wdata,
    M00_AXI_wready,
    M00_AXI_wstrb,
    M00_AXI_wvalid,
    M01_ACLK,
    M01_ARESETN,
    M01_AXI_araddr,
    M01_AXI_arready,
    M01_AXI_arvalid,
    M01_AXI_awaddr,
    M01_AXI_awready,
    M01_AXI_awvalid,
    M01_AXI_bready,
    M01_AXI_bresp,
    M01_AXI_bvalid,
    M01_AXI_rdata,
    M01_AXI_rready,
    M01_AXI_rresp,
    M01_AXI_rvalid,
    M01_AXI_wdata,
    M01_AXI_wready,
    M01_AXI_wvalid,
    M02_ACLK,
    M02_ARESETN,
    M02_AXI_araddr,
    M02_AXI_arready,
    M02_AXI_arvalid,
    M02_AXI_awaddr,
    M02_AXI_awready,
    M02_AXI_awvalid,
    M02_AXI_bready,
    M02_AXI_bresp,
    M02_AXI_bvalid,
    M02_AXI_rdata,
    M02_AXI_rready,
    M02_AXI_rresp,
    M02_AXI_rvalid,
    M02_AXI_wdata,
    M02_AXI_wready,
    M02_AXI_wstrb,
    M02_AXI_wvalid,
    M03_ACLK,
    M03_ARESETN,
    M03_AXI_araddr,
    M03_AXI_arready,
    M03_AXI_arvalid,
    M03_AXI_awaddr,
    M03_AXI_awready,
    M03_AXI_awvalid,
    M03_AXI_bready,
    M03_AXI_bresp,
    M03_AXI_bvalid,
    M03_AXI_rdata,
    M03_AXI_rready,
    M03_AXI_rresp,
    M03_AXI_rvalid,
    M03_AXI_wdata,
    M03_AXI_wready,
    M03_AXI_wvalid,
    M04_ACLK,
    M04_ARESETN,
    M04_AXI_araddr,
    M04_AXI_arready,
    M04_AXI_arvalid,
    M04_AXI_awaddr,
    M04_AXI_awready,
    M04_AXI_awvalid,
    M04_AXI_bready,
    M04_AXI_bresp,
    M04_AXI_bvalid,
    M04_AXI_rdata,
    M04_AXI_rready,
    M04_AXI_rresp,
    M04_AXI_rvalid,
    M04_AXI_wdata,
    M04_AXI_wready,
    M04_AXI_wvalid,
    M05_ACLK,
    M05_ARESETN,
    M05_AXI_araddr,
    M05_AXI_arready,
    M05_AXI_arvalid,
    M05_AXI_awaddr,
    M05_AXI_awready,
    M05_AXI_awvalid,
    M05_AXI_bready,
    M05_AXI_bresp,
    M05_AXI_bvalid,
    M05_AXI_rdata,
    M05_AXI_rready,
    M05_AXI_rresp,
    M05_AXI_rvalid,
    M05_AXI_wdata,
    M05_AXI_wready,
    M05_AXI_wstrb,
    M05_AXI_wvalid,
    M06_ACLK,
    M06_ARESETN,
    M06_AXI_araddr,
    M06_AXI_arready,
    M06_AXI_arvalid,
    M06_AXI_awaddr,
    M06_AXI_awready,
    M06_AXI_awvalid,
    M06_AXI_bready,
    M06_AXI_bresp,
    M06_AXI_bvalid,
    M06_AXI_rdata,
    M06_AXI_rready,
    M06_AXI_rresp,
    M06_AXI_rvalid,
    M06_AXI_wdata,
    M06_AXI_wready,
    M06_AXI_wvalid,
    M07_ACLK,
    M07_ARESETN,
    M07_AXI_araddr,
    M07_AXI_arready,
    M07_AXI_arvalid,
    M07_AXI_awaddr,
    M07_AXI_awready,
    M07_AXI_awvalid,
    M07_AXI_bready,
    M07_AXI_bresp,
    M07_AXI_bvalid,
    M07_AXI_rdata,
    M07_AXI_rready,
    M07_AXI_rresp,
    M07_AXI_rvalid,
    M07_AXI_wdata,
    M07_AXI_wready,
    M07_AXI_wvalid,
    M08_ACLK,
    M08_ARESETN,
    M08_AXI_araddr,
    M08_AXI_arready,
    M08_AXI_arvalid,
    M08_AXI_awaddr,
    M08_AXI_awready,
    M08_AXI_awvalid,
    M08_AXI_bready,
    M08_AXI_bresp,
    M08_AXI_bvalid,
    M08_AXI_rdata,
    M08_AXI_rready,
    M08_AXI_rresp,
    M08_AXI_rvalid,
    M08_AXI_wdata,
    M08_AXI_wready,
    M08_AXI_wstrb,
    M08_AXI_wvalid,
    M09_ACLK,
    M09_ARESETN,
    M09_AXI_araddr,
    M09_AXI_arready,
    M09_AXI_arvalid,
    M09_AXI_awaddr,
    M09_AXI_awready,
    M09_AXI_awvalid,
    M09_AXI_bready,
    M09_AXI_bresp,
    M09_AXI_bvalid,
    M09_AXI_rdata,
    M09_AXI_rready,
    M09_AXI_rresp,
    M09_AXI_rvalid,
    M09_AXI_wdata,
    M09_AXI_wready,
    M09_AXI_wvalid,
    S00_ACLK,
    S00_ARESETN,
    S00_AXI_araddr,
    S00_AXI_arburst,
    S00_AXI_arcache,
    S00_AXI_arid,
    S00_AXI_arlen,
    S00_AXI_arlock,
    S00_AXI_arprot,
    S00_AXI_arqos,
    S00_AXI_arready,
    S00_AXI_arsize,
    S00_AXI_arvalid,
    S00_AXI_awaddr,
    S00_AXI_awburst,
    S00_AXI_awcache,
    S00_AXI_awid,
    S00_AXI_awlen,
    S00_AXI_awlock,
    S00_AXI_awprot,
    S00_AXI_awqos,
    S00_AXI_awready,
    S00_AXI_awsize,
    S00_AXI_awvalid,
    S00_AXI_bid,
    S00_AXI_bready,
    S00_AXI_bresp,
    S00_AXI_bvalid,
    S00_AXI_rdata,
    S00_AXI_rid,
    S00_AXI_rlast,
    S00_AXI_rready,
    S00_AXI_rresp,
    S00_AXI_rvalid,
    S00_AXI_wdata,
    S00_AXI_wid,
    S00_AXI_wlast,
    S00_AXI_wready,
    S00_AXI_wstrb,
    S00_AXI_wvalid);
  input ACLK;
  input ARESETN;
  input M00_ACLK;
  input M00_ARESETN;
  output [31:0]M00_AXI_araddr;
  input [0:0]M00_AXI_arready;
  output [0:0]M00_AXI_arvalid;
  output [31:0]M00_AXI_awaddr;
  input [0:0]M00_AXI_awready;
  output [0:0]M00_AXI_awvalid;
  output [0:0]M00_AXI_bready;
  input [1:0]M00_AXI_bresp;
  input [0:0]M00_AXI_bvalid;
  input [31:0]M00_AXI_rdata;
  output [0:0]M00_AXI_rready;
  input [1:0]M00_AXI_rresp;
  input [0:0]M00_AXI_rvalid;
  output [31:0]M00_AXI_wdata;
  input [0:0]M00_AXI_wready;
  output [3:0]M00_AXI_wstrb;
  output [0:0]M00_AXI_wvalid;
  input M01_ACLK;
  input M01_ARESETN;
  output [31:0]M01_AXI_araddr;
  input M01_AXI_arready;
  output M01_AXI_arvalid;
  output [31:0]M01_AXI_awaddr;
  input M01_AXI_awready;
  output M01_AXI_awvalid;
  output M01_AXI_bready;
  input [1:0]M01_AXI_bresp;
  input M01_AXI_bvalid;
  input [31:0]M01_AXI_rdata;
  output M01_AXI_rready;
  input [1:0]M01_AXI_rresp;
  input M01_AXI_rvalid;
  output [31:0]M01_AXI_wdata;
  input M01_AXI_wready;
  output M01_AXI_wvalid;
  input M02_ACLK;
  input M02_ARESETN;
  output [31:0]M02_AXI_araddr;
  input M02_AXI_arready;
  output M02_AXI_arvalid;
  output [31:0]M02_AXI_awaddr;
  input M02_AXI_awready;
  output M02_AXI_awvalid;
  output M02_AXI_bready;
  input [1:0]M02_AXI_bresp;
  input M02_AXI_bvalid;
  input [31:0]M02_AXI_rdata;
  output M02_AXI_rready;
  input [1:0]M02_AXI_rresp;
  input M02_AXI_rvalid;
  output [31:0]M02_AXI_wdata;
  input M02_AXI_wready;
  output [3:0]M02_AXI_wstrb;
  output M02_AXI_wvalid;
  input M03_ACLK;
  input M03_ARESETN;
  output [31:0]M03_AXI_araddr;
  input M03_AXI_arready;
  output M03_AXI_arvalid;
  output [31:0]M03_AXI_awaddr;
  input M03_AXI_awready;
  output M03_AXI_awvalid;
  output M03_AXI_bready;
  input [1:0]M03_AXI_bresp;
  input M03_AXI_bvalid;
  input [31:0]M03_AXI_rdata;
  output M03_AXI_rready;
  input [1:0]M03_AXI_rresp;
  input M03_AXI_rvalid;
  output [31:0]M03_AXI_wdata;
  input M03_AXI_wready;
  output M03_AXI_wvalid;
  input M04_ACLK;
  input M04_ARESETN;
  output [31:0]M04_AXI_araddr;
  input M04_AXI_arready;
  output M04_AXI_arvalid;
  output [31:0]M04_AXI_awaddr;
  input M04_AXI_awready;
  output M04_AXI_awvalid;
  output M04_AXI_bready;
  input [1:0]M04_AXI_bresp;
  input M04_AXI_bvalid;
  input [31:0]M04_AXI_rdata;
  output M04_AXI_rready;
  input [1:0]M04_AXI_rresp;
  input M04_AXI_rvalid;
  output [31:0]M04_AXI_wdata;
  input M04_AXI_wready;
  output M04_AXI_wvalid;
  input M05_ACLK;
  input M05_ARESETN;
  output [31:0]M05_AXI_araddr;
  input [0:0]M05_AXI_arready;
  output [0:0]M05_AXI_arvalid;
  output [31:0]M05_AXI_awaddr;
  input [0:0]M05_AXI_awready;
  output [0:0]M05_AXI_awvalid;
  output [0:0]M05_AXI_bready;
  input [1:0]M05_AXI_bresp;
  input [0:0]M05_AXI_bvalid;
  input [31:0]M05_AXI_rdata;
  output [0:0]M05_AXI_rready;
  input [1:0]M05_AXI_rresp;
  input [0:0]M05_AXI_rvalid;
  output [31:0]M05_AXI_wdata;
  input [0:0]M05_AXI_wready;
  output [3:0]M05_AXI_wstrb;
  output [0:0]M05_AXI_wvalid;
  input M06_ACLK;
  input M06_ARESETN;
  output [31:0]M06_AXI_araddr;
  input M06_AXI_arready;
  output M06_AXI_arvalid;
  output [31:0]M06_AXI_awaddr;
  input M06_AXI_awready;
  output M06_AXI_awvalid;
  output M06_AXI_bready;
  input [1:0]M06_AXI_bresp;
  input M06_AXI_bvalid;
  input [31:0]M06_AXI_rdata;
  output M06_AXI_rready;
  input [1:0]M06_AXI_rresp;
  input M06_AXI_rvalid;
  output [31:0]M06_AXI_wdata;
  input M06_AXI_wready;
  output M06_AXI_wvalid;
  input M07_ACLK;
  input M07_ARESETN;
  output [31:0]M07_AXI_araddr;
  input M07_AXI_arready;
  output M07_AXI_arvalid;
  output [31:0]M07_AXI_awaddr;
  input M07_AXI_awready;
  output M07_AXI_awvalid;
  output M07_AXI_bready;
  input [1:0]M07_AXI_bresp;
  input M07_AXI_bvalid;
  input [31:0]M07_AXI_rdata;
  output M07_AXI_rready;
  input [1:0]M07_AXI_rresp;
  input M07_AXI_rvalid;
  output [31:0]M07_AXI_wdata;
  input M07_AXI_wready;
  output M07_AXI_wvalid;
  input M08_ACLK;
  input M08_ARESETN;
  output [31:0]M08_AXI_araddr;
  input [0:0]M08_AXI_arready;
  output [0:0]M08_AXI_arvalid;
  output [31:0]M08_AXI_awaddr;
  input [0:0]M08_AXI_awready;
  output [0:0]M08_AXI_awvalid;
  output [0:0]M08_AXI_bready;
  input [1:0]M08_AXI_bresp;
  input [0:0]M08_AXI_bvalid;
  input [31:0]M08_AXI_rdata;
  output [0:0]M08_AXI_rready;
  input [1:0]M08_AXI_rresp;
  input [0:0]M08_AXI_rvalid;
  output [31:0]M08_AXI_wdata;
  input [0:0]M08_AXI_wready;
  output [3:0]M08_AXI_wstrb;
  output [0:0]M08_AXI_wvalid;
  input M09_ACLK;
  input M09_ARESETN;
  output [31:0]M09_AXI_araddr;
  input M09_AXI_arready;
  output M09_AXI_arvalid;
  output [31:0]M09_AXI_awaddr;
  input M09_AXI_awready;
  output M09_AXI_awvalid;
  output M09_AXI_bready;
  input [1:0]M09_AXI_bresp;
  input M09_AXI_bvalid;
  input [31:0]M09_AXI_rdata;
  output M09_AXI_rready;
  input [1:0]M09_AXI_rresp;
  input M09_AXI_rvalid;
  output [31:0]M09_AXI_wdata;
  input M09_AXI_wready;
  output M09_AXI_wvalid;
  input S00_ACLK;
  input S00_ARESETN;
  input [31:0]S00_AXI_araddr;
  input [1:0]S00_AXI_arburst;
  input [3:0]S00_AXI_arcache;
  input [11:0]S00_AXI_arid;
  input [3:0]S00_AXI_arlen;
  input [1:0]S00_AXI_arlock;
  input [2:0]S00_AXI_arprot;
  input [3:0]S00_AXI_arqos;
  output S00_AXI_arready;
  input [2:0]S00_AXI_arsize;
  input S00_AXI_arvalid;
  input [31:0]S00_AXI_awaddr;
  input [1:0]S00_AXI_awburst;
  input [3:0]S00_AXI_awcache;
  input [11:0]S00_AXI_awid;
  input [3:0]S00_AXI_awlen;
  input [1:0]S00_AXI_awlock;
  input [2:0]S00_AXI_awprot;
  input [3:0]S00_AXI_awqos;
  output S00_AXI_awready;
  input [2:0]S00_AXI_awsize;
  input S00_AXI_awvalid;
  output [11:0]S00_AXI_bid;
  input S00_AXI_bready;
  output [1:0]S00_AXI_bresp;
  output S00_AXI_bvalid;
  output [31:0]S00_AXI_rdata;
  output [11:0]S00_AXI_rid;
  output S00_AXI_rlast;
  input S00_AXI_rready;
  output [1:0]S00_AXI_rresp;
  output S00_AXI_rvalid;
  input [31:0]S00_AXI_wdata;
  input [11:0]S00_AXI_wid;
  input S00_AXI_wlast;
  output S00_AXI_wready;
  input [3:0]S00_AXI_wstrb;
  input S00_AXI_wvalid;

  wire M00_ACLK_1;
  wire M00_ARESETN_1;
  wire M01_ACLK_1;
  wire M01_ARESETN_1;
  wire M02_ACLK_1;
  wire M02_ARESETN_1;
  wire M03_ACLK_1;
  wire M03_ARESETN_1;
  wire M04_ACLK_1;
  wire M04_ARESETN_1;
  wire M05_ACLK_1;
  wire M05_ARESETN_1;
  wire M06_ACLK_1;
  wire M06_ARESETN_1;
  wire M07_ACLK_1;
  wire M07_ARESETN_1;
  wire M08_ACLK_1;
  wire M08_ARESETN_1;
  wire M09_ACLK_1;
  wire M09_ARESETN_1;
  wire S00_ACLK_1;
  wire S00_ARESETN_1;
  wire axi_interconnect_0_ACLK_net;
  wire axi_interconnect_0_ARESETN_net;
  wire [31:0]axi_interconnect_0_to_s00_couplers_ARADDR;
  wire [1:0]axi_interconnect_0_to_s00_couplers_ARBURST;
  wire [3:0]axi_interconnect_0_to_s00_couplers_ARCACHE;
  wire [11:0]axi_interconnect_0_to_s00_couplers_ARID;
  wire [3:0]axi_interconnect_0_to_s00_couplers_ARLEN;
  wire [1:0]axi_interconnect_0_to_s00_couplers_ARLOCK;
  wire [2:0]axi_interconnect_0_to_s00_couplers_ARPROT;
  wire [3:0]axi_interconnect_0_to_s00_couplers_ARQOS;
  wire axi_interconnect_0_to_s00_couplers_ARREADY;
  wire [2:0]axi_interconnect_0_to_s00_couplers_ARSIZE;
  wire axi_interconnect_0_to_s00_couplers_ARVALID;
  wire [31:0]axi_interconnect_0_to_s00_couplers_AWADDR;
  wire [1:0]axi_interconnect_0_to_s00_couplers_AWBURST;
  wire [3:0]axi_interconnect_0_to_s00_couplers_AWCACHE;
  wire [11:0]axi_interconnect_0_to_s00_couplers_AWID;
  wire [3:0]axi_interconnect_0_to_s00_couplers_AWLEN;
  wire [1:0]axi_interconnect_0_to_s00_couplers_AWLOCK;
  wire [2:0]axi_interconnect_0_to_s00_couplers_AWPROT;
  wire [3:0]axi_interconnect_0_to_s00_couplers_AWQOS;
  wire axi_interconnect_0_to_s00_couplers_AWREADY;
  wire [2:0]axi_interconnect_0_to_s00_couplers_AWSIZE;
  wire axi_interconnect_0_to_s00_couplers_AWVALID;
  wire [11:0]axi_interconnect_0_to_s00_couplers_BID;
  wire axi_interconnect_0_to_s00_couplers_BREADY;
  wire [1:0]axi_interconnect_0_to_s00_couplers_BRESP;
  wire axi_interconnect_0_to_s00_couplers_BVALID;
  wire [31:0]axi_interconnect_0_to_s00_couplers_RDATA;
  wire [11:0]axi_interconnect_0_to_s00_couplers_RID;
  wire axi_interconnect_0_to_s00_couplers_RLAST;
  wire axi_interconnect_0_to_s00_couplers_RREADY;
  wire [1:0]axi_interconnect_0_to_s00_couplers_RRESP;
  wire axi_interconnect_0_to_s00_couplers_RVALID;
  wire [31:0]axi_interconnect_0_to_s00_couplers_WDATA;
  wire [11:0]axi_interconnect_0_to_s00_couplers_WID;
  wire axi_interconnect_0_to_s00_couplers_WLAST;
  wire axi_interconnect_0_to_s00_couplers_WREADY;
  wire [3:0]axi_interconnect_0_to_s00_couplers_WSTRB;
  wire axi_interconnect_0_to_s00_couplers_WVALID;
  wire [31:0]m00_couplers_to_axi_interconnect_0_ARADDR;
  wire [0:0]m00_couplers_to_axi_interconnect_0_ARREADY;
  wire [0:0]m00_couplers_to_axi_interconnect_0_ARVALID;
  wire [31:0]m00_couplers_to_axi_interconnect_0_AWADDR;
  wire [0:0]m00_couplers_to_axi_interconnect_0_AWREADY;
  wire [0:0]m00_couplers_to_axi_interconnect_0_AWVALID;
  wire [0:0]m00_couplers_to_axi_interconnect_0_BREADY;
  wire [1:0]m00_couplers_to_axi_interconnect_0_BRESP;
  wire [0:0]m00_couplers_to_axi_interconnect_0_BVALID;
  wire [31:0]m00_couplers_to_axi_interconnect_0_RDATA;
  wire [0:0]m00_couplers_to_axi_interconnect_0_RREADY;
  wire [1:0]m00_couplers_to_axi_interconnect_0_RRESP;
  wire [0:0]m00_couplers_to_axi_interconnect_0_RVALID;
  wire [31:0]m00_couplers_to_axi_interconnect_0_WDATA;
  wire [0:0]m00_couplers_to_axi_interconnect_0_WREADY;
  wire [3:0]m00_couplers_to_axi_interconnect_0_WSTRB;
  wire [0:0]m00_couplers_to_axi_interconnect_0_WVALID;
  wire [31:0]m01_couplers_to_axi_interconnect_0_ARADDR;
  wire m01_couplers_to_axi_interconnect_0_ARREADY;
  wire m01_couplers_to_axi_interconnect_0_ARVALID;
  wire [31:0]m01_couplers_to_axi_interconnect_0_AWADDR;
  wire m01_couplers_to_axi_interconnect_0_AWREADY;
  wire m01_couplers_to_axi_interconnect_0_AWVALID;
  wire m01_couplers_to_axi_interconnect_0_BREADY;
  wire [1:0]m01_couplers_to_axi_interconnect_0_BRESP;
  wire m01_couplers_to_axi_interconnect_0_BVALID;
  wire [31:0]m01_couplers_to_axi_interconnect_0_RDATA;
  wire m01_couplers_to_axi_interconnect_0_RREADY;
  wire [1:0]m01_couplers_to_axi_interconnect_0_RRESP;
  wire m01_couplers_to_axi_interconnect_0_RVALID;
  wire [31:0]m01_couplers_to_axi_interconnect_0_WDATA;
  wire m01_couplers_to_axi_interconnect_0_WREADY;
  wire m01_couplers_to_axi_interconnect_0_WVALID;
  wire [31:0]m02_couplers_to_axi_interconnect_0_ARADDR;
  wire m02_couplers_to_axi_interconnect_0_ARREADY;
  wire m02_couplers_to_axi_interconnect_0_ARVALID;
  wire [31:0]m02_couplers_to_axi_interconnect_0_AWADDR;
  wire m02_couplers_to_axi_interconnect_0_AWREADY;
  wire m02_couplers_to_axi_interconnect_0_AWVALID;
  wire m02_couplers_to_axi_interconnect_0_BREADY;
  wire [1:0]m02_couplers_to_axi_interconnect_0_BRESP;
  wire m02_couplers_to_axi_interconnect_0_BVALID;
  wire [31:0]m02_couplers_to_axi_interconnect_0_RDATA;
  wire m02_couplers_to_axi_interconnect_0_RREADY;
  wire [1:0]m02_couplers_to_axi_interconnect_0_RRESP;
  wire m02_couplers_to_axi_interconnect_0_RVALID;
  wire [31:0]m02_couplers_to_axi_interconnect_0_WDATA;
  wire m02_couplers_to_axi_interconnect_0_WREADY;
  wire [3:0]m02_couplers_to_axi_interconnect_0_WSTRB;
  wire m02_couplers_to_axi_interconnect_0_WVALID;
  wire [31:0]m03_couplers_to_axi_interconnect_0_ARADDR;
  wire m03_couplers_to_axi_interconnect_0_ARREADY;
  wire m03_couplers_to_axi_interconnect_0_ARVALID;
  wire [31:0]m03_couplers_to_axi_interconnect_0_AWADDR;
  wire m03_couplers_to_axi_interconnect_0_AWREADY;
  wire m03_couplers_to_axi_interconnect_0_AWVALID;
  wire m03_couplers_to_axi_interconnect_0_BREADY;
  wire [1:0]m03_couplers_to_axi_interconnect_0_BRESP;
  wire m03_couplers_to_axi_interconnect_0_BVALID;
  wire [31:0]m03_couplers_to_axi_interconnect_0_RDATA;
  wire m03_couplers_to_axi_interconnect_0_RREADY;
  wire [1:0]m03_couplers_to_axi_interconnect_0_RRESP;
  wire m03_couplers_to_axi_interconnect_0_RVALID;
  wire [31:0]m03_couplers_to_axi_interconnect_0_WDATA;
  wire m03_couplers_to_axi_interconnect_0_WREADY;
  wire m03_couplers_to_axi_interconnect_0_WVALID;
  wire [31:0]m04_couplers_to_axi_interconnect_0_ARADDR;
  wire m04_couplers_to_axi_interconnect_0_ARREADY;
  wire m04_couplers_to_axi_interconnect_0_ARVALID;
  wire [31:0]m04_couplers_to_axi_interconnect_0_AWADDR;
  wire m04_couplers_to_axi_interconnect_0_AWREADY;
  wire m04_couplers_to_axi_interconnect_0_AWVALID;
  wire m04_couplers_to_axi_interconnect_0_BREADY;
  wire [1:0]m04_couplers_to_axi_interconnect_0_BRESP;
  wire m04_couplers_to_axi_interconnect_0_BVALID;
  wire [31:0]m04_couplers_to_axi_interconnect_0_RDATA;
  wire m04_couplers_to_axi_interconnect_0_RREADY;
  wire [1:0]m04_couplers_to_axi_interconnect_0_RRESP;
  wire m04_couplers_to_axi_interconnect_0_RVALID;
  wire [31:0]m04_couplers_to_axi_interconnect_0_WDATA;
  wire m04_couplers_to_axi_interconnect_0_WREADY;
  wire m04_couplers_to_axi_interconnect_0_WVALID;
  wire [31:0]m05_couplers_to_axi_interconnect_0_ARADDR;
  wire [0:0]m05_couplers_to_axi_interconnect_0_ARREADY;
  wire [0:0]m05_couplers_to_axi_interconnect_0_ARVALID;
  wire [31:0]m05_couplers_to_axi_interconnect_0_AWADDR;
  wire [0:0]m05_couplers_to_axi_interconnect_0_AWREADY;
  wire [0:0]m05_couplers_to_axi_interconnect_0_AWVALID;
  wire [0:0]m05_couplers_to_axi_interconnect_0_BREADY;
  wire [1:0]m05_couplers_to_axi_interconnect_0_BRESP;
  wire [0:0]m05_couplers_to_axi_interconnect_0_BVALID;
  wire [31:0]m05_couplers_to_axi_interconnect_0_RDATA;
  wire [0:0]m05_couplers_to_axi_interconnect_0_RREADY;
  wire [1:0]m05_couplers_to_axi_interconnect_0_RRESP;
  wire [0:0]m05_couplers_to_axi_interconnect_0_RVALID;
  wire [31:0]m05_couplers_to_axi_interconnect_0_WDATA;
  wire [0:0]m05_couplers_to_axi_interconnect_0_WREADY;
  wire [3:0]m05_couplers_to_axi_interconnect_0_WSTRB;
  wire [0:0]m05_couplers_to_axi_interconnect_0_WVALID;
  wire [31:0]m06_couplers_to_axi_interconnect_0_ARADDR;
  wire m06_couplers_to_axi_interconnect_0_ARREADY;
  wire m06_couplers_to_axi_interconnect_0_ARVALID;
  wire [31:0]m06_couplers_to_axi_interconnect_0_AWADDR;
  wire m06_couplers_to_axi_interconnect_0_AWREADY;
  wire m06_couplers_to_axi_interconnect_0_AWVALID;
  wire m06_couplers_to_axi_interconnect_0_BREADY;
  wire [1:0]m06_couplers_to_axi_interconnect_0_BRESP;
  wire m06_couplers_to_axi_interconnect_0_BVALID;
  wire [31:0]m06_couplers_to_axi_interconnect_0_RDATA;
  wire m06_couplers_to_axi_interconnect_0_RREADY;
  wire [1:0]m06_couplers_to_axi_interconnect_0_RRESP;
  wire m06_couplers_to_axi_interconnect_0_RVALID;
  wire [31:0]m06_couplers_to_axi_interconnect_0_WDATA;
  wire m06_couplers_to_axi_interconnect_0_WREADY;
  wire m06_couplers_to_axi_interconnect_0_WVALID;
  wire [31:0]m07_couplers_to_axi_interconnect_0_ARADDR;
  wire m07_couplers_to_axi_interconnect_0_ARREADY;
  wire m07_couplers_to_axi_interconnect_0_ARVALID;
  wire [31:0]m07_couplers_to_axi_interconnect_0_AWADDR;
  wire m07_couplers_to_axi_interconnect_0_AWREADY;
  wire m07_couplers_to_axi_interconnect_0_AWVALID;
  wire m07_couplers_to_axi_interconnect_0_BREADY;
  wire [1:0]m07_couplers_to_axi_interconnect_0_BRESP;
  wire m07_couplers_to_axi_interconnect_0_BVALID;
  wire [31:0]m07_couplers_to_axi_interconnect_0_RDATA;
  wire m07_couplers_to_axi_interconnect_0_RREADY;
  wire [1:0]m07_couplers_to_axi_interconnect_0_RRESP;
  wire m07_couplers_to_axi_interconnect_0_RVALID;
  wire [31:0]m07_couplers_to_axi_interconnect_0_WDATA;
  wire m07_couplers_to_axi_interconnect_0_WREADY;
  wire m07_couplers_to_axi_interconnect_0_WVALID;
  wire [31:0]m08_couplers_to_axi_interconnect_0_ARADDR;
  wire [0:0]m08_couplers_to_axi_interconnect_0_ARREADY;
  wire [0:0]m08_couplers_to_axi_interconnect_0_ARVALID;
  wire [31:0]m08_couplers_to_axi_interconnect_0_AWADDR;
  wire [0:0]m08_couplers_to_axi_interconnect_0_AWREADY;
  wire [0:0]m08_couplers_to_axi_interconnect_0_AWVALID;
  wire [0:0]m08_couplers_to_axi_interconnect_0_BREADY;
  wire [1:0]m08_couplers_to_axi_interconnect_0_BRESP;
  wire [0:0]m08_couplers_to_axi_interconnect_0_BVALID;
  wire [31:0]m08_couplers_to_axi_interconnect_0_RDATA;
  wire [0:0]m08_couplers_to_axi_interconnect_0_RREADY;
  wire [1:0]m08_couplers_to_axi_interconnect_0_RRESP;
  wire [0:0]m08_couplers_to_axi_interconnect_0_RVALID;
  wire [31:0]m08_couplers_to_axi_interconnect_0_WDATA;
  wire [0:0]m08_couplers_to_axi_interconnect_0_WREADY;
  wire [3:0]m08_couplers_to_axi_interconnect_0_WSTRB;
  wire [0:0]m08_couplers_to_axi_interconnect_0_WVALID;
  wire [31:0]m09_couplers_to_axi_interconnect_0_ARADDR;
  wire m09_couplers_to_axi_interconnect_0_ARREADY;
  wire m09_couplers_to_axi_interconnect_0_ARVALID;
  wire [31:0]m09_couplers_to_axi_interconnect_0_AWADDR;
  wire m09_couplers_to_axi_interconnect_0_AWREADY;
  wire m09_couplers_to_axi_interconnect_0_AWVALID;
  wire m09_couplers_to_axi_interconnect_0_BREADY;
  wire [1:0]m09_couplers_to_axi_interconnect_0_BRESP;
  wire m09_couplers_to_axi_interconnect_0_BVALID;
  wire [31:0]m09_couplers_to_axi_interconnect_0_RDATA;
  wire m09_couplers_to_axi_interconnect_0_RREADY;
  wire [1:0]m09_couplers_to_axi_interconnect_0_RRESP;
  wire m09_couplers_to_axi_interconnect_0_RVALID;
  wire [31:0]m09_couplers_to_axi_interconnect_0_WDATA;
  wire m09_couplers_to_axi_interconnect_0_WREADY;
  wire m09_couplers_to_axi_interconnect_0_WVALID;
  wire [31:0]s00_couplers_to_xbar_ARADDR;
  wire [2:0]s00_couplers_to_xbar_ARPROT;
  wire [0:0]s00_couplers_to_xbar_ARREADY;
  wire s00_couplers_to_xbar_ARVALID;
  wire [31:0]s00_couplers_to_xbar_AWADDR;
  wire [2:0]s00_couplers_to_xbar_AWPROT;
  wire [0:0]s00_couplers_to_xbar_AWREADY;
  wire s00_couplers_to_xbar_AWVALID;
  wire s00_couplers_to_xbar_BREADY;
  wire [1:0]s00_couplers_to_xbar_BRESP;
  wire [0:0]s00_couplers_to_xbar_BVALID;
  wire [31:0]s00_couplers_to_xbar_RDATA;
  wire s00_couplers_to_xbar_RREADY;
  wire [1:0]s00_couplers_to_xbar_RRESP;
  wire [0:0]s00_couplers_to_xbar_RVALID;
  wire [31:0]s00_couplers_to_xbar_WDATA;
  wire [0:0]s00_couplers_to_xbar_WREADY;
  wire [3:0]s00_couplers_to_xbar_WSTRB;
  wire s00_couplers_to_xbar_WVALID;
  wire [31:0]xbar_to_m00_couplers_ARADDR;
  wire [0:0]xbar_to_m00_couplers_ARREADY;
  wire [0:0]xbar_to_m00_couplers_ARVALID;
  wire [31:0]xbar_to_m00_couplers_AWADDR;
  wire [0:0]xbar_to_m00_couplers_AWREADY;
  wire [0:0]xbar_to_m00_couplers_AWVALID;
  wire [0:0]xbar_to_m00_couplers_BREADY;
  wire [1:0]xbar_to_m00_couplers_BRESP;
  wire [0:0]xbar_to_m00_couplers_BVALID;
  wire [31:0]xbar_to_m00_couplers_RDATA;
  wire [0:0]xbar_to_m00_couplers_RREADY;
  wire [1:0]xbar_to_m00_couplers_RRESP;
  wire [0:0]xbar_to_m00_couplers_RVALID;
  wire [31:0]xbar_to_m00_couplers_WDATA;
  wire [0:0]xbar_to_m00_couplers_WREADY;
  wire [3:0]xbar_to_m00_couplers_WSTRB;
  wire [0:0]xbar_to_m00_couplers_WVALID;
  wire [63:32]xbar_to_m01_couplers_ARADDR;
  wire xbar_to_m01_couplers_ARREADY;
  wire [1:1]xbar_to_m01_couplers_ARVALID;
  wire [63:32]xbar_to_m01_couplers_AWADDR;
  wire xbar_to_m01_couplers_AWREADY;
  wire [1:1]xbar_to_m01_couplers_AWVALID;
  wire [1:1]xbar_to_m01_couplers_BREADY;
  wire [1:0]xbar_to_m01_couplers_BRESP;
  wire xbar_to_m01_couplers_BVALID;
  wire [31:0]xbar_to_m01_couplers_RDATA;
  wire [1:1]xbar_to_m01_couplers_RREADY;
  wire [1:0]xbar_to_m01_couplers_RRESP;
  wire xbar_to_m01_couplers_RVALID;
  wire [63:32]xbar_to_m01_couplers_WDATA;
  wire xbar_to_m01_couplers_WREADY;
  wire [1:1]xbar_to_m01_couplers_WVALID;
  wire [95:64]xbar_to_m02_couplers_ARADDR;
  wire xbar_to_m02_couplers_ARREADY;
  wire [2:2]xbar_to_m02_couplers_ARVALID;
  wire [95:64]xbar_to_m02_couplers_AWADDR;
  wire xbar_to_m02_couplers_AWREADY;
  wire [2:2]xbar_to_m02_couplers_AWVALID;
  wire [2:2]xbar_to_m02_couplers_BREADY;
  wire [1:0]xbar_to_m02_couplers_BRESP;
  wire xbar_to_m02_couplers_BVALID;
  wire [31:0]xbar_to_m02_couplers_RDATA;
  wire [2:2]xbar_to_m02_couplers_RREADY;
  wire [1:0]xbar_to_m02_couplers_RRESP;
  wire xbar_to_m02_couplers_RVALID;
  wire [95:64]xbar_to_m02_couplers_WDATA;
  wire xbar_to_m02_couplers_WREADY;
  wire [11:8]xbar_to_m02_couplers_WSTRB;
  wire [2:2]xbar_to_m02_couplers_WVALID;
  wire [127:96]xbar_to_m03_couplers_ARADDR;
  wire xbar_to_m03_couplers_ARREADY;
  wire [3:3]xbar_to_m03_couplers_ARVALID;
  wire [127:96]xbar_to_m03_couplers_AWADDR;
  wire xbar_to_m03_couplers_AWREADY;
  wire [3:3]xbar_to_m03_couplers_AWVALID;
  wire [3:3]xbar_to_m03_couplers_BREADY;
  wire [1:0]xbar_to_m03_couplers_BRESP;
  wire xbar_to_m03_couplers_BVALID;
  wire [31:0]xbar_to_m03_couplers_RDATA;
  wire [3:3]xbar_to_m03_couplers_RREADY;
  wire [1:0]xbar_to_m03_couplers_RRESP;
  wire xbar_to_m03_couplers_RVALID;
  wire [127:96]xbar_to_m03_couplers_WDATA;
  wire xbar_to_m03_couplers_WREADY;
  wire [3:3]xbar_to_m03_couplers_WVALID;
  wire [159:128]xbar_to_m04_couplers_ARADDR;
  wire xbar_to_m04_couplers_ARREADY;
  wire [4:4]xbar_to_m04_couplers_ARVALID;
  wire [159:128]xbar_to_m04_couplers_AWADDR;
  wire xbar_to_m04_couplers_AWREADY;
  wire [4:4]xbar_to_m04_couplers_AWVALID;
  wire [4:4]xbar_to_m04_couplers_BREADY;
  wire [1:0]xbar_to_m04_couplers_BRESP;
  wire xbar_to_m04_couplers_BVALID;
  wire [31:0]xbar_to_m04_couplers_RDATA;
  wire [4:4]xbar_to_m04_couplers_RREADY;
  wire [1:0]xbar_to_m04_couplers_RRESP;
  wire xbar_to_m04_couplers_RVALID;
  wire [159:128]xbar_to_m04_couplers_WDATA;
  wire xbar_to_m04_couplers_WREADY;
  wire [4:4]xbar_to_m04_couplers_WVALID;
  wire [191:160]xbar_to_m05_couplers_ARADDR;
  wire [0:0]xbar_to_m05_couplers_ARREADY;
  wire [5:5]xbar_to_m05_couplers_ARVALID;
  wire [191:160]xbar_to_m05_couplers_AWADDR;
  wire [0:0]xbar_to_m05_couplers_AWREADY;
  wire [5:5]xbar_to_m05_couplers_AWVALID;
  wire [5:5]xbar_to_m05_couplers_BREADY;
  wire [1:0]xbar_to_m05_couplers_BRESP;
  wire [0:0]xbar_to_m05_couplers_BVALID;
  wire [31:0]xbar_to_m05_couplers_RDATA;
  wire [5:5]xbar_to_m05_couplers_RREADY;
  wire [1:0]xbar_to_m05_couplers_RRESP;
  wire [0:0]xbar_to_m05_couplers_RVALID;
  wire [191:160]xbar_to_m05_couplers_WDATA;
  wire [0:0]xbar_to_m05_couplers_WREADY;
  wire [23:20]xbar_to_m05_couplers_WSTRB;
  wire [5:5]xbar_to_m05_couplers_WVALID;
  wire [223:192]xbar_to_m06_couplers_ARADDR;
  wire xbar_to_m06_couplers_ARREADY;
  wire [6:6]xbar_to_m06_couplers_ARVALID;
  wire [223:192]xbar_to_m06_couplers_AWADDR;
  wire xbar_to_m06_couplers_AWREADY;
  wire [6:6]xbar_to_m06_couplers_AWVALID;
  wire [6:6]xbar_to_m06_couplers_BREADY;
  wire [1:0]xbar_to_m06_couplers_BRESP;
  wire xbar_to_m06_couplers_BVALID;
  wire [31:0]xbar_to_m06_couplers_RDATA;
  wire [6:6]xbar_to_m06_couplers_RREADY;
  wire [1:0]xbar_to_m06_couplers_RRESP;
  wire xbar_to_m06_couplers_RVALID;
  wire [223:192]xbar_to_m06_couplers_WDATA;
  wire xbar_to_m06_couplers_WREADY;
  wire [6:6]xbar_to_m06_couplers_WVALID;
  wire [255:224]xbar_to_m07_couplers_ARADDR;
  wire xbar_to_m07_couplers_ARREADY;
  wire [7:7]xbar_to_m07_couplers_ARVALID;
  wire [255:224]xbar_to_m07_couplers_AWADDR;
  wire xbar_to_m07_couplers_AWREADY;
  wire [7:7]xbar_to_m07_couplers_AWVALID;
  wire [7:7]xbar_to_m07_couplers_BREADY;
  wire [1:0]xbar_to_m07_couplers_BRESP;
  wire xbar_to_m07_couplers_BVALID;
  wire [31:0]xbar_to_m07_couplers_RDATA;
  wire [7:7]xbar_to_m07_couplers_RREADY;
  wire [1:0]xbar_to_m07_couplers_RRESP;
  wire xbar_to_m07_couplers_RVALID;
  wire [255:224]xbar_to_m07_couplers_WDATA;
  wire xbar_to_m07_couplers_WREADY;
  wire [7:7]xbar_to_m07_couplers_WVALID;
  wire [287:256]xbar_to_m08_couplers_ARADDR;
  wire [0:0]xbar_to_m08_couplers_ARREADY;
  wire [8:8]xbar_to_m08_couplers_ARVALID;
  wire [287:256]xbar_to_m08_couplers_AWADDR;
  wire [0:0]xbar_to_m08_couplers_AWREADY;
  wire [8:8]xbar_to_m08_couplers_AWVALID;
  wire [8:8]xbar_to_m08_couplers_BREADY;
  wire [1:0]xbar_to_m08_couplers_BRESP;
  wire [0:0]xbar_to_m08_couplers_BVALID;
  wire [31:0]xbar_to_m08_couplers_RDATA;
  wire [8:8]xbar_to_m08_couplers_RREADY;
  wire [1:0]xbar_to_m08_couplers_RRESP;
  wire [0:0]xbar_to_m08_couplers_RVALID;
  wire [287:256]xbar_to_m08_couplers_WDATA;
  wire [0:0]xbar_to_m08_couplers_WREADY;
  wire [35:32]xbar_to_m08_couplers_WSTRB;
  wire [8:8]xbar_to_m08_couplers_WVALID;
  wire [319:288]xbar_to_m09_couplers_ARADDR;
  wire xbar_to_m09_couplers_ARREADY;
  wire [9:9]xbar_to_m09_couplers_ARVALID;
  wire [319:288]xbar_to_m09_couplers_AWADDR;
  wire xbar_to_m09_couplers_AWREADY;
  wire [9:9]xbar_to_m09_couplers_AWVALID;
  wire [9:9]xbar_to_m09_couplers_BREADY;
  wire [1:0]xbar_to_m09_couplers_BRESP;
  wire xbar_to_m09_couplers_BVALID;
  wire [31:0]xbar_to_m09_couplers_RDATA;
  wire [9:9]xbar_to_m09_couplers_RREADY;
  wire [1:0]xbar_to_m09_couplers_RRESP;
  wire xbar_to_m09_couplers_RVALID;
  wire [319:288]xbar_to_m09_couplers_WDATA;
  wire xbar_to_m09_couplers_WREADY;
  wire [9:9]xbar_to_m09_couplers_WVALID;
  wire [39:0]NLW_xbar_m_axi_wstrb_UNCONNECTED;

  assign M00_ACLK_1 = M00_ACLK;
  assign M00_ARESETN_1 = M00_ARESETN;
  assign M00_AXI_araddr[31:0] = m00_couplers_to_axi_interconnect_0_ARADDR;
  assign M00_AXI_arvalid[0] = m00_couplers_to_axi_interconnect_0_ARVALID;
  assign M00_AXI_awaddr[31:0] = m00_couplers_to_axi_interconnect_0_AWADDR;
  assign M00_AXI_awvalid[0] = m00_couplers_to_axi_interconnect_0_AWVALID;
  assign M00_AXI_bready[0] = m00_couplers_to_axi_interconnect_0_BREADY;
  assign M00_AXI_rready[0] = m00_couplers_to_axi_interconnect_0_RREADY;
  assign M00_AXI_wdata[31:0] = m00_couplers_to_axi_interconnect_0_WDATA;
  assign M00_AXI_wstrb[3:0] = m00_couplers_to_axi_interconnect_0_WSTRB;
  assign M00_AXI_wvalid[0] = m00_couplers_to_axi_interconnect_0_WVALID;
  assign M01_ACLK_1 = M01_ACLK;
  assign M01_ARESETN_1 = M01_ARESETN;
  assign M01_AXI_araddr[31:0] = m01_couplers_to_axi_interconnect_0_ARADDR;
  assign M01_AXI_arvalid = m01_couplers_to_axi_interconnect_0_ARVALID;
  assign M01_AXI_awaddr[31:0] = m01_couplers_to_axi_interconnect_0_AWADDR;
  assign M01_AXI_awvalid = m01_couplers_to_axi_interconnect_0_AWVALID;
  assign M01_AXI_bready = m01_couplers_to_axi_interconnect_0_BREADY;
  assign M01_AXI_rready = m01_couplers_to_axi_interconnect_0_RREADY;
  assign M01_AXI_wdata[31:0] = m01_couplers_to_axi_interconnect_0_WDATA;
  assign M01_AXI_wvalid = m01_couplers_to_axi_interconnect_0_WVALID;
  assign M02_ACLK_1 = M02_ACLK;
  assign M02_ARESETN_1 = M02_ARESETN;
  assign M02_AXI_araddr[31:0] = m02_couplers_to_axi_interconnect_0_ARADDR;
  assign M02_AXI_arvalid = m02_couplers_to_axi_interconnect_0_ARVALID;
  assign M02_AXI_awaddr[31:0] = m02_couplers_to_axi_interconnect_0_AWADDR;
  assign M02_AXI_awvalid = m02_couplers_to_axi_interconnect_0_AWVALID;
  assign M02_AXI_bready = m02_couplers_to_axi_interconnect_0_BREADY;
  assign M02_AXI_rready = m02_couplers_to_axi_interconnect_0_RREADY;
  assign M02_AXI_wdata[31:0] = m02_couplers_to_axi_interconnect_0_WDATA;
  assign M02_AXI_wstrb[3:0] = m02_couplers_to_axi_interconnect_0_WSTRB;
  assign M02_AXI_wvalid = m02_couplers_to_axi_interconnect_0_WVALID;
  assign M03_ACLK_1 = M03_ACLK;
  assign M03_ARESETN_1 = M03_ARESETN;
  assign M03_AXI_araddr[31:0] = m03_couplers_to_axi_interconnect_0_ARADDR;
  assign M03_AXI_arvalid = m03_couplers_to_axi_interconnect_0_ARVALID;
  assign M03_AXI_awaddr[31:0] = m03_couplers_to_axi_interconnect_0_AWADDR;
  assign M03_AXI_awvalid = m03_couplers_to_axi_interconnect_0_AWVALID;
  assign M03_AXI_bready = m03_couplers_to_axi_interconnect_0_BREADY;
  assign M03_AXI_rready = m03_couplers_to_axi_interconnect_0_RREADY;
  assign M03_AXI_wdata[31:0] = m03_couplers_to_axi_interconnect_0_WDATA;
  assign M03_AXI_wvalid = m03_couplers_to_axi_interconnect_0_WVALID;
  assign M04_ACLK_1 = M04_ACLK;
  assign M04_ARESETN_1 = M04_ARESETN;
  assign M04_AXI_araddr[31:0] = m04_couplers_to_axi_interconnect_0_ARADDR;
  assign M04_AXI_arvalid = m04_couplers_to_axi_interconnect_0_ARVALID;
  assign M04_AXI_awaddr[31:0] = m04_couplers_to_axi_interconnect_0_AWADDR;
  assign M04_AXI_awvalid = m04_couplers_to_axi_interconnect_0_AWVALID;
  assign M04_AXI_bready = m04_couplers_to_axi_interconnect_0_BREADY;
  assign M04_AXI_rready = m04_couplers_to_axi_interconnect_0_RREADY;
  assign M04_AXI_wdata[31:0] = m04_couplers_to_axi_interconnect_0_WDATA;
  assign M04_AXI_wvalid = m04_couplers_to_axi_interconnect_0_WVALID;
  assign M05_ACLK_1 = M05_ACLK;
  assign M05_ARESETN_1 = M05_ARESETN;
  assign M05_AXI_araddr[31:0] = m05_couplers_to_axi_interconnect_0_ARADDR;
  assign M05_AXI_arvalid[0] = m05_couplers_to_axi_interconnect_0_ARVALID;
  assign M05_AXI_awaddr[31:0] = m05_couplers_to_axi_interconnect_0_AWADDR;
  assign M05_AXI_awvalid[0] = m05_couplers_to_axi_interconnect_0_AWVALID;
  assign M05_AXI_bready[0] = m05_couplers_to_axi_interconnect_0_BREADY;
  assign M05_AXI_rready[0] = m05_couplers_to_axi_interconnect_0_RREADY;
  assign M05_AXI_wdata[31:0] = m05_couplers_to_axi_interconnect_0_WDATA;
  assign M05_AXI_wstrb[3:0] = m05_couplers_to_axi_interconnect_0_WSTRB;
  assign M05_AXI_wvalid[0] = m05_couplers_to_axi_interconnect_0_WVALID;
  assign M06_ACLK_1 = M06_ACLK;
  assign M06_ARESETN_1 = M06_ARESETN;
  assign M06_AXI_araddr[31:0] = m06_couplers_to_axi_interconnect_0_ARADDR;
  assign M06_AXI_arvalid = m06_couplers_to_axi_interconnect_0_ARVALID;
  assign M06_AXI_awaddr[31:0] = m06_couplers_to_axi_interconnect_0_AWADDR;
  assign M06_AXI_awvalid = m06_couplers_to_axi_interconnect_0_AWVALID;
  assign M06_AXI_bready = m06_couplers_to_axi_interconnect_0_BREADY;
  assign M06_AXI_rready = m06_couplers_to_axi_interconnect_0_RREADY;
  assign M06_AXI_wdata[31:0] = m06_couplers_to_axi_interconnect_0_WDATA;
  assign M06_AXI_wvalid = m06_couplers_to_axi_interconnect_0_WVALID;
  assign M07_ACLK_1 = M07_ACLK;
  assign M07_ARESETN_1 = M07_ARESETN;
  assign M07_AXI_araddr[31:0] = m07_couplers_to_axi_interconnect_0_ARADDR;
  assign M07_AXI_arvalid = m07_couplers_to_axi_interconnect_0_ARVALID;
  assign M07_AXI_awaddr[31:0] = m07_couplers_to_axi_interconnect_0_AWADDR;
  assign M07_AXI_awvalid = m07_couplers_to_axi_interconnect_0_AWVALID;
  assign M07_AXI_bready = m07_couplers_to_axi_interconnect_0_BREADY;
  assign M07_AXI_rready = m07_couplers_to_axi_interconnect_0_RREADY;
  assign M07_AXI_wdata[31:0] = m07_couplers_to_axi_interconnect_0_WDATA;
  assign M07_AXI_wvalid = m07_couplers_to_axi_interconnect_0_WVALID;
  assign M08_ACLK_1 = M08_ACLK;
  assign M08_ARESETN_1 = M08_ARESETN;
  assign M08_AXI_araddr[31:0] = m08_couplers_to_axi_interconnect_0_ARADDR;
  assign M08_AXI_arvalid[0] = m08_couplers_to_axi_interconnect_0_ARVALID;
  assign M08_AXI_awaddr[31:0] = m08_couplers_to_axi_interconnect_0_AWADDR;
  assign M08_AXI_awvalid[0] = m08_couplers_to_axi_interconnect_0_AWVALID;
  assign M08_AXI_bready[0] = m08_couplers_to_axi_interconnect_0_BREADY;
  assign M08_AXI_rready[0] = m08_couplers_to_axi_interconnect_0_RREADY;
  assign M08_AXI_wdata[31:0] = m08_couplers_to_axi_interconnect_0_WDATA;
  assign M08_AXI_wstrb[3:0] = m08_couplers_to_axi_interconnect_0_WSTRB;
  assign M08_AXI_wvalid[0] = m08_couplers_to_axi_interconnect_0_WVALID;
  assign M09_ACLK_1 = M09_ACLK;
  assign M09_ARESETN_1 = M09_ARESETN;
  assign M09_AXI_araddr[31:0] = m09_couplers_to_axi_interconnect_0_ARADDR;
  assign M09_AXI_arvalid = m09_couplers_to_axi_interconnect_0_ARVALID;
  assign M09_AXI_awaddr[31:0] = m09_couplers_to_axi_interconnect_0_AWADDR;
  assign M09_AXI_awvalid = m09_couplers_to_axi_interconnect_0_AWVALID;
  assign M09_AXI_bready = m09_couplers_to_axi_interconnect_0_BREADY;
  assign M09_AXI_rready = m09_couplers_to_axi_interconnect_0_RREADY;
  assign M09_AXI_wdata[31:0] = m09_couplers_to_axi_interconnect_0_WDATA;
  assign M09_AXI_wvalid = m09_couplers_to_axi_interconnect_0_WVALID;
  assign S00_ACLK_1 = S00_ACLK;
  assign S00_ARESETN_1 = S00_ARESETN;
  assign S00_AXI_arready = axi_interconnect_0_to_s00_couplers_ARREADY;
  assign S00_AXI_awready = axi_interconnect_0_to_s00_couplers_AWREADY;
  assign S00_AXI_bid[11:0] = axi_interconnect_0_to_s00_couplers_BID;
  assign S00_AXI_bresp[1:0] = axi_interconnect_0_to_s00_couplers_BRESP;
  assign S00_AXI_bvalid = axi_interconnect_0_to_s00_couplers_BVALID;
  assign S00_AXI_rdata[31:0] = axi_interconnect_0_to_s00_couplers_RDATA;
  assign S00_AXI_rid[11:0] = axi_interconnect_0_to_s00_couplers_RID;
  assign S00_AXI_rlast = axi_interconnect_0_to_s00_couplers_RLAST;
  assign S00_AXI_rresp[1:0] = axi_interconnect_0_to_s00_couplers_RRESP;
  assign S00_AXI_rvalid = axi_interconnect_0_to_s00_couplers_RVALID;
  assign S00_AXI_wready = axi_interconnect_0_to_s00_couplers_WREADY;
  assign axi_interconnect_0_ACLK_net = ACLK;
  assign axi_interconnect_0_ARESETN_net = ARESETN;
  assign axi_interconnect_0_to_s00_couplers_ARADDR = S00_AXI_araddr[31:0];
  assign axi_interconnect_0_to_s00_couplers_ARBURST = S00_AXI_arburst[1:0];
  assign axi_interconnect_0_to_s00_couplers_ARCACHE = S00_AXI_arcache[3:0];
  assign axi_interconnect_0_to_s00_couplers_ARID = S00_AXI_arid[11:0];
  assign axi_interconnect_0_to_s00_couplers_ARLEN = S00_AXI_arlen[3:0];
  assign axi_interconnect_0_to_s00_couplers_ARLOCK = S00_AXI_arlock[1:0];
  assign axi_interconnect_0_to_s00_couplers_ARPROT = S00_AXI_arprot[2:0];
  assign axi_interconnect_0_to_s00_couplers_ARQOS = S00_AXI_arqos[3:0];
  assign axi_interconnect_0_to_s00_couplers_ARSIZE = S00_AXI_arsize[2:0];
  assign axi_interconnect_0_to_s00_couplers_ARVALID = S00_AXI_arvalid;
  assign axi_interconnect_0_to_s00_couplers_AWADDR = S00_AXI_awaddr[31:0];
  assign axi_interconnect_0_to_s00_couplers_AWBURST = S00_AXI_awburst[1:0];
  assign axi_interconnect_0_to_s00_couplers_AWCACHE = S00_AXI_awcache[3:0];
  assign axi_interconnect_0_to_s00_couplers_AWID = S00_AXI_awid[11:0];
  assign axi_interconnect_0_to_s00_couplers_AWLEN = S00_AXI_awlen[3:0];
  assign axi_interconnect_0_to_s00_couplers_AWLOCK = S00_AXI_awlock[1:0];
  assign axi_interconnect_0_to_s00_couplers_AWPROT = S00_AXI_awprot[2:0];
  assign axi_interconnect_0_to_s00_couplers_AWQOS = S00_AXI_awqos[3:0];
  assign axi_interconnect_0_to_s00_couplers_AWSIZE = S00_AXI_awsize[2:0];
  assign axi_interconnect_0_to_s00_couplers_AWVALID = S00_AXI_awvalid;
  assign axi_interconnect_0_to_s00_couplers_BREADY = S00_AXI_bready;
  assign axi_interconnect_0_to_s00_couplers_RREADY = S00_AXI_rready;
  assign axi_interconnect_0_to_s00_couplers_WDATA = S00_AXI_wdata[31:0];
  assign axi_interconnect_0_to_s00_couplers_WID = S00_AXI_wid[11:0];
  assign axi_interconnect_0_to_s00_couplers_WLAST = S00_AXI_wlast;
  assign axi_interconnect_0_to_s00_couplers_WSTRB = S00_AXI_wstrb[3:0];
  assign axi_interconnect_0_to_s00_couplers_WVALID = S00_AXI_wvalid;
  assign m00_couplers_to_axi_interconnect_0_ARREADY = M00_AXI_arready[0];
  assign m00_couplers_to_axi_interconnect_0_AWREADY = M00_AXI_awready[0];
  assign m00_couplers_to_axi_interconnect_0_BRESP = M00_AXI_bresp[1:0];
  assign m00_couplers_to_axi_interconnect_0_BVALID = M00_AXI_bvalid[0];
  assign m00_couplers_to_axi_interconnect_0_RDATA = M00_AXI_rdata[31:0];
  assign m00_couplers_to_axi_interconnect_0_RRESP = M00_AXI_rresp[1:0];
  assign m00_couplers_to_axi_interconnect_0_RVALID = M00_AXI_rvalid[0];
  assign m00_couplers_to_axi_interconnect_0_WREADY = M00_AXI_wready[0];
  assign m01_couplers_to_axi_interconnect_0_ARREADY = M01_AXI_arready;
  assign m01_couplers_to_axi_interconnect_0_AWREADY = M01_AXI_awready;
  assign m01_couplers_to_axi_interconnect_0_BRESP = M01_AXI_bresp[1:0];
  assign m01_couplers_to_axi_interconnect_0_BVALID = M01_AXI_bvalid;
  assign m01_couplers_to_axi_interconnect_0_RDATA = M01_AXI_rdata[31:0];
  assign m01_couplers_to_axi_interconnect_0_RRESP = M01_AXI_rresp[1:0];
  assign m01_couplers_to_axi_interconnect_0_RVALID = M01_AXI_rvalid;
  assign m01_couplers_to_axi_interconnect_0_WREADY = M01_AXI_wready;
  assign m02_couplers_to_axi_interconnect_0_ARREADY = M02_AXI_arready;
  assign m02_couplers_to_axi_interconnect_0_AWREADY = M02_AXI_awready;
  assign m02_couplers_to_axi_interconnect_0_BRESP = M02_AXI_bresp[1:0];
  assign m02_couplers_to_axi_interconnect_0_BVALID = M02_AXI_bvalid;
  assign m02_couplers_to_axi_interconnect_0_RDATA = M02_AXI_rdata[31:0];
  assign m02_couplers_to_axi_interconnect_0_RRESP = M02_AXI_rresp[1:0];
  assign m02_couplers_to_axi_interconnect_0_RVALID = M02_AXI_rvalid;
  assign m02_couplers_to_axi_interconnect_0_WREADY = M02_AXI_wready;
  assign m03_couplers_to_axi_interconnect_0_ARREADY = M03_AXI_arready;
  assign m03_couplers_to_axi_interconnect_0_AWREADY = M03_AXI_awready;
  assign m03_couplers_to_axi_interconnect_0_BRESP = M03_AXI_bresp[1:0];
  assign m03_couplers_to_axi_interconnect_0_BVALID = M03_AXI_bvalid;
  assign m03_couplers_to_axi_interconnect_0_RDATA = M03_AXI_rdata[31:0];
  assign m03_couplers_to_axi_interconnect_0_RRESP = M03_AXI_rresp[1:0];
  assign m03_couplers_to_axi_interconnect_0_RVALID = M03_AXI_rvalid;
  assign m03_couplers_to_axi_interconnect_0_WREADY = M03_AXI_wready;
  assign m04_couplers_to_axi_interconnect_0_ARREADY = M04_AXI_arready;
  assign m04_couplers_to_axi_interconnect_0_AWREADY = M04_AXI_awready;
  assign m04_couplers_to_axi_interconnect_0_BRESP = M04_AXI_bresp[1:0];
  assign m04_couplers_to_axi_interconnect_0_BVALID = M04_AXI_bvalid;
  assign m04_couplers_to_axi_interconnect_0_RDATA = M04_AXI_rdata[31:0];
  assign m04_couplers_to_axi_interconnect_0_RRESP = M04_AXI_rresp[1:0];
  assign m04_couplers_to_axi_interconnect_0_RVALID = M04_AXI_rvalid;
  assign m04_couplers_to_axi_interconnect_0_WREADY = M04_AXI_wready;
  assign m05_couplers_to_axi_interconnect_0_ARREADY = M05_AXI_arready[0];
  assign m05_couplers_to_axi_interconnect_0_AWREADY = M05_AXI_awready[0];
  assign m05_couplers_to_axi_interconnect_0_BRESP = M05_AXI_bresp[1:0];
  assign m05_couplers_to_axi_interconnect_0_BVALID = M05_AXI_bvalid[0];
  assign m05_couplers_to_axi_interconnect_0_RDATA = M05_AXI_rdata[31:0];
  assign m05_couplers_to_axi_interconnect_0_RRESP = M05_AXI_rresp[1:0];
  assign m05_couplers_to_axi_interconnect_0_RVALID = M05_AXI_rvalid[0];
  assign m05_couplers_to_axi_interconnect_0_WREADY = M05_AXI_wready[0];
  assign m06_couplers_to_axi_interconnect_0_ARREADY = M06_AXI_arready;
  assign m06_couplers_to_axi_interconnect_0_AWREADY = M06_AXI_awready;
  assign m06_couplers_to_axi_interconnect_0_BRESP = M06_AXI_bresp[1:0];
  assign m06_couplers_to_axi_interconnect_0_BVALID = M06_AXI_bvalid;
  assign m06_couplers_to_axi_interconnect_0_RDATA = M06_AXI_rdata[31:0];
  assign m06_couplers_to_axi_interconnect_0_RRESP = M06_AXI_rresp[1:0];
  assign m06_couplers_to_axi_interconnect_0_RVALID = M06_AXI_rvalid;
  assign m06_couplers_to_axi_interconnect_0_WREADY = M06_AXI_wready;
  assign m07_couplers_to_axi_interconnect_0_ARREADY = M07_AXI_arready;
  assign m07_couplers_to_axi_interconnect_0_AWREADY = M07_AXI_awready;
  assign m07_couplers_to_axi_interconnect_0_BRESP = M07_AXI_bresp[1:0];
  assign m07_couplers_to_axi_interconnect_0_BVALID = M07_AXI_bvalid;
  assign m07_couplers_to_axi_interconnect_0_RDATA = M07_AXI_rdata[31:0];
  assign m07_couplers_to_axi_interconnect_0_RRESP = M07_AXI_rresp[1:0];
  assign m07_couplers_to_axi_interconnect_0_RVALID = M07_AXI_rvalid;
  assign m07_couplers_to_axi_interconnect_0_WREADY = M07_AXI_wready;
  assign m08_couplers_to_axi_interconnect_0_ARREADY = M08_AXI_arready[0];
  assign m08_couplers_to_axi_interconnect_0_AWREADY = M08_AXI_awready[0];
  assign m08_couplers_to_axi_interconnect_0_BRESP = M08_AXI_bresp[1:0];
  assign m08_couplers_to_axi_interconnect_0_BVALID = M08_AXI_bvalid[0];
  assign m08_couplers_to_axi_interconnect_0_RDATA = M08_AXI_rdata[31:0];
  assign m08_couplers_to_axi_interconnect_0_RRESP = M08_AXI_rresp[1:0];
  assign m08_couplers_to_axi_interconnect_0_RVALID = M08_AXI_rvalid[0];
  assign m08_couplers_to_axi_interconnect_0_WREADY = M08_AXI_wready[0];
  assign m09_couplers_to_axi_interconnect_0_ARREADY = M09_AXI_arready;
  assign m09_couplers_to_axi_interconnect_0_AWREADY = M09_AXI_awready;
  assign m09_couplers_to_axi_interconnect_0_BRESP = M09_AXI_bresp[1:0];
  assign m09_couplers_to_axi_interconnect_0_BVALID = M09_AXI_bvalid;
  assign m09_couplers_to_axi_interconnect_0_RDATA = M09_AXI_rdata[31:0];
  assign m09_couplers_to_axi_interconnect_0_RRESP = M09_AXI_rresp[1:0];
  assign m09_couplers_to_axi_interconnect_0_RVALID = M09_AXI_rvalid;
  assign m09_couplers_to_axi_interconnect_0_WREADY = M09_AXI_wready;
  m00_couplers_imp_57Q4WH m00_couplers
       (.M_ACLK(M00_ACLK_1),
        .M_ARESETN(M00_ARESETN_1),
        .M_AXI_araddr(m00_couplers_to_axi_interconnect_0_ARADDR),
        .M_AXI_arready(m00_couplers_to_axi_interconnect_0_ARREADY),
        .M_AXI_arvalid(m00_couplers_to_axi_interconnect_0_ARVALID),
        .M_AXI_awaddr(m00_couplers_to_axi_interconnect_0_AWADDR),
        .M_AXI_awready(m00_couplers_to_axi_interconnect_0_AWREADY),
        .M_AXI_awvalid(m00_couplers_to_axi_interconnect_0_AWVALID),
        .M_AXI_bready(m00_couplers_to_axi_interconnect_0_BREADY),
        .M_AXI_bresp(m00_couplers_to_axi_interconnect_0_BRESP),
        .M_AXI_bvalid(m00_couplers_to_axi_interconnect_0_BVALID),
        .M_AXI_rdata(m00_couplers_to_axi_interconnect_0_RDATA),
        .M_AXI_rready(m00_couplers_to_axi_interconnect_0_RREADY),
        .M_AXI_rresp(m00_couplers_to_axi_interconnect_0_RRESP),
        .M_AXI_rvalid(m00_couplers_to_axi_interconnect_0_RVALID),
        .M_AXI_wdata(m00_couplers_to_axi_interconnect_0_WDATA),
        .M_AXI_wready(m00_couplers_to_axi_interconnect_0_WREADY),
        .M_AXI_wstrb(m00_couplers_to_axi_interconnect_0_WSTRB),
        .M_AXI_wvalid(m00_couplers_to_axi_interconnect_0_WVALID),
        .S_ACLK(axi_interconnect_0_ACLK_net),
        .S_ARESETN(axi_interconnect_0_ARESETN_net),
        .S_AXI_araddr(xbar_to_m00_couplers_ARADDR),
        .S_AXI_arready(xbar_to_m00_couplers_ARREADY),
        .S_AXI_arvalid(xbar_to_m00_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m00_couplers_AWADDR),
        .S_AXI_awready(xbar_to_m00_couplers_AWREADY),
        .S_AXI_awvalid(xbar_to_m00_couplers_AWVALID),
        .S_AXI_bready(xbar_to_m00_couplers_BREADY),
        .S_AXI_bresp(xbar_to_m00_couplers_BRESP),
        .S_AXI_bvalid(xbar_to_m00_couplers_BVALID),
        .S_AXI_rdata(xbar_to_m00_couplers_RDATA),
        .S_AXI_rready(xbar_to_m00_couplers_RREADY),
        .S_AXI_rresp(xbar_to_m00_couplers_RRESP),
        .S_AXI_rvalid(xbar_to_m00_couplers_RVALID),
        .S_AXI_wdata(xbar_to_m00_couplers_WDATA),
        .S_AXI_wready(xbar_to_m00_couplers_WREADY),
        .S_AXI_wstrb(xbar_to_m00_couplers_WSTRB),
        .S_AXI_wvalid(xbar_to_m00_couplers_WVALID));
  m01_couplers_imp_1GC9JNK m01_couplers
       (.M_ACLK(M01_ACLK_1),
        .M_ARESETN(M01_ARESETN_1),
        .M_AXI_araddr(m01_couplers_to_axi_interconnect_0_ARADDR),
        .M_AXI_arready(m01_couplers_to_axi_interconnect_0_ARREADY),
        .M_AXI_arvalid(m01_couplers_to_axi_interconnect_0_ARVALID),
        .M_AXI_awaddr(m01_couplers_to_axi_interconnect_0_AWADDR),
        .M_AXI_awready(m01_couplers_to_axi_interconnect_0_AWREADY),
        .M_AXI_awvalid(m01_couplers_to_axi_interconnect_0_AWVALID),
        .M_AXI_bready(m01_couplers_to_axi_interconnect_0_BREADY),
        .M_AXI_bresp(m01_couplers_to_axi_interconnect_0_BRESP),
        .M_AXI_bvalid(m01_couplers_to_axi_interconnect_0_BVALID),
        .M_AXI_rdata(m01_couplers_to_axi_interconnect_0_RDATA),
        .M_AXI_rready(m01_couplers_to_axi_interconnect_0_RREADY),
        .M_AXI_rresp(m01_couplers_to_axi_interconnect_0_RRESP),
        .M_AXI_rvalid(m01_couplers_to_axi_interconnect_0_RVALID),
        .M_AXI_wdata(m01_couplers_to_axi_interconnect_0_WDATA),
        .M_AXI_wready(m01_couplers_to_axi_interconnect_0_WREADY),
        .M_AXI_wvalid(m01_couplers_to_axi_interconnect_0_WVALID),
        .S_ACLK(axi_interconnect_0_ACLK_net),
        .S_ARESETN(axi_interconnect_0_ARESETN_net),
        .S_AXI_araddr(xbar_to_m01_couplers_ARADDR),
        .S_AXI_arready(xbar_to_m01_couplers_ARREADY),
        .S_AXI_arvalid(xbar_to_m01_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m01_couplers_AWADDR),
        .S_AXI_awready(xbar_to_m01_couplers_AWREADY),
        .S_AXI_awvalid(xbar_to_m01_couplers_AWVALID),
        .S_AXI_bready(xbar_to_m01_couplers_BREADY),
        .S_AXI_bresp(xbar_to_m01_couplers_BRESP),
        .S_AXI_bvalid(xbar_to_m01_couplers_BVALID),
        .S_AXI_rdata(xbar_to_m01_couplers_RDATA),
        .S_AXI_rready(xbar_to_m01_couplers_RREADY),
        .S_AXI_rresp(xbar_to_m01_couplers_RRESP),
        .S_AXI_rvalid(xbar_to_m01_couplers_RVALID),
        .S_AXI_wdata(xbar_to_m01_couplers_WDATA),
        .S_AXI_wready(xbar_to_m01_couplers_WREADY),
        .S_AXI_wvalid(xbar_to_m01_couplers_WVALID));
  m02_couplers_imp_15GHWKY m02_couplers
       (.M_ACLK(M02_ACLK_1),
        .M_ARESETN(M02_ARESETN_1),
        .M_AXI_araddr(m02_couplers_to_axi_interconnect_0_ARADDR),
        .M_AXI_arready(m02_couplers_to_axi_interconnect_0_ARREADY),
        .M_AXI_arvalid(m02_couplers_to_axi_interconnect_0_ARVALID),
        .M_AXI_awaddr(m02_couplers_to_axi_interconnect_0_AWADDR),
        .M_AXI_awready(m02_couplers_to_axi_interconnect_0_AWREADY),
        .M_AXI_awvalid(m02_couplers_to_axi_interconnect_0_AWVALID),
        .M_AXI_bready(m02_couplers_to_axi_interconnect_0_BREADY),
        .M_AXI_bresp(m02_couplers_to_axi_interconnect_0_BRESP),
        .M_AXI_bvalid(m02_couplers_to_axi_interconnect_0_BVALID),
        .M_AXI_rdata(m02_couplers_to_axi_interconnect_0_RDATA),
        .M_AXI_rready(m02_couplers_to_axi_interconnect_0_RREADY),
        .M_AXI_rresp(m02_couplers_to_axi_interconnect_0_RRESP),
        .M_AXI_rvalid(m02_couplers_to_axi_interconnect_0_RVALID),
        .M_AXI_wdata(m02_couplers_to_axi_interconnect_0_WDATA),
        .M_AXI_wready(m02_couplers_to_axi_interconnect_0_WREADY),
        .M_AXI_wstrb(m02_couplers_to_axi_interconnect_0_WSTRB),
        .M_AXI_wvalid(m02_couplers_to_axi_interconnect_0_WVALID),
        .S_ACLK(axi_interconnect_0_ACLK_net),
        .S_ARESETN(axi_interconnect_0_ARESETN_net),
        .S_AXI_araddr(xbar_to_m02_couplers_ARADDR),
        .S_AXI_arready(xbar_to_m02_couplers_ARREADY),
        .S_AXI_arvalid(xbar_to_m02_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m02_couplers_AWADDR),
        .S_AXI_awready(xbar_to_m02_couplers_AWREADY),
        .S_AXI_awvalid(xbar_to_m02_couplers_AWVALID),
        .S_AXI_bready(xbar_to_m02_couplers_BREADY),
        .S_AXI_bresp(xbar_to_m02_couplers_BRESP),
        .S_AXI_bvalid(xbar_to_m02_couplers_BVALID),
        .S_AXI_rdata(xbar_to_m02_couplers_RDATA),
        .S_AXI_rready(xbar_to_m02_couplers_RREADY),
        .S_AXI_rresp(xbar_to_m02_couplers_RRESP),
        .S_AXI_rvalid(xbar_to_m02_couplers_RVALID),
        .S_AXI_wdata(xbar_to_m02_couplers_WDATA),
        .S_AXI_wready(xbar_to_m02_couplers_WREADY),
        .S_AXI_wstrb(xbar_to_m02_couplers_WSTRB),
        .S_AXI_wvalid(xbar_to_m02_couplers_WVALID));
  m03_couplers_imp_GDGZ37 m03_couplers
       (.M_ACLK(M03_ACLK_1),
        .M_ARESETN(M03_ARESETN_1),
        .M_AXI_araddr(m03_couplers_to_axi_interconnect_0_ARADDR),
        .M_AXI_arready(m03_couplers_to_axi_interconnect_0_ARREADY),
        .M_AXI_arvalid(m03_couplers_to_axi_interconnect_0_ARVALID),
        .M_AXI_awaddr(m03_couplers_to_axi_interconnect_0_AWADDR),
        .M_AXI_awready(m03_couplers_to_axi_interconnect_0_AWREADY),
        .M_AXI_awvalid(m03_couplers_to_axi_interconnect_0_AWVALID),
        .M_AXI_bready(m03_couplers_to_axi_interconnect_0_BREADY),
        .M_AXI_bresp(m03_couplers_to_axi_interconnect_0_BRESP),
        .M_AXI_bvalid(m03_couplers_to_axi_interconnect_0_BVALID),
        .M_AXI_rdata(m03_couplers_to_axi_interconnect_0_RDATA),
        .M_AXI_rready(m03_couplers_to_axi_interconnect_0_RREADY),
        .M_AXI_rresp(m03_couplers_to_axi_interconnect_0_RRESP),
        .M_AXI_rvalid(m03_couplers_to_axi_interconnect_0_RVALID),
        .M_AXI_wdata(m03_couplers_to_axi_interconnect_0_WDATA),
        .M_AXI_wready(m03_couplers_to_axi_interconnect_0_WREADY),
        .M_AXI_wvalid(m03_couplers_to_axi_interconnect_0_WVALID),
        .S_ACLK(axi_interconnect_0_ACLK_net),
        .S_ARESETN(axi_interconnect_0_ARESETN_net),
        .S_AXI_araddr(xbar_to_m03_couplers_ARADDR),
        .S_AXI_arready(xbar_to_m03_couplers_ARREADY),
        .S_AXI_arvalid(xbar_to_m03_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m03_couplers_AWADDR),
        .S_AXI_awready(xbar_to_m03_couplers_AWREADY),
        .S_AXI_awvalid(xbar_to_m03_couplers_AWVALID),
        .S_AXI_bready(xbar_to_m03_couplers_BREADY),
        .S_AXI_bresp(xbar_to_m03_couplers_BRESP),
        .S_AXI_bvalid(xbar_to_m03_couplers_BVALID),
        .S_AXI_rdata(xbar_to_m03_couplers_RDATA),
        .S_AXI_rready(xbar_to_m03_couplers_RREADY),
        .S_AXI_rresp(xbar_to_m03_couplers_RRESP),
        .S_AXI_rvalid(xbar_to_m03_couplers_RVALID),
        .S_AXI_wdata(xbar_to_m03_couplers_WDATA),
        .S_AXI_wready(xbar_to_m03_couplers_WREADY),
        .S_AXI_wvalid(xbar_to_m03_couplers_WVALID));
  m04_couplers_imp_1J7JG0M m04_couplers
       (.M_ACLK(M04_ACLK_1),
        .M_ARESETN(M04_ARESETN_1),
        .M_AXI_araddr(m04_couplers_to_axi_interconnect_0_ARADDR),
        .M_AXI_arready(m04_couplers_to_axi_interconnect_0_ARREADY),
        .M_AXI_arvalid(m04_couplers_to_axi_interconnect_0_ARVALID),
        .M_AXI_awaddr(m04_couplers_to_axi_interconnect_0_AWADDR),
        .M_AXI_awready(m04_couplers_to_axi_interconnect_0_AWREADY),
        .M_AXI_awvalid(m04_couplers_to_axi_interconnect_0_AWVALID),
        .M_AXI_bready(m04_couplers_to_axi_interconnect_0_BREADY),
        .M_AXI_bresp(m04_couplers_to_axi_interconnect_0_BRESP),
        .M_AXI_bvalid(m04_couplers_to_axi_interconnect_0_BVALID),
        .M_AXI_rdata(m04_couplers_to_axi_interconnect_0_RDATA),
        .M_AXI_rready(m04_couplers_to_axi_interconnect_0_RREADY),
        .M_AXI_rresp(m04_couplers_to_axi_interconnect_0_RRESP),
        .M_AXI_rvalid(m04_couplers_to_axi_interconnect_0_RVALID),
        .M_AXI_wdata(m04_couplers_to_axi_interconnect_0_WDATA),
        .M_AXI_wready(m04_couplers_to_axi_interconnect_0_WREADY),
        .M_AXI_wvalid(m04_couplers_to_axi_interconnect_0_WVALID),
        .S_ACLK(axi_interconnect_0_ACLK_net),
        .S_ARESETN(axi_interconnect_0_ARESETN_net),
        .S_AXI_araddr(xbar_to_m04_couplers_ARADDR),
        .S_AXI_arready(xbar_to_m04_couplers_ARREADY),
        .S_AXI_arvalid(xbar_to_m04_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m04_couplers_AWADDR),
        .S_AXI_awready(xbar_to_m04_couplers_AWREADY),
        .S_AXI_awvalid(xbar_to_m04_couplers_AWVALID),
        .S_AXI_bready(xbar_to_m04_couplers_BREADY),
        .S_AXI_bresp(xbar_to_m04_couplers_BRESP),
        .S_AXI_bvalid(xbar_to_m04_couplers_BVALID),
        .S_AXI_rdata(xbar_to_m04_couplers_RDATA),
        .S_AXI_rready(xbar_to_m04_couplers_RREADY),
        .S_AXI_rresp(xbar_to_m04_couplers_RRESP),
        .S_AXI_rvalid(xbar_to_m04_couplers_RVALID),
        .S_AXI_wdata(xbar_to_m04_couplers_WDATA),
        .S_AXI_wready(xbar_to_m04_couplers_WREADY),
        .S_AXI_wvalid(xbar_to_m04_couplers_WVALID));
  m05_couplers_imp_T0K56V m05_couplers
       (.M_ACLK(M05_ACLK_1),
        .M_ARESETN(M05_ARESETN_1),
        .M_AXI_araddr(m05_couplers_to_axi_interconnect_0_ARADDR),
        .M_AXI_arready(m05_couplers_to_axi_interconnect_0_ARREADY),
        .M_AXI_arvalid(m05_couplers_to_axi_interconnect_0_ARVALID),
        .M_AXI_awaddr(m05_couplers_to_axi_interconnect_0_AWADDR),
        .M_AXI_awready(m05_couplers_to_axi_interconnect_0_AWREADY),
        .M_AXI_awvalid(m05_couplers_to_axi_interconnect_0_AWVALID),
        .M_AXI_bready(m05_couplers_to_axi_interconnect_0_BREADY),
        .M_AXI_bresp(m05_couplers_to_axi_interconnect_0_BRESP),
        .M_AXI_bvalid(m05_couplers_to_axi_interconnect_0_BVALID),
        .M_AXI_rdata(m05_couplers_to_axi_interconnect_0_RDATA),
        .M_AXI_rready(m05_couplers_to_axi_interconnect_0_RREADY),
        .M_AXI_rresp(m05_couplers_to_axi_interconnect_0_RRESP),
        .M_AXI_rvalid(m05_couplers_to_axi_interconnect_0_RVALID),
        .M_AXI_wdata(m05_couplers_to_axi_interconnect_0_WDATA),
        .M_AXI_wready(m05_couplers_to_axi_interconnect_0_WREADY),
        .M_AXI_wstrb(m05_couplers_to_axi_interconnect_0_WSTRB),
        .M_AXI_wvalid(m05_couplers_to_axi_interconnect_0_WVALID),
        .S_ACLK(axi_interconnect_0_ACLK_net),
        .S_ARESETN(axi_interconnect_0_ARESETN_net),
        .S_AXI_araddr(xbar_to_m05_couplers_ARADDR),
        .S_AXI_arready(xbar_to_m05_couplers_ARREADY),
        .S_AXI_arvalid(xbar_to_m05_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m05_couplers_AWADDR),
        .S_AXI_awready(xbar_to_m05_couplers_AWREADY),
        .S_AXI_awvalid(xbar_to_m05_couplers_AWVALID),
        .S_AXI_bready(xbar_to_m05_couplers_BREADY),
        .S_AXI_bresp(xbar_to_m05_couplers_BRESP),
        .S_AXI_bvalid(xbar_to_m05_couplers_BVALID),
        .S_AXI_rdata(xbar_to_m05_couplers_RDATA),
        .S_AXI_rready(xbar_to_m05_couplers_RREADY),
        .S_AXI_rresp(xbar_to_m05_couplers_RRESP),
        .S_AXI_rvalid(xbar_to_m05_couplers_RVALID),
        .S_AXI_wdata(xbar_to_m05_couplers_WDATA),
        .S_AXI_wready(xbar_to_m05_couplers_WREADY),
        .S_AXI_wstrb(xbar_to_m05_couplers_WSTRB),
        .S_AXI_wvalid(xbar_to_m05_couplers_WVALID));
  m06_couplers_imp_I4SJW5 m06_couplers
       (.M_ACLK(M06_ACLK_1),
        .M_ARESETN(M06_ARESETN_1),
        .M_AXI_araddr(m06_couplers_to_axi_interconnect_0_ARADDR),
        .M_AXI_arready(m06_couplers_to_axi_interconnect_0_ARREADY),
        .M_AXI_arvalid(m06_couplers_to_axi_interconnect_0_ARVALID),
        .M_AXI_awaddr(m06_couplers_to_axi_interconnect_0_AWADDR),
        .M_AXI_awready(m06_couplers_to_axi_interconnect_0_AWREADY),
        .M_AXI_awvalid(m06_couplers_to_axi_interconnect_0_AWVALID),
        .M_AXI_bready(m06_couplers_to_axi_interconnect_0_BREADY),
        .M_AXI_bresp(m06_couplers_to_axi_interconnect_0_BRESP),
        .M_AXI_bvalid(m06_couplers_to_axi_interconnect_0_BVALID),
        .M_AXI_rdata(m06_couplers_to_axi_interconnect_0_RDATA),
        .M_AXI_rready(m06_couplers_to_axi_interconnect_0_RREADY),
        .M_AXI_rresp(m06_couplers_to_axi_interconnect_0_RRESP),
        .M_AXI_rvalid(m06_couplers_to_axi_interconnect_0_RVALID),
        .M_AXI_wdata(m06_couplers_to_axi_interconnect_0_WDATA),
        .M_AXI_wready(m06_couplers_to_axi_interconnect_0_WREADY),
        .M_AXI_wvalid(m06_couplers_to_axi_interconnect_0_WVALID),
        .S_ACLK(axi_interconnect_0_ACLK_net),
        .S_ARESETN(axi_interconnect_0_ARESETN_net),
        .S_AXI_araddr(xbar_to_m06_couplers_ARADDR),
        .S_AXI_arready(xbar_to_m06_couplers_ARREADY),
        .S_AXI_arvalid(xbar_to_m06_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m06_couplers_AWADDR),
        .S_AXI_awready(xbar_to_m06_couplers_AWREADY),
        .S_AXI_awvalid(xbar_to_m06_couplers_AWVALID),
        .S_AXI_bready(xbar_to_m06_couplers_BREADY),
        .S_AXI_bresp(xbar_to_m06_couplers_BRESP),
        .S_AXI_bvalid(xbar_to_m06_couplers_BVALID),
        .S_AXI_rdata(xbar_to_m06_couplers_RDATA),
        .S_AXI_rready(xbar_to_m06_couplers_RREADY),
        .S_AXI_rresp(xbar_to_m06_couplers_RRESP),
        .S_AXI_rvalid(xbar_to_m06_couplers_RVALID),
        .S_AXI_wdata(xbar_to_m06_couplers_WDATA),
        .S_AXI_wready(xbar_to_m06_couplers_WREADY),
        .S_AXI_wvalid(xbar_to_m06_couplers_WVALID));
  m07_couplers_imp_1UDABL0 m07_couplers
       (.M_ACLK(M07_ACLK_1),
        .M_ARESETN(M07_ARESETN_1),
        .M_AXI_araddr(m07_couplers_to_axi_interconnect_0_ARADDR),
        .M_AXI_arready(m07_couplers_to_axi_interconnect_0_ARREADY),
        .M_AXI_arvalid(m07_couplers_to_axi_interconnect_0_ARVALID),
        .M_AXI_awaddr(m07_couplers_to_axi_interconnect_0_AWADDR),
        .M_AXI_awready(m07_couplers_to_axi_interconnect_0_AWREADY),
        .M_AXI_awvalid(m07_couplers_to_axi_interconnect_0_AWVALID),
        .M_AXI_bready(m07_couplers_to_axi_interconnect_0_BREADY),
        .M_AXI_bresp(m07_couplers_to_axi_interconnect_0_BRESP),
        .M_AXI_bvalid(m07_couplers_to_axi_interconnect_0_BVALID),
        .M_AXI_rdata(m07_couplers_to_axi_interconnect_0_RDATA),
        .M_AXI_rready(m07_couplers_to_axi_interconnect_0_RREADY),
        .M_AXI_rresp(m07_couplers_to_axi_interconnect_0_RRESP),
        .M_AXI_rvalid(m07_couplers_to_axi_interconnect_0_RVALID),
        .M_AXI_wdata(m07_couplers_to_axi_interconnect_0_WDATA),
        .M_AXI_wready(m07_couplers_to_axi_interconnect_0_WREADY),
        .M_AXI_wvalid(m07_couplers_to_axi_interconnect_0_WVALID),
        .S_ACLK(axi_interconnect_0_ACLK_net),
        .S_ARESETN(axi_interconnect_0_ARESETN_net),
        .S_AXI_araddr(xbar_to_m07_couplers_ARADDR),
        .S_AXI_arready(xbar_to_m07_couplers_ARREADY),
        .S_AXI_arvalid(xbar_to_m07_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m07_couplers_AWADDR),
        .S_AXI_awready(xbar_to_m07_couplers_AWREADY),
        .S_AXI_awvalid(xbar_to_m07_couplers_AWVALID),
        .S_AXI_bready(xbar_to_m07_couplers_BREADY),
        .S_AXI_bresp(xbar_to_m07_couplers_BRESP),
        .S_AXI_bvalid(xbar_to_m07_couplers_BVALID),
        .S_AXI_rdata(xbar_to_m07_couplers_RDATA),
        .S_AXI_rready(xbar_to_m07_couplers_RREADY),
        .S_AXI_rresp(xbar_to_m07_couplers_RRESP),
        .S_AXI_rvalid(xbar_to_m07_couplers_RVALID),
        .S_AXI_wdata(xbar_to_m07_couplers_WDATA),
        .S_AXI_wready(xbar_to_m07_couplers_WREADY),
        .S_AXI_wvalid(xbar_to_m07_couplers_WVALID));
  m08_couplers_imp_R5CY72 m08_couplers
       (.M_ACLK(M08_ACLK_1),
        .M_ARESETN(M08_ARESETN_1),
        .M_AXI_araddr(m08_couplers_to_axi_interconnect_0_ARADDR),
        .M_AXI_arready(m08_couplers_to_axi_interconnect_0_ARREADY),
        .M_AXI_arvalid(m08_couplers_to_axi_interconnect_0_ARVALID),
        .M_AXI_awaddr(m08_couplers_to_axi_interconnect_0_AWADDR),
        .M_AXI_awready(m08_couplers_to_axi_interconnect_0_AWREADY),
        .M_AXI_awvalid(m08_couplers_to_axi_interconnect_0_AWVALID),
        .M_AXI_bready(m08_couplers_to_axi_interconnect_0_BREADY),
        .M_AXI_bresp(m08_couplers_to_axi_interconnect_0_BRESP),
        .M_AXI_bvalid(m08_couplers_to_axi_interconnect_0_BVALID),
        .M_AXI_rdata(m08_couplers_to_axi_interconnect_0_RDATA),
        .M_AXI_rready(m08_couplers_to_axi_interconnect_0_RREADY),
        .M_AXI_rresp(m08_couplers_to_axi_interconnect_0_RRESP),
        .M_AXI_rvalid(m08_couplers_to_axi_interconnect_0_RVALID),
        .M_AXI_wdata(m08_couplers_to_axi_interconnect_0_WDATA),
        .M_AXI_wready(m08_couplers_to_axi_interconnect_0_WREADY),
        .M_AXI_wstrb(m08_couplers_to_axi_interconnect_0_WSTRB),
        .M_AXI_wvalid(m08_couplers_to_axi_interconnect_0_WVALID),
        .S_ACLK(axi_interconnect_0_ACLK_net),
        .S_ARESETN(axi_interconnect_0_ARESETN_net),
        .S_AXI_araddr(xbar_to_m08_couplers_ARADDR),
        .S_AXI_arready(xbar_to_m08_couplers_ARREADY),
        .S_AXI_arvalid(xbar_to_m08_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m08_couplers_AWADDR),
        .S_AXI_awready(xbar_to_m08_couplers_AWREADY),
        .S_AXI_awvalid(xbar_to_m08_couplers_AWVALID),
        .S_AXI_bready(xbar_to_m08_couplers_BREADY),
        .S_AXI_bresp(xbar_to_m08_couplers_BRESP),
        .S_AXI_bvalid(xbar_to_m08_couplers_BVALID),
        .S_AXI_rdata(xbar_to_m08_couplers_RDATA),
        .S_AXI_rready(xbar_to_m08_couplers_RREADY),
        .S_AXI_rresp(xbar_to_m08_couplers_RRESP),
        .S_AXI_rvalid(xbar_to_m08_couplers_RVALID),
        .S_AXI_wdata(xbar_to_m08_couplers_WDATA),
        .S_AXI_wready(xbar_to_m08_couplers_WREADY),
        .S_AXI_wstrb(xbar_to_m08_couplers_WSTRB),
        .S_AXI_wvalid(xbar_to_m08_couplers_WVALID));
  m09_couplers_imp_1LMJHCF m09_couplers
       (.M_ACLK(M09_ACLK_1),
        .M_ARESETN(M09_ARESETN_1),
        .M_AXI_araddr(m09_couplers_to_axi_interconnect_0_ARADDR),
        .M_AXI_arready(m09_couplers_to_axi_interconnect_0_ARREADY),
        .M_AXI_arvalid(m09_couplers_to_axi_interconnect_0_ARVALID),
        .M_AXI_awaddr(m09_couplers_to_axi_interconnect_0_AWADDR),
        .M_AXI_awready(m09_couplers_to_axi_interconnect_0_AWREADY),
        .M_AXI_awvalid(m09_couplers_to_axi_interconnect_0_AWVALID),
        .M_AXI_bready(m09_couplers_to_axi_interconnect_0_BREADY),
        .M_AXI_bresp(m09_couplers_to_axi_interconnect_0_BRESP),
        .M_AXI_bvalid(m09_couplers_to_axi_interconnect_0_BVALID),
        .M_AXI_rdata(m09_couplers_to_axi_interconnect_0_RDATA),
        .M_AXI_rready(m09_couplers_to_axi_interconnect_0_RREADY),
        .M_AXI_rresp(m09_couplers_to_axi_interconnect_0_RRESP),
        .M_AXI_rvalid(m09_couplers_to_axi_interconnect_0_RVALID),
        .M_AXI_wdata(m09_couplers_to_axi_interconnect_0_WDATA),
        .M_AXI_wready(m09_couplers_to_axi_interconnect_0_WREADY),
        .M_AXI_wvalid(m09_couplers_to_axi_interconnect_0_WVALID),
        .S_ACLK(axi_interconnect_0_ACLK_net),
        .S_ARESETN(axi_interconnect_0_ARESETN_net),
        .S_AXI_araddr(xbar_to_m09_couplers_ARADDR),
        .S_AXI_arready(xbar_to_m09_couplers_ARREADY),
        .S_AXI_arvalid(xbar_to_m09_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m09_couplers_AWADDR),
        .S_AXI_awready(xbar_to_m09_couplers_AWREADY),
        .S_AXI_awvalid(xbar_to_m09_couplers_AWVALID),
        .S_AXI_bready(xbar_to_m09_couplers_BREADY),
        .S_AXI_bresp(xbar_to_m09_couplers_BRESP),
        .S_AXI_bvalid(xbar_to_m09_couplers_BVALID),
        .S_AXI_rdata(xbar_to_m09_couplers_RDATA),
        .S_AXI_rready(xbar_to_m09_couplers_RREADY),
        .S_AXI_rresp(xbar_to_m09_couplers_RRESP),
        .S_AXI_rvalid(xbar_to_m09_couplers_RVALID),
        .S_AXI_wdata(xbar_to_m09_couplers_WDATA),
        .S_AXI_wready(xbar_to_m09_couplers_WREADY),
        .S_AXI_wvalid(xbar_to_m09_couplers_WVALID));
  s00_couplers_imp_ACAK74 s00_couplers
       (.M_ACLK(axi_interconnect_0_ACLK_net),
        .M_ARESETN(axi_interconnect_0_ARESETN_net),
        .M_AXI_araddr(s00_couplers_to_xbar_ARADDR),
        .M_AXI_arprot(s00_couplers_to_xbar_ARPROT),
        .M_AXI_arready(s00_couplers_to_xbar_ARREADY),
        .M_AXI_arvalid(s00_couplers_to_xbar_ARVALID),
        .M_AXI_awaddr(s00_couplers_to_xbar_AWADDR),
        .M_AXI_awprot(s00_couplers_to_xbar_AWPROT),
        .M_AXI_awready(s00_couplers_to_xbar_AWREADY),
        .M_AXI_awvalid(s00_couplers_to_xbar_AWVALID),
        .M_AXI_bready(s00_couplers_to_xbar_BREADY),
        .M_AXI_bresp(s00_couplers_to_xbar_BRESP),
        .M_AXI_bvalid(s00_couplers_to_xbar_BVALID),
        .M_AXI_rdata(s00_couplers_to_xbar_RDATA),
        .M_AXI_rready(s00_couplers_to_xbar_RREADY),
        .M_AXI_rresp(s00_couplers_to_xbar_RRESP),
        .M_AXI_rvalid(s00_couplers_to_xbar_RVALID),
        .M_AXI_wdata(s00_couplers_to_xbar_WDATA),
        .M_AXI_wready(s00_couplers_to_xbar_WREADY),
        .M_AXI_wstrb(s00_couplers_to_xbar_WSTRB),
        .M_AXI_wvalid(s00_couplers_to_xbar_WVALID),
        .S_ACLK(S00_ACLK_1),
        .S_ARESETN(S00_ARESETN_1),
        .S_AXI_araddr(axi_interconnect_0_to_s00_couplers_ARADDR),
        .S_AXI_arburst(axi_interconnect_0_to_s00_couplers_ARBURST),
        .S_AXI_arcache(axi_interconnect_0_to_s00_couplers_ARCACHE),
        .S_AXI_arid(axi_interconnect_0_to_s00_couplers_ARID),
        .S_AXI_arlen(axi_interconnect_0_to_s00_couplers_ARLEN),
        .S_AXI_arlock(axi_interconnect_0_to_s00_couplers_ARLOCK),
        .S_AXI_arprot(axi_interconnect_0_to_s00_couplers_ARPROT),
        .S_AXI_arqos(axi_interconnect_0_to_s00_couplers_ARQOS),
        .S_AXI_arready(axi_interconnect_0_to_s00_couplers_ARREADY),
        .S_AXI_arsize(axi_interconnect_0_to_s00_couplers_ARSIZE),
        .S_AXI_arvalid(axi_interconnect_0_to_s00_couplers_ARVALID),
        .S_AXI_awaddr(axi_interconnect_0_to_s00_couplers_AWADDR),
        .S_AXI_awburst(axi_interconnect_0_to_s00_couplers_AWBURST),
        .S_AXI_awcache(axi_interconnect_0_to_s00_couplers_AWCACHE),
        .S_AXI_awid(axi_interconnect_0_to_s00_couplers_AWID),
        .S_AXI_awlen(axi_interconnect_0_to_s00_couplers_AWLEN),
        .S_AXI_awlock(axi_interconnect_0_to_s00_couplers_AWLOCK),
        .S_AXI_awprot(axi_interconnect_0_to_s00_couplers_AWPROT),
        .S_AXI_awqos(axi_interconnect_0_to_s00_couplers_AWQOS),
        .S_AXI_awready(axi_interconnect_0_to_s00_couplers_AWREADY),
        .S_AXI_awsize(axi_interconnect_0_to_s00_couplers_AWSIZE),
        .S_AXI_awvalid(axi_interconnect_0_to_s00_couplers_AWVALID),
        .S_AXI_bid(axi_interconnect_0_to_s00_couplers_BID),
        .S_AXI_bready(axi_interconnect_0_to_s00_couplers_BREADY),
        .S_AXI_bresp(axi_interconnect_0_to_s00_couplers_BRESP),
        .S_AXI_bvalid(axi_interconnect_0_to_s00_couplers_BVALID),
        .S_AXI_rdata(axi_interconnect_0_to_s00_couplers_RDATA),
        .S_AXI_rid(axi_interconnect_0_to_s00_couplers_RID),
        .S_AXI_rlast(axi_interconnect_0_to_s00_couplers_RLAST),
        .S_AXI_rready(axi_interconnect_0_to_s00_couplers_RREADY),
        .S_AXI_rresp(axi_interconnect_0_to_s00_couplers_RRESP),
        .S_AXI_rvalid(axi_interconnect_0_to_s00_couplers_RVALID),
        .S_AXI_wdata(axi_interconnect_0_to_s00_couplers_WDATA),
        .S_AXI_wid(axi_interconnect_0_to_s00_couplers_WID),
        .S_AXI_wlast(axi_interconnect_0_to_s00_couplers_WLAST),
        .S_AXI_wready(axi_interconnect_0_to_s00_couplers_WREADY),
        .S_AXI_wstrb(axi_interconnect_0_to_s00_couplers_WSTRB),
        .S_AXI_wvalid(axi_interconnect_0_to_s00_couplers_WVALID));
  system_xbar_2 xbar
       (.aclk(axi_interconnect_0_ACLK_net),
        .aresetn(axi_interconnect_0_ARESETN_net),
        .m_axi_araddr({xbar_to_m09_couplers_ARADDR,xbar_to_m08_couplers_ARADDR,xbar_to_m07_couplers_ARADDR,xbar_to_m06_couplers_ARADDR,xbar_to_m05_couplers_ARADDR,xbar_to_m04_couplers_ARADDR,xbar_to_m03_couplers_ARADDR,xbar_to_m02_couplers_ARADDR,xbar_to_m01_couplers_ARADDR,xbar_to_m00_couplers_ARADDR}),
        .m_axi_arready({xbar_to_m09_couplers_ARREADY,xbar_to_m08_couplers_ARREADY,xbar_to_m07_couplers_ARREADY,xbar_to_m06_couplers_ARREADY,xbar_to_m05_couplers_ARREADY,xbar_to_m04_couplers_ARREADY,xbar_to_m03_couplers_ARREADY,xbar_to_m02_couplers_ARREADY,xbar_to_m01_couplers_ARREADY,xbar_to_m00_couplers_ARREADY}),
        .m_axi_arvalid({xbar_to_m09_couplers_ARVALID,xbar_to_m08_couplers_ARVALID,xbar_to_m07_couplers_ARVALID,xbar_to_m06_couplers_ARVALID,xbar_to_m05_couplers_ARVALID,xbar_to_m04_couplers_ARVALID,xbar_to_m03_couplers_ARVALID,xbar_to_m02_couplers_ARVALID,xbar_to_m01_couplers_ARVALID,xbar_to_m00_couplers_ARVALID}),
        .m_axi_awaddr({xbar_to_m09_couplers_AWADDR,xbar_to_m08_couplers_AWADDR,xbar_to_m07_couplers_AWADDR,xbar_to_m06_couplers_AWADDR,xbar_to_m05_couplers_AWADDR,xbar_to_m04_couplers_AWADDR,xbar_to_m03_couplers_AWADDR,xbar_to_m02_couplers_AWADDR,xbar_to_m01_couplers_AWADDR,xbar_to_m00_couplers_AWADDR}),
        .m_axi_awready({xbar_to_m09_couplers_AWREADY,xbar_to_m08_couplers_AWREADY,xbar_to_m07_couplers_AWREADY,xbar_to_m06_couplers_AWREADY,xbar_to_m05_couplers_AWREADY,xbar_to_m04_couplers_AWREADY,xbar_to_m03_couplers_AWREADY,xbar_to_m02_couplers_AWREADY,xbar_to_m01_couplers_AWREADY,xbar_to_m00_couplers_AWREADY}),
        .m_axi_awvalid({xbar_to_m09_couplers_AWVALID,xbar_to_m08_couplers_AWVALID,xbar_to_m07_couplers_AWVALID,xbar_to_m06_couplers_AWVALID,xbar_to_m05_couplers_AWVALID,xbar_to_m04_couplers_AWVALID,xbar_to_m03_couplers_AWVALID,xbar_to_m02_couplers_AWVALID,xbar_to_m01_couplers_AWVALID,xbar_to_m00_couplers_AWVALID}),
        .m_axi_bready({xbar_to_m09_couplers_BREADY,xbar_to_m08_couplers_BREADY,xbar_to_m07_couplers_BREADY,xbar_to_m06_couplers_BREADY,xbar_to_m05_couplers_BREADY,xbar_to_m04_couplers_BREADY,xbar_to_m03_couplers_BREADY,xbar_to_m02_couplers_BREADY,xbar_to_m01_couplers_BREADY,xbar_to_m00_couplers_BREADY}),
        .m_axi_bresp({xbar_to_m09_couplers_BRESP,xbar_to_m08_couplers_BRESP,xbar_to_m07_couplers_BRESP,xbar_to_m06_couplers_BRESP,xbar_to_m05_couplers_BRESP,xbar_to_m04_couplers_BRESP,xbar_to_m03_couplers_BRESP,xbar_to_m02_couplers_BRESP,xbar_to_m01_couplers_BRESP,xbar_to_m00_couplers_BRESP}),
        .m_axi_bvalid({xbar_to_m09_couplers_BVALID,xbar_to_m08_couplers_BVALID,xbar_to_m07_couplers_BVALID,xbar_to_m06_couplers_BVALID,xbar_to_m05_couplers_BVALID,xbar_to_m04_couplers_BVALID,xbar_to_m03_couplers_BVALID,xbar_to_m02_couplers_BVALID,xbar_to_m01_couplers_BVALID,xbar_to_m00_couplers_BVALID}),
        .m_axi_rdata({xbar_to_m09_couplers_RDATA,xbar_to_m08_couplers_RDATA,xbar_to_m07_couplers_RDATA,xbar_to_m06_couplers_RDATA,xbar_to_m05_couplers_RDATA,xbar_to_m04_couplers_RDATA,xbar_to_m03_couplers_RDATA,xbar_to_m02_couplers_RDATA,xbar_to_m01_couplers_RDATA,xbar_to_m00_couplers_RDATA}),
        .m_axi_rready({xbar_to_m09_couplers_RREADY,xbar_to_m08_couplers_RREADY,xbar_to_m07_couplers_RREADY,xbar_to_m06_couplers_RREADY,xbar_to_m05_couplers_RREADY,xbar_to_m04_couplers_RREADY,xbar_to_m03_couplers_RREADY,xbar_to_m02_couplers_RREADY,xbar_to_m01_couplers_RREADY,xbar_to_m00_couplers_RREADY}),
        .m_axi_rresp({xbar_to_m09_couplers_RRESP,xbar_to_m08_couplers_RRESP,xbar_to_m07_couplers_RRESP,xbar_to_m06_couplers_RRESP,xbar_to_m05_couplers_RRESP,xbar_to_m04_couplers_RRESP,xbar_to_m03_couplers_RRESP,xbar_to_m02_couplers_RRESP,xbar_to_m01_couplers_RRESP,xbar_to_m00_couplers_RRESP}),
        .m_axi_rvalid({xbar_to_m09_couplers_RVALID,xbar_to_m08_couplers_RVALID,xbar_to_m07_couplers_RVALID,xbar_to_m06_couplers_RVALID,xbar_to_m05_couplers_RVALID,xbar_to_m04_couplers_RVALID,xbar_to_m03_couplers_RVALID,xbar_to_m02_couplers_RVALID,xbar_to_m01_couplers_RVALID,xbar_to_m00_couplers_RVALID}),
        .m_axi_wdata({xbar_to_m09_couplers_WDATA,xbar_to_m08_couplers_WDATA,xbar_to_m07_couplers_WDATA,xbar_to_m06_couplers_WDATA,xbar_to_m05_couplers_WDATA,xbar_to_m04_couplers_WDATA,xbar_to_m03_couplers_WDATA,xbar_to_m02_couplers_WDATA,xbar_to_m01_couplers_WDATA,xbar_to_m00_couplers_WDATA}),
        .m_axi_wready({xbar_to_m09_couplers_WREADY,xbar_to_m08_couplers_WREADY,xbar_to_m07_couplers_WREADY,xbar_to_m06_couplers_WREADY,xbar_to_m05_couplers_WREADY,xbar_to_m04_couplers_WREADY,xbar_to_m03_couplers_WREADY,xbar_to_m02_couplers_WREADY,xbar_to_m01_couplers_WREADY,xbar_to_m00_couplers_WREADY}),
        .m_axi_wstrb({xbar_to_m08_couplers_WSTRB,NLW_xbar_m_axi_wstrb_UNCONNECTED[31:24],xbar_to_m05_couplers_WSTRB,NLW_xbar_m_axi_wstrb_UNCONNECTED[19:12],xbar_to_m02_couplers_WSTRB,NLW_xbar_m_axi_wstrb_UNCONNECTED[7:4],xbar_to_m00_couplers_WSTRB}),
        .m_axi_wvalid({xbar_to_m09_couplers_WVALID,xbar_to_m08_couplers_WVALID,xbar_to_m07_couplers_WVALID,xbar_to_m06_couplers_WVALID,xbar_to_m05_couplers_WVALID,xbar_to_m04_couplers_WVALID,xbar_to_m03_couplers_WVALID,xbar_to_m02_couplers_WVALID,xbar_to_m01_couplers_WVALID,xbar_to_m00_couplers_WVALID}),
        .s_axi_araddr(s00_couplers_to_xbar_ARADDR),
        .s_axi_arprot(s00_couplers_to_xbar_ARPROT),
        .s_axi_arready(s00_couplers_to_xbar_ARREADY),
        .s_axi_arvalid(s00_couplers_to_xbar_ARVALID),
        .s_axi_awaddr(s00_couplers_to_xbar_AWADDR),
        .s_axi_awprot(s00_couplers_to_xbar_AWPROT),
        .s_axi_awready(s00_couplers_to_xbar_AWREADY),
        .s_axi_awvalid(s00_couplers_to_xbar_AWVALID),
        .s_axi_bready(s00_couplers_to_xbar_BREADY),
        .s_axi_bresp(s00_couplers_to_xbar_BRESP),
        .s_axi_bvalid(s00_couplers_to_xbar_BVALID),
        .s_axi_rdata(s00_couplers_to_xbar_RDATA),
        .s_axi_rready(s00_couplers_to_xbar_RREADY),
        .s_axi_rresp(s00_couplers_to_xbar_RRESP),
        .s_axi_rvalid(s00_couplers_to_xbar_RVALID),
        .s_axi_wdata(s00_couplers_to_xbar_WDATA),
        .s_axi_wready(s00_couplers_to_xbar_WREADY),
        .s_axi_wstrb(s00_couplers_to_xbar_WSTRB),
        .s_axi_wvalid(s00_couplers_to_xbar_WVALID));
endmodule

module system_axi_interconnect_1_0
   (ACLK,
    ARESETN,
    M00_ACLK,
    M00_ARESETN,
    M00_AXI_araddr,
    M00_AXI_arburst,
    M00_AXI_arcache,
    M00_AXI_arlen,
    M00_AXI_arlock,
    M00_AXI_arprot,
    M00_AXI_arready,
    M00_AXI_arsize,
    M00_AXI_arvalid,
    M00_AXI_awaddr,
    M00_AXI_awburst,
    M00_AXI_awcache,
    M00_AXI_awlen,
    M00_AXI_awlock,
    M00_AXI_awprot,
    M00_AXI_awready,
    M00_AXI_awsize,
    M00_AXI_awvalid,
    M00_AXI_bready,
    M00_AXI_bresp,
    M00_AXI_bvalid,
    M00_AXI_rdata,
    M00_AXI_rlast,
    M00_AXI_rready,
    M00_AXI_rresp,
    M00_AXI_rvalid,
    M00_AXI_wdata,
    M00_AXI_wlast,
    M00_AXI_wready,
    M00_AXI_wstrb,
    M00_AXI_wvalid,
    M01_ACLK,
    M01_ARESETN,
    M01_AXI_araddr,
    M01_AXI_arburst,
    M01_AXI_arcache,
    M01_AXI_arlen,
    M01_AXI_arlock,
    M01_AXI_arprot,
    M01_AXI_arready,
    M01_AXI_arsize,
    M01_AXI_arvalid,
    M01_AXI_awaddr,
    M01_AXI_awburst,
    M01_AXI_awcache,
    M01_AXI_awlen,
    M01_AXI_awlock,
    M01_AXI_awprot,
    M01_AXI_awready,
    M01_AXI_awsize,
    M01_AXI_awvalid,
    M01_AXI_bready,
    M01_AXI_bresp,
    M01_AXI_bvalid,
    M01_AXI_rdata,
    M01_AXI_rlast,
    M01_AXI_rready,
    M01_AXI_rresp,
    M01_AXI_rvalid,
    M01_AXI_wdata,
    M01_AXI_wlast,
    M01_AXI_wready,
    M01_AXI_wstrb,
    M01_AXI_wvalid,
    M02_ACLK,
    M02_ARESETN,
    M02_AXI_araddr,
    M02_AXI_arburst,
    M02_AXI_arcache,
    M02_AXI_arlen,
    M02_AXI_arlock,
    M02_AXI_arprot,
    M02_AXI_arready,
    M02_AXI_arsize,
    M02_AXI_arvalid,
    M02_AXI_awaddr,
    M02_AXI_awburst,
    M02_AXI_awcache,
    M02_AXI_awlen,
    M02_AXI_awlock,
    M02_AXI_awprot,
    M02_AXI_awready,
    M02_AXI_awsize,
    M02_AXI_awvalid,
    M02_AXI_bready,
    M02_AXI_bresp,
    M02_AXI_bvalid,
    M02_AXI_rdata,
    M02_AXI_rlast,
    M02_AXI_rready,
    M02_AXI_rresp,
    M02_AXI_rvalid,
    M02_AXI_wdata,
    M02_AXI_wlast,
    M02_AXI_wready,
    M02_AXI_wstrb,
    M02_AXI_wvalid,
    S00_ACLK,
    S00_ARESETN,
    S00_AXI_araddr,
    S00_AXI_arburst,
    S00_AXI_arcache,
    S00_AXI_arid,
    S00_AXI_arlen,
    S00_AXI_arlock,
    S00_AXI_arprot,
    S00_AXI_arqos,
    S00_AXI_arready,
    S00_AXI_arsize,
    S00_AXI_arvalid,
    S00_AXI_awaddr,
    S00_AXI_awburst,
    S00_AXI_awcache,
    S00_AXI_awid,
    S00_AXI_awlen,
    S00_AXI_awlock,
    S00_AXI_awprot,
    S00_AXI_awqos,
    S00_AXI_awready,
    S00_AXI_awsize,
    S00_AXI_awvalid,
    S00_AXI_bid,
    S00_AXI_bready,
    S00_AXI_bresp,
    S00_AXI_bvalid,
    S00_AXI_rdata,
    S00_AXI_rid,
    S00_AXI_rlast,
    S00_AXI_rready,
    S00_AXI_rresp,
    S00_AXI_rvalid,
    S00_AXI_wdata,
    S00_AXI_wid,
    S00_AXI_wlast,
    S00_AXI_wready,
    S00_AXI_wstrb,
    S00_AXI_wvalid);
  input ACLK;
  input ARESETN;
  input M00_ACLK;
  input M00_ARESETN;
  output [31:0]M00_AXI_araddr;
  output [1:0]M00_AXI_arburst;
  output [3:0]M00_AXI_arcache;
  output [7:0]M00_AXI_arlen;
  output [0:0]M00_AXI_arlock;
  output [2:0]M00_AXI_arprot;
  input [0:0]M00_AXI_arready;
  output [2:0]M00_AXI_arsize;
  output [0:0]M00_AXI_arvalid;
  output [31:0]M00_AXI_awaddr;
  output [1:0]M00_AXI_awburst;
  output [3:0]M00_AXI_awcache;
  output [7:0]M00_AXI_awlen;
  output [0:0]M00_AXI_awlock;
  output [2:0]M00_AXI_awprot;
  input [0:0]M00_AXI_awready;
  output [2:0]M00_AXI_awsize;
  output [0:0]M00_AXI_awvalid;
  output [0:0]M00_AXI_bready;
  input [1:0]M00_AXI_bresp;
  input [0:0]M00_AXI_bvalid;
  input [127:0]M00_AXI_rdata;
  input [0:0]M00_AXI_rlast;
  output [0:0]M00_AXI_rready;
  input [1:0]M00_AXI_rresp;
  input [0:0]M00_AXI_rvalid;
  output [127:0]M00_AXI_wdata;
  output [0:0]M00_AXI_wlast;
  input [0:0]M00_AXI_wready;
  output [15:0]M00_AXI_wstrb;
  output [0:0]M00_AXI_wvalid;
  input M01_ACLK;
  input M01_ARESETN;
  output [14:0]M01_AXI_araddr;
  output [1:0]M01_AXI_arburst;
  output [3:0]M01_AXI_arcache;
  output [7:0]M01_AXI_arlen;
  output [0:0]M01_AXI_arlock;
  output [2:0]M01_AXI_arprot;
  input M01_AXI_arready;
  output [2:0]M01_AXI_arsize;
  output M01_AXI_arvalid;
  output [14:0]M01_AXI_awaddr;
  output [1:0]M01_AXI_awburst;
  output [3:0]M01_AXI_awcache;
  output [7:0]M01_AXI_awlen;
  output [0:0]M01_AXI_awlock;
  output [2:0]M01_AXI_awprot;
  input M01_AXI_awready;
  output [2:0]M01_AXI_awsize;
  output M01_AXI_awvalid;
  output M01_AXI_bready;
  input [1:0]M01_AXI_bresp;
  input M01_AXI_bvalid;
  input [31:0]M01_AXI_rdata;
  input M01_AXI_rlast;
  output M01_AXI_rready;
  input [1:0]M01_AXI_rresp;
  input M01_AXI_rvalid;
  output [31:0]M01_AXI_wdata;
  output M01_AXI_wlast;
  input M01_AXI_wready;
  output [3:0]M01_AXI_wstrb;
  output M01_AXI_wvalid;
  input M02_ACLK;
  input M02_ARESETN;
  output [14:0]M02_AXI_araddr;
  output [1:0]M02_AXI_arburst;
  output [3:0]M02_AXI_arcache;
  output [7:0]M02_AXI_arlen;
  output [0:0]M02_AXI_arlock;
  output [2:0]M02_AXI_arprot;
  input M02_AXI_arready;
  output [2:0]M02_AXI_arsize;
  output M02_AXI_arvalid;
  output [14:0]M02_AXI_awaddr;
  output [1:0]M02_AXI_awburst;
  output [3:0]M02_AXI_awcache;
  output [7:0]M02_AXI_awlen;
  output [0:0]M02_AXI_awlock;
  output [2:0]M02_AXI_awprot;
  input M02_AXI_awready;
  output [2:0]M02_AXI_awsize;
  output M02_AXI_awvalid;
  output M02_AXI_bready;
  input [1:0]M02_AXI_bresp;
  input M02_AXI_bvalid;
  input [31:0]M02_AXI_rdata;
  input M02_AXI_rlast;
  output M02_AXI_rready;
  input [1:0]M02_AXI_rresp;
  input M02_AXI_rvalid;
  output [31:0]M02_AXI_wdata;
  output M02_AXI_wlast;
  input M02_AXI_wready;
  output [3:0]M02_AXI_wstrb;
  output M02_AXI_wvalid;
  input S00_ACLK;
  input S00_ARESETN;
  input [31:0]S00_AXI_araddr;
  input [1:0]S00_AXI_arburst;
  input [3:0]S00_AXI_arcache;
  input [11:0]S00_AXI_arid;
  input [3:0]S00_AXI_arlen;
  input [1:0]S00_AXI_arlock;
  input [2:0]S00_AXI_arprot;
  input [3:0]S00_AXI_arqos;
  output S00_AXI_arready;
  input [2:0]S00_AXI_arsize;
  input S00_AXI_arvalid;
  input [31:0]S00_AXI_awaddr;
  input [1:0]S00_AXI_awburst;
  input [3:0]S00_AXI_awcache;
  input [11:0]S00_AXI_awid;
  input [3:0]S00_AXI_awlen;
  input [1:0]S00_AXI_awlock;
  input [2:0]S00_AXI_awprot;
  input [3:0]S00_AXI_awqos;
  output S00_AXI_awready;
  input [2:0]S00_AXI_awsize;
  input S00_AXI_awvalid;
  output [11:0]S00_AXI_bid;
  input S00_AXI_bready;
  output [1:0]S00_AXI_bresp;
  output S00_AXI_bvalid;
  output [31:0]S00_AXI_rdata;
  output [11:0]S00_AXI_rid;
  output S00_AXI_rlast;
  input S00_AXI_rready;
  output [1:0]S00_AXI_rresp;
  output S00_AXI_rvalid;
  input [31:0]S00_AXI_wdata;
  input [11:0]S00_AXI_wid;
  input S00_AXI_wlast;
  output S00_AXI_wready;
  input [3:0]S00_AXI_wstrb;
  input S00_AXI_wvalid;

  wire M00_ACLK_1;
  wire M00_ARESETN_1;
  wire M01_ACLK_1;
  wire M01_ARESETN_1;
  wire M02_ACLK_1;
  wire M02_ARESETN_1;
  wire S00_ACLK_1;
  wire S00_ARESETN_1;
  wire axi_interconnect_1_ACLK_net;
  wire axi_interconnect_1_ARESETN_net;
  wire [31:0]axi_interconnect_1_to_s00_couplers_ARADDR;
  wire [1:0]axi_interconnect_1_to_s00_couplers_ARBURST;
  wire [3:0]axi_interconnect_1_to_s00_couplers_ARCACHE;
  wire [11:0]axi_interconnect_1_to_s00_couplers_ARID;
  wire [3:0]axi_interconnect_1_to_s00_couplers_ARLEN;
  wire [1:0]axi_interconnect_1_to_s00_couplers_ARLOCK;
  wire [2:0]axi_interconnect_1_to_s00_couplers_ARPROT;
  wire [3:0]axi_interconnect_1_to_s00_couplers_ARQOS;
  wire axi_interconnect_1_to_s00_couplers_ARREADY;
  wire [2:0]axi_interconnect_1_to_s00_couplers_ARSIZE;
  wire axi_interconnect_1_to_s00_couplers_ARVALID;
  wire [31:0]axi_interconnect_1_to_s00_couplers_AWADDR;
  wire [1:0]axi_interconnect_1_to_s00_couplers_AWBURST;
  wire [3:0]axi_interconnect_1_to_s00_couplers_AWCACHE;
  wire [11:0]axi_interconnect_1_to_s00_couplers_AWID;
  wire [3:0]axi_interconnect_1_to_s00_couplers_AWLEN;
  wire [1:0]axi_interconnect_1_to_s00_couplers_AWLOCK;
  wire [2:0]axi_interconnect_1_to_s00_couplers_AWPROT;
  wire [3:0]axi_interconnect_1_to_s00_couplers_AWQOS;
  wire axi_interconnect_1_to_s00_couplers_AWREADY;
  wire [2:0]axi_interconnect_1_to_s00_couplers_AWSIZE;
  wire axi_interconnect_1_to_s00_couplers_AWVALID;
  wire [11:0]axi_interconnect_1_to_s00_couplers_BID;
  wire axi_interconnect_1_to_s00_couplers_BREADY;
  wire [1:0]axi_interconnect_1_to_s00_couplers_BRESP;
  wire axi_interconnect_1_to_s00_couplers_BVALID;
  wire [31:0]axi_interconnect_1_to_s00_couplers_RDATA;
  wire [11:0]axi_interconnect_1_to_s00_couplers_RID;
  wire axi_interconnect_1_to_s00_couplers_RLAST;
  wire axi_interconnect_1_to_s00_couplers_RREADY;
  wire [1:0]axi_interconnect_1_to_s00_couplers_RRESP;
  wire axi_interconnect_1_to_s00_couplers_RVALID;
  wire [31:0]axi_interconnect_1_to_s00_couplers_WDATA;
  wire [11:0]axi_interconnect_1_to_s00_couplers_WID;
  wire axi_interconnect_1_to_s00_couplers_WLAST;
  wire axi_interconnect_1_to_s00_couplers_WREADY;
  wire [3:0]axi_interconnect_1_to_s00_couplers_WSTRB;
  wire axi_interconnect_1_to_s00_couplers_WVALID;
  wire [31:0]m00_couplers_to_axi_interconnect_1_ARADDR;
  wire [1:0]m00_couplers_to_axi_interconnect_1_ARBURST;
  wire [3:0]m00_couplers_to_axi_interconnect_1_ARCACHE;
  wire [7:0]m00_couplers_to_axi_interconnect_1_ARLEN;
  wire [0:0]m00_couplers_to_axi_interconnect_1_ARLOCK;
  wire [2:0]m00_couplers_to_axi_interconnect_1_ARPROT;
  wire [0:0]m00_couplers_to_axi_interconnect_1_ARREADY;
  wire [2:0]m00_couplers_to_axi_interconnect_1_ARSIZE;
  wire [0:0]m00_couplers_to_axi_interconnect_1_ARVALID;
  wire [31:0]m00_couplers_to_axi_interconnect_1_AWADDR;
  wire [1:0]m00_couplers_to_axi_interconnect_1_AWBURST;
  wire [3:0]m00_couplers_to_axi_interconnect_1_AWCACHE;
  wire [7:0]m00_couplers_to_axi_interconnect_1_AWLEN;
  wire [0:0]m00_couplers_to_axi_interconnect_1_AWLOCK;
  wire [2:0]m00_couplers_to_axi_interconnect_1_AWPROT;
  wire [0:0]m00_couplers_to_axi_interconnect_1_AWREADY;
  wire [2:0]m00_couplers_to_axi_interconnect_1_AWSIZE;
  wire [0:0]m00_couplers_to_axi_interconnect_1_AWVALID;
  wire [0:0]m00_couplers_to_axi_interconnect_1_BREADY;
  wire [1:0]m00_couplers_to_axi_interconnect_1_BRESP;
  wire [0:0]m00_couplers_to_axi_interconnect_1_BVALID;
  wire [127:0]m00_couplers_to_axi_interconnect_1_RDATA;
  wire [0:0]m00_couplers_to_axi_interconnect_1_RLAST;
  wire [0:0]m00_couplers_to_axi_interconnect_1_RREADY;
  wire [1:0]m00_couplers_to_axi_interconnect_1_RRESP;
  wire [0:0]m00_couplers_to_axi_interconnect_1_RVALID;
  wire [127:0]m00_couplers_to_axi_interconnect_1_WDATA;
  wire [0:0]m00_couplers_to_axi_interconnect_1_WLAST;
  wire [0:0]m00_couplers_to_axi_interconnect_1_WREADY;
  wire [15:0]m00_couplers_to_axi_interconnect_1_WSTRB;
  wire [0:0]m00_couplers_to_axi_interconnect_1_WVALID;
  wire [14:0]m01_couplers_to_axi_interconnect_1_ARADDR;
  wire [1:0]m01_couplers_to_axi_interconnect_1_ARBURST;
  wire [3:0]m01_couplers_to_axi_interconnect_1_ARCACHE;
  wire [7:0]m01_couplers_to_axi_interconnect_1_ARLEN;
  wire [0:0]m01_couplers_to_axi_interconnect_1_ARLOCK;
  wire [2:0]m01_couplers_to_axi_interconnect_1_ARPROT;
  wire m01_couplers_to_axi_interconnect_1_ARREADY;
  wire [2:0]m01_couplers_to_axi_interconnect_1_ARSIZE;
  wire m01_couplers_to_axi_interconnect_1_ARVALID;
  wire [14:0]m01_couplers_to_axi_interconnect_1_AWADDR;
  wire [1:0]m01_couplers_to_axi_interconnect_1_AWBURST;
  wire [3:0]m01_couplers_to_axi_interconnect_1_AWCACHE;
  wire [7:0]m01_couplers_to_axi_interconnect_1_AWLEN;
  wire [0:0]m01_couplers_to_axi_interconnect_1_AWLOCK;
  wire [2:0]m01_couplers_to_axi_interconnect_1_AWPROT;
  wire m01_couplers_to_axi_interconnect_1_AWREADY;
  wire [2:0]m01_couplers_to_axi_interconnect_1_AWSIZE;
  wire m01_couplers_to_axi_interconnect_1_AWVALID;
  wire m01_couplers_to_axi_interconnect_1_BREADY;
  wire [1:0]m01_couplers_to_axi_interconnect_1_BRESP;
  wire m01_couplers_to_axi_interconnect_1_BVALID;
  wire [31:0]m01_couplers_to_axi_interconnect_1_RDATA;
  wire m01_couplers_to_axi_interconnect_1_RLAST;
  wire m01_couplers_to_axi_interconnect_1_RREADY;
  wire [1:0]m01_couplers_to_axi_interconnect_1_RRESP;
  wire m01_couplers_to_axi_interconnect_1_RVALID;
  wire [31:0]m01_couplers_to_axi_interconnect_1_WDATA;
  wire m01_couplers_to_axi_interconnect_1_WLAST;
  wire m01_couplers_to_axi_interconnect_1_WREADY;
  wire [3:0]m01_couplers_to_axi_interconnect_1_WSTRB;
  wire m01_couplers_to_axi_interconnect_1_WVALID;
  wire [14:0]m02_couplers_to_axi_interconnect_1_ARADDR;
  wire [1:0]m02_couplers_to_axi_interconnect_1_ARBURST;
  wire [3:0]m02_couplers_to_axi_interconnect_1_ARCACHE;
  wire [7:0]m02_couplers_to_axi_interconnect_1_ARLEN;
  wire [0:0]m02_couplers_to_axi_interconnect_1_ARLOCK;
  wire [2:0]m02_couplers_to_axi_interconnect_1_ARPROT;
  wire m02_couplers_to_axi_interconnect_1_ARREADY;
  wire [2:0]m02_couplers_to_axi_interconnect_1_ARSIZE;
  wire m02_couplers_to_axi_interconnect_1_ARVALID;
  wire [14:0]m02_couplers_to_axi_interconnect_1_AWADDR;
  wire [1:0]m02_couplers_to_axi_interconnect_1_AWBURST;
  wire [3:0]m02_couplers_to_axi_interconnect_1_AWCACHE;
  wire [7:0]m02_couplers_to_axi_interconnect_1_AWLEN;
  wire [0:0]m02_couplers_to_axi_interconnect_1_AWLOCK;
  wire [2:0]m02_couplers_to_axi_interconnect_1_AWPROT;
  wire m02_couplers_to_axi_interconnect_1_AWREADY;
  wire [2:0]m02_couplers_to_axi_interconnect_1_AWSIZE;
  wire m02_couplers_to_axi_interconnect_1_AWVALID;
  wire m02_couplers_to_axi_interconnect_1_BREADY;
  wire [1:0]m02_couplers_to_axi_interconnect_1_BRESP;
  wire m02_couplers_to_axi_interconnect_1_BVALID;
  wire [31:0]m02_couplers_to_axi_interconnect_1_RDATA;
  wire m02_couplers_to_axi_interconnect_1_RLAST;
  wire m02_couplers_to_axi_interconnect_1_RREADY;
  wire [1:0]m02_couplers_to_axi_interconnect_1_RRESP;
  wire m02_couplers_to_axi_interconnect_1_RVALID;
  wire [31:0]m02_couplers_to_axi_interconnect_1_WDATA;
  wire m02_couplers_to_axi_interconnect_1_WLAST;
  wire m02_couplers_to_axi_interconnect_1_WREADY;
  wire [3:0]m02_couplers_to_axi_interconnect_1_WSTRB;
  wire m02_couplers_to_axi_interconnect_1_WVALID;
  wire [31:0]s00_couplers_to_xbar_ARADDR;
  wire [1:0]s00_couplers_to_xbar_ARBURST;
  wire [3:0]s00_couplers_to_xbar_ARCACHE;
  wire [7:0]s00_couplers_to_xbar_ARLEN;
  wire [0:0]s00_couplers_to_xbar_ARLOCK;
  wire [2:0]s00_couplers_to_xbar_ARPROT;
  wire [3:0]s00_couplers_to_xbar_ARQOS;
  wire [0:0]s00_couplers_to_xbar_ARREADY;
  wire [2:0]s00_couplers_to_xbar_ARSIZE;
  wire s00_couplers_to_xbar_ARVALID;
  wire [31:0]s00_couplers_to_xbar_AWADDR;
  wire [1:0]s00_couplers_to_xbar_AWBURST;
  wire [3:0]s00_couplers_to_xbar_AWCACHE;
  wire [7:0]s00_couplers_to_xbar_AWLEN;
  wire [0:0]s00_couplers_to_xbar_AWLOCK;
  wire [2:0]s00_couplers_to_xbar_AWPROT;
  wire [3:0]s00_couplers_to_xbar_AWQOS;
  wire [0:0]s00_couplers_to_xbar_AWREADY;
  wire [2:0]s00_couplers_to_xbar_AWSIZE;
  wire s00_couplers_to_xbar_AWVALID;
  wire s00_couplers_to_xbar_BREADY;
  wire [1:0]s00_couplers_to_xbar_BRESP;
  wire [0:0]s00_couplers_to_xbar_BVALID;
  wire [127:0]s00_couplers_to_xbar_RDATA;
  wire [0:0]s00_couplers_to_xbar_RLAST;
  wire s00_couplers_to_xbar_RREADY;
  wire [1:0]s00_couplers_to_xbar_RRESP;
  wire [0:0]s00_couplers_to_xbar_RVALID;
  wire [127:0]s00_couplers_to_xbar_WDATA;
  wire s00_couplers_to_xbar_WLAST;
  wire [0:0]s00_couplers_to_xbar_WREADY;
  wire [15:0]s00_couplers_to_xbar_WSTRB;
  wire s00_couplers_to_xbar_WVALID;
  wire [31:0]xbar_to_m00_couplers_ARADDR;
  wire [1:0]xbar_to_m00_couplers_ARBURST;
  wire [3:0]xbar_to_m00_couplers_ARCACHE;
  wire [7:0]xbar_to_m00_couplers_ARLEN;
  wire [0:0]xbar_to_m00_couplers_ARLOCK;
  wire [2:0]xbar_to_m00_couplers_ARPROT;
  wire [0:0]xbar_to_m00_couplers_ARREADY;
  wire [2:0]xbar_to_m00_couplers_ARSIZE;
  wire [0:0]xbar_to_m00_couplers_ARVALID;
  wire [31:0]xbar_to_m00_couplers_AWADDR;
  wire [1:0]xbar_to_m00_couplers_AWBURST;
  wire [3:0]xbar_to_m00_couplers_AWCACHE;
  wire [7:0]xbar_to_m00_couplers_AWLEN;
  wire [0:0]xbar_to_m00_couplers_AWLOCK;
  wire [2:0]xbar_to_m00_couplers_AWPROT;
  wire [0:0]xbar_to_m00_couplers_AWREADY;
  wire [2:0]xbar_to_m00_couplers_AWSIZE;
  wire [0:0]xbar_to_m00_couplers_AWVALID;
  wire [0:0]xbar_to_m00_couplers_BREADY;
  wire [1:0]xbar_to_m00_couplers_BRESP;
  wire [0:0]xbar_to_m00_couplers_BVALID;
  wire [127:0]xbar_to_m00_couplers_RDATA;
  wire [0:0]xbar_to_m00_couplers_RLAST;
  wire [0:0]xbar_to_m00_couplers_RREADY;
  wire [1:0]xbar_to_m00_couplers_RRESP;
  wire [0:0]xbar_to_m00_couplers_RVALID;
  wire [127:0]xbar_to_m00_couplers_WDATA;
  wire [0:0]xbar_to_m00_couplers_WLAST;
  wire [0:0]xbar_to_m00_couplers_WREADY;
  wire [15:0]xbar_to_m00_couplers_WSTRB;
  wire [0:0]xbar_to_m00_couplers_WVALID;
  wire [63:32]xbar_to_m01_couplers_ARADDR;
  wire [3:2]xbar_to_m01_couplers_ARBURST;
  wire [7:4]xbar_to_m01_couplers_ARCACHE;
  wire [15:8]xbar_to_m01_couplers_ARLEN;
  wire [1:1]xbar_to_m01_couplers_ARLOCK;
  wire [5:3]xbar_to_m01_couplers_ARPROT;
  wire [7:4]xbar_to_m01_couplers_ARQOS;
  wire xbar_to_m01_couplers_ARREADY;
  wire [7:4]xbar_to_m01_couplers_ARREGION;
  wire [5:3]xbar_to_m01_couplers_ARSIZE;
  wire [1:1]xbar_to_m01_couplers_ARVALID;
  wire [63:32]xbar_to_m01_couplers_AWADDR;
  wire [3:2]xbar_to_m01_couplers_AWBURST;
  wire [7:4]xbar_to_m01_couplers_AWCACHE;
  wire [15:8]xbar_to_m01_couplers_AWLEN;
  wire [1:1]xbar_to_m01_couplers_AWLOCK;
  wire [5:3]xbar_to_m01_couplers_AWPROT;
  wire [7:4]xbar_to_m01_couplers_AWQOS;
  wire xbar_to_m01_couplers_AWREADY;
  wire [7:4]xbar_to_m01_couplers_AWREGION;
  wire [5:3]xbar_to_m01_couplers_AWSIZE;
  wire [1:1]xbar_to_m01_couplers_AWVALID;
  wire [1:1]xbar_to_m01_couplers_BREADY;
  wire [1:0]xbar_to_m01_couplers_BRESP;
  wire xbar_to_m01_couplers_BVALID;
  wire [127:0]xbar_to_m01_couplers_RDATA;
  wire xbar_to_m01_couplers_RLAST;
  wire [1:1]xbar_to_m01_couplers_RREADY;
  wire [1:0]xbar_to_m01_couplers_RRESP;
  wire xbar_to_m01_couplers_RVALID;
  wire [255:128]xbar_to_m01_couplers_WDATA;
  wire [1:1]xbar_to_m01_couplers_WLAST;
  wire xbar_to_m01_couplers_WREADY;
  wire [31:16]xbar_to_m01_couplers_WSTRB;
  wire [1:1]xbar_to_m01_couplers_WVALID;
  wire [95:64]xbar_to_m02_couplers_ARADDR;
  wire [5:4]xbar_to_m02_couplers_ARBURST;
  wire [11:8]xbar_to_m02_couplers_ARCACHE;
  wire [23:16]xbar_to_m02_couplers_ARLEN;
  wire [2:2]xbar_to_m02_couplers_ARLOCK;
  wire [8:6]xbar_to_m02_couplers_ARPROT;
  wire [11:8]xbar_to_m02_couplers_ARQOS;
  wire xbar_to_m02_couplers_ARREADY;
  wire [11:8]xbar_to_m02_couplers_ARREGION;
  wire [8:6]xbar_to_m02_couplers_ARSIZE;
  wire [2:2]xbar_to_m02_couplers_ARVALID;
  wire [95:64]xbar_to_m02_couplers_AWADDR;
  wire [5:4]xbar_to_m02_couplers_AWBURST;
  wire [11:8]xbar_to_m02_couplers_AWCACHE;
  wire [23:16]xbar_to_m02_couplers_AWLEN;
  wire [2:2]xbar_to_m02_couplers_AWLOCK;
  wire [8:6]xbar_to_m02_couplers_AWPROT;
  wire [11:8]xbar_to_m02_couplers_AWQOS;
  wire xbar_to_m02_couplers_AWREADY;
  wire [11:8]xbar_to_m02_couplers_AWREGION;
  wire [8:6]xbar_to_m02_couplers_AWSIZE;
  wire [2:2]xbar_to_m02_couplers_AWVALID;
  wire [2:2]xbar_to_m02_couplers_BREADY;
  wire [1:0]xbar_to_m02_couplers_BRESP;
  wire xbar_to_m02_couplers_BVALID;
  wire [127:0]xbar_to_m02_couplers_RDATA;
  wire xbar_to_m02_couplers_RLAST;
  wire [2:2]xbar_to_m02_couplers_RREADY;
  wire [1:0]xbar_to_m02_couplers_RRESP;
  wire xbar_to_m02_couplers_RVALID;
  wire [383:256]xbar_to_m02_couplers_WDATA;
  wire [2:2]xbar_to_m02_couplers_WLAST;
  wire xbar_to_m02_couplers_WREADY;
  wire [47:32]xbar_to_m02_couplers_WSTRB;
  wire [2:2]xbar_to_m02_couplers_WVALID;
  wire [11:0]NLW_xbar_m_axi_arqos_UNCONNECTED;
  wire [11:0]NLW_xbar_m_axi_arregion_UNCONNECTED;
  wire [11:0]NLW_xbar_m_axi_awqos_UNCONNECTED;
  wire [11:0]NLW_xbar_m_axi_awregion_UNCONNECTED;

  assign M00_ACLK_1 = M00_ACLK;
  assign M00_ARESETN_1 = M00_ARESETN;
  assign M00_AXI_araddr[31:0] = m00_couplers_to_axi_interconnect_1_ARADDR;
  assign M00_AXI_arburst[1:0] = m00_couplers_to_axi_interconnect_1_ARBURST;
  assign M00_AXI_arcache[3:0] = m00_couplers_to_axi_interconnect_1_ARCACHE;
  assign M00_AXI_arlen[7:0] = m00_couplers_to_axi_interconnect_1_ARLEN;
  assign M00_AXI_arlock[0] = m00_couplers_to_axi_interconnect_1_ARLOCK;
  assign M00_AXI_arprot[2:0] = m00_couplers_to_axi_interconnect_1_ARPROT;
  assign M00_AXI_arsize[2:0] = m00_couplers_to_axi_interconnect_1_ARSIZE;
  assign M00_AXI_arvalid[0] = m00_couplers_to_axi_interconnect_1_ARVALID;
  assign M00_AXI_awaddr[31:0] = m00_couplers_to_axi_interconnect_1_AWADDR;
  assign M00_AXI_awburst[1:0] = m00_couplers_to_axi_interconnect_1_AWBURST;
  assign M00_AXI_awcache[3:0] = m00_couplers_to_axi_interconnect_1_AWCACHE;
  assign M00_AXI_awlen[7:0] = m00_couplers_to_axi_interconnect_1_AWLEN;
  assign M00_AXI_awlock[0] = m00_couplers_to_axi_interconnect_1_AWLOCK;
  assign M00_AXI_awprot[2:0] = m00_couplers_to_axi_interconnect_1_AWPROT;
  assign M00_AXI_awsize[2:0] = m00_couplers_to_axi_interconnect_1_AWSIZE;
  assign M00_AXI_awvalid[0] = m00_couplers_to_axi_interconnect_1_AWVALID;
  assign M00_AXI_bready[0] = m00_couplers_to_axi_interconnect_1_BREADY;
  assign M00_AXI_rready[0] = m00_couplers_to_axi_interconnect_1_RREADY;
  assign M00_AXI_wdata[127:0] = m00_couplers_to_axi_interconnect_1_WDATA;
  assign M00_AXI_wlast[0] = m00_couplers_to_axi_interconnect_1_WLAST;
  assign M00_AXI_wstrb[15:0] = m00_couplers_to_axi_interconnect_1_WSTRB;
  assign M00_AXI_wvalid[0] = m00_couplers_to_axi_interconnect_1_WVALID;
  assign M01_ACLK_1 = M01_ACLK;
  assign M01_ARESETN_1 = M01_ARESETN;
  assign M01_AXI_araddr[14:0] = m01_couplers_to_axi_interconnect_1_ARADDR;
  assign M01_AXI_arburst[1:0] = m01_couplers_to_axi_interconnect_1_ARBURST;
  assign M01_AXI_arcache[3:0] = m01_couplers_to_axi_interconnect_1_ARCACHE;
  assign M01_AXI_arlen[7:0] = m01_couplers_to_axi_interconnect_1_ARLEN;
  assign M01_AXI_arlock[0] = m01_couplers_to_axi_interconnect_1_ARLOCK;
  assign M01_AXI_arprot[2:0] = m01_couplers_to_axi_interconnect_1_ARPROT;
  assign M01_AXI_arsize[2:0] = m01_couplers_to_axi_interconnect_1_ARSIZE;
  assign M01_AXI_arvalid = m01_couplers_to_axi_interconnect_1_ARVALID;
  assign M01_AXI_awaddr[14:0] = m01_couplers_to_axi_interconnect_1_AWADDR;
  assign M01_AXI_awburst[1:0] = m01_couplers_to_axi_interconnect_1_AWBURST;
  assign M01_AXI_awcache[3:0] = m01_couplers_to_axi_interconnect_1_AWCACHE;
  assign M01_AXI_awlen[7:0] = m01_couplers_to_axi_interconnect_1_AWLEN;
  assign M01_AXI_awlock[0] = m01_couplers_to_axi_interconnect_1_AWLOCK;
  assign M01_AXI_awprot[2:0] = m01_couplers_to_axi_interconnect_1_AWPROT;
  assign M01_AXI_awsize[2:0] = m01_couplers_to_axi_interconnect_1_AWSIZE;
  assign M01_AXI_awvalid = m01_couplers_to_axi_interconnect_1_AWVALID;
  assign M01_AXI_bready = m01_couplers_to_axi_interconnect_1_BREADY;
  assign M01_AXI_rready = m01_couplers_to_axi_interconnect_1_RREADY;
  assign M01_AXI_wdata[31:0] = m01_couplers_to_axi_interconnect_1_WDATA;
  assign M01_AXI_wlast = m01_couplers_to_axi_interconnect_1_WLAST;
  assign M01_AXI_wstrb[3:0] = m01_couplers_to_axi_interconnect_1_WSTRB;
  assign M01_AXI_wvalid = m01_couplers_to_axi_interconnect_1_WVALID;
  assign M02_ACLK_1 = M02_ACLK;
  assign M02_ARESETN_1 = M02_ARESETN;
  assign M02_AXI_araddr[14:0] = m02_couplers_to_axi_interconnect_1_ARADDR;
  assign M02_AXI_arburst[1:0] = m02_couplers_to_axi_interconnect_1_ARBURST;
  assign M02_AXI_arcache[3:0] = m02_couplers_to_axi_interconnect_1_ARCACHE;
  assign M02_AXI_arlen[7:0] = m02_couplers_to_axi_interconnect_1_ARLEN;
  assign M02_AXI_arlock[0] = m02_couplers_to_axi_interconnect_1_ARLOCK;
  assign M02_AXI_arprot[2:0] = m02_couplers_to_axi_interconnect_1_ARPROT;
  assign M02_AXI_arsize[2:0] = m02_couplers_to_axi_interconnect_1_ARSIZE;
  assign M02_AXI_arvalid = m02_couplers_to_axi_interconnect_1_ARVALID;
  assign M02_AXI_awaddr[14:0] = m02_couplers_to_axi_interconnect_1_AWADDR;
  assign M02_AXI_awburst[1:0] = m02_couplers_to_axi_interconnect_1_AWBURST;
  assign M02_AXI_awcache[3:0] = m02_couplers_to_axi_interconnect_1_AWCACHE;
  assign M02_AXI_awlen[7:0] = m02_couplers_to_axi_interconnect_1_AWLEN;
  assign M02_AXI_awlock[0] = m02_couplers_to_axi_interconnect_1_AWLOCK;
  assign M02_AXI_awprot[2:0] = m02_couplers_to_axi_interconnect_1_AWPROT;
  assign M02_AXI_awsize[2:0] = m02_couplers_to_axi_interconnect_1_AWSIZE;
  assign M02_AXI_awvalid = m02_couplers_to_axi_interconnect_1_AWVALID;
  assign M02_AXI_bready = m02_couplers_to_axi_interconnect_1_BREADY;
  assign M02_AXI_rready = m02_couplers_to_axi_interconnect_1_RREADY;
  assign M02_AXI_wdata[31:0] = m02_couplers_to_axi_interconnect_1_WDATA;
  assign M02_AXI_wlast = m02_couplers_to_axi_interconnect_1_WLAST;
  assign M02_AXI_wstrb[3:0] = m02_couplers_to_axi_interconnect_1_WSTRB;
  assign M02_AXI_wvalid = m02_couplers_to_axi_interconnect_1_WVALID;
  assign S00_ACLK_1 = S00_ACLK;
  assign S00_ARESETN_1 = S00_ARESETN;
  assign S00_AXI_arready = axi_interconnect_1_to_s00_couplers_ARREADY;
  assign S00_AXI_awready = axi_interconnect_1_to_s00_couplers_AWREADY;
  assign S00_AXI_bid[11:0] = axi_interconnect_1_to_s00_couplers_BID;
  assign S00_AXI_bresp[1:0] = axi_interconnect_1_to_s00_couplers_BRESP;
  assign S00_AXI_bvalid = axi_interconnect_1_to_s00_couplers_BVALID;
  assign S00_AXI_rdata[31:0] = axi_interconnect_1_to_s00_couplers_RDATA;
  assign S00_AXI_rid[11:0] = axi_interconnect_1_to_s00_couplers_RID;
  assign S00_AXI_rlast = axi_interconnect_1_to_s00_couplers_RLAST;
  assign S00_AXI_rresp[1:0] = axi_interconnect_1_to_s00_couplers_RRESP;
  assign S00_AXI_rvalid = axi_interconnect_1_to_s00_couplers_RVALID;
  assign S00_AXI_wready = axi_interconnect_1_to_s00_couplers_WREADY;
  assign axi_interconnect_1_ACLK_net = ACLK;
  assign axi_interconnect_1_ARESETN_net = ARESETN;
  assign axi_interconnect_1_to_s00_couplers_ARADDR = S00_AXI_araddr[31:0];
  assign axi_interconnect_1_to_s00_couplers_ARBURST = S00_AXI_arburst[1:0];
  assign axi_interconnect_1_to_s00_couplers_ARCACHE = S00_AXI_arcache[3:0];
  assign axi_interconnect_1_to_s00_couplers_ARID = S00_AXI_arid[11:0];
  assign axi_interconnect_1_to_s00_couplers_ARLEN = S00_AXI_arlen[3:0];
  assign axi_interconnect_1_to_s00_couplers_ARLOCK = S00_AXI_arlock[1:0];
  assign axi_interconnect_1_to_s00_couplers_ARPROT = S00_AXI_arprot[2:0];
  assign axi_interconnect_1_to_s00_couplers_ARQOS = S00_AXI_arqos[3:0];
  assign axi_interconnect_1_to_s00_couplers_ARSIZE = S00_AXI_arsize[2:0];
  assign axi_interconnect_1_to_s00_couplers_ARVALID = S00_AXI_arvalid;
  assign axi_interconnect_1_to_s00_couplers_AWADDR = S00_AXI_awaddr[31:0];
  assign axi_interconnect_1_to_s00_couplers_AWBURST = S00_AXI_awburst[1:0];
  assign axi_interconnect_1_to_s00_couplers_AWCACHE = S00_AXI_awcache[3:0];
  assign axi_interconnect_1_to_s00_couplers_AWID = S00_AXI_awid[11:0];
  assign axi_interconnect_1_to_s00_couplers_AWLEN = S00_AXI_awlen[3:0];
  assign axi_interconnect_1_to_s00_couplers_AWLOCK = S00_AXI_awlock[1:0];
  assign axi_interconnect_1_to_s00_couplers_AWPROT = S00_AXI_awprot[2:0];
  assign axi_interconnect_1_to_s00_couplers_AWQOS = S00_AXI_awqos[3:0];
  assign axi_interconnect_1_to_s00_couplers_AWSIZE = S00_AXI_awsize[2:0];
  assign axi_interconnect_1_to_s00_couplers_AWVALID = S00_AXI_awvalid;
  assign axi_interconnect_1_to_s00_couplers_BREADY = S00_AXI_bready;
  assign axi_interconnect_1_to_s00_couplers_RREADY = S00_AXI_rready;
  assign axi_interconnect_1_to_s00_couplers_WDATA = S00_AXI_wdata[31:0];
  assign axi_interconnect_1_to_s00_couplers_WID = S00_AXI_wid[11:0];
  assign axi_interconnect_1_to_s00_couplers_WLAST = S00_AXI_wlast;
  assign axi_interconnect_1_to_s00_couplers_WSTRB = S00_AXI_wstrb[3:0];
  assign axi_interconnect_1_to_s00_couplers_WVALID = S00_AXI_wvalid;
  assign m00_couplers_to_axi_interconnect_1_ARREADY = M00_AXI_arready[0];
  assign m00_couplers_to_axi_interconnect_1_AWREADY = M00_AXI_awready[0];
  assign m00_couplers_to_axi_interconnect_1_BRESP = M00_AXI_bresp[1:0];
  assign m00_couplers_to_axi_interconnect_1_BVALID = M00_AXI_bvalid[0];
  assign m00_couplers_to_axi_interconnect_1_RDATA = M00_AXI_rdata[127:0];
  assign m00_couplers_to_axi_interconnect_1_RLAST = M00_AXI_rlast[0];
  assign m00_couplers_to_axi_interconnect_1_RRESP = M00_AXI_rresp[1:0];
  assign m00_couplers_to_axi_interconnect_1_RVALID = M00_AXI_rvalid[0];
  assign m00_couplers_to_axi_interconnect_1_WREADY = M00_AXI_wready[0];
  assign m01_couplers_to_axi_interconnect_1_ARREADY = M01_AXI_arready;
  assign m01_couplers_to_axi_interconnect_1_AWREADY = M01_AXI_awready;
  assign m01_couplers_to_axi_interconnect_1_BRESP = M01_AXI_bresp[1:0];
  assign m01_couplers_to_axi_interconnect_1_BVALID = M01_AXI_bvalid;
  assign m01_couplers_to_axi_interconnect_1_RDATA = M01_AXI_rdata[31:0];
  assign m01_couplers_to_axi_interconnect_1_RLAST = M01_AXI_rlast;
  assign m01_couplers_to_axi_interconnect_1_RRESP = M01_AXI_rresp[1:0];
  assign m01_couplers_to_axi_interconnect_1_RVALID = M01_AXI_rvalid;
  assign m01_couplers_to_axi_interconnect_1_WREADY = M01_AXI_wready;
  assign m02_couplers_to_axi_interconnect_1_ARREADY = M02_AXI_arready;
  assign m02_couplers_to_axi_interconnect_1_AWREADY = M02_AXI_awready;
  assign m02_couplers_to_axi_interconnect_1_BRESP = M02_AXI_bresp[1:0];
  assign m02_couplers_to_axi_interconnect_1_BVALID = M02_AXI_bvalid;
  assign m02_couplers_to_axi_interconnect_1_RDATA = M02_AXI_rdata[31:0];
  assign m02_couplers_to_axi_interconnect_1_RLAST = M02_AXI_rlast;
  assign m02_couplers_to_axi_interconnect_1_RRESP = M02_AXI_rresp[1:0];
  assign m02_couplers_to_axi_interconnect_1_RVALID = M02_AXI_rvalid;
  assign m02_couplers_to_axi_interconnect_1_WREADY = M02_AXI_wready;
  m00_couplers_imp_X7DCT3 m00_couplers
       (.M_ACLK(M00_ACLK_1),
        .M_ARESETN(M00_ARESETN_1),
        .M_AXI_araddr(m00_couplers_to_axi_interconnect_1_ARADDR),
        .M_AXI_arburst(m00_couplers_to_axi_interconnect_1_ARBURST),
        .M_AXI_arcache(m00_couplers_to_axi_interconnect_1_ARCACHE),
        .M_AXI_arlen(m00_couplers_to_axi_interconnect_1_ARLEN),
        .M_AXI_arlock(m00_couplers_to_axi_interconnect_1_ARLOCK),
        .M_AXI_arprot(m00_couplers_to_axi_interconnect_1_ARPROT),
        .M_AXI_arready(m00_couplers_to_axi_interconnect_1_ARREADY),
        .M_AXI_arsize(m00_couplers_to_axi_interconnect_1_ARSIZE),
        .M_AXI_arvalid(m00_couplers_to_axi_interconnect_1_ARVALID),
        .M_AXI_awaddr(m00_couplers_to_axi_interconnect_1_AWADDR),
        .M_AXI_awburst(m00_couplers_to_axi_interconnect_1_AWBURST),
        .M_AXI_awcache(m00_couplers_to_axi_interconnect_1_AWCACHE),
        .M_AXI_awlen(m00_couplers_to_axi_interconnect_1_AWLEN),
        .M_AXI_awlock(m00_couplers_to_axi_interconnect_1_AWLOCK),
        .M_AXI_awprot(m00_couplers_to_axi_interconnect_1_AWPROT),
        .M_AXI_awready(m00_couplers_to_axi_interconnect_1_AWREADY),
        .M_AXI_awsize(m00_couplers_to_axi_interconnect_1_AWSIZE),
        .M_AXI_awvalid(m00_couplers_to_axi_interconnect_1_AWVALID),
        .M_AXI_bready(m00_couplers_to_axi_interconnect_1_BREADY),
        .M_AXI_bresp(m00_couplers_to_axi_interconnect_1_BRESP),
        .M_AXI_bvalid(m00_couplers_to_axi_interconnect_1_BVALID),
        .M_AXI_rdata(m00_couplers_to_axi_interconnect_1_RDATA),
        .M_AXI_rlast(m00_couplers_to_axi_interconnect_1_RLAST),
        .M_AXI_rready(m00_couplers_to_axi_interconnect_1_RREADY),
        .M_AXI_rresp(m00_couplers_to_axi_interconnect_1_RRESP),
        .M_AXI_rvalid(m00_couplers_to_axi_interconnect_1_RVALID),
        .M_AXI_wdata(m00_couplers_to_axi_interconnect_1_WDATA),
        .M_AXI_wlast(m00_couplers_to_axi_interconnect_1_WLAST),
        .M_AXI_wready(m00_couplers_to_axi_interconnect_1_WREADY),
        .M_AXI_wstrb(m00_couplers_to_axi_interconnect_1_WSTRB),
        .M_AXI_wvalid(m00_couplers_to_axi_interconnect_1_WVALID),
        .S_ACLK(axi_interconnect_1_ACLK_net),
        .S_ARESETN(axi_interconnect_1_ARESETN_net),
        .S_AXI_araddr(xbar_to_m00_couplers_ARADDR),
        .S_AXI_arburst(xbar_to_m00_couplers_ARBURST),
        .S_AXI_arcache(xbar_to_m00_couplers_ARCACHE),
        .S_AXI_arlen(xbar_to_m00_couplers_ARLEN),
        .S_AXI_arlock(xbar_to_m00_couplers_ARLOCK),
        .S_AXI_arprot(xbar_to_m00_couplers_ARPROT),
        .S_AXI_arready(xbar_to_m00_couplers_ARREADY),
        .S_AXI_arsize(xbar_to_m00_couplers_ARSIZE),
        .S_AXI_arvalid(xbar_to_m00_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m00_couplers_AWADDR),
        .S_AXI_awburst(xbar_to_m00_couplers_AWBURST),
        .S_AXI_awcache(xbar_to_m00_couplers_AWCACHE),
        .S_AXI_awlen(xbar_to_m00_couplers_AWLEN),
        .S_AXI_awlock(xbar_to_m00_couplers_AWLOCK),
        .S_AXI_awprot(xbar_to_m00_couplers_AWPROT),
        .S_AXI_awready(xbar_to_m00_couplers_AWREADY),
        .S_AXI_awsize(xbar_to_m00_couplers_AWSIZE),
        .S_AXI_awvalid(xbar_to_m00_couplers_AWVALID),
        .S_AXI_bready(xbar_to_m00_couplers_BREADY),
        .S_AXI_bresp(xbar_to_m00_couplers_BRESP),
        .S_AXI_bvalid(xbar_to_m00_couplers_BVALID),
        .S_AXI_rdata(xbar_to_m00_couplers_RDATA),
        .S_AXI_rlast(xbar_to_m00_couplers_RLAST),
        .S_AXI_rready(xbar_to_m00_couplers_RREADY),
        .S_AXI_rresp(xbar_to_m00_couplers_RRESP),
        .S_AXI_rvalid(xbar_to_m00_couplers_RVALID),
        .S_AXI_wdata(xbar_to_m00_couplers_WDATA),
        .S_AXI_wlast(xbar_to_m00_couplers_WLAST),
        .S_AXI_wready(xbar_to_m00_couplers_WREADY),
        .S_AXI_wstrb(xbar_to_m00_couplers_WSTRB),
        .S_AXI_wvalid(xbar_to_m00_couplers_WVALID));
  m01_couplers_imp_1OF829Y m01_couplers
       (.M_ACLK(M01_ACLK_1),
        .M_ARESETN(M01_ARESETN_1),
        .M_AXI_araddr(m01_couplers_to_axi_interconnect_1_ARADDR),
        .M_AXI_arburst(m01_couplers_to_axi_interconnect_1_ARBURST),
        .M_AXI_arcache(m01_couplers_to_axi_interconnect_1_ARCACHE),
        .M_AXI_arlen(m01_couplers_to_axi_interconnect_1_ARLEN),
        .M_AXI_arlock(m01_couplers_to_axi_interconnect_1_ARLOCK),
        .M_AXI_arprot(m01_couplers_to_axi_interconnect_1_ARPROT),
        .M_AXI_arready(m01_couplers_to_axi_interconnect_1_ARREADY),
        .M_AXI_arsize(m01_couplers_to_axi_interconnect_1_ARSIZE),
        .M_AXI_arvalid(m01_couplers_to_axi_interconnect_1_ARVALID),
        .M_AXI_awaddr(m01_couplers_to_axi_interconnect_1_AWADDR),
        .M_AXI_awburst(m01_couplers_to_axi_interconnect_1_AWBURST),
        .M_AXI_awcache(m01_couplers_to_axi_interconnect_1_AWCACHE),
        .M_AXI_awlen(m01_couplers_to_axi_interconnect_1_AWLEN),
        .M_AXI_awlock(m01_couplers_to_axi_interconnect_1_AWLOCK),
        .M_AXI_awprot(m01_couplers_to_axi_interconnect_1_AWPROT),
        .M_AXI_awready(m01_couplers_to_axi_interconnect_1_AWREADY),
        .M_AXI_awsize(m01_couplers_to_axi_interconnect_1_AWSIZE),
        .M_AXI_awvalid(m01_couplers_to_axi_interconnect_1_AWVALID),
        .M_AXI_bready(m01_couplers_to_axi_interconnect_1_BREADY),
        .M_AXI_bresp(m01_couplers_to_axi_interconnect_1_BRESP),
        .M_AXI_bvalid(m01_couplers_to_axi_interconnect_1_BVALID),
        .M_AXI_rdata(m01_couplers_to_axi_interconnect_1_RDATA),
        .M_AXI_rlast(m01_couplers_to_axi_interconnect_1_RLAST),
        .M_AXI_rready(m01_couplers_to_axi_interconnect_1_RREADY),
        .M_AXI_rresp(m01_couplers_to_axi_interconnect_1_RRESP),
        .M_AXI_rvalid(m01_couplers_to_axi_interconnect_1_RVALID),
        .M_AXI_wdata(m01_couplers_to_axi_interconnect_1_WDATA),
        .M_AXI_wlast(m01_couplers_to_axi_interconnect_1_WLAST),
        .M_AXI_wready(m01_couplers_to_axi_interconnect_1_WREADY),
        .M_AXI_wstrb(m01_couplers_to_axi_interconnect_1_WSTRB),
        .M_AXI_wvalid(m01_couplers_to_axi_interconnect_1_WVALID),
        .S_ACLK(axi_interconnect_1_ACLK_net),
        .S_ARESETN(axi_interconnect_1_ARESETN_net),
        .S_AXI_araddr(xbar_to_m01_couplers_ARADDR),
        .S_AXI_arburst(xbar_to_m01_couplers_ARBURST),
        .S_AXI_arcache(xbar_to_m01_couplers_ARCACHE),
        .S_AXI_arlen(xbar_to_m01_couplers_ARLEN),
        .S_AXI_arlock(xbar_to_m01_couplers_ARLOCK),
        .S_AXI_arprot(xbar_to_m01_couplers_ARPROT),
        .S_AXI_arqos(xbar_to_m01_couplers_ARQOS),
        .S_AXI_arready(xbar_to_m01_couplers_ARREADY),
        .S_AXI_arregion(xbar_to_m01_couplers_ARREGION),
        .S_AXI_arsize(xbar_to_m01_couplers_ARSIZE),
        .S_AXI_arvalid(xbar_to_m01_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m01_couplers_AWADDR),
        .S_AXI_awburst(xbar_to_m01_couplers_AWBURST),
        .S_AXI_awcache(xbar_to_m01_couplers_AWCACHE),
        .S_AXI_awlen(xbar_to_m01_couplers_AWLEN),
        .S_AXI_awlock(xbar_to_m01_couplers_AWLOCK),
        .S_AXI_awprot(xbar_to_m01_couplers_AWPROT),
        .S_AXI_awqos(xbar_to_m01_couplers_AWQOS),
        .S_AXI_awready(xbar_to_m01_couplers_AWREADY),
        .S_AXI_awregion(xbar_to_m01_couplers_AWREGION),
        .S_AXI_awsize(xbar_to_m01_couplers_AWSIZE),
        .S_AXI_awvalid(xbar_to_m01_couplers_AWVALID),
        .S_AXI_bready(xbar_to_m01_couplers_BREADY),
        .S_AXI_bresp(xbar_to_m01_couplers_BRESP),
        .S_AXI_bvalid(xbar_to_m01_couplers_BVALID),
        .S_AXI_rdata(xbar_to_m01_couplers_RDATA),
        .S_AXI_rlast(xbar_to_m01_couplers_RLAST),
        .S_AXI_rready(xbar_to_m01_couplers_RREADY),
        .S_AXI_rresp(xbar_to_m01_couplers_RRESP),
        .S_AXI_rvalid(xbar_to_m01_couplers_RVALID),
        .S_AXI_wdata(xbar_to_m01_couplers_WDATA),
        .S_AXI_wlast(xbar_to_m01_couplers_WLAST),
        .S_AXI_wready(xbar_to_m01_couplers_WREADY),
        .S_AXI_wstrb(xbar_to_m01_couplers_WSTRB),
        .S_AXI_wvalid(xbar_to_m01_couplers_WVALID));
  m02_couplers_imp_1ULRMNO m02_couplers
       (.M_ACLK(M02_ACLK_1),
        .M_ARESETN(M02_ARESETN_1),
        .M_AXI_araddr(m02_couplers_to_axi_interconnect_1_ARADDR),
        .M_AXI_arburst(m02_couplers_to_axi_interconnect_1_ARBURST),
        .M_AXI_arcache(m02_couplers_to_axi_interconnect_1_ARCACHE),
        .M_AXI_arlen(m02_couplers_to_axi_interconnect_1_ARLEN),
        .M_AXI_arlock(m02_couplers_to_axi_interconnect_1_ARLOCK),
        .M_AXI_arprot(m02_couplers_to_axi_interconnect_1_ARPROT),
        .M_AXI_arready(m02_couplers_to_axi_interconnect_1_ARREADY),
        .M_AXI_arsize(m02_couplers_to_axi_interconnect_1_ARSIZE),
        .M_AXI_arvalid(m02_couplers_to_axi_interconnect_1_ARVALID),
        .M_AXI_awaddr(m02_couplers_to_axi_interconnect_1_AWADDR),
        .M_AXI_awburst(m02_couplers_to_axi_interconnect_1_AWBURST),
        .M_AXI_awcache(m02_couplers_to_axi_interconnect_1_AWCACHE),
        .M_AXI_awlen(m02_couplers_to_axi_interconnect_1_AWLEN),
        .M_AXI_awlock(m02_couplers_to_axi_interconnect_1_AWLOCK),
        .M_AXI_awprot(m02_couplers_to_axi_interconnect_1_AWPROT),
        .M_AXI_awready(m02_couplers_to_axi_interconnect_1_AWREADY),
        .M_AXI_awsize(m02_couplers_to_axi_interconnect_1_AWSIZE),
        .M_AXI_awvalid(m02_couplers_to_axi_interconnect_1_AWVALID),
        .M_AXI_bready(m02_couplers_to_axi_interconnect_1_BREADY),
        .M_AXI_bresp(m02_couplers_to_axi_interconnect_1_BRESP),
        .M_AXI_bvalid(m02_couplers_to_axi_interconnect_1_BVALID),
        .M_AXI_rdata(m02_couplers_to_axi_interconnect_1_RDATA),
        .M_AXI_rlast(m02_couplers_to_axi_interconnect_1_RLAST),
        .M_AXI_rready(m02_couplers_to_axi_interconnect_1_RREADY),
        .M_AXI_rresp(m02_couplers_to_axi_interconnect_1_RRESP),
        .M_AXI_rvalid(m02_couplers_to_axi_interconnect_1_RVALID),
        .M_AXI_wdata(m02_couplers_to_axi_interconnect_1_WDATA),
        .M_AXI_wlast(m02_couplers_to_axi_interconnect_1_WLAST),
        .M_AXI_wready(m02_couplers_to_axi_interconnect_1_WREADY),
        .M_AXI_wstrb(m02_couplers_to_axi_interconnect_1_WSTRB),
        .M_AXI_wvalid(m02_couplers_to_axi_interconnect_1_WVALID),
        .S_ACLK(axi_interconnect_1_ACLK_net),
        .S_ARESETN(axi_interconnect_1_ARESETN_net),
        .S_AXI_araddr(xbar_to_m02_couplers_ARADDR),
        .S_AXI_arburst(xbar_to_m02_couplers_ARBURST),
        .S_AXI_arcache(xbar_to_m02_couplers_ARCACHE),
        .S_AXI_arlen(xbar_to_m02_couplers_ARLEN),
        .S_AXI_arlock(xbar_to_m02_couplers_ARLOCK),
        .S_AXI_arprot(xbar_to_m02_couplers_ARPROT),
        .S_AXI_arqos(xbar_to_m02_couplers_ARQOS),
        .S_AXI_arready(xbar_to_m02_couplers_ARREADY),
        .S_AXI_arregion(xbar_to_m02_couplers_ARREGION),
        .S_AXI_arsize(xbar_to_m02_couplers_ARSIZE),
        .S_AXI_arvalid(xbar_to_m02_couplers_ARVALID),
        .S_AXI_awaddr(xbar_to_m02_couplers_AWADDR),
        .S_AXI_awburst(xbar_to_m02_couplers_AWBURST),
        .S_AXI_awcache(xbar_to_m02_couplers_AWCACHE),
        .S_AXI_awlen(xbar_to_m02_couplers_AWLEN),
        .S_AXI_awlock(xbar_to_m02_couplers_AWLOCK),
        .S_AXI_awprot(xbar_to_m02_couplers_AWPROT),
        .S_AXI_awqos(xbar_to_m02_couplers_AWQOS),
        .S_AXI_awready(xbar_to_m02_couplers_AWREADY),
        .S_AXI_awregion(xbar_to_m02_couplers_AWREGION),
        .S_AXI_awsize(xbar_to_m02_couplers_AWSIZE),
        .S_AXI_awvalid(xbar_to_m02_couplers_AWVALID),
        .S_AXI_bready(xbar_to_m02_couplers_BREADY),
        .S_AXI_bresp(xbar_to_m02_couplers_BRESP),
        .S_AXI_bvalid(xbar_to_m02_couplers_BVALID),
        .S_AXI_rdata(xbar_to_m02_couplers_RDATA),
        .S_AXI_rlast(xbar_to_m02_couplers_RLAST),
        .S_AXI_rready(xbar_to_m02_couplers_RREADY),
        .S_AXI_rresp(xbar_to_m02_couplers_RRESP),
        .S_AXI_rvalid(xbar_to_m02_couplers_RVALID),
        .S_AXI_wdata(xbar_to_m02_couplers_WDATA),
        .S_AXI_wlast(xbar_to_m02_couplers_WLAST),
        .S_AXI_wready(xbar_to_m02_couplers_WREADY),
        .S_AXI_wstrb(xbar_to_m02_couplers_WSTRB),
        .S_AXI_wvalid(xbar_to_m02_couplers_WVALID));
  s00_couplers_imp_HSM552 s00_couplers
       (.M_ACLK(axi_interconnect_1_ACLK_net),
        .M_ARESETN(axi_interconnect_1_ARESETN_net),
        .M_AXI_araddr(s00_couplers_to_xbar_ARADDR),
        .M_AXI_arburst(s00_couplers_to_xbar_ARBURST),
        .M_AXI_arcache(s00_couplers_to_xbar_ARCACHE),
        .M_AXI_arlen(s00_couplers_to_xbar_ARLEN),
        .M_AXI_arlock(s00_couplers_to_xbar_ARLOCK),
        .M_AXI_arprot(s00_couplers_to_xbar_ARPROT),
        .M_AXI_arqos(s00_couplers_to_xbar_ARQOS),
        .M_AXI_arready(s00_couplers_to_xbar_ARREADY),
        .M_AXI_arsize(s00_couplers_to_xbar_ARSIZE),
        .M_AXI_arvalid(s00_couplers_to_xbar_ARVALID),
        .M_AXI_awaddr(s00_couplers_to_xbar_AWADDR),
        .M_AXI_awburst(s00_couplers_to_xbar_AWBURST),
        .M_AXI_awcache(s00_couplers_to_xbar_AWCACHE),
        .M_AXI_awlen(s00_couplers_to_xbar_AWLEN),
        .M_AXI_awlock(s00_couplers_to_xbar_AWLOCK),
        .M_AXI_awprot(s00_couplers_to_xbar_AWPROT),
        .M_AXI_awqos(s00_couplers_to_xbar_AWQOS),
        .M_AXI_awready(s00_couplers_to_xbar_AWREADY),
        .M_AXI_awsize(s00_couplers_to_xbar_AWSIZE),
        .M_AXI_awvalid(s00_couplers_to_xbar_AWVALID),
        .M_AXI_bready(s00_couplers_to_xbar_BREADY),
        .M_AXI_bresp(s00_couplers_to_xbar_BRESP),
        .M_AXI_bvalid(s00_couplers_to_xbar_BVALID),
        .M_AXI_rdata(s00_couplers_to_xbar_RDATA),
        .M_AXI_rlast(s00_couplers_to_xbar_RLAST),
        .M_AXI_rready(s00_couplers_to_xbar_RREADY),
        .M_AXI_rresp(s00_couplers_to_xbar_RRESP),
        .M_AXI_rvalid(s00_couplers_to_xbar_RVALID),
        .M_AXI_wdata(s00_couplers_to_xbar_WDATA),
        .M_AXI_wlast(s00_couplers_to_xbar_WLAST),
        .M_AXI_wready(s00_couplers_to_xbar_WREADY),
        .M_AXI_wstrb(s00_couplers_to_xbar_WSTRB),
        .M_AXI_wvalid(s00_couplers_to_xbar_WVALID),
        .S_ACLK(S00_ACLK_1),
        .S_ARESETN(S00_ARESETN_1),
        .S_AXI_araddr(axi_interconnect_1_to_s00_couplers_ARADDR),
        .S_AXI_arburst(axi_interconnect_1_to_s00_couplers_ARBURST),
        .S_AXI_arcache(axi_interconnect_1_to_s00_couplers_ARCACHE),
        .S_AXI_arid(axi_interconnect_1_to_s00_couplers_ARID),
        .S_AXI_arlen(axi_interconnect_1_to_s00_couplers_ARLEN),
        .S_AXI_arlock(axi_interconnect_1_to_s00_couplers_ARLOCK),
        .S_AXI_arprot(axi_interconnect_1_to_s00_couplers_ARPROT),
        .S_AXI_arqos(axi_interconnect_1_to_s00_couplers_ARQOS),
        .S_AXI_arready(axi_interconnect_1_to_s00_couplers_ARREADY),
        .S_AXI_arsize(axi_interconnect_1_to_s00_couplers_ARSIZE),
        .S_AXI_arvalid(axi_interconnect_1_to_s00_couplers_ARVALID),
        .S_AXI_awaddr(axi_interconnect_1_to_s00_couplers_AWADDR),
        .S_AXI_awburst(axi_interconnect_1_to_s00_couplers_AWBURST),
        .S_AXI_awcache(axi_interconnect_1_to_s00_couplers_AWCACHE),
        .S_AXI_awid(axi_interconnect_1_to_s00_couplers_AWID),
        .S_AXI_awlen(axi_interconnect_1_to_s00_couplers_AWLEN),
        .S_AXI_awlock(axi_interconnect_1_to_s00_couplers_AWLOCK),
        .S_AXI_awprot(axi_interconnect_1_to_s00_couplers_AWPROT),
        .S_AXI_awqos(axi_interconnect_1_to_s00_couplers_AWQOS),
        .S_AXI_awready(axi_interconnect_1_to_s00_couplers_AWREADY),
        .S_AXI_awsize(axi_interconnect_1_to_s00_couplers_AWSIZE),
        .S_AXI_awvalid(axi_interconnect_1_to_s00_couplers_AWVALID),
        .S_AXI_bid(axi_interconnect_1_to_s00_couplers_BID),
        .S_AXI_bready(axi_interconnect_1_to_s00_couplers_BREADY),
        .S_AXI_bresp(axi_interconnect_1_to_s00_couplers_BRESP),
        .S_AXI_bvalid(axi_interconnect_1_to_s00_couplers_BVALID),
        .S_AXI_rdata(axi_interconnect_1_to_s00_couplers_RDATA),
        .S_AXI_rid(axi_interconnect_1_to_s00_couplers_RID),
        .S_AXI_rlast(axi_interconnect_1_to_s00_couplers_RLAST),
        .S_AXI_rready(axi_interconnect_1_to_s00_couplers_RREADY),
        .S_AXI_rresp(axi_interconnect_1_to_s00_couplers_RRESP),
        .S_AXI_rvalid(axi_interconnect_1_to_s00_couplers_RVALID),
        .S_AXI_wdata(axi_interconnect_1_to_s00_couplers_WDATA),
        .S_AXI_wid(axi_interconnect_1_to_s00_couplers_WID),
        .S_AXI_wlast(axi_interconnect_1_to_s00_couplers_WLAST),
        .S_AXI_wready(axi_interconnect_1_to_s00_couplers_WREADY),
        .S_AXI_wstrb(axi_interconnect_1_to_s00_couplers_WSTRB),
        .S_AXI_wvalid(axi_interconnect_1_to_s00_couplers_WVALID));
  system_xbar_3 xbar
       (.aclk(axi_interconnect_1_ACLK_net),
        .aresetn(axi_interconnect_1_ARESETN_net),
        .m_axi_araddr({xbar_to_m02_couplers_ARADDR,xbar_to_m01_couplers_ARADDR,xbar_to_m00_couplers_ARADDR}),
        .m_axi_arburst({xbar_to_m02_couplers_ARBURST,xbar_to_m01_couplers_ARBURST,xbar_to_m00_couplers_ARBURST}),
        .m_axi_arcache({xbar_to_m02_couplers_ARCACHE,xbar_to_m01_couplers_ARCACHE,xbar_to_m00_couplers_ARCACHE}),
        .m_axi_arlen({xbar_to_m02_couplers_ARLEN,xbar_to_m01_couplers_ARLEN,xbar_to_m00_couplers_ARLEN}),
        .m_axi_arlock({xbar_to_m02_couplers_ARLOCK,xbar_to_m01_couplers_ARLOCK,xbar_to_m00_couplers_ARLOCK}),
        .m_axi_arprot({xbar_to_m02_couplers_ARPROT,xbar_to_m01_couplers_ARPROT,xbar_to_m00_couplers_ARPROT}),
        .m_axi_arqos({xbar_to_m02_couplers_ARQOS,xbar_to_m01_couplers_ARQOS,NLW_xbar_m_axi_arqos_UNCONNECTED[3:0]}),
        .m_axi_arready({xbar_to_m02_couplers_ARREADY,xbar_to_m01_couplers_ARREADY,xbar_to_m00_couplers_ARREADY}),
        .m_axi_arregion({xbar_to_m02_couplers_ARREGION,xbar_to_m01_couplers_ARREGION,NLW_xbar_m_axi_arregion_UNCONNECTED[3:0]}),
        .m_axi_arsize({xbar_to_m02_couplers_ARSIZE,xbar_to_m01_couplers_ARSIZE,xbar_to_m00_couplers_ARSIZE}),
        .m_axi_arvalid({xbar_to_m02_couplers_ARVALID,xbar_to_m01_couplers_ARVALID,xbar_to_m00_couplers_ARVALID}),
        .m_axi_awaddr({xbar_to_m02_couplers_AWADDR,xbar_to_m01_couplers_AWADDR,xbar_to_m00_couplers_AWADDR}),
        .m_axi_awburst({xbar_to_m02_couplers_AWBURST,xbar_to_m01_couplers_AWBURST,xbar_to_m00_couplers_AWBURST}),
        .m_axi_awcache({xbar_to_m02_couplers_AWCACHE,xbar_to_m01_couplers_AWCACHE,xbar_to_m00_couplers_AWCACHE}),
        .m_axi_awlen({xbar_to_m02_couplers_AWLEN,xbar_to_m01_couplers_AWLEN,xbar_to_m00_couplers_AWLEN}),
        .m_axi_awlock({xbar_to_m02_couplers_AWLOCK,xbar_to_m01_couplers_AWLOCK,xbar_to_m00_couplers_AWLOCK}),
        .m_axi_awprot({xbar_to_m02_couplers_AWPROT,xbar_to_m01_couplers_AWPROT,xbar_to_m00_couplers_AWPROT}),
        .m_axi_awqos({xbar_to_m02_couplers_AWQOS,xbar_to_m01_couplers_AWQOS,NLW_xbar_m_axi_awqos_UNCONNECTED[3:0]}),
        .m_axi_awready({xbar_to_m02_couplers_AWREADY,xbar_to_m01_couplers_AWREADY,xbar_to_m00_couplers_AWREADY}),
        .m_axi_awregion({xbar_to_m02_couplers_AWREGION,xbar_to_m01_couplers_AWREGION,NLW_xbar_m_axi_awregion_UNCONNECTED[3:0]}),
        .m_axi_awsize({xbar_to_m02_couplers_AWSIZE,xbar_to_m01_couplers_AWSIZE,xbar_to_m00_couplers_AWSIZE}),
        .m_axi_awvalid({xbar_to_m02_couplers_AWVALID,xbar_to_m01_couplers_AWVALID,xbar_to_m00_couplers_AWVALID}),
        .m_axi_bready({xbar_to_m02_couplers_BREADY,xbar_to_m01_couplers_BREADY,xbar_to_m00_couplers_BREADY}),
        .m_axi_bresp({xbar_to_m02_couplers_BRESP,xbar_to_m01_couplers_BRESP,xbar_to_m00_couplers_BRESP}),
        .m_axi_bvalid({xbar_to_m02_couplers_BVALID,xbar_to_m01_couplers_BVALID,xbar_to_m00_couplers_BVALID}),
        .m_axi_rdata({xbar_to_m02_couplers_RDATA,xbar_to_m01_couplers_RDATA,xbar_to_m00_couplers_RDATA}),
        .m_axi_rlast({xbar_to_m02_couplers_RLAST,xbar_to_m01_couplers_RLAST,xbar_to_m00_couplers_RLAST}),
        .m_axi_rready({xbar_to_m02_couplers_RREADY,xbar_to_m01_couplers_RREADY,xbar_to_m00_couplers_RREADY}),
        .m_axi_rresp({xbar_to_m02_couplers_RRESP,xbar_to_m01_couplers_RRESP,xbar_to_m00_couplers_RRESP}),
        .m_axi_rvalid({xbar_to_m02_couplers_RVALID,xbar_to_m01_couplers_RVALID,xbar_to_m00_couplers_RVALID}),
        .m_axi_wdata({xbar_to_m02_couplers_WDATA,xbar_to_m01_couplers_WDATA,xbar_to_m00_couplers_WDATA}),
        .m_axi_wlast({xbar_to_m02_couplers_WLAST,xbar_to_m01_couplers_WLAST,xbar_to_m00_couplers_WLAST}),
        .m_axi_wready({xbar_to_m02_couplers_WREADY,xbar_to_m01_couplers_WREADY,xbar_to_m00_couplers_WREADY}),
        .m_axi_wstrb({xbar_to_m02_couplers_WSTRB,xbar_to_m01_couplers_WSTRB,xbar_to_m00_couplers_WSTRB}),
        .m_axi_wvalid({xbar_to_m02_couplers_WVALID,xbar_to_m01_couplers_WVALID,xbar_to_m00_couplers_WVALID}),
        .s_axi_araddr(s00_couplers_to_xbar_ARADDR),
        .s_axi_arburst(s00_couplers_to_xbar_ARBURST),
        .s_axi_arcache(s00_couplers_to_xbar_ARCACHE),
        .s_axi_arlen(s00_couplers_to_xbar_ARLEN),
        .s_axi_arlock(s00_couplers_to_xbar_ARLOCK),
        .s_axi_arprot(s00_couplers_to_xbar_ARPROT),
        .s_axi_arqos(s00_couplers_to_xbar_ARQOS),
        .s_axi_arready(s00_couplers_to_xbar_ARREADY),
        .s_axi_arsize(s00_couplers_to_xbar_ARSIZE),
        .s_axi_arvalid(s00_couplers_to_xbar_ARVALID),
        .s_axi_awaddr(s00_couplers_to_xbar_AWADDR),
        .s_axi_awburst(s00_couplers_to_xbar_AWBURST),
        .s_axi_awcache(s00_couplers_to_xbar_AWCACHE),
        .s_axi_awlen(s00_couplers_to_xbar_AWLEN),
        .s_axi_awlock(s00_couplers_to_xbar_AWLOCK),
        .s_axi_awprot(s00_couplers_to_xbar_AWPROT),
        .s_axi_awqos(s00_couplers_to_xbar_AWQOS),
        .s_axi_awready(s00_couplers_to_xbar_AWREADY),
        .s_axi_awsize(s00_couplers_to_xbar_AWSIZE),
        .s_axi_awvalid(s00_couplers_to_xbar_AWVALID),
        .s_axi_bready(s00_couplers_to_xbar_BREADY),
        .s_axi_bresp(s00_couplers_to_xbar_BRESP),
        .s_axi_bvalid(s00_couplers_to_xbar_BVALID),
        .s_axi_rdata(s00_couplers_to_xbar_RDATA),
        .s_axi_rlast(s00_couplers_to_xbar_RLAST),
        .s_axi_rready(s00_couplers_to_xbar_RREADY),
        .s_axi_rresp(s00_couplers_to_xbar_RRESP),
        .s_axi_rvalid(s00_couplers_to_xbar_RVALID),
        .s_axi_wdata(s00_couplers_to_xbar_WDATA),
        .s_axi_wlast(s00_couplers_to_xbar_WLAST),
        .s_axi_wready(s00_couplers_to_xbar_WREADY),
        .s_axi_wstrb(s00_couplers_to_xbar_WSTRB),
        .s_axi_wvalid(s00_couplers_to_xbar_WVALID));
endmodule

module system_imp_1WK1VA8
   (DDR_addr,
    DDR_ba,
    DDR_cas_n,
    DDR_ck_n,
    DDR_ck_p,
    DDR_cke,
    DDR_cs_n,
    DDR_dm,
    DDR_dq,
    DDR_dqs_n,
    DDR_dqs_p,
    DDR_odt,
    DDR_ras_n,
    DDR_reset_n,
    DDR_we_n,
    FCLK_CLK0,
    FCLK_RESET0_N,
    FIXED_IO_ddr_vrn,
    FIXED_IO_ddr_vrp,
    FIXED_IO_mio,
    FIXED_IO_ps_clk,
    FIXED_IO_ps_porb,
    FIXED_IO_ps_srstb,
    M02_AXI_araddr,
    M02_AXI_arready,
    M02_AXI_arvalid,
    M02_AXI_awaddr,
    M02_AXI_awready,
    M02_AXI_awvalid,
    M02_AXI_bready,
    M02_AXI_bresp,
    M02_AXI_bvalid,
    M02_AXI_rdata,
    M02_AXI_rready,
    M02_AXI_rresp,
    M02_AXI_rvalid,
    M02_AXI_wdata,
    M02_AXI_wready,
    M02_AXI_wstrb,
    M02_AXI_wvalid,
    S_AXI_HP0_ACLK,
    S_AXI_HP0_awaddr,
    S_AXI_HP0_awburst,
    S_AXI_HP0_awcache,
    S_AXI_HP0_awid,
    S_AXI_HP0_awlen,
    S_AXI_HP0_awready,
    S_AXI_HP0_awsize,
    S_AXI_HP0_awvalid,
    S_AXI_HP0_bready,
    S_AXI_HP0_bvalid,
    S_AXI_HP0_wdata,
    S_AXI_HP0_wid,
    S_AXI_HP0_wlast,
    S_AXI_HP0_wready,
    S_AXI_HP0_wstrb,
    S_AXI_HP0_wvalid,
    adc_sts,
    awg_0_bram_araddr,
    awg_0_bram_arburst,
    awg_0_bram_arcache,
    awg_0_bram_arlen,
    awg_0_bram_arlock,
    awg_0_bram_arprot,
    awg_0_bram_arready,
    awg_0_bram_arsize,
    awg_0_bram_arvalid,
    awg_0_bram_awaddr,
    awg_0_bram_awburst,
    awg_0_bram_awcache,
    awg_0_bram_awlen,
    awg_0_bram_awlock,
    awg_0_bram_awprot,
    awg_0_bram_awready,
    awg_0_bram_awsize,
    awg_0_bram_awvalid,
    awg_0_bram_bready,
    awg_0_bram_bresp,
    awg_0_bram_bvalid,
    awg_0_bram_rdata,
    awg_0_bram_rlast,
    awg_0_bram_rready,
    awg_0_bram_rresp,
    awg_0_bram_rvalid,
    awg_0_bram_wdata,
    awg_0_bram_wlast,
    awg_0_bram_wready,
    awg_0_bram_wstrb,
    awg_0_bram_wvalid,
    awg_1_bram_araddr,
    awg_1_bram_arburst,
    awg_1_bram_arcache,
    awg_1_bram_arlen,
    awg_1_bram_arlock,
    awg_1_bram_arprot,
    awg_1_bram_arready,
    awg_1_bram_arsize,
    awg_1_bram_arvalid,
    awg_1_bram_awaddr,
    awg_1_bram_awburst,
    awg_1_bram_awcache,
    awg_1_bram_awlen,
    awg_1_bram_awlock,
    awg_1_bram_awprot,
    awg_1_bram_awready,
    awg_1_bram_awsize,
    awg_1_bram_awvalid,
    awg_1_bram_bready,
    awg_1_bram_bresp,
    awg_1_bram_bvalid,
    awg_1_bram_rdata,
    awg_1_bram_rlast,
    awg_1_bram_rready,
    awg_1_bram_rresp,
    awg_1_bram_rvalid,
    awg_1_bram_wdata,
    awg_1_bram_wlast,
    awg_1_bram_wready,
    awg_1_bram_wstrb,
    awg_1_bram_wvalid,
    cfg_data,
    counter_trigger_cfg,
    counter_trigger_sts,
    curr_pdm_values,
    dac_cfg,
    dcm_locked,
    peripheral_aresetn,
    reset_sts,
    seq_bram_araddr,
    seq_bram_arburst,
    seq_bram_arcache,
    seq_bram_arlen,
    seq_bram_arlock,
    seq_bram_arprot,
    seq_bram_arready,
    seq_bram_arsize,
    seq_bram_arvalid,
    seq_bram_awaddr,
    seq_bram_awburst,
    seq_bram_awcache,
    seq_bram_awlen,
    seq_bram_awlock,
    seq_bram_awprot,
    seq_bram_awready,
    seq_bram_awsize,
    seq_bram_awvalid,
    seq_bram_bready,
    seq_bram_bresp,
    seq_bram_bvalid,
    seq_bram_rdata,
    seq_bram_rlast,
    seq_bram_rready,
    seq_bram_rresp,
    seq_bram_rvalid,
    seq_bram_wdata,
    seq_bram_wlast,
    seq_bram_wready,
    seq_bram_wstrb,
    seq_bram_wvalid,
    sts_data);
  inout [14:0]DDR_addr;
  inout [2:0]DDR_ba;
  inout DDR_cas_n;
  inout DDR_ck_n;
  inout DDR_ck_p;
  inout DDR_cke;
  inout DDR_cs_n;
  inout [3:0]DDR_dm;
  inout [31:0]DDR_dq;
  inout [3:0]DDR_dqs_n;
  inout [3:0]DDR_dqs_p;
  inout DDR_odt;
  inout DDR_ras_n;
  inout DDR_reset_n;
  inout DDR_we_n;
  output FCLK_CLK0;
  output FCLK_RESET0_N;
  inout FIXED_IO_ddr_vrn;
  inout FIXED_IO_ddr_vrp;
  inout [53:0]FIXED_IO_mio;
  inout FIXED_IO_ps_clk;
  inout FIXED_IO_ps_porb;
  inout FIXED_IO_ps_srstb;
  output [31:0]M02_AXI_araddr;
  input M02_AXI_arready;
  output M02_AXI_arvalid;
  output [31:0]M02_AXI_awaddr;
  input M02_AXI_awready;
  output M02_AXI_awvalid;
  output M02_AXI_bready;
  input [1:0]M02_AXI_bresp;
  input M02_AXI_bvalid;
  input [31:0]M02_AXI_rdata;
  output M02_AXI_rready;
  input [1:0]M02_AXI_rresp;
  input M02_AXI_rvalid;
  output [31:0]M02_AXI_wdata;
  input M02_AXI_wready;
  output [3:0]M02_AXI_wstrb;
  output M02_AXI_wvalid;
  input S_AXI_HP0_ACLK;
  input [31:0]S_AXI_HP0_awaddr;
  input [1:0]S_AXI_HP0_awburst;
  input [3:0]S_AXI_HP0_awcache;
  input [5:0]S_AXI_HP0_awid;
  input [3:0]S_AXI_HP0_awlen;
  output S_AXI_HP0_awready;
  input [2:0]S_AXI_HP0_awsize;
  input S_AXI_HP0_awvalid;
  input S_AXI_HP0_bready;
  output S_AXI_HP0_bvalid;
  input [63:0]S_AXI_HP0_wdata;
  input [5:0]S_AXI_HP0_wid;
  input S_AXI_HP0_wlast;
  output S_AXI_HP0_wready;
  input [7:0]S_AXI_HP0_wstrb;
  input S_AXI_HP0_wvalid;
  input [63:0]adc_sts;
  output [14:0]awg_0_bram_araddr;
  output [1:0]awg_0_bram_arburst;
  output [3:0]awg_0_bram_arcache;
  output [7:0]awg_0_bram_arlen;
  output [0:0]awg_0_bram_arlock;
  output [2:0]awg_0_bram_arprot;
  input awg_0_bram_arready;
  output [2:0]awg_0_bram_arsize;
  output awg_0_bram_arvalid;
  output [14:0]awg_0_bram_awaddr;
  output [1:0]awg_0_bram_awburst;
  output [3:0]awg_0_bram_awcache;
  output [7:0]awg_0_bram_awlen;
  output [0:0]awg_0_bram_awlock;
  output [2:0]awg_0_bram_awprot;
  input awg_0_bram_awready;
  output [2:0]awg_0_bram_awsize;
  output awg_0_bram_awvalid;
  output awg_0_bram_bready;
  input [1:0]awg_0_bram_bresp;
  input awg_0_bram_bvalid;
  input [31:0]awg_0_bram_rdata;
  input awg_0_bram_rlast;
  output awg_0_bram_rready;
  input [1:0]awg_0_bram_rresp;
  input awg_0_bram_rvalid;
  output [31:0]awg_0_bram_wdata;
  output awg_0_bram_wlast;
  input awg_0_bram_wready;
  output [3:0]awg_0_bram_wstrb;
  output awg_0_bram_wvalid;
  output [14:0]awg_1_bram_araddr;
  output [1:0]awg_1_bram_arburst;
  output [3:0]awg_1_bram_arcache;
  output [7:0]awg_1_bram_arlen;
  output [0:0]awg_1_bram_arlock;
  output [2:0]awg_1_bram_arprot;
  input awg_1_bram_arready;
  output [2:0]awg_1_bram_arsize;
  output awg_1_bram_arvalid;
  output [14:0]awg_1_bram_awaddr;
  output [1:0]awg_1_bram_awburst;
  output [3:0]awg_1_bram_awcache;
  output [7:0]awg_1_bram_awlen;
  output [0:0]awg_1_bram_awlock;
  output [2:0]awg_1_bram_awprot;
  input awg_1_bram_awready;
  output [2:0]awg_1_bram_awsize;
  output awg_1_bram_awvalid;
  output awg_1_bram_bready;
  input [1:0]awg_1_bram_bresp;
  input awg_1_bram_bvalid;
  input [31:0]awg_1_bram_rdata;
  input awg_1_bram_rlast;
  output awg_1_bram_rready;
  input [1:0]awg_1_bram_rresp;
  input awg_1_bram_rvalid;
  output [31:0]awg_1_bram_wdata;
  output awg_1_bram_wlast;
  input awg_1_bram_wready;
  output [3:0]awg_1_bram_wstrb;
  output awg_1_bram_wvalid;
  output [127:0]cfg_data;
  output [95:0]counter_trigger_cfg;
  input [63:0]counter_trigger_sts;
  input [31:0]curr_pdm_values;
  output [1663:0]dac_cfg;
  input dcm_locked;
  output [0:0]peripheral_aresetn;
  input [31:0]reset_sts;
  output [31:0]seq_bram_araddr;
  output [1:0]seq_bram_arburst;
  output [3:0]seq_bram_arcache;
  output [7:0]seq_bram_arlen;
  output [0:0]seq_bram_arlock;
  output [2:0]seq_bram_arprot;
  input [0:0]seq_bram_arready;
  output [2:0]seq_bram_arsize;
  output [0:0]seq_bram_arvalid;
  output [31:0]seq_bram_awaddr;
  output [1:0]seq_bram_awburst;
  output [3:0]seq_bram_awcache;
  output [7:0]seq_bram_awlen;
  output [0:0]seq_bram_awlock;
  output [2:0]seq_bram_awprot;
  input [0:0]seq_bram_awready;
  output [2:0]seq_bram_awsize;
  output [0:0]seq_bram_awvalid;
  output [0:0]seq_bram_bready;
  input [1:0]seq_bram_bresp;
  input [0:0]seq_bram_bvalid;
  input [127:0]seq_bram_rdata;
  input [0:0]seq_bram_rlast;
  output [0:0]seq_bram_rready;
  input [1:0]seq_bram_rresp;
  input [0:0]seq_bram_rvalid;
  output [127:0]seq_bram_wdata;
  output [0:0]seq_bram_wlast;
  input [0:0]seq_bram_wready;
  output [15:0]seq_bram_wstrb;
  output [0:0]seq_bram_wvalid;
  input [127:0]sts_data;

  wire [31:0]Conn1_ARADDR;
  wire Conn1_ARREADY;
  wire Conn1_ARVALID;
  wire [31:0]Conn1_AWADDR;
  wire Conn1_AWREADY;
  wire Conn1_AWVALID;
  wire Conn1_BREADY;
  wire [1:0]Conn1_BRESP;
  wire Conn1_BVALID;
  wire [31:0]Conn1_RDATA;
  wire Conn1_RREADY;
  wire [1:0]Conn1_RRESP;
  wire Conn1_RVALID;
  wire [31:0]Conn1_WDATA;
  wire Conn1_WREADY;
  wire [3:0]Conn1_WSTRB;
  wire Conn1_WVALID;
  wire [1663:0]axi_cfg_register_1_cfg_data1;
  wire [127:0]axi_cfg_register_1_cfg_data2;
  wire [95:0]axi_cfg_register_axi_sts_register_counter_trigger_cfg_data;
  wire [31:0]axi_interconnect_0_M00_AXI_ARADDR;
  wire axi_interconnect_0_M00_AXI_ARREADY;
  wire [0:0]axi_interconnect_0_M00_AXI_ARVALID;
  wire [31:0]axi_interconnect_0_M00_AXI_AWADDR;
  wire axi_interconnect_0_M00_AXI_AWREADY;
  wire [0:0]axi_interconnect_0_M00_AXI_AWVALID;
  wire [0:0]axi_interconnect_0_M00_AXI_BREADY;
  wire [1:0]axi_interconnect_0_M00_AXI_BRESP;
  wire axi_interconnect_0_M00_AXI_BVALID;
  wire [31:0]axi_interconnect_0_M00_AXI_RDATA;
  wire [0:0]axi_interconnect_0_M00_AXI_RREADY;
  wire [1:0]axi_interconnect_0_M00_AXI_RRESP;
  wire axi_interconnect_0_M00_AXI_RVALID;
  wire [31:0]axi_interconnect_0_M00_AXI_WDATA;
  wire axi_interconnect_0_M00_AXI_WREADY;
  wire [3:0]axi_interconnect_0_M00_AXI_WSTRB;
  wire [0:0]axi_interconnect_0_M00_AXI_WVALID;
  wire [31:0]axi_interconnect_0_M01_AXI_ARADDR;
  wire axi_interconnect_0_M01_AXI_ARREADY;
  wire axi_interconnect_0_M01_AXI_ARVALID;
  wire [31:0]axi_interconnect_0_M01_AXI_AWADDR;
  wire axi_interconnect_0_M01_AXI_AWREADY;
  wire axi_interconnect_0_M01_AXI_AWVALID;
  wire axi_interconnect_0_M01_AXI_BREADY;
  wire [1:0]axi_interconnect_0_M01_AXI_BRESP;
  wire axi_interconnect_0_M01_AXI_BVALID;
  wire [31:0]axi_interconnect_0_M01_AXI_RDATA;
  wire axi_interconnect_0_M01_AXI_RREADY;
  wire [1:0]axi_interconnect_0_M01_AXI_RRESP;
  wire axi_interconnect_0_M01_AXI_RVALID;
  wire [31:0]axi_interconnect_0_M01_AXI_WDATA;
  wire axi_interconnect_0_M01_AXI_WREADY;
  wire axi_interconnect_0_M01_AXI_WVALID;
  wire [31:0]axi_interconnect_0_M03_AXI_ARADDR;
  wire axi_interconnect_0_M03_AXI_ARREADY;
  wire axi_interconnect_0_M03_AXI_ARVALID;
  wire [31:0]axi_interconnect_0_M03_AXI_AWADDR;
  wire axi_interconnect_0_M03_AXI_AWREADY;
  wire axi_interconnect_0_M03_AXI_AWVALID;
  wire axi_interconnect_0_M03_AXI_BREADY;
  wire [1:0]axi_interconnect_0_M03_AXI_BRESP;
  wire axi_interconnect_0_M03_AXI_BVALID;
  wire [31:0]axi_interconnect_0_M03_AXI_RDATA;
  wire axi_interconnect_0_M03_AXI_RREADY;
  wire [1:0]axi_interconnect_0_M03_AXI_RRESP;
  wire axi_interconnect_0_M03_AXI_RVALID;
  wire [31:0]axi_interconnect_0_M03_AXI_WDATA;
  wire axi_interconnect_0_M03_AXI_WREADY;
  wire axi_interconnect_0_M03_AXI_WVALID;
  wire [31:0]axi_interconnect_0_M04_AXI_ARADDR;
  wire axi_interconnect_0_M04_AXI_ARREADY;
  wire axi_interconnect_0_M04_AXI_ARVALID;
  wire [31:0]axi_interconnect_0_M04_AXI_AWADDR;
  wire axi_interconnect_0_M04_AXI_AWREADY;
  wire axi_interconnect_0_M04_AXI_AWVALID;
  wire axi_interconnect_0_M04_AXI_BREADY;
  wire [1:0]axi_interconnect_0_M04_AXI_BRESP;
  wire axi_interconnect_0_M04_AXI_BVALID;
  wire [31:0]axi_interconnect_0_M04_AXI_RDATA;
  wire axi_interconnect_0_M04_AXI_RREADY;
  wire [1:0]axi_interconnect_0_M04_AXI_RRESP;
  wire axi_interconnect_0_M04_AXI_RVALID;
  wire [31:0]axi_interconnect_0_M04_AXI_WDATA;
  wire axi_interconnect_0_M04_AXI_WREADY;
  wire axi_interconnect_0_M04_AXI_WVALID;
  wire [31:0]axi_interconnect_0_M05_AXI_ARADDR;
  wire axi_interconnect_0_M05_AXI_ARREADY;
  wire [0:0]axi_interconnect_0_M05_AXI_ARVALID;
  wire [31:0]axi_interconnect_0_M05_AXI_AWADDR;
  wire axi_interconnect_0_M05_AXI_AWREADY;
  wire [0:0]axi_interconnect_0_M05_AXI_AWVALID;
  wire [0:0]axi_interconnect_0_M05_AXI_BREADY;
  wire [1:0]axi_interconnect_0_M05_AXI_BRESP;
  wire axi_interconnect_0_M05_AXI_BVALID;
  wire [31:0]axi_interconnect_0_M05_AXI_RDATA;
  wire [0:0]axi_interconnect_0_M05_AXI_RREADY;
  wire [1:0]axi_interconnect_0_M05_AXI_RRESP;
  wire axi_interconnect_0_M05_AXI_RVALID;
  wire [31:0]axi_interconnect_0_M05_AXI_WDATA;
  wire axi_interconnect_0_M05_AXI_WREADY;
  wire [3:0]axi_interconnect_0_M05_AXI_WSTRB;
  wire [0:0]axi_interconnect_0_M05_AXI_WVALID;
  wire [31:0]axi_interconnect_0_M06_AXI_ARADDR;
  wire axi_interconnect_0_M06_AXI_ARREADY;
  wire axi_interconnect_0_M06_AXI_ARVALID;
  wire [31:0]axi_interconnect_0_M06_AXI_AWADDR;
  wire axi_interconnect_0_M06_AXI_AWREADY;
  wire axi_interconnect_0_M06_AXI_AWVALID;
  wire axi_interconnect_0_M06_AXI_BREADY;
  wire [1:0]axi_interconnect_0_M06_AXI_BRESP;
  wire axi_interconnect_0_M06_AXI_BVALID;
  wire [31:0]axi_interconnect_0_M06_AXI_RDATA;
  wire axi_interconnect_0_M06_AXI_RREADY;
  wire [1:0]axi_interconnect_0_M06_AXI_RRESP;
  wire axi_interconnect_0_M06_AXI_RVALID;
  wire [31:0]axi_interconnect_0_M06_AXI_WDATA;
  wire axi_interconnect_0_M06_AXI_WREADY;
  wire axi_interconnect_0_M06_AXI_WVALID;
  wire [31:0]axi_interconnect_0_M07_AXI_ARADDR;
  wire axi_interconnect_0_M07_AXI_ARREADY;
  wire axi_interconnect_0_M07_AXI_ARVALID;
  wire [31:0]axi_interconnect_0_M07_AXI_AWADDR;
  wire axi_interconnect_0_M07_AXI_AWREADY;
  wire axi_interconnect_0_M07_AXI_AWVALID;
  wire axi_interconnect_0_M07_AXI_BREADY;
  wire [1:0]axi_interconnect_0_M07_AXI_BRESP;
  wire axi_interconnect_0_M07_AXI_BVALID;
  wire [31:0]axi_interconnect_0_M07_AXI_RDATA;
  wire axi_interconnect_0_M07_AXI_RREADY;
  wire [1:0]axi_interconnect_0_M07_AXI_RRESP;
  wire axi_interconnect_0_M07_AXI_RVALID;
  wire [31:0]axi_interconnect_0_M07_AXI_WDATA;
  wire axi_interconnect_0_M07_AXI_WREADY;
  wire axi_interconnect_0_M07_AXI_WVALID;
  wire [31:0]axi_interconnect_0_M08_AXI_ARADDR;
  wire axi_interconnect_0_M08_AXI_ARREADY;
  wire [0:0]axi_interconnect_0_M08_AXI_ARVALID;
  wire [31:0]axi_interconnect_0_M08_AXI_AWADDR;
  wire axi_interconnect_0_M08_AXI_AWREADY;
  wire [0:0]axi_interconnect_0_M08_AXI_AWVALID;
  wire [0:0]axi_interconnect_0_M08_AXI_BREADY;
  wire [1:0]axi_interconnect_0_M08_AXI_BRESP;
  wire axi_interconnect_0_M08_AXI_BVALID;
  wire [31:0]axi_interconnect_0_M08_AXI_RDATA;
  wire [0:0]axi_interconnect_0_M08_AXI_RREADY;
  wire [1:0]axi_interconnect_0_M08_AXI_RRESP;
  wire axi_interconnect_0_M08_AXI_RVALID;
  wire [31:0]axi_interconnect_0_M08_AXI_WDATA;
  wire axi_interconnect_0_M08_AXI_WREADY;
  wire [3:0]axi_interconnect_0_M08_AXI_WSTRB;
  wire [0:0]axi_interconnect_0_M08_AXI_WVALID;
  wire [31:0]axi_interconnect_0_M09_AXI_ARADDR;
  wire axi_interconnect_0_M09_AXI_ARREADY;
  wire axi_interconnect_0_M09_AXI_ARVALID;
  wire [31:0]axi_interconnect_0_M09_AXI_AWADDR;
  wire axi_interconnect_0_M09_AXI_AWREADY;
  wire axi_interconnect_0_M09_AXI_AWVALID;
  wire axi_interconnect_0_M09_AXI_BREADY;
  wire [1:0]axi_interconnect_0_M09_AXI_BRESP;
  wire axi_interconnect_0_M09_AXI_BVALID;
  wire [31:0]axi_interconnect_0_M09_AXI_RDATA;
  wire axi_interconnect_0_M09_AXI_RREADY;
  wire [1:0]axi_interconnect_0_M09_AXI_RRESP;
  wire axi_interconnect_0_M09_AXI_RVALID;
  wire [31:0]axi_interconnect_0_M09_AXI_WDATA;
  wire axi_interconnect_0_M09_AXI_WREADY;
  wire axi_interconnect_0_M09_AXI_WVALID;
  wire [31:0]axi_interconnect_1_M00_AXI_ARADDR;
  wire [1:0]axi_interconnect_1_M00_AXI_ARBURST;
  wire [3:0]axi_interconnect_1_M00_AXI_ARCACHE;
  wire [7:0]axi_interconnect_1_M00_AXI_ARLEN;
  wire [0:0]axi_interconnect_1_M00_AXI_ARLOCK;
  wire [2:0]axi_interconnect_1_M00_AXI_ARPROT;
  wire [0:0]axi_interconnect_1_M00_AXI_ARREADY;
  wire [2:0]axi_interconnect_1_M00_AXI_ARSIZE;
  wire [0:0]axi_interconnect_1_M00_AXI_ARVALID;
  wire [31:0]axi_interconnect_1_M00_AXI_AWADDR;
  wire [1:0]axi_interconnect_1_M00_AXI_AWBURST;
  wire [3:0]axi_interconnect_1_M00_AXI_AWCACHE;
  wire [7:0]axi_interconnect_1_M00_AXI_AWLEN;
  wire [0:0]axi_interconnect_1_M00_AXI_AWLOCK;
  wire [2:0]axi_interconnect_1_M00_AXI_AWPROT;
  wire [0:0]axi_interconnect_1_M00_AXI_AWREADY;
  wire [2:0]axi_interconnect_1_M00_AXI_AWSIZE;
  wire [0:0]axi_interconnect_1_M00_AXI_AWVALID;
  wire [0:0]axi_interconnect_1_M00_AXI_BREADY;
  wire [1:0]axi_interconnect_1_M00_AXI_BRESP;
  wire [0:0]axi_interconnect_1_M00_AXI_BVALID;
  wire [127:0]axi_interconnect_1_M00_AXI_RDATA;
  wire [0:0]axi_interconnect_1_M00_AXI_RLAST;
  wire [0:0]axi_interconnect_1_M00_AXI_RREADY;
  wire [1:0]axi_interconnect_1_M00_AXI_RRESP;
  wire [0:0]axi_interconnect_1_M00_AXI_RVALID;
  wire [127:0]axi_interconnect_1_M00_AXI_WDATA;
  wire [0:0]axi_interconnect_1_M00_AXI_WLAST;
  wire [0:0]axi_interconnect_1_M00_AXI_WREADY;
  wire [15:0]axi_interconnect_1_M00_AXI_WSTRB;
  wire [0:0]axi_interconnect_1_M00_AXI_WVALID;
  wire [14:0]axi_interconnect_1_M01_AXI_ARADDR;
  wire [1:0]axi_interconnect_1_M01_AXI_ARBURST;
  wire [3:0]axi_interconnect_1_M01_AXI_ARCACHE;
  wire [7:0]axi_interconnect_1_M01_AXI_ARLEN;
  wire [0:0]axi_interconnect_1_M01_AXI_ARLOCK;
  wire [2:0]axi_interconnect_1_M01_AXI_ARPROT;
  wire axi_interconnect_1_M01_AXI_ARREADY;
  wire [2:0]axi_interconnect_1_M01_AXI_ARSIZE;
  wire axi_interconnect_1_M01_AXI_ARVALID;
  wire [14:0]axi_interconnect_1_M01_AXI_AWADDR;
  wire [1:0]axi_interconnect_1_M01_AXI_AWBURST;
  wire [3:0]axi_interconnect_1_M01_AXI_AWCACHE;
  wire [7:0]axi_interconnect_1_M01_AXI_AWLEN;
  wire [0:0]axi_interconnect_1_M01_AXI_AWLOCK;
  wire [2:0]axi_interconnect_1_M01_AXI_AWPROT;
  wire axi_interconnect_1_M01_AXI_AWREADY;
  wire [2:0]axi_interconnect_1_M01_AXI_AWSIZE;
  wire axi_interconnect_1_M01_AXI_AWVALID;
  wire axi_interconnect_1_M01_AXI_BREADY;
  wire [1:0]axi_interconnect_1_M01_AXI_BRESP;
  wire axi_interconnect_1_M01_AXI_BVALID;
  wire [31:0]axi_interconnect_1_M01_AXI_RDATA;
  wire axi_interconnect_1_M01_AXI_RLAST;
  wire axi_interconnect_1_M01_AXI_RREADY;
  wire [1:0]axi_interconnect_1_M01_AXI_RRESP;
  wire axi_interconnect_1_M01_AXI_RVALID;
  wire [31:0]axi_interconnect_1_M01_AXI_WDATA;
  wire axi_interconnect_1_M01_AXI_WLAST;
  wire axi_interconnect_1_M01_AXI_WREADY;
  wire [3:0]axi_interconnect_1_M01_AXI_WSTRB;
  wire axi_interconnect_1_M01_AXI_WVALID;
  wire [14:0]axi_interconnect_1_M02_AXI_ARADDR;
  wire [1:0]axi_interconnect_1_M02_AXI_ARBURST;
  wire [3:0]axi_interconnect_1_M02_AXI_ARCACHE;
  wire [7:0]axi_interconnect_1_M02_AXI_ARLEN;
  wire [0:0]axi_interconnect_1_M02_AXI_ARLOCK;
  wire [2:0]axi_interconnect_1_M02_AXI_ARPROT;
  wire axi_interconnect_1_M02_AXI_ARREADY;
  wire [2:0]axi_interconnect_1_M02_AXI_ARSIZE;
  wire axi_interconnect_1_M02_AXI_ARVALID;
  wire [14:0]axi_interconnect_1_M02_AXI_AWADDR;
  wire [1:0]axi_interconnect_1_M02_AXI_AWBURST;
  wire [3:0]axi_interconnect_1_M02_AXI_AWCACHE;
  wire [7:0]axi_interconnect_1_M02_AXI_AWLEN;
  wire [0:0]axi_interconnect_1_M02_AXI_AWLOCK;
  wire [2:0]axi_interconnect_1_M02_AXI_AWPROT;
  wire axi_interconnect_1_M02_AXI_AWREADY;
  wire [2:0]axi_interconnect_1_M02_AXI_AWSIZE;
  wire axi_interconnect_1_M02_AXI_AWVALID;
  wire axi_interconnect_1_M02_AXI_BREADY;
  wire [1:0]axi_interconnect_1_M02_AXI_BRESP;
  wire axi_interconnect_1_M02_AXI_BVALID;
  wire [31:0]axi_interconnect_1_M02_AXI_RDATA;
  wire axi_interconnect_1_M02_AXI_RLAST;
  wire axi_interconnect_1_M02_AXI_RREADY;
  wire [1:0]axi_interconnect_1_M02_AXI_RRESP;
  wire axi_interconnect_1_M02_AXI_RVALID;
  wire [31:0]axi_interconnect_1_M02_AXI_WDATA;
  wire axi_interconnect_1_M02_AXI_WLAST;
  wire axi_interconnect_1_M02_AXI_WREADY;
  wire [3:0]axi_interconnect_1_M02_AXI_WSTRB;
  wire axi_interconnect_1_M02_AXI_WVALID;
  wire [31:0]axis_ram_writer_0_m_axi_AWADDR;
  wire [1:0]axis_ram_writer_0_m_axi_AWBURST;
  wire [3:0]axis_ram_writer_0_m_axi_AWCACHE;
  wire [5:0]axis_ram_writer_0_m_axi_AWID;
  wire [3:0]axis_ram_writer_0_m_axi_AWLEN;
  wire axis_ram_writer_0_m_axi_AWREADY;
  wire [2:0]axis_ram_writer_0_m_axi_AWSIZE;
  wire axis_ram_writer_0_m_axi_AWVALID;
  wire axis_ram_writer_0_m_axi_BREADY;
  wire axis_ram_writer_0_m_axi_BVALID;
  wire [63:0]axis_ram_writer_0_m_axi_WDATA;
  wire [5:0]axis_ram_writer_0_m_axi_WID;
  wire axis_ram_writer_0_m_axi_WLAST;
  wire axis_ram_writer_0_m_axi_WREADY;
  wire [7:0]axis_ram_writer_0_m_axi_WSTRB;
  wire axis_ram_writer_0_m_axi_WVALID;
  wire clk_wiz_0_clk_internal;
  wire clk_wiz_0_locked;
  wire [31:0]image_version_dout;
  wire [14:0]processing_system7_0_DDR_ADDR;
  wire [2:0]processing_system7_0_DDR_BA;
  wire processing_system7_0_DDR_CAS_N;
  wire processing_system7_0_DDR_CKE;
  wire processing_system7_0_DDR_CK_N;
  wire processing_system7_0_DDR_CK_P;
  wire processing_system7_0_DDR_CS_N;
  wire [3:0]processing_system7_0_DDR_DM;
  wire [31:0]processing_system7_0_DDR_DQ;
  wire [3:0]processing_system7_0_DDR_DQS_N;
  wire [3:0]processing_system7_0_DDR_DQS_P;
  wire processing_system7_0_DDR_ODT;
  wire processing_system7_0_DDR_RAS_N;
  wire processing_system7_0_DDR_RESET_N;
  wire processing_system7_0_DDR_WE_N;
  wire processing_system7_0_FCLK_CLK0;
  wire processing_system7_0_FCLK_RESET0_N;
  wire processing_system7_0_FIXED_IO_DDR_VRN;
  wire processing_system7_0_FIXED_IO_DDR_VRP;
  wire [53:0]processing_system7_0_FIXED_IO_MIO;
  wire processing_system7_0_FIXED_IO_PS_CLK;
  wire processing_system7_0_FIXED_IO_PS_PORB;
  wire processing_system7_0_FIXED_IO_PS_SRSTB;
  wire [31:0]processing_system7_0_M_AXI_GP0_ARADDR;
  wire [1:0]processing_system7_0_M_AXI_GP0_ARBURST;
  wire [3:0]processing_system7_0_M_AXI_GP0_ARCACHE;
  wire [11:0]processing_system7_0_M_AXI_GP0_ARID;
  wire [3:0]processing_system7_0_M_AXI_GP0_ARLEN;
  wire [1:0]processing_system7_0_M_AXI_GP0_ARLOCK;
  wire [2:0]processing_system7_0_M_AXI_GP0_ARPROT;
  wire [3:0]processing_system7_0_M_AXI_GP0_ARQOS;
  wire processing_system7_0_M_AXI_GP0_ARREADY;
  wire [2:0]processing_system7_0_M_AXI_GP0_ARSIZE;
  wire processing_system7_0_M_AXI_GP0_ARVALID;
  wire [31:0]processing_system7_0_M_AXI_GP0_AWADDR;
  wire [1:0]processing_system7_0_M_AXI_GP0_AWBURST;
  wire [3:0]processing_system7_0_M_AXI_GP0_AWCACHE;
  wire [11:0]processing_system7_0_M_AXI_GP0_AWID;
  wire [3:0]processing_system7_0_M_AXI_GP0_AWLEN;
  wire [1:0]processing_system7_0_M_AXI_GP0_AWLOCK;
  wire [2:0]processing_system7_0_M_AXI_GP0_AWPROT;
  wire [3:0]processing_system7_0_M_AXI_GP0_AWQOS;
  wire processing_system7_0_M_AXI_GP0_AWREADY;
  wire [2:0]processing_system7_0_M_AXI_GP0_AWSIZE;
  wire processing_system7_0_M_AXI_GP0_AWVALID;
  wire [11:0]processing_system7_0_M_AXI_GP0_BID;
  wire processing_system7_0_M_AXI_GP0_BREADY;
  wire [1:0]processing_system7_0_M_AXI_GP0_BRESP;
  wire processing_system7_0_M_AXI_GP0_BVALID;
  wire [31:0]processing_system7_0_M_AXI_GP0_RDATA;
  wire [11:0]processing_system7_0_M_AXI_GP0_RID;
  wire processing_system7_0_M_AXI_GP0_RLAST;
  wire processing_system7_0_M_AXI_GP0_RREADY;
  wire [1:0]processing_system7_0_M_AXI_GP0_RRESP;
  wire processing_system7_0_M_AXI_GP0_RVALID;
  wire [31:0]processing_system7_0_M_AXI_GP0_WDATA;
  wire [11:0]processing_system7_0_M_AXI_GP0_WID;
  wire processing_system7_0_M_AXI_GP0_WLAST;
  wire processing_system7_0_M_AXI_GP0_WREADY;
  wire [3:0]processing_system7_0_M_AXI_GP0_WSTRB;
  wire processing_system7_0_M_AXI_GP0_WVALID;
  wire [31:0]processing_system7_0_M_AXI_GP1_ARADDR;
  wire [1:0]processing_system7_0_M_AXI_GP1_ARBURST;
  wire [3:0]processing_system7_0_M_AXI_GP1_ARCACHE;
  wire [11:0]processing_system7_0_M_AXI_GP1_ARID;
  wire [3:0]processing_system7_0_M_AXI_GP1_ARLEN;
  wire [1:0]processing_system7_0_M_AXI_GP1_ARLOCK;
  wire [2:0]processing_system7_0_M_AXI_GP1_ARPROT;
  wire [3:0]processing_system7_0_M_AXI_GP1_ARQOS;
  wire processing_system7_0_M_AXI_GP1_ARREADY;
  wire [2:0]processing_system7_0_M_AXI_GP1_ARSIZE;
  wire processing_system7_0_M_AXI_GP1_ARVALID;
  wire [31:0]processing_system7_0_M_AXI_GP1_AWADDR;
  wire [1:0]processing_system7_0_M_AXI_GP1_AWBURST;
  wire [3:0]processing_system7_0_M_AXI_GP1_AWCACHE;
  wire [11:0]processing_system7_0_M_AXI_GP1_AWID;
  wire [3:0]processing_system7_0_M_AXI_GP1_AWLEN;
  wire [1:0]processing_system7_0_M_AXI_GP1_AWLOCK;
  wire [2:0]processing_system7_0_M_AXI_GP1_AWPROT;
  wire [3:0]processing_system7_0_M_AXI_GP1_AWQOS;
  wire processing_system7_0_M_AXI_GP1_AWREADY;
  wire [2:0]processing_system7_0_M_AXI_GP1_AWSIZE;
  wire processing_system7_0_M_AXI_GP1_AWVALID;
  wire [11:0]processing_system7_0_M_AXI_GP1_BID;
  wire processing_system7_0_M_AXI_GP1_BREADY;
  wire [1:0]processing_system7_0_M_AXI_GP1_BRESP;
  wire processing_system7_0_M_AXI_GP1_BVALID;
  wire [31:0]processing_system7_0_M_AXI_GP1_RDATA;
  wire [11:0]processing_system7_0_M_AXI_GP1_RID;
  wire processing_system7_0_M_AXI_GP1_RLAST;
  wire processing_system7_0_M_AXI_GP1_RREADY;
  wire [1:0]processing_system7_0_M_AXI_GP1_RRESP;
  wire processing_system7_0_M_AXI_GP1_RVALID;
  wire [31:0]processing_system7_0_M_AXI_GP1_WDATA;
  wire [11:0]processing_system7_0_M_AXI_GP1_WID;
  wire processing_system7_0_M_AXI_GP1_WLAST;
  wire processing_system7_0_M_AXI_GP1_WREADY;
  wire [3:0]processing_system7_0_M_AXI_GP1_WSTRB;
  wire processing_system7_0_M_AXI_GP1_WVALID;
  wire [0:0]rst_ps7_0_125M_interconnect_aresetn;
  wire [0:0]rst_ps7_0_125M_peripheral_aresetn;
  wire [31:0]sts_data1_1;
  wire [127:0]sts_data_0_1;
  wire [31:0]sts_data_1;
  wire [63:0]trigger_counter_sts_1;
  wire [63:0]xlconcat_0_dout;
  wire [0:0]xlconstant_6_dout;

  assign Conn1_ARREADY = M02_AXI_arready;
  assign Conn1_AWREADY = M02_AXI_awready;
  assign Conn1_BRESP = M02_AXI_bresp[1:0];
  assign Conn1_BVALID = M02_AXI_bvalid;
  assign Conn1_RDATA = M02_AXI_rdata[31:0];
  assign Conn1_RRESP = M02_AXI_rresp[1:0];
  assign Conn1_RVALID = M02_AXI_rvalid;
  assign Conn1_WREADY = M02_AXI_wready;
  assign FCLK_CLK0 = processing_system7_0_FCLK_CLK0;
  assign FCLK_RESET0_N = processing_system7_0_FCLK_RESET0_N;
  assign M02_AXI_araddr[31:0] = Conn1_ARADDR;
  assign M02_AXI_arvalid = Conn1_ARVALID;
  assign M02_AXI_awaddr[31:0] = Conn1_AWADDR;
  assign M02_AXI_awvalid = Conn1_AWVALID;
  assign M02_AXI_bready = Conn1_BREADY;
  assign M02_AXI_rready = Conn1_RREADY;
  assign M02_AXI_wdata[31:0] = Conn1_WDATA;
  assign M02_AXI_wstrb[3:0] = Conn1_WSTRB;
  assign M02_AXI_wvalid = Conn1_WVALID;
  assign S_AXI_HP0_awready = axis_ram_writer_0_m_axi_AWREADY;
  assign S_AXI_HP0_bvalid = axis_ram_writer_0_m_axi_BVALID;
  assign S_AXI_HP0_wready = axis_ram_writer_0_m_axi_WREADY;
  assign awg_0_bram_araddr[14:0] = axi_interconnect_1_M01_AXI_ARADDR;
  assign awg_0_bram_arburst[1:0] = axi_interconnect_1_M01_AXI_ARBURST;
  assign awg_0_bram_arcache[3:0] = axi_interconnect_1_M01_AXI_ARCACHE;
  assign awg_0_bram_arlen[7:0] = axi_interconnect_1_M01_AXI_ARLEN;
  assign awg_0_bram_arlock[0] = axi_interconnect_1_M01_AXI_ARLOCK;
  assign awg_0_bram_arprot[2:0] = axi_interconnect_1_M01_AXI_ARPROT;
  assign awg_0_bram_arsize[2:0] = axi_interconnect_1_M01_AXI_ARSIZE;
  assign awg_0_bram_arvalid = axi_interconnect_1_M01_AXI_ARVALID;
  assign awg_0_bram_awaddr[14:0] = axi_interconnect_1_M01_AXI_AWADDR;
  assign awg_0_bram_awburst[1:0] = axi_interconnect_1_M01_AXI_AWBURST;
  assign awg_0_bram_awcache[3:0] = axi_interconnect_1_M01_AXI_AWCACHE;
  assign awg_0_bram_awlen[7:0] = axi_interconnect_1_M01_AXI_AWLEN;
  assign awg_0_bram_awlock[0] = axi_interconnect_1_M01_AXI_AWLOCK;
  assign awg_0_bram_awprot[2:0] = axi_interconnect_1_M01_AXI_AWPROT;
  assign awg_0_bram_awsize[2:0] = axi_interconnect_1_M01_AXI_AWSIZE;
  assign awg_0_bram_awvalid = axi_interconnect_1_M01_AXI_AWVALID;
  assign awg_0_bram_bready = axi_interconnect_1_M01_AXI_BREADY;
  assign awg_0_bram_rready = axi_interconnect_1_M01_AXI_RREADY;
  assign awg_0_bram_wdata[31:0] = axi_interconnect_1_M01_AXI_WDATA;
  assign awg_0_bram_wlast = axi_interconnect_1_M01_AXI_WLAST;
  assign awg_0_bram_wstrb[3:0] = axi_interconnect_1_M01_AXI_WSTRB;
  assign awg_0_bram_wvalid = axi_interconnect_1_M01_AXI_WVALID;
  assign awg_1_bram_araddr[14:0] = axi_interconnect_1_M02_AXI_ARADDR;
  assign awg_1_bram_arburst[1:0] = axi_interconnect_1_M02_AXI_ARBURST;
  assign awg_1_bram_arcache[3:0] = axi_interconnect_1_M02_AXI_ARCACHE;
  assign awg_1_bram_arlen[7:0] = axi_interconnect_1_M02_AXI_ARLEN;
  assign awg_1_bram_arlock[0] = axi_interconnect_1_M02_AXI_ARLOCK;
  assign awg_1_bram_arprot[2:0] = axi_interconnect_1_M02_AXI_ARPROT;
  assign awg_1_bram_arsize[2:0] = axi_interconnect_1_M02_AXI_ARSIZE;
  assign awg_1_bram_arvalid = axi_interconnect_1_M02_AXI_ARVALID;
  assign awg_1_bram_awaddr[14:0] = axi_interconnect_1_M02_AXI_AWADDR;
  assign awg_1_bram_awburst[1:0] = axi_interconnect_1_M02_AXI_AWBURST;
  assign awg_1_bram_awcache[3:0] = axi_interconnect_1_M02_AXI_AWCACHE;
  assign awg_1_bram_awlen[7:0] = axi_interconnect_1_M02_AXI_AWLEN;
  assign awg_1_bram_awlock[0] = axi_interconnect_1_M02_AXI_AWLOCK;
  assign awg_1_bram_awprot[2:0] = axi_interconnect_1_M02_AXI_AWPROT;
  assign awg_1_bram_awsize[2:0] = axi_interconnect_1_M02_AXI_AWSIZE;
  assign awg_1_bram_awvalid = axi_interconnect_1_M02_AXI_AWVALID;
  assign awg_1_bram_bready = axi_interconnect_1_M02_AXI_BREADY;
  assign awg_1_bram_rready = axi_interconnect_1_M02_AXI_RREADY;
  assign awg_1_bram_wdata[31:0] = axi_interconnect_1_M02_AXI_WDATA;
  assign awg_1_bram_wlast = axi_interconnect_1_M02_AXI_WLAST;
  assign awg_1_bram_wstrb[3:0] = axi_interconnect_1_M02_AXI_WSTRB;
  assign awg_1_bram_wvalid = axi_interconnect_1_M02_AXI_WVALID;
  assign axi_interconnect_1_M00_AXI_ARREADY = seq_bram_arready[0];
  assign axi_interconnect_1_M00_AXI_AWREADY = seq_bram_awready[0];
  assign axi_interconnect_1_M00_AXI_BRESP = seq_bram_bresp[1:0];
  assign axi_interconnect_1_M00_AXI_BVALID = seq_bram_bvalid[0];
  assign axi_interconnect_1_M00_AXI_RDATA = seq_bram_rdata[127:0];
  assign axi_interconnect_1_M00_AXI_RLAST = seq_bram_rlast[0];
  assign axi_interconnect_1_M00_AXI_RRESP = seq_bram_rresp[1:0];
  assign axi_interconnect_1_M00_AXI_RVALID = seq_bram_rvalid[0];
  assign axi_interconnect_1_M00_AXI_WREADY = seq_bram_wready[0];
  assign axi_interconnect_1_M01_AXI_ARREADY = awg_0_bram_arready;
  assign axi_interconnect_1_M01_AXI_AWREADY = awg_0_bram_awready;
  assign axi_interconnect_1_M01_AXI_BRESP = awg_0_bram_bresp[1:0];
  assign axi_interconnect_1_M01_AXI_BVALID = awg_0_bram_bvalid;
  assign axi_interconnect_1_M01_AXI_RDATA = awg_0_bram_rdata[31:0];
  assign axi_interconnect_1_M01_AXI_RLAST = awg_0_bram_rlast;
  assign axi_interconnect_1_M01_AXI_RRESP = awg_0_bram_rresp[1:0];
  assign axi_interconnect_1_M01_AXI_RVALID = awg_0_bram_rvalid;
  assign axi_interconnect_1_M01_AXI_WREADY = awg_0_bram_wready;
  assign axi_interconnect_1_M02_AXI_ARREADY = awg_1_bram_arready;
  assign axi_interconnect_1_M02_AXI_AWREADY = awg_1_bram_awready;
  assign axi_interconnect_1_M02_AXI_BRESP = awg_1_bram_bresp[1:0];
  assign axi_interconnect_1_M02_AXI_BVALID = awg_1_bram_bvalid;
  assign axi_interconnect_1_M02_AXI_RDATA = awg_1_bram_rdata[31:0];
  assign axi_interconnect_1_M02_AXI_RLAST = awg_1_bram_rlast;
  assign axi_interconnect_1_M02_AXI_RRESP = awg_1_bram_rresp[1:0];
  assign axi_interconnect_1_M02_AXI_RVALID = awg_1_bram_rvalid;
  assign axi_interconnect_1_M02_AXI_WREADY = awg_1_bram_wready;
  assign axis_ram_writer_0_m_axi_AWADDR = S_AXI_HP0_awaddr[31:0];
  assign axis_ram_writer_0_m_axi_AWBURST = S_AXI_HP0_awburst[1:0];
  assign axis_ram_writer_0_m_axi_AWCACHE = S_AXI_HP0_awcache[3:0];
  assign axis_ram_writer_0_m_axi_AWID = S_AXI_HP0_awid[5:0];
  assign axis_ram_writer_0_m_axi_AWLEN = S_AXI_HP0_awlen[3:0];
  assign axis_ram_writer_0_m_axi_AWSIZE = S_AXI_HP0_awsize[2:0];
  assign axis_ram_writer_0_m_axi_AWVALID = S_AXI_HP0_awvalid;
  assign axis_ram_writer_0_m_axi_BREADY = S_AXI_HP0_bready;
  assign axis_ram_writer_0_m_axi_WDATA = S_AXI_HP0_wdata[63:0];
  assign axis_ram_writer_0_m_axi_WID = S_AXI_HP0_wid[5:0];
  assign axis_ram_writer_0_m_axi_WLAST = S_AXI_HP0_wlast;
  assign axis_ram_writer_0_m_axi_WSTRB = S_AXI_HP0_wstrb[7:0];
  assign axis_ram_writer_0_m_axi_WVALID = S_AXI_HP0_wvalid;
  assign cfg_data[127:0] = axi_cfg_register_1_cfg_data2;
  assign clk_wiz_0_clk_internal = S_AXI_HP0_ACLK;
  assign clk_wiz_0_locked = dcm_locked;
  assign counter_trigger_cfg[95:0] = axi_cfg_register_axi_sts_register_counter_trigger_cfg_data;
  assign dac_cfg[1663:0] = axi_cfg_register_1_cfg_data1;
  assign peripheral_aresetn[0] = rst_ps7_0_125M_peripheral_aresetn;
  assign seq_bram_araddr[31:0] = axi_interconnect_1_M00_AXI_ARADDR;
  assign seq_bram_arburst[1:0] = axi_interconnect_1_M00_AXI_ARBURST;
  assign seq_bram_arcache[3:0] = axi_interconnect_1_M00_AXI_ARCACHE;
  assign seq_bram_arlen[7:0] = axi_interconnect_1_M00_AXI_ARLEN;
  assign seq_bram_arlock[0] = axi_interconnect_1_M00_AXI_ARLOCK;
  assign seq_bram_arprot[2:0] = axi_interconnect_1_M00_AXI_ARPROT;
  assign seq_bram_arsize[2:0] = axi_interconnect_1_M00_AXI_ARSIZE;
  assign seq_bram_arvalid[0] = axi_interconnect_1_M00_AXI_ARVALID;
  assign seq_bram_awaddr[31:0] = axi_interconnect_1_M00_AXI_AWADDR;
  assign seq_bram_awburst[1:0] = axi_interconnect_1_M00_AXI_AWBURST;
  assign seq_bram_awcache[3:0] = axi_interconnect_1_M00_AXI_AWCACHE;
  assign seq_bram_awlen[7:0] = axi_interconnect_1_M00_AXI_AWLEN;
  assign seq_bram_awlock[0] = axi_interconnect_1_M00_AXI_AWLOCK;
  assign seq_bram_awprot[2:0] = axi_interconnect_1_M00_AXI_AWPROT;
  assign seq_bram_awsize[2:0] = axi_interconnect_1_M00_AXI_AWSIZE;
  assign seq_bram_awvalid[0] = axi_interconnect_1_M00_AXI_AWVALID;
  assign seq_bram_bready[0] = axi_interconnect_1_M00_AXI_BREADY;
  assign seq_bram_rready[0] = axi_interconnect_1_M00_AXI_RREADY;
  assign seq_bram_wdata[127:0] = axi_interconnect_1_M00_AXI_WDATA;
  assign seq_bram_wlast[0] = axi_interconnect_1_M00_AXI_WLAST;
  assign seq_bram_wstrb[15:0] = axi_interconnect_1_M00_AXI_WSTRB;
  assign seq_bram_wvalid[0] = axi_interconnect_1_M00_AXI_WVALID;
  assign sts_data1_1 = curr_pdm_values[31:0];
  assign sts_data_0_1 = sts_data[127:0];
  assign sts_data_1 = reset_sts[31:0];
  assign trigger_counter_sts_1 = counter_trigger_sts[63:0];
  assign xlconcat_0_dout = adc_sts[63:0];
  system_axi_cfg_register_cfg_0 axi_cfg_register_cfg
       (.aclk(clk_wiz_0_clk_internal),
        .aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .cfg_data(axi_cfg_register_1_cfg_data2),
        .s_axi_araddr(axi_interconnect_0_M05_AXI_ARADDR),
        .s_axi_arready(axi_interconnect_0_M05_AXI_ARREADY),
        .s_axi_arvalid(axi_interconnect_0_M05_AXI_ARVALID),
        .s_axi_awaddr(axi_interconnect_0_M05_AXI_AWADDR),
        .s_axi_awready(axi_interconnect_0_M05_AXI_AWREADY),
        .s_axi_awvalid(axi_interconnect_0_M05_AXI_AWVALID),
        .s_axi_bready(axi_interconnect_0_M05_AXI_BREADY),
        .s_axi_bresp(axi_interconnect_0_M05_AXI_BRESP),
        .s_axi_bvalid(axi_interconnect_0_M05_AXI_BVALID),
        .s_axi_rdata(axi_interconnect_0_M05_AXI_RDATA),
        .s_axi_rready(axi_interconnect_0_M05_AXI_RREADY),
        .s_axi_rresp(axi_interconnect_0_M05_AXI_RRESP),
        .s_axi_rvalid(axi_interconnect_0_M05_AXI_RVALID),
        .s_axi_wdata(axi_interconnect_0_M05_AXI_WDATA),
        .s_axi_wready(axi_interconnect_0_M05_AXI_WREADY),
        .s_axi_wstrb(axi_interconnect_0_M05_AXI_WSTRB),
        .s_axi_wvalid(axi_interconnect_0_M05_AXI_WVALID));
  system_axi_cfg_register_counter_trigger_0 axi_cfg_register_counter_trigger
       (.aclk(clk_wiz_0_clk_internal),
        .aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .cfg_data(axi_cfg_register_axi_sts_register_counter_trigger_cfg_data),
        .s_axi_araddr(axi_interconnect_0_M08_AXI_ARADDR),
        .s_axi_arready(axi_interconnect_0_M08_AXI_ARREADY),
        .s_axi_arvalid(axi_interconnect_0_M08_AXI_ARVALID),
        .s_axi_awaddr(axi_interconnect_0_M08_AXI_AWADDR),
        .s_axi_awready(axi_interconnect_0_M08_AXI_AWREADY),
        .s_axi_awvalid(axi_interconnect_0_M08_AXI_AWVALID),
        .s_axi_bready(axi_interconnect_0_M08_AXI_BREADY),
        .s_axi_bresp(axi_interconnect_0_M08_AXI_BRESP),
        .s_axi_bvalid(axi_interconnect_0_M08_AXI_BVALID),
        .s_axi_rdata(axi_interconnect_0_M08_AXI_RDATA),
        .s_axi_rready(axi_interconnect_0_M08_AXI_RREADY),
        .s_axi_rresp(axi_interconnect_0_M08_AXI_RRESP),
        .s_axi_rvalid(axi_interconnect_0_M08_AXI_RVALID),
        .s_axi_wdata(axi_interconnect_0_M08_AXI_WDATA),
        .s_axi_wready(axi_interconnect_0_M08_AXI_WREADY),
        .s_axi_wstrb(axi_interconnect_0_M08_AXI_WSTRB),
        .s_axi_wvalid(axi_interconnect_0_M08_AXI_WVALID));
  system_axi_cfg_register_dac_0 axi_cfg_register_dac
       (.aclk(clk_wiz_0_clk_internal),
        .aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .cfg_data(axi_cfg_register_1_cfg_data1),
        .s_axi_araddr(axi_interconnect_0_M00_AXI_ARADDR),
        .s_axi_arready(axi_interconnect_0_M00_AXI_ARREADY),
        .s_axi_arvalid(axi_interconnect_0_M00_AXI_ARVALID),
        .s_axi_awaddr(axi_interconnect_0_M00_AXI_AWADDR),
        .s_axi_awready(axi_interconnect_0_M00_AXI_AWREADY),
        .s_axi_awvalid(axi_interconnect_0_M00_AXI_AWVALID),
        .s_axi_bready(axi_interconnect_0_M00_AXI_BREADY),
        .s_axi_bresp(axi_interconnect_0_M00_AXI_BRESP),
        .s_axi_bvalid(axi_interconnect_0_M00_AXI_BVALID),
        .s_axi_rdata(axi_interconnect_0_M00_AXI_RDATA),
        .s_axi_rready(axi_interconnect_0_M00_AXI_RREADY),
        .s_axi_rresp(axi_interconnect_0_M00_AXI_RRESP),
        .s_axi_rvalid(axi_interconnect_0_M00_AXI_RVALID),
        .s_axi_wdata(axi_interconnect_0_M00_AXI_WDATA),
        .s_axi_wready(axi_interconnect_0_M00_AXI_WREADY),
        .s_axi_wstrb(axi_interconnect_0_M00_AXI_WSTRB),
        .s_axi_wvalid(axi_interconnect_0_M00_AXI_WVALID));
  system_axi_interconnect_0_0 axi_interconnect_0
       (.ACLK(clk_wiz_0_clk_internal),
        .ARESETN(rst_ps7_0_125M_interconnect_aresetn),
        .M00_ACLK(clk_wiz_0_clk_internal),
        .M00_ARESETN(rst_ps7_0_125M_peripheral_aresetn),
        .M00_AXI_araddr(axi_interconnect_0_M00_AXI_ARADDR),
        .M00_AXI_arready(axi_interconnect_0_M00_AXI_ARREADY),
        .M00_AXI_arvalid(axi_interconnect_0_M00_AXI_ARVALID),
        .M00_AXI_awaddr(axi_interconnect_0_M00_AXI_AWADDR),
        .M00_AXI_awready(axi_interconnect_0_M00_AXI_AWREADY),
        .M00_AXI_awvalid(axi_interconnect_0_M00_AXI_AWVALID),
        .M00_AXI_bready(axi_interconnect_0_M00_AXI_BREADY),
        .M00_AXI_bresp(axi_interconnect_0_M00_AXI_BRESP),
        .M00_AXI_bvalid(axi_interconnect_0_M00_AXI_BVALID),
        .M00_AXI_rdata(axi_interconnect_0_M00_AXI_RDATA),
        .M00_AXI_rready(axi_interconnect_0_M00_AXI_RREADY),
        .M00_AXI_rresp(axi_interconnect_0_M00_AXI_RRESP),
        .M00_AXI_rvalid(axi_interconnect_0_M00_AXI_RVALID),
        .M00_AXI_wdata(axi_interconnect_0_M00_AXI_WDATA),
        .M00_AXI_wready(axi_interconnect_0_M00_AXI_WREADY),
        .M00_AXI_wstrb(axi_interconnect_0_M00_AXI_WSTRB),
        .M00_AXI_wvalid(axi_interconnect_0_M00_AXI_WVALID),
        .M01_ACLK(clk_wiz_0_clk_internal),
        .M01_ARESETN(rst_ps7_0_125M_peripheral_aresetn),
        .M01_AXI_araddr(axi_interconnect_0_M01_AXI_ARADDR),
        .M01_AXI_arready(axi_interconnect_0_M01_AXI_ARREADY),
        .M01_AXI_arvalid(axi_interconnect_0_M01_AXI_ARVALID),
        .M01_AXI_awaddr(axi_interconnect_0_M01_AXI_AWADDR),
        .M01_AXI_awready(axi_interconnect_0_M01_AXI_AWREADY),
        .M01_AXI_awvalid(axi_interconnect_0_M01_AXI_AWVALID),
        .M01_AXI_bready(axi_interconnect_0_M01_AXI_BREADY),
        .M01_AXI_bresp(axi_interconnect_0_M01_AXI_BRESP),
        .M01_AXI_bvalid(axi_interconnect_0_M01_AXI_BVALID),
        .M01_AXI_rdata(axi_interconnect_0_M01_AXI_RDATA),
        .M01_AXI_rready(axi_interconnect_0_M01_AXI_RREADY),
        .M01_AXI_rresp(axi_interconnect_0_M01_AXI_RRESP),
        .M01_AXI_rvalid(axi_interconnect_0_M01_AXI_RVALID),
        .M01_AXI_wdata(axi_interconnect_0_M01_AXI_WDATA),
        .M01_AXI_wready(axi_interconnect_0_M01_AXI_WREADY),
        .M01_AXI_wvalid(axi_interconnect_0_M01_AXI_WVALID),
        .M02_ACLK(clk_wiz_0_clk_internal),
        .M02_ARESETN(rst_ps7_0_125M_peripheral_aresetn),
        .M02_AXI_araddr(Conn1_ARADDR),
        .M02_AXI_arready(Conn1_ARREADY),
        .M02_AXI_arvalid(Conn1_ARVALID),
        .M02_AXI_awaddr(Conn1_AWADDR),
        .M02_AXI_awready(Conn1_AWREADY),
        .M02_AXI_awvalid(Conn1_AWVALID),
        .M02_AXI_bready(Conn1_BREADY),
        .M02_AXI_bresp(Conn1_BRESP),
        .M02_AXI_bvalid(Conn1_BVALID),
        .M02_AXI_rdata(Conn1_RDATA),
        .M02_AXI_rready(Conn1_RREADY),
        .M02_AXI_rresp(Conn1_RRESP),
        .M02_AXI_rvalid(Conn1_RVALID),
        .M02_AXI_wdata(Conn1_WDATA),
        .M02_AXI_wready(Conn1_WREADY),
        .M02_AXI_wstrb(Conn1_WSTRB),
        .M02_AXI_wvalid(Conn1_WVALID),
        .M03_ACLK(clk_wiz_0_clk_internal),
        .M03_ARESETN(rst_ps7_0_125M_peripheral_aresetn),
        .M03_AXI_araddr(axi_interconnect_0_M03_AXI_ARADDR),
        .M03_AXI_arready(axi_interconnect_0_M03_AXI_ARREADY),
        .M03_AXI_arvalid(axi_interconnect_0_M03_AXI_ARVALID),
        .M03_AXI_awaddr(axi_interconnect_0_M03_AXI_AWADDR),
        .M03_AXI_awready(axi_interconnect_0_M03_AXI_AWREADY),
        .M03_AXI_awvalid(axi_interconnect_0_M03_AXI_AWVALID),
        .M03_AXI_bready(axi_interconnect_0_M03_AXI_BREADY),
        .M03_AXI_bresp(axi_interconnect_0_M03_AXI_BRESP),
        .M03_AXI_bvalid(axi_interconnect_0_M03_AXI_BVALID),
        .M03_AXI_rdata(axi_interconnect_0_M03_AXI_RDATA),
        .M03_AXI_rready(axi_interconnect_0_M03_AXI_RREADY),
        .M03_AXI_rresp(axi_interconnect_0_M03_AXI_RRESP),
        .M03_AXI_rvalid(axi_interconnect_0_M03_AXI_RVALID),
        .M03_AXI_wdata(axi_interconnect_0_M03_AXI_WDATA),
        .M03_AXI_wready(axi_interconnect_0_M03_AXI_WREADY),
        .M03_AXI_wvalid(axi_interconnect_0_M03_AXI_WVALID),
        .M04_ACLK(clk_wiz_0_clk_internal),
        .M04_ARESETN(rst_ps7_0_125M_peripheral_aresetn),
        .M04_AXI_araddr(axi_interconnect_0_M04_AXI_ARADDR),
        .M04_AXI_arready(axi_interconnect_0_M04_AXI_ARREADY),
        .M04_AXI_arvalid(axi_interconnect_0_M04_AXI_ARVALID),
        .M04_AXI_awaddr(axi_interconnect_0_M04_AXI_AWADDR),
        .M04_AXI_awready(axi_interconnect_0_M04_AXI_AWREADY),
        .M04_AXI_awvalid(axi_interconnect_0_M04_AXI_AWVALID),
        .M04_AXI_bready(axi_interconnect_0_M04_AXI_BREADY),
        .M04_AXI_bresp(axi_interconnect_0_M04_AXI_BRESP),
        .M04_AXI_bvalid(axi_interconnect_0_M04_AXI_BVALID),
        .M04_AXI_rdata(axi_interconnect_0_M04_AXI_RDATA),
        .M04_AXI_rready(axi_interconnect_0_M04_AXI_RREADY),
        .M04_AXI_rresp(axi_interconnect_0_M04_AXI_RRESP),
        .M04_AXI_rvalid(axi_interconnect_0_M04_AXI_RVALID),
        .M04_AXI_wdata(axi_interconnect_0_M04_AXI_WDATA),
        .M04_AXI_wready(axi_interconnect_0_M04_AXI_WREADY),
        .M04_AXI_wvalid(axi_interconnect_0_M04_AXI_WVALID),
        .M05_ACLK(clk_wiz_0_clk_internal),
        .M05_ARESETN(rst_ps7_0_125M_peripheral_aresetn),
        .M05_AXI_araddr(axi_interconnect_0_M05_AXI_ARADDR),
        .M05_AXI_arready(axi_interconnect_0_M05_AXI_ARREADY),
        .M05_AXI_arvalid(axi_interconnect_0_M05_AXI_ARVALID),
        .M05_AXI_awaddr(axi_interconnect_0_M05_AXI_AWADDR),
        .M05_AXI_awready(axi_interconnect_0_M05_AXI_AWREADY),
        .M05_AXI_awvalid(axi_interconnect_0_M05_AXI_AWVALID),
        .M05_AXI_bready(axi_interconnect_0_M05_AXI_BREADY),
        .M05_AXI_bresp(axi_interconnect_0_M05_AXI_BRESP),
        .M05_AXI_bvalid(axi_interconnect_0_M05_AXI_BVALID),
        .M05_AXI_rdata(axi_interconnect_0_M05_AXI_RDATA),
        .M05_AXI_rready(axi_interconnect_0_M05_AXI_RREADY),
        .M05_AXI_rresp(axi_interconnect_0_M05_AXI_RRESP),
        .M05_AXI_rvalid(axi_interconnect_0_M05_AXI_RVALID),
        .M05_AXI_wdata(axi_interconnect_0_M05_AXI_WDATA),
        .M05_AXI_wready(axi_interconnect_0_M05_AXI_WREADY),
        .M05_AXI_wstrb(axi_interconnect_0_M05_AXI_WSTRB),
        .M05_AXI_wvalid(axi_interconnect_0_M05_AXI_WVALID),
        .M06_ACLK(clk_wiz_0_clk_internal),
        .M06_ARESETN(rst_ps7_0_125M_peripheral_aresetn),
        .M06_AXI_araddr(axi_interconnect_0_M06_AXI_ARADDR),
        .M06_AXI_arready(axi_interconnect_0_M06_AXI_ARREADY),
        .M06_AXI_arvalid(axi_interconnect_0_M06_AXI_ARVALID),
        .M06_AXI_awaddr(axi_interconnect_0_M06_AXI_AWADDR),
        .M06_AXI_awready(axi_interconnect_0_M06_AXI_AWREADY),
        .M06_AXI_awvalid(axi_interconnect_0_M06_AXI_AWVALID),
        .M06_AXI_bready(axi_interconnect_0_M06_AXI_BREADY),
        .M06_AXI_bresp(axi_interconnect_0_M06_AXI_BRESP),
        .M06_AXI_bvalid(axi_interconnect_0_M06_AXI_BVALID),
        .M06_AXI_rdata(axi_interconnect_0_M06_AXI_RDATA),
        .M06_AXI_rready(axi_interconnect_0_M06_AXI_RREADY),
        .M06_AXI_rresp(axi_interconnect_0_M06_AXI_RRESP),
        .M06_AXI_rvalid(axi_interconnect_0_M06_AXI_RVALID),
        .M06_AXI_wdata(axi_interconnect_0_M06_AXI_WDATA),
        .M06_AXI_wready(axi_interconnect_0_M06_AXI_WREADY),
        .M06_AXI_wvalid(axi_interconnect_0_M06_AXI_WVALID),
        .M07_ACLK(clk_wiz_0_clk_internal),
        .M07_ARESETN(rst_ps7_0_125M_peripheral_aresetn),
        .M07_AXI_araddr(axi_interconnect_0_M07_AXI_ARADDR),
        .M07_AXI_arready(axi_interconnect_0_M07_AXI_ARREADY),
        .M07_AXI_arvalid(axi_interconnect_0_M07_AXI_ARVALID),
        .M07_AXI_awaddr(axi_interconnect_0_M07_AXI_AWADDR),
        .M07_AXI_awready(axi_interconnect_0_M07_AXI_AWREADY),
        .M07_AXI_awvalid(axi_interconnect_0_M07_AXI_AWVALID),
        .M07_AXI_bready(axi_interconnect_0_M07_AXI_BREADY),
        .M07_AXI_bresp(axi_interconnect_0_M07_AXI_BRESP),
        .M07_AXI_bvalid(axi_interconnect_0_M07_AXI_BVALID),
        .M07_AXI_rdata(axi_interconnect_0_M07_AXI_RDATA),
        .M07_AXI_rready(axi_interconnect_0_M07_AXI_RREADY),
        .M07_AXI_rresp(axi_interconnect_0_M07_AXI_RRESP),
        .M07_AXI_rvalid(axi_interconnect_0_M07_AXI_RVALID),
        .M07_AXI_wdata(axi_interconnect_0_M07_AXI_WDATA),
        .M07_AXI_wready(axi_interconnect_0_M07_AXI_WREADY),
        .M07_AXI_wvalid(axi_interconnect_0_M07_AXI_WVALID),
        .M08_ACLK(clk_wiz_0_clk_internal),
        .M08_ARESETN(rst_ps7_0_125M_peripheral_aresetn),
        .M08_AXI_araddr(axi_interconnect_0_M08_AXI_ARADDR),
        .M08_AXI_arready(axi_interconnect_0_M08_AXI_ARREADY),
        .M08_AXI_arvalid(axi_interconnect_0_M08_AXI_ARVALID),
        .M08_AXI_awaddr(axi_interconnect_0_M08_AXI_AWADDR),
        .M08_AXI_awready(axi_interconnect_0_M08_AXI_AWREADY),
        .M08_AXI_awvalid(axi_interconnect_0_M08_AXI_AWVALID),
        .M08_AXI_bready(axi_interconnect_0_M08_AXI_BREADY),
        .M08_AXI_bresp(axi_interconnect_0_M08_AXI_BRESP),
        .M08_AXI_bvalid(axi_interconnect_0_M08_AXI_BVALID),
        .M08_AXI_rdata(axi_interconnect_0_M08_AXI_RDATA),
        .M08_AXI_rready(axi_interconnect_0_M08_AXI_RREADY),
        .M08_AXI_rresp(axi_interconnect_0_M08_AXI_RRESP),
        .M08_AXI_rvalid(axi_interconnect_0_M08_AXI_RVALID),
        .M08_AXI_wdata(axi_interconnect_0_M08_AXI_WDATA),
        .M08_AXI_wready(axi_interconnect_0_M08_AXI_WREADY),
        .M08_AXI_wstrb(axi_interconnect_0_M08_AXI_WSTRB),
        .M08_AXI_wvalid(axi_interconnect_0_M08_AXI_WVALID),
        .M09_ACLK(clk_wiz_0_clk_internal),
        .M09_ARESETN(rst_ps7_0_125M_peripheral_aresetn),
        .M09_AXI_araddr(axi_interconnect_0_M09_AXI_ARADDR),
        .M09_AXI_arready(axi_interconnect_0_M09_AXI_ARREADY),
        .M09_AXI_arvalid(axi_interconnect_0_M09_AXI_ARVALID),
        .M09_AXI_awaddr(axi_interconnect_0_M09_AXI_AWADDR),
        .M09_AXI_awready(axi_interconnect_0_M09_AXI_AWREADY),
        .M09_AXI_awvalid(axi_interconnect_0_M09_AXI_AWVALID),
        .M09_AXI_bready(axi_interconnect_0_M09_AXI_BREADY),
        .M09_AXI_bresp(axi_interconnect_0_M09_AXI_BRESP),
        .M09_AXI_bvalid(axi_interconnect_0_M09_AXI_BVALID),
        .M09_AXI_rdata(axi_interconnect_0_M09_AXI_RDATA),
        .M09_AXI_rready(axi_interconnect_0_M09_AXI_RREADY),
        .M09_AXI_rresp(axi_interconnect_0_M09_AXI_RRESP),
        .M09_AXI_rvalid(axi_interconnect_0_M09_AXI_RVALID),
        .M09_AXI_wdata(axi_interconnect_0_M09_AXI_WDATA),
        .M09_AXI_wready(axi_interconnect_0_M09_AXI_WREADY),
        .M09_AXI_wvalid(axi_interconnect_0_M09_AXI_WVALID),
        .S00_ACLK(clk_wiz_0_clk_internal),
        .S00_ARESETN(rst_ps7_0_125M_peripheral_aresetn),
        .S00_AXI_araddr(processing_system7_0_M_AXI_GP0_ARADDR),
        .S00_AXI_arburst(processing_system7_0_M_AXI_GP0_ARBURST),
        .S00_AXI_arcache(processing_system7_0_M_AXI_GP0_ARCACHE),
        .S00_AXI_arid(processing_system7_0_M_AXI_GP0_ARID),
        .S00_AXI_arlen(processing_system7_0_M_AXI_GP0_ARLEN),
        .S00_AXI_arlock(processing_system7_0_M_AXI_GP0_ARLOCK),
        .S00_AXI_arprot(processing_system7_0_M_AXI_GP0_ARPROT),
        .S00_AXI_arqos(processing_system7_0_M_AXI_GP0_ARQOS),
        .S00_AXI_arready(processing_system7_0_M_AXI_GP0_ARREADY),
        .S00_AXI_arsize(processing_system7_0_M_AXI_GP0_ARSIZE),
        .S00_AXI_arvalid(processing_system7_0_M_AXI_GP0_ARVALID),
        .S00_AXI_awaddr(processing_system7_0_M_AXI_GP0_AWADDR),
        .S00_AXI_awburst(processing_system7_0_M_AXI_GP0_AWBURST),
        .S00_AXI_awcache(processing_system7_0_M_AXI_GP0_AWCACHE),
        .S00_AXI_awid(processing_system7_0_M_AXI_GP0_AWID),
        .S00_AXI_awlen(processing_system7_0_M_AXI_GP0_AWLEN),
        .S00_AXI_awlock(processing_system7_0_M_AXI_GP0_AWLOCK),
        .S00_AXI_awprot(processing_system7_0_M_AXI_GP0_AWPROT),
        .S00_AXI_awqos(processing_system7_0_M_AXI_GP0_AWQOS),
        .S00_AXI_awready(processing_system7_0_M_AXI_GP0_AWREADY),
        .S00_AXI_awsize(processing_system7_0_M_AXI_GP0_AWSIZE),
        .S00_AXI_awvalid(processing_system7_0_M_AXI_GP0_AWVALID),
        .S00_AXI_bid(processing_system7_0_M_AXI_GP0_BID),
        .S00_AXI_bready(processing_system7_0_M_AXI_GP0_BREADY),
        .S00_AXI_bresp(processing_system7_0_M_AXI_GP0_BRESP),
        .S00_AXI_bvalid(processing_system7_0_M_AXI_GP0_BVALID),
        .S00_AXI_rdata(processing_system7_0_M_AXI_GP0_RDATA),
        .S00_AXI_rid(processing_system7_0_M_AXI_GP0_RID),
        .S00_AXI_rlast(processing_system7_0_M_AXI_GP0_RLAST),
        .S00_AXI_rready(processing_system7_0_M_AXI_GP0_RREADY),
        .S00_AXI_rresp(processing_system7_0_M_AXI_GP0_RRESP),
        .S00_AXI_rvalid(processing_system7_0_M_AXI_GP0_RVALID),
        .S00_AXI_wdata(processing_system7_0_M_AXI_GP0_WDATA),
        .S00_AXI_wid(processing_system7_0_M_AXI_GP0_WID),
        .S00_AXI_wlast(processing_system7_0_M_AXI_GP0_WLAST),
        .S00_AXI_wready(processing_system7_0_M_AXI_GP0_WREADY),
        .S00_AXI_wstrb(processing_system7_0_M_AXI_GP0_WSTRB),
        .S00_AXI_wvalid(processing_system7_0_M_AXI_GP0_WVALID));
  system_axi_interconnect_1_0 axi_interconnect_1
       (.ACLK(clk_wiz_0_clk_internal),
        .ARESETN(rst_ps7_0_125M_interconnect_aresetn),
        .M00_ACLK(clk_wiz_0_clk_internal),
        .M00_ARESETN(rst_ps7_0_125M_peripheral_aresetn),
        .M00_AXI_araddr(axi_interconnect_1_M00_AXI_ARADDR),
        .M00_AXI_arburst(axi_interconnect_1_M00_AXI_ARBURST),
        .M00_AXI_arcache(axi_interconnect_1_M00_AXI_ARCACHE),
        .M00_AXI_arlen(axi_interconnect_1_M00_AXI_ARLEN),
        .M00_AXI_arlock(axi_interconnect_1_M00_AXI_ARLOCK),
        .M00_AXI_arprot(axi_interconnect_1_M00_AXI_ARPROT),
        .M00_AXI_arready(axi_interconnect_1_M00_AXI_ARREADY),
        .M00_AXI_arsize(axi_interconnect_1_M00_AXI_ARSIZE),
        .M00_AXI_arvalid(axi_interconnect_1_M00_AXI_ARVALID),
        .M00_AXI_awaddr(axi_interconnect_1_M00_AXI_AWADDR),
        .M00_AXI_awburst(axi_interconnect_1_M00_AXI_AWBURST),
        .M00_AXI_awcache(axi_interconnect_1_M00_AXI_AWCACHE),
        .M00_AXI_awlen(axi_interconnect_1_M00_AXI_AWLEN),
        .M00_AXI_awlock(axi_interconnect_1_M00_AXI_AWLOCK),
        .M00_AXI_awprot(axi_interconnect_1_M00_AXI_AWPROT),
        .M00_AXI_awready(axi_interconnect_1_M00_AXI_AWREADY),
        .M00_AXI_awsize(axi_interconnect_1_M00_AXI_AWSIZE),
        .M00_AXI_awvalid(axi_interconnect_1_M00_AXI_AWVALID),
        .M00_AXI_bready(axi_interconnect_1_M00_AXI_BREADY),
        .M00_AXI_bresp(axi_interconnect_1_M00_AXI_BRESP),
        .M00_AXI_bvalid(axi_interconnect_1_M00_AXI_BVALID),
        .M00_AXI_rdata(axi_interconnect_1_M00_AXI_RDATA),
        .M00_AXI_rlast(axi_interconnect_1_M00_AXI_RLAST),
        .M00_AXI_rready(axi_interconnect_1_M00_AXI_RREADY),
        .M00_AXI_rresp(axi_interconnect_1_M00_AXI_RRESP),
        .M00_AXI_rvalid(axi_interconnect_1_M00_AXI_RVALID),
        .M00_AXI_wdata(axi_interconnect_1_M00_AXI_WDATA),
        .M00_AXI_wlast(axi_interconnect_1_M00_AXI_WLAST),
        .M00_AXI_wready(axi_interconnect_1_M00_AXI_WREADY),
        .M00_AXI_wstrb(axi_interconnect_1_M00_AXI_WSTRB),
        .M00_AXI_wvalid(axi_interconnect_1_M00_AXI_WVALID),
        .M01_ACLK(clk_wiz_0_clk_internal),
        .M01_ARESETN(rst_ps7_0_125M_peripheral_aresetn),
        .M01_AXI_araddr(axi_interconnect_1_M01_AXI_ARADDR),
        .M01_AXI_arburst(axi_interconnect_1_M01_AXI_ARBURST),
        .M01_AXI_arcache(axi_interconnect_1_M01_AXI_ARCACHE),
        .M01_AXI_arlen(axi_interconnect_1_M01_AXI_ARLEN),
        .M01_AXI_arlock(axi_interconnect_1_M01_AXI_ARLOCK),
        .M01_AXI_arprot(axi_interconnect_1_M01_AXI_ARPROT),
        .M01_AXI_arready(axi_interconnect_1_M01_AXI_ARREADY),
        .M01_AXI_arsize(axi_interconnect_1_M01_AXI_ARSIZE),
        .M01_AXI_arvalid(axi_interconnect_1_M01_AXI_ARVALID),
        .M01_AXI_awaddr(axi_interconnect_1_M01_AXI_AWADDR),
        .M01_AXI_awburst(axi_interconnect_1_M01_AXI_AWBURST),
        .M01_AXI_awcache(axi_interconnect_1_M01_AXI_AWCACHE),
        .M01_AXI_awlen(axi_interconnect_1_M01_AXI_AWLEN),
        .M01_AXI_awlock(axi_interconnect_1_M01_AXI_AWLOCK),
        .M01_AXI_awprot(axi_interconnect_1_M01_AXI_AWPROT),
        .M01_AXI_awready(axi_interconnect_1_M01_AXI_AWREADY),
        .M01_AXI_awsize(axi_interconnect_1_M01_AXI_AWSIZE),
        .M01_AXI_awvalid(axi_interconnect_1_M01_AXI_AWVALID),
        .M01_AXI_bready(axi_interconnect_1_M01_AXI_BREADY),
        .M01_AXI_bresp(axi_interconnect_1_M01_AXI_BRESP),
        .M01_AXI_bvalid(axi_interconnect_1_M01_AXI_BVALID),
        .M01_AXI_rdata(axi_interconnect_1_M01_AXI_RDATA),
        .M01_AXI_rlast(axi_interconnect_1_M01_AXI_RLAST),
        .M01_AXI_rready(axi_interconnect_1_M01_AXI_RREADY),
        .M01_AXI_rresp(axi_interconnect_1_M01_AXI_RRESP),
        .M01_AXI_rvalid(axi_interconnect_1_M01_AXI_RVALID),
        .M01_AXI_wdata(axi_interconnect_1_M01_AXI_WDATA),
        .M01_AXI_wlast(axi_interconnect_1_M01_AXI_WLAST),
        .M01_AXI_wready(axi_interconnect_1_M01_AXI_WREADY),
        .M01_AXI_wstrb(axi_interconnect_1_M01_AXI_WSTRB),
        .M01_AXI_wvalid(axi_interconnect_1_M01_AXI_WVALID),
        .M02_ACLK(clk_wiz_0_clk_internal),
        .M02_ARESETN(rst_ps7_0_125M_peripheral_aresetn),
        .M02_AXI_araddr(axi_interconnect_1_M02_AXI_ARADDR),
        .M02_AXI_arburst(axi_interconnect_1_M02_AXI_ARBURST),
        .M02_AXI_arcache(axi_interconnect_1_M02_AXI_ARCACHE),
        .M02_AXI_arlen(axi_interconnect_1_M02_AXI_ARLEN),
        .M02_AXI_arlock(axi_interconnect_1_M02_AXI_ARLOCK),
        .M02_AXI_arprot(axi_interconnect_1_M02_AXI_ARPROT),
        .M02_AXI_arready(axi_interconnect_1_M02_AXI_ARREADY),
        .M02_AXI_arsize(axi_interconnect_1_M02_AXI_ARSIZE),
        .M02_AXI_arvalid(axi_interconnect_1_M02_AXI_ARVALID),
        .M02_AXI_awaddr(axi_interconnect_1_M02_AXI_AWADDR),
        .M02_AXI_awburst(axi_interconnect_1_M02_AXI_AWBURST),
        .M02_AXI_awcache(axi_interconnect_1_M02_AXI_AWCACHE),
        .M02_AXI_awlen(axi_interconnect_1_M02_AXI_AWLEN),
        .M02_AXI_awlock(axi_interconnect_1_M02_AXI_AWLOCK),
        .M02_AXI_awprot(axi_interconnect_1_M02_AXI_AWPROT),
        .M02_AXI_awready(axi_interconnect_1_M02_AXI_AWREADY),
        .M02_AXI_awsize(axi_interconnect_1_M02_AXI_AWSIZE),
        .M02_AXI_awvalid(axi_interconnect_1_M02_AXI_AWVALID),
        .M02_AXI_bready(axi_interconnect_1_M02_AXI_BREADY),
        .M02_AXI_bresp(axi_interconnect_1_M02_AXI_BRESP),
        .M02_AXI_bvalid(axi_interconnect_1_M02_AXI_BVALID),
        .M02_AXI_rdata(axi_interconnect_1_M02_AXI_RDATA),
        .M02_AXI_rlast(axi_interconnect_1_M02_AXI_RLAST),
        .M02_AXI_rready(axi_interconnect_1_M02_AXI_RREADY),
        .M02_AXI_rresp(axi_interconnect_1_M02_AXI_RRESP),
        .M02_AXI_rvalid(axi_interconnect_1_M02_AXI_RVALID),
        .M02_AXI_wdata(axi_interconnect_1_M02_AXI_WDATA),
        .M02_AXI_wlast(axi_interconnect_1_M02_AXI_WLAST),
        .M02_AXI_wready(axi_interconnect_1_M02_AXI_WREADY),
        .M02_AXI_wstrb(axi_interconnect_1_M02_AXI_WSTRB),
        .M02_AXI_wvalid(axi_interconnect_1_M02_AXI_WVALID),
        .S00_ACLK(clk_wiz_0_clk_internal),
        .S00_ARESETN(rst_ps7_0_125M_peripheral_aresetn),
        .S00_AXI_araddr(processing_system7_0_M_AXI_GP1_ARADDR),
        .S00_AXI_arburst(processing_system7_0_M_AXI_GP1_ARBURST),
        .S00_AXI_arcache(processing_system7_0_M_AXI_GP1_ARCACHE),
        .S00_AXI_arid(processing_system7_0_M_AXI_GP1_ARID),
        .S00_AXI_arlen(processing_system7_0_M_AXI_GP1_ARLEN),
        .S00_AXI_arlock(processing_system7_0_M_AXI_GP1_ARLOCK),
        .S00_AXI_arprot(processing_system7_0_M_AXI_GP1_ARPROT),
        .S00_AXI_arqos(processing_system7_0_M_AXI_GP1_ARQOS),
        .S00_AXI_arready(processing_system7_0_M_AXI_GP1_ARREADY),
        .S00_AXI_arsize(processing_system7_0_M_AXI_GP1_ARSIZE),
        .S00_AXI_arvalid(processing_system7_0_M_AXI_GP1_ARVALID),
        .S00_AXI_awaddr(processing_system7_0_M_AXI_GP1_AWADDR),
        .S00_AXI_awburst(processing_system7_0_M_AXI_GP1_AWBURST),
        .S00_AXI_awcache(processing_system7_0_M_AXI_GP1_AWCACHE),
        .S00_AXI_awid(processing_system7_0_M_AXI_GP1_AWID),
        .S00_AXI_awlen(processing_system7_0_M_AXI_GP1_AWLEN),
        .S00_AXI_awlock(processing_system7_0_M_AXI_GP1_AWLOCK),
        .S00_AXI_awprot(processing_system7_0_M_AXI_GP1_AWPROT),
        .S00_AXI_awqos(processing_system7_0_M_AXI_GP1_AWQOS),
        .S00_AXI_awready(processing_system7_0_M_AXI_GP1_AWREADY),
        .S00_AXI_awsize(processing_system7_0_M_AXI_GP1_AWSIZE),
        .S00_AXI_awvalid(processing_system7_0_M_AXI_GP1_AWVALID),
        .S00_AXI_bid(processing_system7_0_M_AXI_GP1_BID),
        .S00_AXI_bready(processing_system7_0_M_AXI_GP1_BREADY),
        .S00_AXI_bresp(processing_system7_0_M_AXI_GP1_BRESP),
        .S00_AXI_bvalid(processing_system7_0_M_AXI_GP1_BVALID),
        .S00_AXI_rdata(processing_system7_0_M_AXI_GP1_RDATA),
        .S00_AXI_rid(processing_system7_0_M_AXI_GP1_RID),
        .S00_AXI_rlast(processing_system7_0_M_AXI_GP1_RLAST),
        .S00_AXI_rready(processing_system7_0_M_AXI_GP1_RREADY),
        .S00_AXI_rresp(processing_system7_0_M_AXI_GP1_RRESP),
        .S00_AXI_rvalid(processing_system7_0_M_AXI_GP1_RVALID),
        .S00_AXI_wdata(processing_system7_0_M_AXI_GP1_WDATA),
        .S00_AXI_wid(processing_system7_0_M_AXI_GP1_WID),
        .S00_AXI_wlast(processing_system7_0_M_AXI_GP1_WLAST),
        .S00_AXI_wready(processing_system7_0_M_AXI_GP1_WREADY),
        .S00_AXI_wstrb(processing_system7_0_M_AXI_GP1_WSTRB),
        .S00_AXI_wvalid(processing_system7_0_M_AXI_GP1_WVALID));
  system_axi_sts_register_DIOIn_0 axi_sts_register_DIOIn
       (.aclk(clk_wiz_0_clk_internal),
        .aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .s_axi_araddr(axi_interconnect_0_M03_AXI_ARADDR),
        .s_axi_arready(axi_interconnect_0_M03_AXI_ARREADY),
        .s_axi_arvalid(axi_interconnect_0_M03_AXI_ARVALID),
        .s_axi_awaddr(axi_interconnect_0_M03_AXI_AWADDR),
        .s_axi_awready(axi_interconnect_0_M03_AXI_AWREADY),
        .s_axi_awvalid(axi_interconnect_0_M03_AXI_AWVALID),
        .s_axi_bready(axi_interconnect_0_M03_AXI_BREADY),
        .s_axi_bresp(axi_interconnect_0_M03_AXI_BRESP),
        .s_axi_bvalid(axi_interconnect_0_M03_AXI_BVALID),
        .s_axi_rdata(axi_interconnect_0_M03_AXI_RDATA),
        .s_axi_rready(axi_interconnect_0_M03_AXI_RREADY),
        .s_axi_rresp(axi_interconnect_0_M03_AXI_RRESP),
        .s_axi_rvalid(axi_interconnect_0_M03_AXI_RVALID),
        .s_axi_wdata(axi_interconnect_0_M03_AXI_WDATA),
        .s_axi_wready(axi_interconnect_0_M03_AXI_WREADY),
        .s_axi_wvalid(axi_interconnect_0_M03_AXI_WVALID),
        .sts_data(sts_data_0_1));
  system_axi_sts_register_adc_0 axi_sts_register_adc
       (.aclk(clk_wiz_0_clk_internal),
        .aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .s_axi_araddr(axi_interconnect_0_M01_AXI_ARADDR),
        .s_axi_arready(axi_interconnect_0_M01_AXI_ARREADY),
        .s_axi_arvalid(axi_interconnect_0_M01_AXI_ARVALID),
        .s_axi_awaddr(axi_interconnect_0_M01_AXI_AWADDR),
        .s_axi_awready(axi_interconnect_0_M01_AXI_AWREADY),
        .s_axi_awvalid(axi_interconnect_0_M01_AXI_AWVALID),
        .s_axi_bready(axi_interconnect_0_M01_AXI_BREADY),
        .s_axi_bresp(axi_interconnect_0_M01_AXI_BRESP),
        .s_axi_bvalid(axi_interconnect_0_M01_AXI_BVALID),
        .s_axi_rdata(axi_interconnect_0_M01_AXI_RDATA),
        .s_axi_rready(axi_interconnect_0_M01_AXI_RREADY),
        .s_axi_rresp(axi_interconnect_0_M01_AXI_RRESP),
        .s_axi_rvalid(axi_interconnect_0_M01_AXI_RVALID),
        .s_axi_wdata(axi_interconnect_0_M01_AXI_WDATA),
        .s_axi_wready(axi_interconnect_0_M01_AXI_WREADY),
        .s_axi_wvalid(axi_interconnect_0_M01_AXI_WVALID),
        .sts_data(xlconcat_0_dout));
  system_axi_sts_register_counter_trigger_0 axi_sts_register_counter_trigger
       (.aclk(clk_wiz_0_clk_internal),
        .aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .s_axi_araddr(axi_interconnect_0_M07_AXI_ARADDR),
        .s_axi_arready(axi_interconnect_0_M07_AXI_ARREADY),
        .s_axi_arvalid(axi_interconnect_0_M07_AXI_ARVALID),
        .s_axi_awaddr(axi_interconnect_0_M07_AXI_AWADDR),
        .s_axi_awready(axi_interconnect_0_M07_AXI_AWREADY),
        .s_axi_awvalid(axi_interconnect_0_M07_AXI_AWVALID),
        .s_axi_bready(axi_interconnect_0_M07_AXI_BREADY),
        .s_axi_bresp(axi_interconnect_0_M07_AXI_BRESP),
        .s_axi_bvalid(axi_interconnect_0_M07_AXI_BVALID),
        .s_axi_rdata(axi_interconnect_0_M07_AXI_RDATA),
        .s_axi_rready(axi_interconnect_0_M07_AXI_RREADY),
        .s_axi_rresp(axi_interconnect_0_M07_AXI_RRESP),
        .s_axi_rvalid(axi_interconnect_0_M07_AXI_RVALID),
        .s_axi_wdata(axi_interconnect_0_M07_AXI_WDATA),
        .s_axi_wready(axi_interconnect_0_M07_AXI_WREADY),
        .s_axi_wvalid(axi_interconnect_0_M07_AXI_WVALID),
        .sts_data(trigger_counter_sts_1));
  system_axi_sts_register_image_version_0 axi_sts_register_image_version
       (.aclk(clk_wiz_0_clk_internal),
        .aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .s_axi_araddr(axi_interconnect_0_M09_AXI_ARADDR),
        .s_axi_arready(axi_interconnect_0_M09_AXI_ARREADY),
        .s_axi_arvalid(axi_interconnect_0_M09_AXI_ARVALID),
        .s_axi_awaddr(axi_interconnect_0_M09_AXI_AWADDR),
        .s_axi_awready(axi_interconnect_0_M09_AXI_AWREADY),
        .s_axi_awvalid(axi_interconnect_0_M09_AXI_AWVALID),
        .s_axi_bready(axi_interconnect_0_M09_AXI_BREADY),
        .s_axi_bresp(axi_interconnect_0_M09_AXI_BRESP),
        .s_axi_bvalid(axi_interconnect_0_M09_AXI_BVALID),
        .s_axi_rdata(axi_interconnect_0_M09_AXI_RDATA),
        .s_axi_rready(axi_interconnect_0_M09_AXI_RREADY),
        .s_axi_rresp(axi_interconnect_0_M09_AXI_RRESP),
        .s_axi_rvalid(axi_interconnect_0_M09_AXI_RVALID),
        .s_axi_wdata(axi_interconnect_0_M09_AXI_WDATA),
        .s_axi_wready(axi_interconnect_0_M09_AXI_WREADY),
        .s_axi_wvalid(axi_interconnect_0_M09_AXI_WVALID),
        .sts_data(image_version_dout));
  system_axi_sts_register_pdm_0 axi_sts_register_pdm
       (.aclk(clk_wiz_0_clk_internal),
        .aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .s_axi_araddr(axi_interconnect_0_M04_AXI_ARADDR),
        .s_axi_arready(axi_interconnect_0_M04_AXI_ARREADY),
        .s_axi_arvalid(axi_interconnect_0_M04_AXI_ARVALID),
        .s_axi_awaddr(axi_interconnect_0_M04_AXI_AWADDR),
        .s_axi_awready(axi_interconnect_0_M04_AXI_AWREADY),
        .s_axi_awvalid(axi_interconnect_0_M04_AXI_AWVALID),
        .s_axi_bready(axi_interconnect_0_M04_AXI_BREADY),
        .s_axi_bresp(axi_interconnect_0_M04_AXI_BRESP),
        .s_axi_bvalid(axi_interconnect_0_M04_AXI_BVALID),
        .s_axi_rdata(axi_interconnect_0_M04_AXI_RDATA),
        .s_axi_rready(axi_interconnect_0_M04_AXI_RREADY),
        .s_axi_rresp(axi_interconnect_0_M04_AXI_RRESP),
        .s_axi_rvalid(axi_interconnect_0_M04_AXI_RVALID),
        .s_axi_wdata(axi_interconnect_0_M04_AXI_WDATA),
        .s_axi_wready(axi_interconnect_0_M04_AXI_WREADY),
        .s_axi_wvalid(axi_interconnect_0_M04_AXI_WVALID),
        .sts_data(sts_data1_1));
  system_axi_sts_register_reset_0 axi_sts_register_reset
       (.aclk(clk_wiz_0_clk_internal),
        .aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .s_axi_araddr(axi_interconnect_0_M06_AXI_ARADDR),
        .s_axi_arready(axi_interconnect_0_M06_AXI_ARREADY),
        .s_axi_arvalid(axi_interconnect_0_M06_AXI_ARVALID),
        .s_axi_awaddr(axi_interconnect_0_M06_AXI_AWADDR),
        .s_axi_awready(axi_interconnect_0_M06_AXI_AWREADY),
        .s_axi_awvalid(axi_interconnect_0_M06_AXI_AWVALID),
        .s_axi_bready(axi_interconnect_0_M06_AXI_BREADY),
        .s_axi_bresp(axi_interconnect_0_M06_AXI_BRESP),
        .s_axi_bvalid(axi_interconnect_0_M06_AXI_BVALID),
        .s_axi_rdata(axi_interconnect_0_M06_AXI_RDATA),
        .s_axi_rready(axi_interconnect_0_M06_AXI_RREADY),
        .s_axi_rresp(axi_interconnect_0_M06_AXI_RRESP),
        .s_axi_rvalid(axi_interconnect_0_M06_AXI_RVALID),
        .s_axi_wdata(axi_interconnect_0_M06_AXI_WDATA),
        .s_axi_wready(axi_interconnect_0_M06_AXI_WREADY),
        .s_axi_wvalid(axi_interconnect_0_M06_AXI_WVALID),
        .sts_data(sts_data_1));
  system_image_version_0 image_version
       (.dout(image_version_dout));
  (* BMM_INFO_PROCESSOR = "arm > system sequencer/axi_bram_ctrl_0 system fourier_synth_standard/signal_compose/waveform_awg/axi_bram_ctrl_0 system fourier_synth_standard/signal_compose1/waveform_awg1/axi_bram_ctrl_0" *) 
  (* KEEP_HIERARCHY = "yes" *) 
  system_processing_system7_0_0 processing_system7_0
       (.DDR_Addr(DDR_addr[14:0]),
        .DDR_BankAddr(DDR_ba[2:0]),
        .DDR_CAS_n(DDR_cas_n),
        .DDR_CKE(DDR_cke),
        .DDR_CS_n(DDR_cs_n),
        .DDR_Clk(DDR_ck_p),
        .DDR_Clk_n(DDR_ck_n),
        .DDR_DM(DDR_dm[3:0]),
        .DDR_DQ(DDR_dq[31:0]),
        .DDR_DQS(DDR_dqs_p[3:0]),
        .DDR_DQS_n(DDR_dqs_n[3:0]),
        .DDR_DRSTB(DDR_reset_n),
        .DDR_ODT(DDR_odt),
        .DDR_RAS_n(DDR_ras_n),
        .DDR_VRN(FIXED_IO_ddr_vrn),
        .DDR_VRP(FIXED_IO_ddr_vrp),
        .DDR_WEB(DDR_we_n),
        .FCLK_CLK0(processing_system7_0_FCLK_CLK0),
        .FCLK_RESET0_N(processing_system7_0_FCLK_RESET0_N),
        .MIO(FIXED_IO_mio[53:0]),
        .M_AXI_GP0_ACLK(clk_wiz_0_clk_internal),
        .M_AXI_GP0_ARADDR(processing_system7_0_M_AXI_GP0_ARADDR),
        .M_AXI_GP0_ARBURST(processing_system7_0_M_AXI_GP0_ARBURST),
        .M_AXI_GP0_ARCACHE(processing_system7_0_M_AXI_GP0_ARCACHE),
        .M_AXI_GP0_ARID(processing_system7_0_M_AXI_GP0_ARID),
        .M_AXI_GP0_ARLEN(processing_system7_0_M_AXI_GP0_ARLEN),
        .M_AXI_GP0_ARLOCK(processing_system7_0_M_AXI_GP0_ARLOCK),
        .M_AXI_GP0_ARPROT(processing_system7_0_M_AXI_GP0_ARPROT),
        .M_AXI_GP0_ARQOS(processing_system7_0_M_AXI_GP0_ARQOS),
        .M_AXI_GP0_ARREADY(processing_system7_0_M_AXI_GP0_ARREADY),
        .M_AXI_GP0_ARSIZE(processing_system7_0_M_AXI_GP0_ARSIZE),
        .M_AXI_GP0_ARVALID(processing_system7_0_M_AXI_GP0_ARVALID),
        .M_AXI_GP0_AWADDR(processing_system7_0_M_AXI_GP0_AWADDR),
        .M_AXI_GP0_AWBURST(processing_system7_0_M_AXI_GP0_AWBURST),
        .M_AXI_GP0_AWCACHE(processing_system7_0_M_AXI_GP0_AWCACHE),
        .M_AXI_GP0_AWID(processing_system7_0_M_AXI_GP0_AWID),
        .M_AXI_GP0_AWLEN(processing_system7_0_M_AXI_GP0_AWLEN),
        .M_AXI_GP0_AWLOCK(processing_system7_0_M_AXI_GP0_AWLOCK),
        .M_AXI_GP0_AWPROT(processing_system7_0_M_AXI_GP0_AWPROT),
        .M_AXI_GP0_AWQOS(processing_system7_0_M_AXI_GP0_AWQOS),
        .M_AXI_GP0_AWREADY(processing_system7_0_M_AXI_GP0_AWREADY),
        .M_AXI_GP0_AWSIZE(processing_system7_0_M_AXI_GP0_AWSIZE),
        .M_AXI_GP0_AWVALID(processing_system7_0_M_AXI_GP0_AWVALID),
        .M_AXI_GP0_BID(processing_system7_0_M_AXI_GP0_BID),
        .M_AXI_GP0_BREADY(processing_system7_0_M_AXI_GP0_BREADY),
        .M_AXI_GP0_BRESP(processing_system7_0_M_AXI_GP0_BRESP),
        .M_AXI_GP0_BVALID(processing_system7_0_M_AXI_GP0_BVALID),
        .M_AXI_GP0_RDATA(processing_system7_0_M_AXI_GP0_RDATA),
        .M_AXI_GP0_RID(processing_system7_0_M_AXI_GP0_RID),
        .M_AXI_GP0_RLAST(processing_system7_0_M_AXI_GP0_RLAST),
        .M_AXI_GP0_RREADY(processing_system7_0_M_AXI_GP0_RREADY),
        .M_AXI_GP0_RRESP(processing_system7_0_M_AXI_GP0_RRESP),
        .M_AXI_GP0_RVALID(processing_system7_0_M_AXI_GP0_RVALID),
        .M_AXI_GP0_WDATA(processing_system7_0_M_AXI_GP0_WDATA),
        .M_AXI_GP0_WID(processing_system7_0_M_AXI_GP0_WID),
        .M_AXI_GP0_WLAST(processing_system7_0_M_AXI_GP0_WLAST),
        .M_AXI_GP0_WREADY(processing_system7_0_M_AXI_GP0_WREADY),
        .M_AXI_GP0_WSTRB(processing_system7_0_M_AXI_GP0_WSTRB),
        .M_AXI_GP0_WVALID(processing_system7_0_M_AXI_GP0_WVALID),
        .M_AXI_GP1_ACLK(clk_wiz_0_clk_internal),
        .M_AXI_GP1_ARADDR(processing_system7_0_M_AXI_GP1_ARADDR),
        .M_AXI_GP1_ARBURST(processing_system7_0_M_AXI_GP1_ARBURST),
        .M_AXI_GP1_ARCACHE(processing_system7_0_M_AXI_GP1_ARCACHE),
        .M_AXI_GP1_ARID(processing_system7_0_M_AXI_GP1_ARID),
        .M_AXI_GP1_ARLEN(processing_system7_0_M_AXI_GP1_ARLEN),
        .M_AXI_GP1_ARLOCK(processing_system7_0_M_AXI_GP1_ARLOCK),
        .M_AXI_GP1_ARPROT(processing_system7_0_M_AXI_GP1_ARPROT),
        .M_AXI_GP1_ARQOS(processing_system7_0_M_AXI_GP1_ARQOS),
        .M_AXI_GP1_ARREADY(processing_system7_0_M_AXI_GP1_ARREADY),
        .M_AXI_GP1_ARSIZE(processing_system7_0_M_AXI_GP1_ARSIZE),
        .M_AXI_GP1_ARVALID(processing_system7_0_M_AXI_GP1_ARVALID),
        .M_AXI_GP1_AWADDR(processing_system7_0_M_AXI_GP1_AWADDR),
        .M_AXI_GP1_AWBURST(processing_system7_0_M_AXI_GP1_AWBURST),
        .M_AXI_GP1_AWCACHE(processing_system7_0_M_AXI_GP1_AWCACHE),
        .M_AXI_GP1_AWID(processing_system7_0_M_AXI_GP1_AWID),
        .M_AXI_GP1_AWLEN(processing_system7_0_M_AXI_GP1_AWLEN),
        .M_AXI_GP1_AWLOCK(processing_system7_0_M_AXI_GP1_AWLOCK),
        .M_AXI_GP1_AWPROT(processing_system7_0_M_AXI_GP1_AWPROT),
        .M_AXI_GP1_AWQOS(processing_system7_0_M_AXI_GP1_AWQOS),
        .M_AXI_GP1_AWREADY(processing_system7_0_M_AXI_GP1_AWREADY),
        .M_AXI_GP1_AWSIZE(processing_system7_0_M_AXI_GP1_AWSIZE),
        .M_AXI_GP1_AWVALID(processing_system7_0_M_AXI_GP1_AWVALID),
        .M_AXI_GP1_BID(processing_system7_0_M_AXI_GP1_BID),
        .M_AXI_GP1_BREADY(processing_system7_0_M_AXI_GP1_BREADY),
        .M_AXI_GP1_BRESP(processing_system7_0_M_AXI_GP1_BRESP),
        .M_AXI_GP1_BVALID(processing_system7_0_M_AXI_GP1_BVALID),
        .M_AXI_GP1_RDATA(processing_system7_0_M_AXI_GP1_RDATA),
        .M_AXI_GP1_RID(processing_system7_0_M_AXI_GP1_RID),
        .M_AXI_GP1_RLAST(processing_system7_0_M_AXI_GP1_RLAST),
        .M_AXI_GP1_RREADY(processing_system7_0_M_AXI_GP1_RREADY),
        .M_AXI_GP1_RRESP(processing_system7_0_M_AXI_GP1_RRESP),
        .M_AXI_GP1_RVALID(processing_system7_0_M_AXI_GP1_RVALID),
        .M_AXI_GP1_WDATA(processing_system7_0_M_AXI_GP1_WDATA),
        .M_AXI_GP1_WID(processing_system7_0_M_AXI_GP1_WID),
        .M_AXI_GP1_WLAST(processing_system7_0_M_AXI_GP1_WLAST),
        .M_AXI_GP1_WREADY(processing_system7_0_M_AXI_GP1_WREADY),
        .M_AXI_GP1_WSTRB(processing_system7_0_M_AXI_GP1_WSTRB),
        .M_AXI_GP1_WVALID(processing_system7_0_M_AXI_GP1_WVALID),
        .PS_CLK(FIXED_IO_ps_clk),
        .PS_PORB(FIXED_IO_ps_porb),
        .PS_SRSTB(FIXED_IO_ps_srstb),
        .S_AXI_HP0_ACLK(clk_wiz_0_clk_internal),
        .S_AXI_HP0_ARADDR({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .S_AXI_HP0_ARBURST({1'b0,1'b1}),
        .S_AXI_HP0_ARCACHE({1'b0,1'b0,1'b1,1'b1}),
        .S_AXI_HP0_ARID({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .S_AXI_HP0_ARLEN({1'b0,1'b0,1'b0,1'b0}),
        .S_AXI_HP0_ARLOCK({1'b0,1'b0}),
        .S_AXI_HP0_ARPROT({1'b0,1'b0,1'b0}),
        .S_AXI_HP0_ARQOS({1'b0,1'b0,1'b0,1'b0}),
        .S_AXI_HP0_ARSIZE({1'b0,1'b1,1'b1}),
        .S_AXI_HP0_ARVALID(1'b0),
        .S_AXI_HP0_AWADDR(axis_ram_writer_0_m_axi_AWADDR),
        .S_AXI_HP0_AWBURST(axis_ram_writer_0_m_axi_AWBURST),
        .S_AXI_HP0_AWCACHE(axis_ram_writer_0_m_axi_AWCACHE),
        .S_AXI_HP0_AWID(axis_ram_writer_0_m_axi_AWID),
        .S_AXI_HP0_AWLEN(axis_ram_writer_0_m_axi_AWLEN),
        .S_AXI_HP0_AWLOCK({1'b0,1'b0}),
        .S_AXI_HP0_AWPROT({1'b0,1'b0,1'b0}),
        .S_AXI_HP0_AWQOS({1'b0,1'b0,1'b0,1'b0}),
        .S_AXI_HP0_AWREADY(axis_ram_writer_0_m_axi_AWREADY),
        .S_AXI_HP0_AWSIZE(axis_ram_writer_0_m_axi_AWSIZE),
        .S_AXI_HP0_AWVALID(axis_ram_writer_0_m_axi_AWVALID),
        .S_AXI_HP0_BREADY(axis_ram_writer_0_m_axi_BREADY),
        .S_AXI_HP0_BVALID(axis_ram_writer_0_m_axi_BVALID),
        .S_AXI_HP0_RDISSUECAP1_EN(1'b0),
        .S_AXI_HP0_RREADY(1'b0),
        .S_AXI_HP0_WDATA(axis_ram_writer_0_m_axi_WDATA),
        .S_AXI_HP0_WID(axis_ram_writer_0_m_axi_WID),
        .S_AXI_HP0_WLAST(axis_ram_writer_0_m_axi_WLAST),
        .S_AXI_HP0_WREADY(axis_ram_writer_0_m_axi_WREADY),
        .S_AXI_HP0_WRISSUECAP1_EN(1'b0),
        .S_AXI_HP0_WSTRB(axis_ram_writer_0_m_axi_WSTRB),
        .S_AXI_HP0_WVALID(axis_ram_writer_0_m_axi_WVALID));
  system_rst_ps7_0_125M_0 rst_ps7_0_125M
       (.aux_reset_in(1'b1),
        .dcm_locked(clk_wiz_0_locked),
        .ext_reset_in(xlconstant_6_dout),
        .interconnect_aresetn(rst_ps7_0_125M_interconnect_aresetn),
        .mb_debug_sys_rst(1'b0),
        .peripheral_aresetn(rst_ps7_0_125M_peripheral_aresetn),
        .slowest_sync_clk(clk_wiz_0_clk_internal));
  system_xlconstant_6_0 xlconstant_6
       (.dout(xlconstant_6_dout));
endmodule

module waveform_awg1_imp_1X2IPCG
   (S,
    S_AXI_araddr,
    S_AXI_arburst,
    S_AXI_arcache,
    S_AXI_arlen,
    S_AXI_arlock,
    S_AXI_arprot,
    S_AXI_arready,
    S_AXI_arsize,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awburst,
    S_AXI_awcache,
    S_AXI_awlen,
    S_AXI_awlock,
    S_AXI_awprot,
    S_AXI_awready,
    S_AXI_awsize,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rlast,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wlast,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid,
    aclk,
    aresetn,
    bram_aresetn,
    freq,
    phase);
  output [15:0]S;
  input [14:0]S_AXI_araddr;
  input [1:0]S_AXI_arburst;
  input [3:0]S_AXI_arcache;
  input [7:0]S_AXI_arlen;
  input [0:0]S_AXI_arlock;
  input [2:0]S_AXI_arprot;
  output S_AXI_arready;
  input [2:0]S_AXI_arsize;
  input S_AXI_arvalid;
  input [14:0]S_AXI_awaddr;
  input [1:0]S_AXI_awburst;
  input [3:0]S_AXI_awcache;
  input [7:0]S_AXI_awlen;
  input [0:0]S_AXI_awlock;
  input [2:0]S_AXI_awprot;
  output S_AXI_awready;
  input [2:0]S_AXI_awsize;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  output S_AXI_rlast;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  input S_AXI_wlast;
  output S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input S_AXI_wvalid;
  input aclk;
  input aresetn;
  input bram_aresetn;
  input [47:0]freq;
  input [47:0]phase;

  wire aresetn_1;
  wire [14:0]awg_bram_1_ARADDR;
  wire [1:0]awg_bram_1_ARBURST;
  wire [3:0]awg_bram_1_ARCACHE;
  wire [7:0]awg_bram_1_ARLEN;
  wire [0:0]awg_bram_1_ARLOCK;
  wire [2:0]awg_bram_1_ARPROT;
  wire awg_bram_1_ARREADY;
  wire [2:0]awg_bram_1_ARSIZE;
  wire awg_bram_1_ARVALID;
  wire [14:0]awg_bram_1_AWADDR;
  wire [1:0]awg_bram_1_AWBURST;
  wire [3:0]awg_bram_1_AWCACHE;
  wire [7:0]awg_bram_1_AWLEN;
  wire [0:0]awg_bram_1_AWLOCK;
  wire [2:0]awg_bram_1_AWPROT;
  wire awg_bram_1_AWREADY;
  wire [2:0]awg_bram_1_AWSIZE;
  wire awg_bram_1_AWVALID;
  wire awg_bram_1_BREADY;
  wire [1:0]awg_bram_1_BRESP;
  wire awg_bram_1_BVALID;
  wire [31:0]awg_bram_1_RDATA;
  wire awg_bram_1_RLAST;
  wire awg_bram_1_RREADY;
  wire [1:0]awg_bram_1_RRESP;
  wire awg_bram_1_RVALID;
  wire [31:0]awg_bram_1_WDATA;
  wire awg_bram_1_WLAST;
  wire awg_bram_1_WREADY;
  wire [3:0]awg_bram_1_WSTRB;
  wire awg_bram_1_WVALID;
  wire [14:0]axi_bram_ctrl_0_BRAM_PORTA_ADDR;
  wire axi_bram_ctrl_0_BRAM_PORTA_CLK;
  wire [31:0]axi_bram_ctrl_0_BRAM_PORTA_DIN;
  wire [31:0]axi_bram_ctrl_0_BRAM_PORTA_DOUT;
  wire axi_bram_ctrl_0_BRAM_PORTA_EN;
  wire axi_bram_ctrl_0_BRAM_PORTA_RST;
  wire [3:0]axi_bram_ctrl_0_BRAM_PORTA_WE;
  wire [95:0]axis_variable_0_M_AXIS_TDATA;
  wire axis_variable_0_M_AXIS_TVALID;
  wire [31:0]blk_mem_gen_0_doutb;
  wire bram_aresetn_1;
  wire clk_wiz_0_clk_internal;
  wire [47:0]dds_compiler_0_m_axis_phase_tdata;
  wire [12:0]element_slice_Dout;
  wire [0:0]enable_read_constant_dout;
  wire [47:0]freq_1;
  wire [0:0]odd_slice_Dout;
  wire [47:0]phase_1;
  wire [15:0]wave_awg_composer_0_wave_out;
  wire [95:0]xlconcat_0_dout;
  wire [31:0]xlconcat_1_dout;
  wire [16:0]xlconstant_0_dout;
  wire [1:0]xlconstant_1_dout;

  assign S[15:0] = wave_awg_composer_0_wave_out;
  assign S_AXI_arready = awg_bram_1_ARREADY;
  assign S_AXI_awready = awg_bram_1_AWREADY;
  assign S_AXI_bresp[1:0] = awg_bram_1_BRESP;
  assign S_AXI_bvalid = awg_bram_1_BVALID;
  assign S_AXI_rdata[31:0] = awg_bram_1_RDATA;
  assign S_AXI_rlast = awg_bram_1_RLAST;
  assign S_AXI_rresp[1:0] = awg_bram_1_RRESP;
  assign S_AXI_rvalid = awg_bram_1_RVALID;
  assign S_AXI_wready = awg_bram_1_WREADY;
  assign aresetn_1 = aresetn;
  assign awg_bram_1_ARADDR = S_AXI_araddr[14:0];
  assign awg_bram_1_ARBURST = S_AXI_arburst[1:0];
  assign awg_bram_1_ARCACHE = S_AXI_arcache[3:0];
  assign awg_bram_1_ARLEN = S_AXI_arlen[7:0];
  assign awg_bram_1_ARLOCK = S_AXI_arlock[0];
  assign awg_bram_1_ARPROT = S_AXI_arprot[2:0];
  assign awg_bram_1_ARSIZE = S_AXI_arsize[2:0];
  assign awg_bram_1_ARVALID = S_AXI_arvalid;
  assign awg_bram_1_AWADDR = S_AXI_awaddr[14:0];
  assign awg_bram_1_AWBURST = S_AXI_awburst[1:0];
  assign awg_bram_1_AWCACHE = S_AXI_awcache[3:0];
  assign awg_bram_1_AWLEN = S_AXI_awlen[7:0];
  assign awg_bram_1_AWLOCK = S_AXI_awlock[0];
  assign awg_bram_1_AWPROT = S_AXI_awprot[2:0];
  assign awg_bram_1_AWSIZE = S_AXI_awsize[2:0];
  assign awg_bram_1_AWVALID = S_AXI_awvalid;
  assign awg_bram_1_BREADY = S_AXI_bready;
  assign awg_bram_1_RREADY = S_AXI_rready;
  assign awg_bram_1_WDATA = S_AXI_wdata[31:0];
  assign awg_bram_1_WLAST = S_AXI_wlast;
  assign awg_bram_1_WSTRB = S_AXI_wstrb[3:0];
  assign awg_bram_1_WVALID = S_AXI_wvalid;
  assign bram_aresetn_1 = bram_aresetn;
  assign clk_wiz_0_clk_internal = aclk;
  assign freq_1 = freq[47:0];
  assign phase_1 = phase[47:0];
  (* BMM_INFO_ADDRESS_SPACE = "byte  0x80028000 32 > system fourier_synth_standard/signal_compose1/waveform_awg1/blk_mem_gen_0" *) 
  (* KEEP_HIERARCHY = "yes" *) 
  system_axi_bram_ctrl_0_1 axi_bram_ctrl_0
       (.bram_addr_a(axi_bram_ctrl_0_BRAM_PORTA_ADDR),
        .bram_clk_a(axi_bram_ctrl_0_BRAM_PORTA_CLK),
        .bram_en_a(axi_bram_ctrl_0_BRAM_PORTA_EN),
        .bram_rddata_a(axi_bram_ctrl_0_BRAM_PORTA_DOUT),
        .bram_rst_a(axi_bram_ctrl_0_BRAM_PORTA_RST),
        .bram_we_a(axi_bram_ctrl_0_BRAM_PORTA_WE),
        .bram_wrdata_a(axi_bram_ctrl_0_BRAM_PORTA_DIN),
        .s_axi_aclk(clk_wiz_0_clk_internal),
        .s_axi_araddr(awg_bram_1_ARADDR),
        .s_axi_arburst(awg_bram_1_ARBURST),
        .s_axi_arcache(awg_bram_1_ARCACHE),
        .s_axi_aresetn(bram_aresetn_1),
        .s_axi_arlen(awg_bram_1_ARLEN),
        .s_axi_arlock(awg_bram_1_ARLOCK),
        .s_axi_arprot(awg_bram_1_ARPROT),
        .s_axi_arready(awg_bram_1_ARREADY),
        .s_axi_arsize(awg_bram_1_ARSIZE),
        .s_axi_arvalid(awg_bram_1_ARVALID),
        .s_axi_awaddr(awg_bram_1_AWADDR),
        .s_axi_awburst(awg_bram_1_AWBURST),
        .s_axi_awcache(awg_bram_1_AWCACHE),
        .s_axi_awlen(awg_bram_1_AWLEN),
        .s_axi_awlock(awg_bram_1_AWLOCK),
        .s_axi_awprot(awg_bram_1_AWPROT),
        .s_axi_awready(awg_bram_1_AWREADY),
        .s_axi_awsize(awg_bram_1_AWSIZE),
        .s_axi_awvalid(awg_bram_1_AWVALID),
        .s_axi_bready(awg_bram_1_BREADY),
        .s_axi_bresp(awg_bram_1_BRESP),
        .s_axi_bvalid(awg_bram_1_BVALID),
        .s_axi_rdata(awg_bram_1_RDATA),
        .s_axi_rlast(awg_bram_1_RLAST),
        .s_axi_rready(awg_bram_1_RREADY),
        .s_axi_rresp(awg_bram_1_RRESP),
        .s_axi_rvalid(awg_bram_1_RVALID),
        .s_axi_wdata(awg_bram_1_WDATA),
        .s_axi_wlast(awg_bram_1_WLAST),
        .s_axi_wready(awg_bram_1_WREADY),
        .s_axi_wstrb(awg_bram_1_WSTRB),
        .s_axi_wvalid(awg_bram_1_WVALID));
  system_axis_variable_0_1 axis_variable_0
       (.aclk(clk_wiz_0_clk_internal),
        .aresetn(aresetn_1),
        .cfg_data(xlconcat_0_dout),
        .m_axis_tdata(axis_variable_0_M_AXIS_TDATA),
        .m_axis_tready(1'b1),
        .m_axis_tvalid(axis_variable_0_M_AXIS_TVALID));
  system_blk_mem_gen_0_1 blk_mem_gen_0
       (.addra({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,axi_bram_ctrl_0_BRAM_PORTA_ADDR}),
        .addrb(xlconcat_1_dout),
        .clka(axi_bram_ctrl_0_BRAM_PORTA_CLK),
        .clkb(clk_wiz_0_clk_internal),
        .dina(axi_bram_ctrl_0_BRAM_PORTA_DIN),
        .dinb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0}),
        .douta(axi_bram_ctrl_0_BRAM_PORTA_DOUT),
        .doutb(blk_mem_gen_0_doutb),
        .ena(axi_bram_ctrl_0_BRAM_PORTA_EN),
        .enb(enable_read_constant_dout),
        .rsta(axi_bram_ctrl_0_BRAM_PORTA_RST),
        .rstb(1'b0),
        .wea(axi_bram_ctrl_0_BRAM_PORTA_WE),
        .web({1'b0,1'b0,1'b0,1'b0}));
  system_dds_compiler_0_1 dds_compiler_0
       (.aclk(clk_wiz_0_clk_internal),
        .aresetn(aresetn_1),
        .m_axis_phase_tdata(dds_compiler_0_m_axis_phase_tdata),
        .s_axis_config_tdata(axis_variable_0_M_AXIS_TDATA),
        .s_axis_config_tvalid(axis_variable_0_M_AXIS_TVALID));
  system_element_slice_1 element_slice
       (.Din(dds_compiler_0_m_axis_phase_tdata),
        .Dout(element_slice_Dout));
  system_enable_read_constant_1 enable_read_constant
       (.dout(enable_read_constant_dout));
  system_odd_slice_1 odd_slice
       (.Din(dds_compiler_0_m_axis_phase_tdata),
        .Dout(odd_slice_Dout));
  system_to_32_bit_address_1 to_32_bit_address
       (.In0(xlconstant_1_dout),
        .In1(element_slice_Dout),
        .In2(xlconstant_0_dout),
        .dout(xlconcat_1_dout));
  system_wave_awg_composer_0_1 wave_awg_composer_0
       (.aclk(clk_wiz_0_clk_internal),
        .aresetn(aresetn_1),
        .odd(odd_slice_Dout),
        .wave_in(blk_mem_gen_0_doutb),
        .wave_out(wave_awg_composer_0_wave_out));
  system_xlconcat_0_3 xlconcat_0
       (.In0(freq_1),
        .In1(phase_1),
        .dout(xlconcat_0_dout));
  system_xlconstant_0_2 xlconstant_0
       (.dout(xlconstant_0_dout));
  system_xlconstant_1_2 xlconstant_1
       (.dout(xlconstant_1_dout));
endmodule

module waveform_awg_imp_1AIBZ32
   (S,
    S_AXI_araddr,
    S_AXI_arburst,
    S_AXI_arcache,
    S_AXI_arlen,
    S_AXI_arlock,
    S_AXI_arprot,
    S_AXI_arready,
    S_AXI_arsize,
    S_AXI_arvalid,
    S_AXI_awaddr,
    S_AXI_awburst,
    S_AXI_awcache,
    S_AXI_awlen,
    S_AXI_awlock,
    S_AXI_awprot,
    S_AXI_awready,
    S_AXI_awsize,
    S_AXI_awvalid,
    S_AXI_bready,
    S_AXI_bresp,
    S_AXI_bvalid,
    S_AXI_rdata,
    S_AXI_rlast,
    S_AXI_rready,
    S_AXI_rresp,
    S_AXI_rvalid,
    S_AXI_wdata,
    S_AXI_wlast,
    S_AXI_wready,
    S_AXI_wstrb,
    S_AXI_wvalid,
    aclk,
    aresetn,
    bram_aresetn,
    freq,
    phase);
  output [15:0]S;
  input [14:0]S_AXI_araddr;
  input [1:0]S_AXI_arburst;
  input [3:0]S_AXI_arcache;
  input [7:0]S_AXI_arlen;
  input [0:0]S_AXI_arlock;
  input [2:0]S_AXI_arprot;
  output S_AXI_arready;
  input [2:0]S_AXI_arsize;
  input S_AXI_arvalid;
  input [14:0]S_AXI_awaddr;
  input [1:0]S_AXI_awburst;
  input [3:0]S_AXI_awcache;
  input [7:0]S_AXI_awlen;
  input [0:0]S_AXI_awlock;
  input [2:0]S_AXI_awprot;
  output S_AXI_awready;
  input [2:0]S_AXI_awsize;
  input S_AXI_awvalid;
  input S_AXI_bready;
  output [1:0]S_AXI_bresp;
  output S_AXI_bvalid;
  output [31:0]S_AXI_rdata;
  output S_AXI_rlast;
  input S_AXI_rready;
  output [1:0]S_AXI_rresp;
  output S_AXI_rvalid;
  input [31:0]S_AXI_wdata;
  input S_AXI_wlast;
  output S_AXI_wready;
  input [3:0]S_AXI_wstrb;
  input S_AXI_wvalid;
  input aclk;
  input aresetn;
  input bram_aresetn;
  input [47:0]freq;
  input [47:0]phase;

  wire [14:0]S_AXI_1_ARADDR;
  wire [1:0]S_AXI_1_ARBURST;
  wire [3:0]S_AXI_1_ARCACHE;
  wire [7:0]S_AXI_1_ARLEN;
  wire [0:0]S_AXI_1_ARLOCK;
  wire [2:0]S_AXI_1_ARPROT;
  wire S_AXI_1_ARREADY;
  wire [2:0]S_AXI_1_ARSIZE;
  wire S_AXI_1_ARVALID;
  wire [14:0]S_AXI_1_AWADDR;
  wire [1:0]S_AXI_1_AWBURST;
  wire [3:0]S_AXI_1_AWCACHE;
  wire [7:0]S_AXI_1_AWLEN;
  wire [0:0]S_AXI_1_AWLOCK;
  wire [2:0]S_AXI_1_AWPROT;
  wire S_AXI_1_AWREADY;
  wire [2:0]S_AXI_1_AWSIZE;
  wire S_AXI_1_AWVALID;
  wire S_AXI_1_BREADY;
  wire [1:0]S_AXI_1_BRESP;
  wire S_AXI_1_BVALID;
  wire [31:0]S_AXI_1_RDATA;
  wire S_AXI_1_RLAST;
  wire S_AXI_1_RREADY;
  wire [1:0]S_AXI_1_RRESP;
  wire S_AXI_1_RVALID;
  wire [31:0]S_AXI_1_WDATA;
  wire S_AXI_1_WLAST;
  wire S_AXI_1_WREADY;
  wire [3:0]S_AXI_1_WSTRB;
  wire S_AXI_1_WVALID;
  wire aclk_1;
  wire aresetn_1;
  wire [14:0]axi_bram_ctrl_0_BRAM_PORTA_ADDR;
  wire axi_bram_ctrl_0_BRAM_PORTA_CLK;
  wire [31:0]axi_bram_ctrl_0_BRAM_PORTA_DIN;
  wire [31:0]axi_bram_ctrl_0_BRAM_PORTA_DOUT;
  wire axi_bram_ctrl_0_BRAM_PORTA_EN;
  wire axi_bram_ctrl_0_BRAM_PORTA_RST;
  wire [3:0]axi_bram_ctrl_0_BRAM_PORTA_WE;
  wire [95:0]axis_variable_0_M_AXIS_TDATA;
  wire axis_variable_0_M_AXIS_TVALID;
  wire [31:0]blk_mem_gen_0_doutb;
  wire bram_aresetn_1;
  wire [47:0]dds_compiler_0_m_axis_phase_tdata;
  wire [12:0]element_slice_Dout;
  wire [47:0]freq_1;
  wire [0:0]odd_slice_Dout;
  wire [47:0]phase_1;
  wire [15:0]wave_awg_composer_0_wave_out;
  wire [95:0]xlconcat_0_dout;
  wire [31:0]xlconcat_1_dout;
  wire [0:0]xlconstant_0_dout;
  wire [16:0]xlconstant_0_dout1;
  wire [1:0]xlconstant_1_dout;

  assign S[15:0] = wave_awg_composer_0_wave_out;
  assign S_AXI_1_ARADDR = S_AXI_araddr[14:0];
  assign S_AXI_1_ARBURST = S_AXI_arburst[1:0];
  assign S_AXI_1_ARCACHE = S_AXI_arcache[3:0];
  assign S_AXI_1_ARLEN = S_AXI_arlen[7:0];
  assign S_AXI_1_ARLOCK = S_AXI_arlock[0];
  assign S_AXI_1_ARPROT = S_AXI_arprot[2:0];
  assign S_AXI_1_ARSIZE = S_AXI_arsize[2:0];
  assign S_AXI_1_ARVALID = S_AXI_arvalid;
  assign S_AXI_1_AWADDR = S_AXI_awaddr[14:0];
  assign S_AXI_1_AWBURST = S_AXI_awburst[1:0];
  assign S_AXI_1_AWCACHE = S_AXI_awcache[3:0];
  assign S_AXI_1_AWLEN = S_AXI_awlen[7:0];
  assign S_AXI_1_AWLOCK = S_AXI_awlock[0];
  assign S_AXI_1_AWPROT = S_AXI_awprot[2:0];
  assign S_AXI_1_AWSIZE = S_AXI_awsize[2:0];
  assign S_AXI_1_AWVALID = S_AXI_awvalid;
  assign S_AXI_1_BREADY = S_AXI_bready;
  assign S_AXI_1_RREADY = S_AXI_rready;
  assign S_AXI_1_WDATA = S_AXI_wdata[31:0];
  assign S_AXI_1_WLAST = S_AXI_wlast;
  assign S_AXI_1_WSTRB = S_AXI_wstrb[3:0];
  assign S_AXI_1_WVALID = S_AXI_wvalid;
  assign S_AXI_arready = S_AXI_1_ARREADY;
  assign S_AXI_awready = S_AXI_1_AWREADY;
  assign S_AXI_bresp[1:0] = S_AXI_1_BRESP;
  assign S_AXI_bvalid = S_AXI_1_BVALID;
  assign S_AXI_rdata[31:0] = S_AXI_1_RDATA;
  assign S_AXI_rlast = S_AXI_1_RLAST;
  assign S_AXI_rresp[1:0] = S_AXI_1_RRESP;
  assign S_AXI_rvalid = S_AXI_1_RVALID;
  assign S_AXI_wready = S_AXI_1_WREADY;
  assign aclk_1 = aclk;
  assign aresetn_1 = aresetn;
  assign bram_aresetn_1 = bram_aresetn;
  assign freq_1 = freq[47:0];
  assign phase_1 = phase[47:0];
  (* BMM_INFO_ADDRESS_SPACE = "byte  0x80020000 32 > system fourier_synth_standard/signal_compose/waveform_awg/blk_mem_gen_0" *) 
  (* KEEP_HIERARCHY = "yes" *) 
  system_axi_bram_ctrl_0_0 axi_bram_ctrl_0
       (.bram_addr_a(axi_bram_ctrl_0_BRAM_PORTA_ADDR),
        .bram_clk_a(axi_bram_ctrl_0_BRAM_PORTA_CLK),
        .bram_en_a(axi_bram_ctrl_0_BRAM_PORTA_EN),
        .bram_rddata_a(axi_bram_ctrl_0_BRAM_PORTA_DOUT),
        .bram_rst_a(axi_bram_ctrl_0_BRAM_PORTA_RST),
        .bram_we_a(axi_bram_ctrl_0_BRAM_PORTA_WE),
        .bram_wrdata_a(axi_bram_ctrl_0_BRAM_PORTA_DIN),
        .s_axi_aclk(aclk_1),
        .s_axi_araddr(S_AXI_1_ARADDR),
        .s_axi_arburst(S_AXI_1_ARBURST),
        .s_axi_arcache(S_AXI_1_ARCACHE),
        .s_axi_aresetn(bram_aresetn_1),
        .s_axi_arlen(S_AXI_1_ARLEN),
        .s_axi_arlock(S_AXI_1_ARLOCK),
        .s_axi_arprot(S_AXI_1_ARPROT),
        .s_axi_arready(S_AXI_1_ARREADY),
        .s_axi_arsize(S_AXI_1_ARSIZE),
        .s_axi_arvalid(S_AXI_1_ARVALID),
        .s_axi_awaddr(S_AXI_1_AWADDR),
        .s_axi_awburst(S_AXI_1_AWBURST),
        .s_axi_awcache(S_AXI_1_AWCACHE),
        .s_axi_awlen(S_AXI_1_AWLEN),
        .s_axi_awlock(S_AXI_1_AWLOCK),
        .s_axi_awprot(S_AXI_1_AWPROT),
        .s_axi_awready(S_AXI_1_AWREADY),
        .s_axi_awsize(S_AXI_1_AWSIZE),
        .s_axi_awvalid(S_AXI_1_AWVALID),
        .s_axi_bready(S_AXI_1_BREADY),
        .s_axi_bresp(S_AXI_1_BRESP),
        .s_axi_bvalid(S_AXI_1_BVALID),
        .s_axi_rdata(S_AXI_1_RDATA),
        .s_axi_rlast(S_AXI_1_RLAST),
        .s_axi_rready(S_AXI_1_RREADY),
        .s_axi_rresp(S_AXI_1_RRESP),
        .s_axi_rvalid(S_AXI_1_RVALID),
        .s_axi_wdata(S_AXI_1_WDATA),
        .s_axi_wlast(S_AXI_1_WLAST),
        .s_axi_wready(S_AXI_1_WREADY),
        .s_axi_wstrb(S_AXI_1_WSTRB),
        .s_axi_wvalid(S_AXI_1_WVALID));
  system_axis_variable_0_0 axis_variable_0
       (.aclk(aclk_1),
        .aresetn(aresetn_1),
        .cfg_data(xlconcat_0_dout),
        .m_axis_tdata(axis_variable_0_M_AXIS_TDATA),
        .m_axis_tready(1'b1),
        .m_axis_tvalid(axis_variable_0_M_AXIS_TVALID));
  system_blk_mem_gen_0_0 blk_mem_gen_0
       (.addra({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,axi_bram_ctrl_0_BRAM_PORTA_ADDR}),
        .addrb(xlconcat_1_dout),
        .clka(axi_bram_ctrl_0_BRAM_PORTA_CLK),
        .clkb(aclk_1),
        .dina(axi_bram_ctrl_0_BRAM_PORTA_DIN),
        .dinb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0}),
        .douta(axi_bram_ctrl_0_BRAM_PORTA_DOUT),
        .doutb(blk_mem_gen_0_doutb),
        .ena(axi_bram_ctrl_0_BRAM_PORTA_EN),
        .enb(xlconstant_0_dout),
        .rsta(axi_bram_ctrl_0_BRAM_PORTA_RST),
        .rstb(1'b0),
        .wea(axi_bram_ctrl_0_BRAM_PORTA_WE),
        .web({1'b0,1'b0,1'b0,1'b0}));
  system_dds_compiler_0_0 dds_compiler_0
       (.aclk(aclk_1),
        .aresetn(aresetn_1),
        .m_axis_phase_tdata(dds_compiler_0_m_axis_phase_tdata),
        .s_axis_config_tdata(axis_variable_0_M_AXIS_TDATA),
        .s_axis_config_tvalid(axis_variable_0_M_AXIS_TVALID));
  system_element_slice_0 element_slice
       (.Din(dds_compiler_0_m_axis_phase_tdata),
        .Dout(element_slice_Dout));
  system_enable_read_constant_0 enable_read_constant
       (.dout(xlconstant_0_dout));
  system_odd_slice_0 odd_slice
       (.Din(dds_compiler_0_m_axis_phase_tdata),
        .Dout(odd_slice_Dout));
  system_to_32_bit_address_0 to_32_bit_address
       (.In0(xlconstant_1_dout),
        .In1(element_slice_Dout),
        .In2(xlconstant_0_dout1),
        .dout(xlconcat_1_dout));
  system_wave_awg_composer_0_0 wave_awg_composer_0
       (.aclk(aclk_1),
        .aresetn(aresetn_1),
        .odd(odd_slice_Dout),
        .wave_in(blk_mem_gen_0_doutb),
        .wave_out(wave_awg_composer_0_wave_out));
  system_xlconcat_0_2 xlconcat_0
       (.In0(freq_1),
        .In1(phase_1),
        .dout(xlconcat_0_dout));
  system_xlconstant_0_0 xlconstant_0
       (.dout(xlconstant_0_dout1));
  system_xlconstant_1_1 xlconstant_1
       (.dout(xlconstant_1_dout));
endmodule
