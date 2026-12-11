// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:37:56 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_reset_manager_0_0/system_reset_manager_0_0_sim_netlist.v
// Design      : system_reset_manager_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "system_reset_manager_0_0,reset_manager,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "reset_manager,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module system_reset_manager_0_0
   (clk,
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
    master_trigger);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input clk;
  input isMaster;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 peripheral_aresetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME peripheral_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input peripheral_aresetn;
  input [7:0]reset_cfg;
  input sata_trigger;
  output sata_out;
  inout trigger;
  inout watchdog;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 instant_reset RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME instant_reset, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) inout instant_reset;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 write_to_ram_aresetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME write_to_ram_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) output write_to_ram_aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 keep_alive_aresetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME keep_alive_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) output keep_alive_aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 xadc_aresetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME xadc_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) output xadc_aresetn;
  output fourier_synth_aresetn_1;
  output fourier_synth_aresetn_2;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 pdm_aresetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME pdm_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) output pdm_aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 bram_aresetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME bram_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) output bram_aresetn;
  output [31:0]reset_sts;
  output [7:0]led;
  input counter_trigger;
  input [7:0]ramping_cfg;
  input [1:0]ramp_state_0;
  input [1:0]ramp_state_1;
  output [1:0]ramping_enable;
  output [1:0]start_ramp_down;
  output [3:0]pdm_output_on;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 reset_ack RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME reset_ack, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) inout reset_ack;
  inout alive_signal;
  inout master_trigger;

  wire \<const0> ;
  (* DRIVE = "8" *) (* IBUF_LOW_PWR *) (* IOSTANDARD = "LVCMOS33" *) 
  (* SLEW = "FAST" *) wire alive_signal;
  wire clk;
  wire counter_trigger;
  wire fourier_synth_aresetn_1;
  wire fourier_synth_aresetn_2;
  (* DRIVE = "8" *) (* IBUF_LOW_PWR *) (* IOSTANDARD = "LVCMOS33" *) 
  (* SLEW = "FAST" *) wire instant_reset;
  wire isMaster;
  wire keep_alive_aresetn;
  wire [6:0]\^led ;
  (* DRIVE = "8" *) (* IBUF_LOW_PWR *) (* IOSTANDARD = "LVCMOS33" *) 
  (* SLEW = "FAST" *) wire master_trigger;
  wire peripheral_aresetn;
  wire [1:0]ramp_state_0;
  wire [1:0]ramp_state_1;
  wire [7:0]ramping_cfg;
  (* DRIVE = "8" *) (* IBUF_LOW_PWR *) (* IOSTANDARD = "LVCMOS33" *) 
  (* SLEW = "FAST" *) wire reset_ack;
  wire [7:0]reset_cfg;
  wire [8:1]\^reset_sts ;
  wire sata_out;
  wire sata_trigger;
  wire [1:0]start_ramp_down;
  (* DRIVE = "8" *) (* IBUF_LOW_PWR *) (* IOSTANDARD = "LVCMOS33" *) 
  (* SLEW = "FAST" *) wire trigger;
  (* DRIVE = "8" *) (* IBUF_LOW_PWR *) (* IOSTANDARD = "LVCMOS33" *) 
  (* SLEW = "FAST" *) wire watchdog;

  assign bram_aresetn = \^led [4];
  assign led[7] = \^reset_sts [7];
  assign led[6] = \^led [6];
  assign led[5] = \^reset_sts [5];
  assign led[4:2] = \^led [4:2];
  assign led[1] = \^reset_sts [1];
  assign led[0] = \^led [0];
  assign pdm_aresetn = \^led [2];
  assign pdm_output_on[3] = \^reset_sts [1];
  assign pdm_output_on[2] = \^reset_sts [1];
  assign pdm_output_on[1] = \^reset_sts [1];
  assign pdm_output_on[0] = \^reset_sts [1];
  assign ramping_enable[1:0] = ramping_cfg[1:0];
  assign reset_sts[31] = \<const0> ;
  assign reset_sts[30] = \<const0> ;
  assign reset_sts[29] = \<const0> ;
  assign reset_sts[28] = \<const0> ;
  assign reset_sts[27] = \<const0> ;
  assign reset_sts[26] = \<const0> ;
  assign reset_sts[25] = \<const0> ;
  assign reset_sts[24] = \<const0> ;
  assign reset_sts[23] = \<const0> ;
  assign reset_sts[22:21] = ramp_state_1;
  assign reset_sts[20] = ramping_cfg[1];
  assign reset_sts[19] = \<const0> ;
  assign reset_sts[18:17] = ramp_state_0;
  assign reset_sts[16] = ramping_cfg[0];
  assign reset_sts[15] = \<const0> ;
  assign reset_sts[14] = \<const0> ;
  assign reset_sts[13] = \<const0> ;
  assign reset_sts[12] = \<const0> ;
  assign reset_sts[11] = \<const0> ;
  assign reset_sts[10] = \<const0> ;
  assign reset_sts[9] = \<const0> ;
  assign reset_sts[8:7] = \^reset_sts [8:7];
  assign reset_sts[6] = \^led [6];
  assign reset_sts[5] = \^reset_sts [5];
  assign reset_sts[4:2] = \^led [4:2];
  assign reset_sts[1] = \^reset_sts [1];
  assign reset_sts[0] = \^led [0];
  assign write_to_ram_aresetn = \^led [3];
  assign xadc_aresetn = \^led [4];
  GND GND
       (.G(\<const0> ));
  system_reset_manager_0_0_reset_manager inst
       (.alive_signal(alive_signal),
        .clk(clk),
        .counter_trigger(counter_trigger),
        .fourier_synth_aresetn_1(fourier_synth_aresetn_1),
        .fourier_synth_aresetn_2(fourier_synth_aresetn_2),
        .instant_reset(instant_reset),
        .isMaster(isMaster),
        .keep_alive_aresetn(keep_alive_aresetn),
        .led({\^reset_sts [7],\^led [6],\^reset_sts [5],\^led [4:2],\^led [0]}),
        .master_trigger(master_trigger),
        .peripheral_aresetn(peripheral_aresetn),
        .ramping_cfg(ramping_cfg[3:0]),
        .reset_ack(reset_ack),
        .reset_cfg({reset_cfg[6:2],reset_cfg[0]}),
        .reset_sts(\^reset_sts [8]),
        .sata_out(sata_out),
        .sata_trigger(sata_trigger),
        .start_ramp_down(start_ramp_down),
        .stateOutputOn_reg_0(\^reset_sts [1]),
        .trigger(trigger),
        .watchdog(watchdog));
