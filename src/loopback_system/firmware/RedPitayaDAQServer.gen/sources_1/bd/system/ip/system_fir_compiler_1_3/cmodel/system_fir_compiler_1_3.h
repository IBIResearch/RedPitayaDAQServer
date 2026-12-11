
//------------------------------------------------------------------------------
// (c) Copyright 2014 Xilinx, Inc. All rights reserved.
//
// This file contains confidential and proprietary information
// of Xilinx, Inc. and is protected under U.S. and
// international copyright and other intellectual property
// laws.
//
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// Xilinx, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND XILINX HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) Xilinx shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or Xilinx had been advised of the
// possibility of the same.
//
// CRITICAL APPLICATIONS
// Xilinx products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of Xilinx products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
//
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
//------------------------------------------------------------------------------ 
//
// C Model configuration for the "system_fir_compiler_1_3" instance.
//
//------------------------------------------------------------------------------
//
// coefficients: 9.925103405823654e-6,-4.174363282738153e-5,-5.51901793488376e-5,7.368959088121815e-5,0.00015990473687184194,-6.76620396082366e-5,-0.0003346964692496276,-3.9313022473348724e-5,0.0005560562181887152,0.0003225578127550501,-0.0007467674417401369,-0.0008420592613214142,0.0007671235211513573,0.0016018044027042001,-0.00042717093620696226,-0.0025052594870282234,-0.00047306360426935745,0.0033218592560732216,0.002075564973101382,-0.003681857378456846,-0.004378381518006709,0.0031142208631228657,0.007150965272845437,-0.0011339320674475808,-0.009875779306823484,-0.0026274562840349655,0.01174025558643619,0.008267468617760211,-0.011694071059013518,-0.015463246390667961,0.008569880890248936,0.02335524917895585,-0.0012434662137906153,-0.030475702526067405,-0.011215696029381172,0.03468814181782342,0.029481462816320546,-0.03299020455574372,-0.05412187304631057,0.020670791935294395,0.08620564090140646,0.012279627206068015,-0.12872548525128363,-0.10014341802122498,0.18180203856402496,0.4770892664568863,0.47708926645688643,0.18180203856402533,-0.10014341802122484,-0.12872548525128372,0.012279627206067881,0.08620564090140649,0.02067079193529451,-0.05412187304631054,-0.0329902045557438,0.029481462816320483,0.03468814181782345,-0.01121569602938112,-0.030475702526067405,-0.0012434662137906513,0.02335524917895585,0.008569880890248972,-0.01546324639066795,-0.01169407105901354,0.008267468617760182,0.01174025558643619,-0.002627456284034945,-0.009875779306823478,-0.0011339320674475855,0.007150965272845437,0.0031142208631228757,-0.004378381518006705,-0.003681857378456855,0.0020755649731013692,0.003321859256073219,-0.0004730636042693505,-0.002505259487028216,-0.00042717093620696166,0.0016018044027042,0.0007671235211513586,-0.0008420592613214133,-0.0007467674417401388,0.00032255781275504627,0.0005560562181887131,-3.931302247334831e-5,-0.000334696469249626,-6.76620396082356e-5,0.00015990473687184224,7.368959088121812e-5,-5.519017934883768e-5,-4.174363282738155e-5,9.925103405823647e-6
// chanpats: 173
// name: system_fir_compiler_1_3
// filter_type: 2
// rate_change: 0
// interp_rate: 1
// decim_rate: 2
// zero_pack_factor: 1
// coeff_padding: 2
// num_coeffs: 92
// coeff_sets: 1
// reloadable: 0
// is_halfband: 0
// quantization: 1
// coeff_width: 24
// coeff_fract_width: 24
// chan_seq: 0
// num_channels: 1
// num_paths: 2
// data_width: 16
// data_fract_width: 0
// output_rounding_mode: 4
// output_width: 18
// output_fract_width: 0
// config_method: 0

