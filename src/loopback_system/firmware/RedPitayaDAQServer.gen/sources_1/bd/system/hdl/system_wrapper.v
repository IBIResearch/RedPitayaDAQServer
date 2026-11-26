//Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
//Date        : Tue Nov 24 07:24:05 2026
//Host        : Milu running 64-bit major release  (build 9200)
//Command     : generate_target system_wrapper.bd
//Design      : system_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module system_wrapper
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
  inout FIXED_IO_ddr_vrn;
  inout FIXED_IO_ddr_vrp;
  inout [53:0]FIXED_IO_mio;
  inout FIXED_IO_ps_clk;
  inout FIXED_IO_ps_porb;
  inout FIXED_IO_ps_srstb;
  input Vaux0_v_n;
  input Vaux0_v_p;
  input Vaux1_v_n;
  input Vaux1_v_p;
  input Vaux8_v_n;
  input Vaux8_v_p;
  input Vaux9_v_n;
  input Vaux9_v_p;
  input Vp_Vn_v_n;
  input Vp_Vn_v_p;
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
  input daisy_clk_i_clk_n;
  input daisy_clk_i_clk_p;
  output daisy_clk_o_clk_n;
  output daisy_clk_o_clk_p;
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

  wire [14:0]DDR_addr;
  wire [2:0]DDR_ba;
  wire DDR_cas_n;
  wire DDR_ck_n;
  wire DDR_ck_p;
  wire DDR_cke;
  wire DDR_cs_n;
  wire [3:0]DDR_dm;
  wire [31:0]DDR_dq;
  wire [3:0]DDR_dqs_n;
  wire [3:0]DDR_dqs_p;
  wire DDR_odt;
  wire DDR_ras_n;
  wire DDR_reset_n;
  wire DDR_we_n;
  wire FIXED_IO_ddr_vrn;
  wire FIXED_IO_ddr_vrp;
  wire [53:0]FIXED_IO_mio;
  wire FIXED_IO_ps_clk;
  wire FIXED_IO_ps_porb;
  wire FIXED_IO_ps_srstb;
  wire Vaux0_v_n;
  wire Vaux0_v_p;
  wire Vaux1_v_n;
  wire Vaux1_v_p;
  wire Vaux8_v_n;
  wire Vaux8_v_p;
  wire Vaux9_v_n;
  wire Vaux9_v_p;
  wire Vp_Vn_v_n;
  wire Vp_Vn_v_p;
  wire adc_clk_n_i;
  wire adc_clk_p_i;
  wire adc_csn_o;
  wire [13:0]adc_dat_a_i;
  wire [13:0]adc_dat_b_i;
  wire [0:0]adc_enc_n_o;
  wire [0:0]adc_enc_p_o;
  wire dac_clk_o;
  wire [13:0]dac_dat_o;
  wire [3:0]dac_pwm_o;
  wire dac_rst_o;
  wire dac_sel_o;
  wire dac_wrt_o;
  wire daisy_clk_i_clk_n;
  wire daisy_clk_i_clk_p;
  wire daisy_clk_o_clk_n;
  wire daisy_clk_o_clk_p;
  wire daisy_n_i;
  wire [0:0]daisy_n_o;
  wire daisy_p_i;
  wire [0:0]daisy_p_o;
  wire ext_DIO0_N;
  wire ext_DIO0_P;
  wire [0:0]ext_DIO1_N;
  wire ext_DIO1_P;
  wire ext_DIO2_N;
  wire ext_DIO2_P;
  wire ext_DIO3_N;
  wire ext_DIO3_P;
  wire ext_DIO4_N;
  wire ext_DIO4_P;
  wire ext_DIO5_N;
  wire ext_DIO5_P;
  wire ext_DIO6_N;
  wire ext_DIO6_P;
  wire ext_DIO7_N;
  wire ext_DIO7_P;
  wire [7:0]led_o;

  system system_i
       (.DDR_addr(DDR_addr),
        .DDR_ba(DDR_ba),
        .DDR_cas_n(DDR_cas_n),
        .DDR_ck_n(DDR_ck_n),
        .DDR_ck_p(DDR_ck_p),
        .DDR_cke(DDR_cke),
        .DDR_cs_n(DDR_cs_n),
        .DDR_dm(DDR_dm),
        .DDR_dq(DDR_dq),
        .DDR_dqs_n(DDR_dqs_n),
        .DDR_dqs_p(DDR_dqs_p),
        .DDR_odt(DDR_odt),
        .DDR_ras_n(DDR_ras_n),
        .DDR_reset_n(DDR_reset_n),
        .DDR_we_n(DDR_we_n),
        .FIXED_IO_ddr_vrn(FIXED_IO_ddr_vrn),
        .FIXED_IO_ddr_vrp(FIXED_IO_ddr_vrp),
        .FIXED_IO_mio(FIXED_IO_mio),
        .FIXED_IO_ps_clk(FIXED_IO_ps_clk),
        .FIXED_IO_ps_porb(FIXED_IO_ps_porb),
        .FIXED_IO_ps_srstb(FIXED_IO_ps_srstb),
        .Vaux0_v_n(Vaux0_v_n),
        .Vaux0_v_p(Vaux0_v_p),
        .Vaux1_v_n(Vaux1_v_n),
        .Vaux1_v_p(Vaux1_v_p),
        .Vaux8_v_n(Vaux8_v_n),
        .Vaux8_v_p(Vaux8_v_p),
        .Vaux9_v_n(Vaux9_v_n),
        .Vaux9_v_p(Vaux9_v_p),
        .Vp_Vn_v_n(Vp_Vn_v_n),
        .Vp_Vn_v_p(Vp_Vn_v_p),
        .adc_clk_n_i(adc_clk_n_i),
        .adc_clk_p_i(adc_clk_p_i),
        .adc_csn_o(adc_csn_o),
        .adc_dat_a_i(adc_dat_a_i),
        .adc_dat_b_i(adc_dat_b_i),
        .adc_enc_n_o(adc_enc_n_o),
        .adc_enc_p_o(adc_enc_p_o),
        .dac_clk_o(dac_clk_o),
        .dac_dat_o(dac_dat_o),
        .dac_pwm_o(dac_pwm_o),
        .dac_rst_o(dac_rst_o),
        .dac_sel_o(dac_sel_o),
        .dac_wrt_o(dac_wrt_o),
        .daisy_clk_i_clk_n(daisy_clk_i_clk_n),
        .daisy_clk_i_clk_p(daisy_clk_i_clk_p),
        .daisy_clk_o_clk_n(daisy_clk_o_clk_n),
        .daisy_clk_o_clk_p(daisy_clk_o_clk_p),
        .daisy_n_i(daisy_n_i),
        .daisy_n_o(daisy_n_o),
        .daisy_p_i(daisy_p_i),
        .daisy_p_o(daisy_p_o),
        .ext_DIO0_N(ext_DIO0_N),
        .ext_DIO0_P(ext_DIO0_P),
        .ext_DIO1_N(ext_DIO1_N),
        .ext_DIO1_P(ext_DIO1_P),
        .ext_DIO2_N(ext_DIO2_N),
        .ext_DIO2_P(ext_DIO2_P),
        .ext_DIO3_N(ext_DIO3_N),
        .ext_DIO3_P(ext_DIO3_P),
        .ext_DIO4_N(ext_DIO4_N),
        .ext_DIO4_P(ext_DIO4_P),
        .ext_DIO5_N(ext_DIO5_N),
        .ext_DIO5_P(ext_DIO5_P),
        .ext_DIO6_N(ext_DIO6_N),
        .ext_DIO6_P(ext_DIO6_P),
        .ext_DIO7_N(ext_DIO7_N),
        .ext_DIO7_P(ext_DIO7_P),
        .led_o(led_o));
endmodule