endmodule

(* ORIG_REF_NAME = "reset_manager" *) 
module system_reset_manager_0_0_reset_manager
   (start_ramp_down,
    stateOutputOn_reg_0,
    led,
    reset_sts,
    fourier_synth_aresetn_1,
    fourier_synth_aresetn_2,
    sata_out,
    keep_alive_aresetn,
    trigger,
    watchdog,
    instant_reset,
    reset_ack,
    alive_signal,
    master_trigger,
    ramping_cfg,
    peripheral_aresetn,
    clk,
    sata_trigger,
    reset_cfg,
    counter_trigger,
    isMaster);
  output [1:0]start_ramp_down;
  output stateOutputOn_reg_0;
  output [6:0]led;
  output [0:0]reset_sts;
  output fourier_synth_aresetn_1;
  output fourier_synth_aresetn_2;
  output sata_out;
  output keep_alive_aresetn;
  inout trigger;
  inout watchdog;
  inout instant_reset;
  inout reset_ack;
  inout alive_signal;
  inout master_trigger;
  input [3:0]ramping_cfg;
  input peripheral_aresetn;
  input clk;
  input sata_trigger;
  input [5:0]reset_cfg;
  input counter_trigger;
  input isMaster;

  wire alive_signal;
  wire alive_signal_counter0_carry__0_n_0;
  wire alive_signal_counter0_carry__0_n_1;
  wire alive_signal_counter0_carry__0_n_2;
  wire alive_signal_counter0_carry__0_n_3;
  wire alive_signal_counter0_carry__1_n_0;
  wire alive_signal_counter0_carry__1_n_1;
  wire alive_signal_counter0_carry__1_n_2;
  wire alive_signal_counter0_carry__1_n_3;
  wire alive_signal_counter0_carry__2_n_0;
  wire alive_signal_counter0_carry__2_n_1;
  wire alive_signal_counter0_carry__2_n_2;
  wire alive_signal_counter0_carry__2_n_3;
  wire alive_signal_counter0_carry__3_n_0;
  wire alive_signal_counter0_carry__3_n_1;
  wire alive_signal_counter0_carry__3_n_2;
  wire alive_signal_counter0_carry__3_n_3;
  wire alive_signal_counter0_carry__4_n_2;
  wire alive_signal_counter0_carry__4_n_3;
  wire alive_signal_counter0_carry_n_0;
  wire alive_signal_counter0_carry_n_1;
  wire alive_signal_counter0_carry_n_2;
  wire alive_signal_counter0_carry_n_3;
  wire \alive_signal_counter[23]_i_1_n_0 ;
  wire \alive_signal_counter[23]_i_2_n_0 ;
  wire \alive_signal_counter[23]_i_3_n_0 ;
  wire \alive_signal_counter[23]_i_4_n_0 ;
  wire \alive_signal_counter[23]_i_5_n_0 ;
  wire \alive_signal_counter[23]_i_6_n_0 ;
  wire \alive_signal_counter_reg_n_0_[0] ;
  wire \alive_signal_counter_reg_n_0_[10] ;
  wire \alive_signal_counter_reg_n_0_[11] ;
  wire \alive_signal_counter_reg_n_0_[12] ;
  wire \alive_signal_counter_reg_n_0_[13] ;
  wire \alive_signal_counter_reg_n_0_[14] ;
  wire \alive_signal_counter_reg_n_0_[15] ;
  wire \alive_signal_counter_reg_n_0_[16] ;
  wire \alive_signal_counter_reg_n_0_[17] ;
  wire \alive_signal_counter_reg_n_0_[18] ;
  wire \alive_signal_counter_reg_n_0_[19] ;
  wire \alive_signal_counter_reg_n_0_[1] ;
  wire \alive_signal_counter_reg_n_0_[20] ;
  wire \alive_signal_counter_reg_n_0_[21] ;
  wire \alive_signal_counter_reg_n_0_[22] ;
  wire \alive_signal_counter_reg_n_0_[23] ;
  wire \alive_signal_counter_reg_n_0_[2] ;
  wire \alive_signal_counter_reg_n_0_[3] ;
  wire \alive_signal_counter_reg_n_0_[4] ;
  wire \alive_signal_counter_reg_n_0_[5] ;
  wire \alive_signal_counter_reg_n_0_[6] ;
  wire \alive_signal_counter_reg_n_0_[7] ;
  wire \alive_signal_counter_reg_n_0_[8] ;
  wire \alive_signal_counter_reg_n_0_[9] ;
  wire alive_signal_int_i_1_n_0;
  wire alive_signal_int_i_2_n_0;
  wire alive_signal_int_i_3_n_0;
  wire alive_signal_int_i_4_n_0;
  wire alive_signal_out;
  wire clk;
  wire counter_trigger;
  wire fourier_synth_aresetn_1;
  wire fourier_synth_aresetn_1_int1__1;
  wire fourier_synth_aresetn_1_int_i_1_n_0;
  wire fourier_synth_aresetn_2;
  wire fourier_synth_aresetn_2_int_i_1_n_0;
  wire instant_reset;
  wire instant_reset_in;
  wire instant_reset_in_int_pre;
  wire isMaster;
  wire keep_alive_aresetn;
  wire keep_alive_aresetn_int_i_1_n_0;
  wire [6:0]led;
  wire masterTriggerState_pre;
  wire master_trigger;
  wire master_trigger_out;
  wire [23:0]p_1_in;
  wire pdm_aresetn_int_i_1_n_0;
  wire pdm_aresetn_int_i_2_n_0;
  wire peripheral_aresetn;
  wire peripheral_aresetn_int_pre;
  wire [3:0]ramping_cfg;
  wire reset_ack;
  wire [5:0]reset_cfg;
  wire [0:0]reset_sts;
  wire sata_out;
  wire sata_trigger;
  wire sata_trigger_int;
  wire [1:0]start_ramp_down;
  wire stateOutputOnNext;
  wire stateOutputOnNext_i_1_n_0;
  wire stateOutputOn_i_1_n_0;
  wire stateOutputOn_reg_0;
  wire trigger;
  wire triggerState1;
  wire triggerState_i_1_n_0;
  wire trigger_in;
  wire trigger_in_int_pre;
  wire watchdog;
  wire watchdog_in;
  wire watchdog_in_int_pre;
  wire write_to_ram_aresetn_int_i_1_n_0;
  wire NLW_IOBUF_alive_signal_O_UNCONNECTED;
  wire NLW_IOBUF_master_trigger_O_UNCONNECTED;
  wire NLW_IOBUF_reset_ack_O_UNCONNECTED;
  wire [3:2]NLW_alive_signal_counter0_carry__4_CO_UNCONNECTED;
  wire [3:3]NLW_alive_signal_counter0_carry__4_O_UNCONNECTED;

  (* BOX_TYPE = "PRIMITIVE" *) 
  IOBUF IOBUF_alive_signal
       (.I(alive_signal_out),
        .IO(alive_signal),
        .O(NLW_IOBUF_alive_signal_O_UNCONNECTED),
        .T(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  IOBUF IOBUF_instant_reset
       (.I(1'b0),
        .IO(instant_reset),
        .O(instant_reset_in),
        .T(1'b1));
  (* BOX_TYPE = "PRIMITIVE" *) 
  IOBUF IOBUF_master_trigger
       (.I(master_trigger_out),
        .IO(master_trigger),
        .O(NLW_IOBUF_master_trigger_O_UNCONNECTED),
        .T(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  IOBUF IOBUF_reset_ack
       (.I(watchdog_in),
        .IO(reset_ack),
        .O(NLW_IOBUF_reset_ack_O_UNCONNECTED),
        .T(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  IOBUF IOBUF_trigger
       (.I(1'b0),
        .IO(trigger),
        .O(trigger_in),
        .T(1'b1));
  (* BOX_TYPE = "PRIMITIVE" *) 
  IOBUF IOBUF_watchdog
       (.I(1'b0),
        .IO(watchdog),
        .O(watchdog_in),
        .T(1'b1));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 alive_signal_counter0_carry
       (.CI(1'b0),
        .CO({alive_signal_counter0_carry_n_0,alive_signal_counter0_carry_n_1,alive_signal_counter0_carry_n_2,alive_signal_counter0_carry_n_3}),
        .CYINIT(\alive_signal_counter_reg_n_0_[0] ),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(p_1_in[4:1]),
        .S({\alive_signal_counter_reg_n_0_[4] ,\alive_signal_counter_reg_n_0_[3] ,\alive_signal_counter_reg_n_0_[2] ,\alive_signal_counter_reg_n_0_[1] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 alive_signal_counter0_carry__0
       (.CI(alive_signal_counter0_carry_n_0),
        .CO({alive_signal_counter0_carry__0_n_0,alive_signal_counter0_carry__0_n_1,alive_signal_counter0_carry__0_n_2,alive_signal_counter0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(p_1_in[8:5]),
        .S({\alive_signal_counter_reg_n_0_[8] ,\alive_signal_counter_reg_n_0_[7] ,\alive_signal_counter_reg_n_0_[6] ,\alive_signal_counter_reg_n_0_[5] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 alive_signal_counter0_carry__1
       (.CI(alive_signal_counter0_carry__0_n_0),
        .CO({alive_signal_counter0_carry__1_n_0,alive_signal_counter0_carry__1_n_1,alive_signal_counter0_carry__1_n_2,alive_signal_counter0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(p_1_in[12:9]),
        .S({\alive_signal_counter_reg_n_0_[12] ,\alive_signal_counter_reg_n_0_[11] ,\alive_signal_counter_reg_n_0_[10] ,\alive_signal_counter_reg_n_0_[9] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 alive_signal_counter0_carry__2
       (.CI(alive_signal_counter0_carry__1_n_0),
        .CO({alive_signal_counter0_carry__2_n_0,alive_signal_counter0_carry__2_n_1,alive_signal_counter0_carry__2_n_2,alive_signal_counter0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(p_1_in[16:13]),
        .S({\alive_signal_counter_reg_n_0_[16] ,\alive_signal_counter_reg_n_0_[15] ,\alive_signal_counter_reg_n_0_[14] ,\alive_signal_counter_reg_n_0_[13] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 alive_signal_counter0_carry__3
       (.CI(alive_signal_counter0_carry__2_n_0),
        .CO({alive_signal_counter0_carry__3_n_0,alive_signal_counter0_carry__3_n_1,alive_signal_counter0_carry__3_n_2,alive_signal_counter0_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(p_1_in[20:17]),
        .S({\alive_signal_counter_reg_n_0_[20] ,\alive_signal_counter_reg_n_0_[19] ,\alive_signal_counter_reg_n_0_[18] ,\alive_signal_counter_reg_n_0_[17] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 alive_signal_counter0_carry__4
       (.CI(alive_signal_counter0_carry__3_n_0),
        .CO({NLW_alive_signal_counter0_carry__4_CO_UNCONNECTED[3:2],alive_signal_counter0_carry__4_n_2,alive_signal_counter0_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_alive_signal_counter0_carry__4_O_UNCONNECTED[3],p_1_in[23:21]}),
        .S({1'b0,\alive_signal_counter_reg_n_0_[23] ,\alive_signal_counter_reg_n_0_[22] ,\alive_signal_counter_reg_n_0_[21] }));
  LUT1 #(
    .INIT(2'h1)) 
    \alive_signal_counter[0]_i_1 
       (.I0(\alive_signal_counter_reg_n_0_[0] ),
        .O(p_1_in[0]));
  LUT6 #(
    .INIT(64'h8880888880808080)) 
    \alive_signal_counter[23]_i_1 
       (.I0(\alive_signal_counter_reg_n_0_[23] ),
        .I1(\alive_signal_counter_reg_n_0_[22] ),
        .I2(\alive_signal_counter_reg_n_0_[21] ),
        .I3(\alive_signal_counter[23]_i_2_n_0 ),
        .I4(\alive_signal_counter[23]_i_3_n_0 ),
        .I5(\alive_signal_counter_reg_n_0_[20] ),
        .O(\alive_signal_counter[23]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \alive_signal_counter[23]_i_2 
       (.I0(\alive_signal_counter_reg_n_0_[17] ),
        .I1(\alive_signal_counter_reg_n_0_[19] ),
        .I2(\alive_signal_counter_reg_n_0_[18] ),
        .O(\alive_signal_counter[23]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h11101111FFFFFFFF)) 
    \alive_signal_counter[23]_i_3 
       (.I0(\alive_signal_counter_reg_n_0_[12] ),
        .I1(\alive_signal_counter_reg_n_0_[13] ),
        .I2(\alive_signal_counter[23]_i_4_n_0 ),
        .I3(\alive_signal_counter[23]_i_5_n_0 ),
        .I4(\alive_signal_counter_reg_n_0_[9] ),
        .I5(\alive_signal_counter[23]_i_6_n_0 ),
        .O(\alive_signal_counter[23]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h15555555)) 
    \alive_signal_counter[23]_i_4 
       (.I0(\alive_signal_counter_reg_n_0_[8] ),
        .I1(\alive_signal_counter_reg_n_0_[6] ),
        .I2(\alive_signal_counter_reg_n_0_[7] ),
        .I3(\alive_signal_counter_reg_n_0_[4] ),
        .I4(\alive_signal_counter_reg_n_0_[5] ),
        .O(\alive_signal_counter[23]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \alive_signal_counter[23]_i_5 
       (.I0(\alive_signal_counter_reg_n_0_[10] ),
        .I1(\alive_signal_counter_reg_n_0_[11] ),
        .O(\alive_signal_counter[23]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'h80)) 
    \alive_signal_counter[23]_i_6 
       (.I0(\alive_signal_counter_reg_n_0_[14] ),
        .I1(\alive_signal_counter_reg_n_0_[16] ),
        .I2(\alive_signal_counter_reg_n_0_[15] ),
        .O(\alive_signal_counter[23]_i_6_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \alive_signal_counter_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[0]),
        .Q(\alive_signal_counter_reg_n_0_[0] ),
        .R(\alive_signal_counter[23]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \alive_signal_counter_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[10]),
        .Q(\alive_signal_counter_reg_n_0_[10] ),
        .R(\alive_signal_counter[23]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \alive_signal_counter_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[11]),
        .Q(\alive_signal_counter_reg_n_0_[11] ),
        .R(\alive_signal_counter[23]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \alive_signal_counter_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[12]),
        .Q(\alive_signal_counter_reg_n_0_[12] ),
        .R(\alive_signal_counter[23]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \alive_signal_counter_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[13]),
        .Q(\alive_signal_counter_reg_n_0_[13] ),
        .R(\alive_signal_counter[23]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \alive_signal_counter_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[14]),
        .Q(\alive_signal_counter_reg_n_0_[14] ),
        .R(\alive_signal_counter[23]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \alive_signal_counter_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[15]),
        .Q(\alive_signal_counter_reg_n_0_[15] ),
        .R(\alive_signal_counter[23]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \alive_signal_counter_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[16]),
        .Q(\alive_signal_counter_reg_n_0_[16] ),
        .R(\alive_signal_counter[23]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \alive_signal_counter_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[17]),
        .Q(\alive_signal_counter_reg_n_0_[17] ),
        .R(\alive_signal_counter[23]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \alive_signal_counter_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[18]),
        .Q(\alive_signal_counter_reg_n_0_[18] ),
        .R(\alive_signal_counter[23]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \alive_signal_counter_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[19]),
        .Q(\alive_signal_counter_reg_n_0_[19] ),
        .R(\alive_signal_counter[23]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \alive_signal_counter_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[1]),
        .Q(\alive_signal_counter_reg_n_0_[1] ),
        .R(\alive_signal_counter[23]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \alive_signal_counter_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[20]),
        .Q(\alive_signal_counter_reg_n_0_[20] ),
        .R(\alive_signal_counter[23]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \alive_signal_counter_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[21]),
        .Q(\alive_signal_counter_reg_n_0_[21] ),
        .R(\alive_signal_counter[23]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \alive_signal_counter_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[22]),
        .Q(\alive_signal_counter_reg_n_0_[22] ),
        .R(\alive_signal_counter[23]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \alive_signal_counter_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[23]),
        .Q(\alive_signal_counter_reg_n_0_[23] ),
        .R(\alive_signal_counter[23]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \alive_signal_counter_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[2]),
        .Q(\alive_signal_counter_reg_n_0_[2] ),
        .R(\alive_signal_counter[23]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \alive_signal_counter_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[3]),
        .Q(\alive_signal_counter_reg_n_0_[3] ),
        .R(\alive_signal_counter[23]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \alive_signal_counter_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[4]),
        .Q(\alive_signal_counter_reg_n_0_[4] ),
        .R(\alive_signal_counter[23]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \alive_signal_counter_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[5]),
        .Q(\alive_signal_counter_reg_n_0_[5] ),
        .R(\alive_signal_counter[23]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \alive_signal_counter_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[6]),
        .Q(\alive_signal_counter_reg_n_0_[6] ),
        .R(\alive_signal_counter[23]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \alive_signal_counter_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[7]),
        .Q(\alive_signal_counter_reg_n_0_[7] ),
        .R(\alive_signal_counter[23]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \alive_signal_counter_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[8]),
        .Q(\alive_signal_counter_reg_n_0_[8] ),
        .R(\alive_signal_counter[23]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \alive_signal_counter_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[9]),
        .Q(\alive_signal_counter_reg_n_0_[9] ),
        .R(\alive_signal_counter[23]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hA8AAA8A888888888)) 
    alive_signal_int_i_1
       (.I0(\alive_signal_counter_reg_n_0_[23] ),
        .I1(\alive_signal_counter_reg_n_0_[22] ),
        .I2(\alive_signal_counter_reg_n_0_[16] ),
        .I3(alive_signal_int_i_2_n_0),
        .I4(\alive_signal_counter_reg_n_0_[15] ),
        .I5(alive_signal_int_i_3_n_0),
        .O(alive_signal_int_i_1_n_0));
  LUT6 #(
    .INIT(64'h00000000FFFF7FFF)) 
    alive_signal_int_i_2
       (.I0(\alive_signal_counter_reg_n_0_[11] ),
        .I1(\alive_signal_counter_reg_n_0_[10] ),
        .I2(\alive_signal_counter_reg_n_0_[13] ),
        .I3(\alive_signal_counter_reg_n_0_[12] ),
        .I4(alive_signal_int_i_4_n_0),
        .I5(\alive_signal_counter_reg_n_0_[14] ),
        .O(alive_signal_int_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h80000000)) 
    alive_signal_int_i_3
       (.I0(\alive_signal_counter_reg_n_0_[17] ),
        .I1(\alive_signal_counter_reg_n_0_[20] ),
        .I2(\alive_signal_counter_reg_n_0_[21] ),
        .I3(\alive_signal_counter_reg_n_0_[18] ),
        .I4(\alive_signal_counter_reg_n_0_[19] ),
        .O(alive_signal_int_i_3_n_0));
  LUT5 #(
    .INIT(32'h00000001)) 
    alive_signal_int_i_4
       (.I0(\alive_signal_counter_reg_n_0_[8] ),
        .I1(\alive_signal_counter_reg_n_0_[9] ),
        .I2(\alive_signal_counter_reg_n_0_[6] ),
        .I3(\alive_signal_counter_reg_n_0_[7] ),
        .I4(\alive_signal_counter_reg_n_0_[5] ),
        .O(alive_signal_int_i_4_n_0));
  FDRE #(
    .INIT(1'b0)) 
    alive_signal_int_reg
       (.C(clk),
        .CE(1'b1),
        .D(alive_signal_int_i_1_n_0),
        .Q(alive_signal_out),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hB8FFFFFFB8000000)) 
    fourier_synth_aresetn_1_int_i_1
       (.I0(ramping_cfg[0]),
        .I1(fourier_synth_aresetn_1_int1__1),
        .I2(reset_sts),
        .I3(reset_cfg[0]),
        .I4(peripheral_aresetn),
        .I5(led[0]),
        .O(fourier_synth_aresetn_1_int_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h8F)) 
    fourier_synth_aresetn_1_int_i_2
       (.I0(reset_cfg[2]),
        .I1(led[6]),
        .I2(stateOutputOn_reg_0),
        .O(fourier_synth_aresetn_1_int1__1));
  FDRE #(
    .INIT(1'b0)) 
    fourier_synth_aresetn_1_int_reg
       (.C(clk),
        .CE(1'b1),
        .D(fourier_synth_aresetn_1_int_i_1_n_0),
        .Q(fourier_synth_aresetn_1),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hB8FFFFFFB8000000)) 
    fourier_synth_aresetn_2_int_i_1
       (.I0(ramping_cfg[1]),
        .I1(fourier_synth_aresetn_1_int1__1),
        .I2(reset_sts),
        .I3(reset_cfg[0]),
        .I4(peripheral_aresetn),
        .I5(led[0]),
        .O(fourier_synth_aresetn_2_int_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    fourier_synth_aresetn_2_int_reg
       (.C(clk),
        .CE(1'b1),
        .D(fourier_synth_aresetn_2_int_i_1_n_0),
        .Q(fourier_synth_aresetn_2),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    instant_reset_in_int_pre_reg
       (.C(clk),
        .CE(1'b1),
        .D(instant_reset_in),
        .Q(instant_reset_in_int_pre),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    instant_reset_in_int_reg
       (.C(clk),
        .CE(1'b1),
        .D(instant_reset_in_int_pre),
        .Q(led[6]),
        .R(1'b0));
  LUT3 #(
    .INIT(8'hB8)) 
    keep_alive_aresetn_int_i_1
       (.I0(reset_cfg[5]),
        .I1(peripheral_aresetn),
        .I2(keep_alive_aresetn),
        .O(keep_alive_aresetn_int_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    keep_alive_aresetn_int_reg
       (.C(clk),
        .CE(1'b1),
        .D(keep_alive_aresetn_int_i_1_n_0),
        .Q(keep_alive_aresetn),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h8)) 
    masterTriggerState_pre_i_1
       (.I0(reset_cfg[4]),
        .I1(counter_trigger),
        .O(triggerState1));
  FDRE #(
    .INIT(1'b0)) 
    masterTriggerState_pre_reg
       (.C(clk),
        .CE(1'b1),
        .D(triggerState1),
        .Q(masterTriggerState_pre),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    masterTriggerState_reg
       (.C(clk),
        .CE(1'b1),
        .D(masterTriggerState_pre),
        .Q(master_trigger_out),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'hBF80)) 
    pdm_aresetn_int_i_1
       (.I0(pdm_aresetn_int_i_2_n_0),
        .I1(reset_cfg[0]),
        .I2(peripheral_aresetn),
        .I3(led[0]),
        .O(pdm_aresetn_int_i_1_n_0));
  LUT6 #(
    .INIT(64'hEFFFEEEEE000EEEE)) 
    pdm_aresetn_int_i_2
       (.I0(ramping_cfg[0]),
        .I1(ramping_cfg[1]),
        .I2(reset_cfg[2]),
        .I3(led[6]),
        .I4(stateOutputOn_reg_0),
        .I5(reset_sts),
        .O(pdm_aresetn_int_i_2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    pdm_aresetn_int_reg
       (.C(clk),
        .CE(1'b1),
        .D(pdm_aresetn_int_i_1_n_0),
        .Q(led[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    peripheral_aresetn_int_pre_reg
       (.C(clk),
        .CE(1'b1),
        .D(peripheral_aresetn),
        .Q(peripheral_aresetn_int_pre),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    peripheral_aresetn_int_reg
       (.C(clk),
        .CE(1'b1),
        .D(peripheral_aresetn_int_pre),
        .Q(led[0]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h8)) 
    sata_out_INST_0
       (.I0(reset_sts),
        .I1(reset_cfg[1]),
        .O(sata_out));
  FDRE #(
    .INIT(1'b0)) 
    sata_trigger_int_reg
       (.C(clk),
        .CE(1'b1),
        .D(sata_trigger),
        .Q(sata_trigger_int),
        .R(1'b0));
  LUT2 #(
    .INIT(4'hB)) 
    \start_ramp_down[0]_INST_0 
       (.I0(ramping_cfg[2]),
        .I1(stateOutputOn_reg_0),
        .O(start_ramp_down[0]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \start_ramp_down[1]_INST_0 
       (.I0(ramping_cfg[3]),
        .I1(stateOutputOn_reg_0),
        .O(start_ramp_down[1]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h2EEEFFFF)) 
    stateOutputOnNext_i_1
       (.I0(stateOutputOnNext),
        .I1(reset_cfg[0]),
        .I2(reset_sts),
        .I3(fourier_synth_aresetn_1_int1__1),
        .I4(peripheral_aresetn),
        .O(stateOutputOnNext_i_1_n_0));
  FDRE stateOutputOnNext_reg
       (.C(clk),
        .CE(1'b1),
        .D(stateOutputOnNext_i_1_n_0),
        .Q(stateOutputOnNext),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT2 #(
    .INIT(4'hB)) 
    stateOutputOn_i_1
       (.I0(stateOutputOnNext),
        .I1(peripheral_aresetn),
        .O(stateOutputOn_i_1_n_0));
  FDRE stateOutputOn_reg
       (.C(clk),
        .CE(1'b1),
        .D(stateOutputOn_i_1_n_0),
        .Q(stateOutputOn_reg_0),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hB888BBBBB888B888)) 
    triggerState_i_1
       (.I0(led[4]),
        .I1(reset_cfg[3]),
        .I2(counter_trigger),
        .I3(reset_cfg[4]),
        .I4(isMaster),
        .I5(sata_trigger_int),
        .O(triggerState_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    triggerState_reg
       (.C(clk),
        .CE(1'b1),
        .D(triggerState_i_1_n_0),
        .Q(reset_sts),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    trigger_in_int_pre_reg
       (.C(clk),
        .CE(1'b1),
        .D(trigger_in),
        .Q(trigger_in_int_pre),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    trigger_in_int_reg
       (.C(clk),
        .CE(1'b1),
        .D(trigger_in_int_pre),
        .Q(led[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    watchdog_in_int_pre_reg
       (.C(clk),
        .CE(1'b1),
        .D(watchdog_in),
        .Q(watchdog_in_int_pre),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    watchdog_in_int_reg
       (.C(clk),
        .CE(1'b1),
        .D(watchdog_in_int_pre),
        .Q(led[5]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'hBF80)) 
    write_to_ram_aresetn_int_i_1
       (.I0(reset_sts),
        .I1(reset_cfg[0]),
        .I2(peripheral_aresetn),
        .I3(led[0]),
        .O(write_to_ram_aresetn_int_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    write_to_ram_aresetn_int_reg
       (.C(clk),
        .CE(1'b1),
        .D(write_to_ram_aresetn_int_i_1_n_0),
        .Q(led[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    xadc_aresetn_int_reg
       (.C(clk),
        .CE(1'b1),
        .D(led[0]),
        .Q(led[3]),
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
