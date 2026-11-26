// (c) Copyright 1995-2026 Xilinx, Inc. All rights reserved.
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
// 
// DO NOT MODIFY THIS FILE.


// IP VLNV: xilinx.com:module_ref:signal_cfg_slice:1.0
// IP Revision: 1

(* X_CORE_INFO = "signal_cfg_slice,Vivado 2021.2" *)
(* CHECK_LICENSE_TYPE = "system_signal_cfg_slice_0_1,signal_cfg_slice,{}" *)
(* CORE_GENERATION_INFO = "system_signal_cfg_slice_0_1,signal_cfg_slice,{x_ipProduct=Vivado 2021.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=signal_cfg_slice,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}" *)
(* IP_DEFINITION_SOURCE = "module_ref" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module system_signal_cfg_slice_0_1 (
  cfg_data,
  ramp_freq,
  offset,
  calib_scale,
  calib_offset,
  calib_limit_lower,
  calib_limit_upper,
  comp_0_cfg,
  comp_0_amp,
  comp_0_freq,
  comp_0_phase,
  comp_1_cfg,
  comp_1_amp,
  comp_1_freq,
  comp_1_phase,
  comp_2_cfg,
  comp_2_amp,
  comp_2_freq,
  comp_2_phase,
  comp_3_cfg,
  comp_3_amp,
  comp_3_freq,
  comp_3_phase
);

input wire [831 : 0] cfg_data;
output wire [47 : 0] ramp_freq;
output wire [15 : 0] offset;
output wire [15 : 0] calib_scale;
output wire [15 : 0] calib_offset;
output wire [15 : 0] calib_limit_lower;
output wire [15 : 0] calib_limit_upper;
output wire [47 : 0] comp_0_cfg;
output wire [15 : 0] comp_0_amp;
output wire [47 : 0] comp_0_freq;
output wire [47 : 0] comp_0_phase;
output wire [47 : 0] comp_1_cfg;
output wire [15 : 0] comp_1_amp;
output wire [47 : 0] comp_1_freq;
output wire [47 : 0] comp_1_phase;
output wire [47 : 0] comp_2_cfg;
output wire [15 : 0] comp_2_amp;
output wire [47 : 0] comp_2_freq;
output wire [47 : 0] comp_2_phase;
output wire [47 : 0] comp_3_cfg;
output wire [15 : 0] comp_3_amp;
output wire [47 : 0] comp_3_freq;
output wire [47 : 0] comp_3_phase;

  signal_cfg_slice inst (
    .cfg_data(cfg_data),
    .ramp_freq(ramp_freq),
    .offset(offset),
    .calib_scale(calib_scale),
    .calib_offset(calib_offset),
    .calib_limit_lower(calib_limit_lower),
    .calib_limit_upper(calib_limit_upper),
    .comp_0_cfg(comp_0_cfg),
    .comp_0_amp(comp_0_amp),
    .comp_0_freq(comp_0_freq),
    .comp_0_phase(comp_0_phase),
    .comp_1_cfg(comp_1_cfg),
    .comp_1_amp(comp_1_amp),
    .comp_1_freq(comp_1_freq),
    .comp_1_phase(comp_1_phase),
    .comp_2_cfg(comp_2_cfg),
    .comp_2_amp(comp_2_amp),
    .comp_2_freq(comp_2_freq),
    .comp_2_phase(comp_2_phase),
    .comp_3_cfg(comp_3_cfg),
    .comp_3_amp(comp_3_amp),
    .comp_3_freq(comp_3_freq),
    .comp_3_phase(comp_3_phase)
  );
endmodule
