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


// IP VLNV: xilinx.com:module_ref:amp_phase_ctrl:1.0
// IP Revision: 1

(* X_CORE_INFO = "amp_phase_ctrl,Vivado 2021.2" *)
(* CHECK_LICENSE_TYPE = "system_amp_phase_ctrl_0_0,amp_phase_ctrl,{}" *)
(* CORE_GENERATION_INFO = "system_amp_phase_ctrl_0_0,amp_phase_ctrl,{x_ipProduct=Vivado 2021.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=amp_phase_ctrl,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,FRAC=16}" *)
(* IP_DEFINITION_SOURCE = "module_ref" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module system_amp_phase_ctrl_0_0 (
  clk,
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
  meas_sts
);

(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *)
input wire clk;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *)
input wire aresetn;
input wire [15 : 0] amp_set;
input wire [47 : 0] phase_set;
input wire [47 : 0] ctrl_cfg;
input wire [47 : 0] target_cfg;
output wire [15 : 0] amp_out;
output wire [47 : 0] phase_out;
output wire [15 : 0] corr_amp_dbg;
output wire [21 : 0] corr_phase_dbg;
output wire [31 : 0] update_count;
input wire [95 : 0] meas_sts;

  amp_phase_ctrl #(
    .FRAC(16)
  ) inst (
    .clk(clk),
    .aresetn(aresetn),
    .amp_set(amp_set),
    .phase_set(phase_set),
    .ctrl_cfg(ctrl_cfg),
    .target_cfg(target_cfg),
    .amp_out(amp_out),
    .phase_out(phase_out),
    .corr_amp_dbg(corr_amp_dbg),
    .corr_phase_dbg(corr_phase_dbg),
    .update_count(update_count),
    .meas_sts(meas_sts)
  );
endmodule