const double system_fir_compiler_1_3_coefficients[92] = {9.925103405823654e-6,-4.174363282738153e-5,-5.51901793488376e-5,7.368959088121815e-5,0.00015990473687184194,-6.76620396082366e-5,-0.0003346964692496276,-3.9313022473348724e-5,0.0005560562181887152,0.0003225578127550501,-0.0007467674417401369,-0.0008420592613214142,0.0007671235211513573,0.0016018044027042001,-0.00042717093620696226,-0.0025052594870282234,-0.00047306360426935745,0.0033218592560732216,0.002075564973101382,-0.003681857378456846,-0.004378381518006709,0.0031142208631228657,0.007150965272845437,-0.0011339320674475808,-0.009875779306823484,-0.0026274562840349655,0.01174025558643619,0.008267468617760211,-0.011694071059013518,-0.015463246390667961,0.008569880890248936,0.02335524917895585,-0.0012434662137906153,-0.030475702526067405,-0.011215696029381172,0.03468814181782342,0.029481462816320546,-0.03299020455574372,-0.05412187304631057,0.020670791935294395,0.08620564090140646,0.012279627206068015,-0.12872548525128363,-0.10014341802122498,0.18180203856402496,0.4770892664568863,0.47708926645688643,0.18180203856402533,-0.10014341802122484,-0.12872548525128372,0.012279627206067881,0.08620564090140649,0.02067079193529451,-0.05412187304631054,-0.0329902045557438,0.029481462816320483,0.03468814181782345,-0.01121569602938112,-0.030475702526067405,-0.0012434662137906513,0.02335524917895585,0.008569880890248972,-0.01546324639066795,-0.01169407105901354,0.008267468617760182,0.01174025558643619,-0.002627456284034945,-0.009875779306823478,-0.0011339320674475855,0.007150965272845437,0.0031142208631228757,-0.004378381518006705,-0.003681857378456855,0.0020755649731013692,0.003321859256073219,-0.0004730636042693505,-0.002505259487028216,-0.00042717093620696166,0.0016018044027042,0.0007671235211513586,-0.0008420592613214133,-0.0007467674417401388,0.00032255781275504627,0.0005560562181887131,-3.931302247334831e-5,-0.000334696469249626,-6.76620396082356e-5,0.00015990473687184224,7.368959088121812e-5,-5.519017934883768e-5,-4.174363282738155e-5,9.925103405823647e-6};

const xip_fir_v7_2_pattern system_fir_compiler_1_3_chanpats[1] = {P_BASIC};

static xip_fir_v7_2_config gen_system_fir_compiler_1_3_config() {
  xip_fir_v7_2_config config;
  config.name                = "system_fir_compiler_1_3";
  config.filter_type         = 2;
  config.rate_change         = XIP_FIR_INTEGER_RATE;
  config.interp_rate         = 1;
  config.decim_rate          = 2;
  config.zero_pack_factor    = 1;
  config.coeff               = &system_fir_compiler_1_3_coefficients[0];
  config.coeff_padding       = 2;
  config.num_coeffs          = 92;
  config.coeff_sets          = 1;
  config.reloadable          = 0;
  config.is_halfband         = 0;
  config.quantization        = XIP_FIR_QUANTIZED_ONLY;
  config.coeff_width         = 24;
  config.coeff_fract_width   = 24;
  config.chan_seq            = XIP_FIR_BASIC_CHAN_SEQ;
  config.num_channels        = 1;
  config.init_pattern        = system_fir_compiler_1_3_chanpats[0];
  config.num_paths           = 2;
  config.data_width          = 16;
  config.data_fract_width    = 0;
  config.output_rounding_mode= XIP_FIR_CONVERGENT_EVEN;
  config.output_width        = 18;
  config.output_fract_width  = 0,
  config.config_method       = XIP_FIR_CONFIG_SINGLE;
  return config;
}

const xip_fir_v7_2_config system_fir_compiler_1_3_config = gen_system_fir_compiler_1_3_config();

