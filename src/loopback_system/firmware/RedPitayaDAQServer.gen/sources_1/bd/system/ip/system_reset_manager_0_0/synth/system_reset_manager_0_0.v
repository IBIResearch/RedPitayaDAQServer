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


// IP VLNV: xilinx.com:module_ref:reset_manager:1.0
// IP Revision: 1

(* X_CORE_INFO = "reset_manager,Vivado 2021.2" *)
(* CHECK_LICENSE_TYPE = "system_reset_manager_0_0,reset_manager,{}" *)
(* CORE_GENERATION_INFO = "system_reset_manager_0_0,reset_manager,{x_ipProduct=Vivado 2021.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=reset_manager,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,ALIVE_SIGNAL_LOW_TIME=100,ALIVE_SIGNAL_HIGH_TIME=10,RAMWRITER_DELAY=1}" *)
(* IP_DEFINITION_SOURCE = "module_ref" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module system_reset_manager_0_0 (
  clk,
  isMaster,
  peripheral_aresetn,
  reset_cfg,
  sata_trigger,
  sata_out,
  trigger,
  watchdog,
  instant_reset,
  write_to_ram_aresetn,
  keep_alive_aresetn,
  xadc_aresetn,
  fourier_synth_aresetn_1,
  fourier_synth_aresetn_2,
  pdm_aresetn,
  bram_aresetn,
  reset_sts,
  led,
  counter_trigger,
  ramping_cfg,
  ramp_state_0,
  ramp_state_1,
  ramping_enable,
  start_ramp_down,
  pdm_output_on,
  reset_ack,
  alive_signal,
  master_trigger
);

(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *)
input wire clk;
input wire isMaster;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME peripheral_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 peripheral_aresetn RST" *)
input wire peripheral_aresetn;
input wire [7 : 0] reset_cfg;
input wire sata_trigger;
output wire sata_out;
inout wire trigger;
inout wire watchdog;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME instant_reset, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 instant_reset RST" *)
inout wire instant_reset;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME write_to_ram_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 write_to_ram_aresetn RST" *)
output wire write_to_ram_aresetn;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME keep_alive_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 keep_alive_aresetn RST" *)
output wire keep_alive_aresetn;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME xadc_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 xadc_aresetn RST" *)
output wire xadc_aresetn;
output wire fourier_synth_aresetn_1;
output wire fourier_synth_aresetn_2;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME pdm_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 pdm_aresetn RST" *)
output wire pdm_aresetn;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME bram_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 bram_aresetn RST" *)
output wire bram_aresetn;
output wire [31 : 0] reset_sts;
output wire [7 : 0] led;
input wire counter_trigger;
input wire [7 : 0] ramping_cfg;
input wire [1 : 0] ramp_state_0;
input wire [1 : 0] ramp_state_1;
output wire [1 : 0] ramping_enable;
output wire [1 : 0] start_ramp_down;
output wire [3 : 0] pdm_output_on;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME reset_ack, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 reset_ack RST" *)
inout wire reset_ack;
inout wire alive_signal;
inout wire master_trigger;

  reset_manager #(
    .ALIVE_SIGNAL_LOW_TIME(100),
    .ALIVE_SIGNAL_HIGH_TIME(10),
    .RAMWRITER_DELAY(1)
  ) inst (
    .clk(clk),
    .isMaster(isMaster),
    .peripheral_aresetn(peripheral_aresetn),
    .reset_cfg(reset_cfg),
    .sata_trigger(sata_trigger),
    .sata_out(sata_out),
    .trigger(trigger),
    .watchdog(watchdog),
    .instant_reset(instant_reset),
    .write_to_ram_aresetn(write_to_ram_aresetn),
    .keep_alive_aresetn(keep_alive_aresetn),
    .xadc_aresetn(xadc_aresetn),
    .fourier_synth_aresetn_1(fourier_synth_aresetn_1),
    .fourier_synth_aresetn_2(fourier_synth_aresetn_2),
    .pdm_aresetn(pdm_aresetn),
    .bram_aresetn(bram_aresetn),
    .reset_sts(reset_sts),
    .led(led),
    .counter_trigger(counter_trigger),
    .ramping_cfg(ramping_cfg),
    .ramp_state_0(ramp_state_0),
    .ramp_state_1(ramp_state_1),
    .ramping_enable(ramping_enable),
    .start_ramp_down(start_ramp_down),
    .pdm_output_on(pdm_output_on),
    .reset_ack(reset_ack),
    .alive_signal(alive_signal),
    .master_trigger(master_trigger)
  );
endmodule
