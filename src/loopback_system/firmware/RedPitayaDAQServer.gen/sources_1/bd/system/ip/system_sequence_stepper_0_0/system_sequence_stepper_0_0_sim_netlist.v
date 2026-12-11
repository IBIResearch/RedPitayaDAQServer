// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:33:45 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_sequence_stepper_0_0/system_sequence_stepper_0_0_sim_netlist.v
// Design      : system_sequence_stepper_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "system_sequence_stepper_0_0,sequence_stepper,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "sequence_stepper,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module system_sequence_stepper_0_0
   (stepSize,
    clk,
    aresetn,
    step_counter);
  input [31:0]stepSize;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input aresetn;
  output [31:0]step_counter;

  wire aresetn;
  wire clk;
  wire [31:0]stepSize;
  wire [31:0]step_counter;

  system_sequence_stepper_0_0_sequence_stepper inst
       (.aresetn(aresetn),
        .clk(clk),
        .stepSize(stepSize[31:1]),
        .step_counter(step_counter));
endmodule

(* ORIG_REF_NAME = "sequence_stepper" *) 
module system_sequence_stepper_0_0_sequence_stepper
   (step_counter,
    aresetn,
    stepSize,
    clk);
  output [31:0]step_counter;
  input aresetn;
  input [30:0]stepSize;
  input clk;

  wire aresetn;
  wire clk;
  wire p_0_in;
  wire [63:0]p_1_in;
  wire [30:0]stepSize;
  wire [31:0]step_counter;
  wire [63:0]step_counter_local;
  wire [63:0]step_counter_local_next;
  wire step_counter_local_next0_carry__0_n_0;
  wire step_counter_local_next0_carry__0_n_1;
  wire step_counter_local_next0_carry__0_n_2;
  wire step_counter_local_next0_carry__0_n_3;
  wire step_counter_local_next0_carry__10_n_0;
  wire step_counter_local_next0_carry__10_n_1;
  wire step_counter_local_next0_carry__10_n_2;
  wire step_counter_local_next0_carry__10_n_3;
  wire step_counter_local_next0_carry__11_n_0;
  wire step_counter_local_next0_carry__11_n_1;
  wire step_counter_local_next0_carry__11_n_2;
  wire step_counter_local_next0_carry__11_n_3;
  wire step_counter_local_next0_carry__12_n_0;
  wire step_counter_local_next0_carry__12_n_1;
  wire step_counter_local_next0_carry__12_n_2;
  wire step_counter_local_next0_carry__12_n_3;
  wire step_counter_local_next0_carry__13_n_0;
  wire step_counter_local_next0_carry__13_n_1;
  wire step_counter_local_next0_carry__13_n_2;
  wire step_counter_local_next0_carry__13_n_3;
  wire step_counter_local_next0_carry__14_n_2;
  wire step_counter_local_next0_carry__14_n_3;
  wire step_counter_local_next0_carry__1_n_0;
  wire step_counter_local_next0_carry__1_n_1;
  wire step_counter_local_next0_carry__1_n_2;
  wire step_counter_local_next0_carry__1_n_3;
  wire step_counter_local_next0_carry__2_n_0;
  wire step_counter_local_next0_carry__2_n_1;
  wire step_counter_local_next0_carry__2_n_2;
  wire step_counter_local_next0_carry__2_n_3;
  wire step_counter_local_next0_carry__3_n_0;
  wire step_counter_local_next0_carry__3_n_1;
  wire step_counter_local_next0_carry__3_n_2;
  wire step_counter_local_next0_carry__3_n_3;
  wire step_counter_local_next0_carry__4_n_0;
  wire step_counter_local_next0_carry__4_n_1;
  wire step_counter_local_next0_carry__4_n_2;
  wire step_counter_local_next0_carry__4_n_3;
  wire step_counter_local_next0_carry__5_n_0;
  wire step_counter_local_next0_carry__5_n_1;
  wire step_counter_local_next0_carry__5_n_2;
  wire step_counter_local_next0_carry__5_n_3;
  wire step_counter_local_next0_carry__6_n_0;
  wire step_counter_local_next0_carry__6_n_1;
  wire step_counter_local_next0_carry__6_n_2;
  wire step_counter_local_next0_carry__6_n_3;
  wire step_counter_local_next0_carry__7_n_0;
  wire step_counter_local_next0_carry__7_n_1;
  wire step_counter_local_next0_carry__7_n_2;
  wire step_counter_local_next0_carry__7_n_3;
  wire step_counter_local_next0_carry__8_n_0;
  wire step_counter_local_next0_carry__8_n_1;
  wire step_counter_local_next0_carry__8_n_2;
  wire step_counter_local_next0_carry__8_n_3;
  wire step_counter_local_next0_carry__9_n_0;
  wire step_counter_local_next0_carry__9_n_1;
  wire step_counter_local_next0_carry__9_n_2;
  wire step_counter_local_next0_carry__9_n_3;
  wire step_counter_local_next0_carry_n_0;
  wire step_counter_local_next0_carry_n_1;
  wire step_counter_local_next0_carry_n_2;
  wire step_counter_local_next0_carry_n_3;
  wire \step_counter_local_next[63]_i_1_n_0 ;
  wire [31:0]step_counter_next;
  wire step_counter_next1_carry__0_i_1_n_0;
  wire step_counter_next1_carry__0_i_2_n_0;
  wire step_counter_next1_carry__0_i_3_n_0;
  wire step_counter_next1_carry__0_i_4_n_0;
  wire step_counter_next1_carry__0_n_0;
  wire step_counter_next1_carry__0_n_1;
  wire step_counter_next1_carry__0_n_2;
  wire step_counter_next1_carry__0_n_3;
  wire step_counter_next1_carry__1_i_1_n_0;
  wire step_counter_next1_carry__1_i_2_n_0;
  wire step_counter_next1_carry__1_i_3_n_0;
  wire step_counter_next1_carry__1_i_4_n_0;
  wire step_counter_next1_carry__1_n_0;
  wire step_counter_next1_carry__1_n_1;
  wire step_counter_next1_carry__1_n_2;
  wire step_counter_next1_carry__1_n_3;
  wire step_counter_next1_carry__2_i_1_n_0;
  wire step_counter_next1_carry__2_i_2_n_0;
  wire step_counter_next1_carry__2_i_3_n_0;
  wire step_counter_next1_carry__2_i_4_n_0;
  wire step_counter_next1_carry__2_n_0;
  wire step_counter_next1_carry__2_n_1;
  wire step_counter_next1_carry__2_n_2;
  wire step_counter_next1_carry__2_n_3;
  wire step_counter_next1_carry__3_i_1_n_0;
  wire step_counter_next1_carry__3_i_2_n_0;
  wire step_counter_next1_carry__3_i_3_n_0;
  wire step_counter_next1_carry__3_i_4_n_0;
  wire step_counter_next1_carry__3_n_0;
  wire step_counter_next1_carry__3_n_1;
  wire step_counter_next1_carry__3_n_2;
  wire step_counter_next1_carry__3_n_3;
  wire step_counter_next1_carry__4_i_1_n_0;
  wire step_counter_next1_carry__4_i_2_n_0;
  wire step_counter_next1_carry__4_n_2;
  wire step_counter_next1_carry__4_n_3;
  wire step_counter_next1_carry_i_1_n_0;
  wire step_counter_next1_carry_i_2_n_0;
  wire step_counter_next1_carry_i_3_n_0;
  wire step_counter_next1_carry_i_4_n_0;
  wire step_counter_next1_carry_n_0;
  wire step_counter_next1_carry_n_1;
  wire step_counter_next1_carry_n_2;
  wire step_counter_next1_carry_n_3;
  wire \step_counter_next[3]_i_2_n_0 ;
  wire \step_counter_next_reg[11]_i_1_n_0 ;
  wire \step_counter_next_reg[11]_i_1_n_1 ;
  wire \step_counter_next_reg[11]_i_1_n_2 ;
  wire \step_counter_next_reg[11]_i_1_n_3 ;
  wire \step_counter_next_reg[15]_i_1_n_0 ;
  wire \step_counter_next_reg[15]_i_1_n_1 ;
  wire \step_counter_next_reg[15]_i_1_n_2 ;
  wire \step_counter_next_reg[15]_i_1_n_3 ;
  wire \step_counter_next_reg[19]_i_1_n_0 ;
  wire \step_counter_next_reg[19]_i_1_n_1 ;
  wire \step_counter_next_reg[19]_i_1_n_2 ;
  wire \step_counter_next_reg[19]_i_1_n_3 ;
  wire \step_counter_next_reg[23]_i_1_n_0 ;
  wire \step_counter_next_reg[23]_i_1_n_1 ;
  wire \step_counter_next_reg[23]_i_1_n_2 ;
  wire \step_counter_next_reg[23]_i_1_n_3 ;
  wire \step_counter_next_reg[27]_i_1_n_0 ;
  wire \step_counter_next_reg[27]_i_1_n_1 ;
  wire \step_counter_next_reg[27]_i_1_n_2 ;
  wire \step_counter_next_reg[27]_i_1_n_3 ;
  wire \step_counter_next_reg[31]_i_1_n_1 ;
  wire \step_counter_next_reg[31]_i_1_n_2 ;
  wire \step_counter_next_reg[31]_i_1_n_3 ;
  wire \step_counter_next_reg[3]_i_1_n_0 ;
  wire \step_counter_next_reg[3]_i_1_n_1 ;
  wire \step_counter_next_reg[3]_i_1_n_2 ;
  wire \step_counter_next_reg[3]_i_1_n_3 ;
  wire \step_counter_next_reg[7]_i_1_n_0 ;
  wire \step_counter_next_reg[7]_i_1_n_1 ;
  wire \step_counter_next_reg[7]_i_1_n_2 ;
  wire \step_counter_next_reg[7]_i_1_n_3 ;
  wire \step_counter_next_reg_n_0_[0] ;
  wire \step_counter_next_reg_n_0_[10] ;
  wire \step_counter_next_reg_n_0_[11] ;
  wire \step_counter_next_reg_n_0_[12] ;
  wire \step_counter_next_reg_n_0_[13] ;
  wire \step_counter_next_reg_n_0_[14] ;
  wire \step_counter_next_reg_n_0_[15] ;
  wire \step_counter_next_reg_n_0_[16] ;
  wire \step_counter_next_reg_n_0_[17] ;
  wire \step_counter_next_reg_n_0_[18] ;
  wire \step_counter_next_reg_n_0_[19] ;
  wire \step_counter_next_reg_n_0_[1] ;
  wire \step_counter_next_reg_n_0_[20] ;
  wire \step_counter_next_reg_n_0_[21] ;
  wire \step_counter_next_reg_n_0_[22] ;
  wire \step_counter_next_reg_n_0_[23] ;
  wire \step_counter_next_reg_n_0_[24] ;
  wire \step_counter_next_reg_n_0_[25] ;
  wire \step_counter_next_reg_n_0_[26] ;
  wire \step_counter_next_reg_n_0_[27] ;
  wire \step_counter_next_reg_n_0_[28] ;
  wire \step_counter_next_reg_n_0_[29] ;
  wire \step_counter_next_reg_n_0_[2] ;
  wire \step_counter_next_reg_n_0_[30] ;
  wire \step_counter_next_reg_n_0_[31] ;
  wire \step_counter_next_reg_n_0_[3] ;
  wire \step_counter_next_reg_n_0_[4] ;
  wire \step_counter_next_reg_n_0_[5] ;
  wire \step_counter_next_reg_n_0_[6] ;
  wire \step_counter_next_reg_n_0_[7] ;
  wire \step_counter_next_reg_n_0_[8] ;
  wire \step_counter_next_reg_n_0_[9] ;
  wire [31:0]step_size_local;
  wire [31:0]step_size_local0;
  wire \step_size_local[12]_i_2_n_0 ;
  wire \step_size_local[12]_i_3_n_0 ;
  wire \step_size_local[12]_i_4_n_0 ;
  wire \step_size_local[12]_i_5_n_0 ;
  wire \step_size_local[16]_i_2_n_0 ;
  wire \step_size_local[16]_i_3_n_0 ;
  wire \step_size_local[16]_i_4_n_0 ;
  wire \step_size_local[16]_i_5_n_0 ;
  wire \step_size_local[20]_i_2_n_0 ;
  wire \step_size_local[20]_i_3_n_0 ;
  wire \step_size_local[20]_i_4_n_0 ;
  wire \step_size_local[20]_i_5_n_0 ;
  wire \step_size_local[24]_i_2_n_0 ;
  wire \step_size_local[24]_i_3_n_0 ;
  wire \step_size_local[24]_i_4_n_0 ;
  wire \step_size_local[24]_i_5_n_0 ;
  wire \step_size_local[28]_i_2_n_0 ;
  wire \step_size_local[28]_i_3_n_0 ;
  wire \step_size_local[28]_i_4_n_0 ;
  wire \step_size_local[28]_i_5_n_0 ;
  wire \step_size_local[31]_i_2_n_0 ;
  wire \step_size_local[31]_i_3_n_0 ;
  wire \step_size_local[4]_i_2_n_0 ;
  wire \step_size_local[4]_i_3_n_0 ;
  wire \step_size_local[4]_i_4_n_0 ;
  wire \step_size_local[4]_i_5_n_0 ;
  wire \step_size_local[8]_i_2_n_0 ;
  wire \step_size_local[8]_i_3_n_0 ;
  wire \step_size_local[8]_i_4_n_0 ;
  wire \step_size_local[8]_i_5_n_0 ;
  wire \step_size_local_reg[12]_i_1_n_0 ;
  wire \step_size_local_reg[12]_i_1_n_1 ;
  wire \step_size_local_reg[12]_i_1_n_2 ;
  wire \step_size_local_reg[12]_i_1_n_3 ;
  wire \step_size_local_reg[16]_i_1_n_0 ;
  wire \step_size_local_reg[16]_i_1_n_1 ;
  wire \step_size_local_reg[16]_i_1_n_2 ;
  wire \step_size_local_reg[16]_i_1_n_3 ;
  wire \step_size_local_reg[20]_i_1_n_0 ;
  wire \step_size_local_reg[20]_i_1_n_1 ;
  wire \step_size_local_reg[20]_i_1_n_2 ;
  wire \step_size_local_reg[20]_i_1_n_3 ;
  wire \step_size_local_reg[24]_i_1_n_0 ;
  wire \step_size_local_reg[24]_i_1_n_1 ;
  wire \step_size_local_reg[24]_i_1_n_2 ;
  wire \step_size_local_reg[24]_i_1_n_3 ;
  wire \step_size_local_reg[28]_i_1_n_0 ;
  wire \step_size_local_reg[28]_i_1_n_1 ;
  wire \step_size_local_reg[28]_i_1_n_2 ;
  wire \step_size_local_reg[28]_i_1_n_3 ;
  wire \step_size_local_reg[31]_i_1_n_2 ;
  wire \step_size_local_reg[31]_i_1_n_3 ;
  wire \step_size_local_reg[4]_i_1_n_0 ;
  wire \step_size_local_reg[4]_i_1_n_1 ;
  wire \step_size_local_reg[4]_i_1_n_2 ;
  wire \step_size_local_reg[4]_i_1_n_3 ;
  wire \step_size_local_reg[8]_i_1_n_0 ;
  wire \step_size_local_reg[8]_i_1_n_1 ;
  wire \step_size_local_reg[8]_i_1_n_2 ;
  wire \step_size_local_reg[8]_i_1_n_3 ;
  wire [3:2]NLW_step_counter_local_next0_carry__14_CO_UNCONNECTED;
  wire [3:3]NLW_step_counter_local_next0_carry__14_O_UNCONNECTED;
  wire [3:0]NLW_step_counter_next1_carry_O_UNCONNECTED;
  wire [3:0]NLW_step_counter_next1_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_step_counter_next1_carry__1_O_UNCONNECTED;
  wire [3:0]NLW_step_counter_next1_carry__2_O_UNCONNECTED;
  wire [3:0]NLW_step_counter_next1_carry__3_O_UNCONNECTED;
  wire [3:2]NLW_step_counter_next1_carry__4_CO_UNCONNECTED;
  wire [3:0]NLW_step_counter_next1_carry__4_O_UNCONNECTED;
  wire [3:3]\NLW_step_counter_next_reg[31]_i_1_CO_UNCONNECTED ;
  wire [3:2]\NLW_step_size_local_reg[31]_i_1_CO_UNCONNECTED ;
  wire [3:3]\NLW_step_size_local_reg[31]_i_1_O_UNCONNECTED ;

  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 step_counter_local_next0_carry
       (.CI(1'b0),
        .CO({step_counter_local_next0_carry_n_0,step_counter_local_next0_carry_n_1,step_counter_local_next0_carry_n_2,step_counter_local_next0_carry_n_3}),
        .CYINIT(step_counter_local[0]),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(p_1_in[4:1]),
        .S(step_counter_local[4:1]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 step_counter_local_next0_carry__0
       (.CI(step_counter_local_next0_carry_n_0),
        .CO({step_counter_local_next0_carry__0_n_0,step_counter_local_next0_carry__0_n_1,step_counter_local_next0_carry__0_n_2,step_counter_local_next0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(p_1_in[8:5]),
        .S(step_counter_local[8:5]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 step_counter_local_next0_carry__1
       (.CI(step_counter_local_next0_carry__0_n_0),
        .CO({step_counter_local_next0_carry__1_n_0,step_counter_local_next0_carry__1_n_1,step_counter_local_next0_carry__1_n_2,step_counter_local_next0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(p_1_in[12:9]),
        .S(step_counter_local[12:9]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 step_counter_local_next0_carry__10
       (.CI(step_counter_local_next0_carry__9_n_0),
        .CO({step_counter_local_next0_carry__10_n_0,step_counter_local_next0_carry__10_n_1,step_counter_local_next0_carry__10_n_2,step_counter_local_next0_carry__10_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(p_1_in[48:45]),
        .S(step_counter_local[48:45]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 step_counter_local_next0_carry__11
       (.CI(step_counter_local_next0_carry__10_n_0),
        .CO({step_counter_local_next0_carry__11_n_0,step_counter_local_next0_carry__11_n_1,step_counter_local_next0_carry__11_n_2,step_counter_local_next0_carry__11_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(p_1_in[52:49]),
        .S(step_counter_local[52:49]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 step_counter_local_next0_carry__12
       (.CI(step_counter_local_next0_carry__11_n_0),
        .CO({step_counter_local_next0_carry__12_n_0,step_counter_local_next0_carry__12_n_1,step_counter_local_next0_carry__12_n_2,step_counter_local_next0_carry__12_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(p_1_in[56:53]),
        .S(step_counter_local[56:53]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 step_counter_local_next0_carry__13
       (.CI(step_counter_local_next0_carry__12_n_0),
        .CO({step_counter_local_next0_carry__13_n_0,step_counter_local_next0_carry__13_n_1,step_counter_local_next0_carry__13_n_2,step_counter_local_next0_carry__13_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(p_1_in[60:57]),
        .S(step_counter_local[60:57]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 step_counter_local_next0_carry__14
       (.CI(step_counter_local_next0_carry__13_n_0),
        .CO({NLW_step_counter_local_next0_carry__14_CO_UNCONNECTED[3:2],step_counter_local_next0_carry__14_n_2,step_counter_local_next0_carry__14_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_step_counter_local_next0_carry__14_O_UNCONNECTED[3],p_1_in[63:61]}),
        .S({1'b0,step_counter_local[63:61]}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 step_counter_local_next0_carry__2
       (.CI(step_counter_local_next0_carry__1_n_0),
        .CO({step_counter_local_next0_carry__2_n_0,step_counter_local_next0_carry__2_n_1,step_counter_local_next0_carry__2_n_2,step_counter_local_next0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(p_1_in[16:13]),
        .S(step_counter_local[16:13]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 step_counter_local_next0_carry__3
       (.CI(step_counter_local_next0_carry__2_n_0),
        .CO({step_counter_local_next0_carry__3_n_0,step_counter_local_next0_carry__3_n_1,step_counter_local_next0_carry__3_n_2,step_counter_local_next0_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(p_1_in[20:17]),
        .S(step_counter_local[20:17]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 step_counter_local_next0_carry__4
       (.CI(step_counter_local_next0_carry__3_n_0),
        .CO({step_counter_local_next0_carry__4_n_0,step_counter_local_next0_carry__4_n_1,step_counter_local_next0_carry__4_n_2,step_counter_local_next0_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(p_1_in[24:21]),
        .S(step_counter_local[24:21]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 step_counter_local_next0_carry__5
       (.CI(step_counter_local_next0_carry__4_n_0),
        .CO({step_counter_local_next0_carry__5_n_0,step_counter_local_next0_carry__5_n_1,step_counter_local_next0_carry__5_n_2,step_counter_local_next0_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(p_1_in[28:25]),
        .S(step_counter_local[28:25]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 step_counter_local_next0_carry__6
       (.CI(step_counter_local_next0_carry__5_n_0),
        .CO({step_counter_local_next0_carry__6_n_0,step_counter_local_next0_carry__6_n_1,step_counter_local_next0_carry__6_n_2,step_counter_local_next0_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(p_1_in[32:29]),
        .S(step_counter_local[32:29]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 step_counter_local_next0_carry__7
       (.CI(step_counter_local_next0_carry__6_n_0),
        .CO({step_counter_local_next0_carry__7_n_0,step_counter_local_next0_carry__7_n_1,step_counter_local_next0_carry__7_n_2,step_counter_local_next0_carry__7_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(p_1_in[36:33]),
        .S(step_counter_local[36:33]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 step_counter_local_next0_carry__8
       (.CI(step_counter_local_next0_carry__7_n_0),
        .CO({step_counter_local_next0_carry__8_n_0,step_counter_local_next0_carry__8_n_1,step_counter_local_next0_carry__8_n_2,step_counter_local_next0_carry__8_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(p_1_in[40:37]),
        .S(step_counter_local[40:37]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 step_counter_local_next0_carry__9
       (.CI(step_counter_local_next0_carry__8_n_0),
        .CO({step_counter_local_next0_carry__9_n_0,step_counter_local_next0_carry__9_n_1,step_counter_local_next0_carry__9_n_2,step_counter_local_next0_carry__9_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(p_1_in[44:41]),
        .S(step_counter_local[44:41]));
  LUT1 #(
    .INIT(2'h1)) 
    \step_counter_local_next[0]_i_1 
       (.I0(step_counter_local[0]),
        .O(p_1_in[0]));
  LUT2 #(
    .INIT(4'hB)) 
    \step_counter_local_next[63]_i_1 
       (.I0(step_counter_next1_carry__4_n_2),
        .I1(aresetn),
        .O(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[0]),
        .Q(step_counter_local_next[0]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[10]),
        .Q(step_counter_local_next[10]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[11]),
        .Q(step_counter_local_next[11]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[12]),
        .Q(step_counter_local_next[12]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[13]),
        .Q(step_counter_local_next[13]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[14]),
        .Q(step_counter_local_next[14]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[15]),
        .Q(step_counter_local_next[15]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[16]),
        .Q(step_counter_local_next[16]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[17]),
        .Q(step_counter_local_next[17]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[18]),
        .Q(step_counter_local_next[18]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[19]),
        .Q(step_counter_local_next[19]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[1]),
        .Q(step_counter_local_next[1]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[20]),
        .Q(step_counter_local_next[20]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[21]),
        .Q(step_counter_local_next[21]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[22]),
        .Q(step_counter_local_next[22]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[23]),
        .Q(step_counter_local_next[23]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[24]),
        .Q(step_counter_local_next[24]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[25]),
        .Q(step_counter_local_next[25]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[26]),
        .Q(step_counter_local_next[26]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[27]),
        .Q(step_counter_local_next[27]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[28]),
        .Q(step_counter_local_next[28]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[29]),
        .Q(step_counter_local_next[29]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[2]),
        .Q(step_counter_local_next[2]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[30]),
        .Q(step_counter_local_next[30]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[31]),
        .Q(step_counter_local_next[31]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[32]),
        .Q(step_counter_local_next[32]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[33]),
        .Q(step_counter_local_next[33]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[34]),
        .Q(step_counter_local_next[34]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[35]),
        .Q(step_counter_local_next[35]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[36]),
        .Q(step_counter_local_next[36]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[37]),
        .Q(step_counter_local_next[37]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[38]),
        .Q(step_counter_local_next[38]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[39] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[39]),
        .Q(step_counter_local_next[39]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[3]),
        .Q(step_counter_local_next[3]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[40] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[40]),
        .Q(step_counter_local_next[40]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[41] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[41]),
        .Q(step_counter_local_next[41]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[42] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[42]),
        .Q(step_counter_local_next[42]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[43] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[43]),
        .Q(step_counter_local_next[43]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[44] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[44]),
        .Q(step_counter_local_next[44]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[45] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[45]),
        .Q(step_counter_local_next[45]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[46] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[46]),
        .Q(step_counter_local_next[46]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[47] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[47]),
        .Q(step_counter_local_next[47]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[48] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[48]),
        .Q(step_counter_local_next[48]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[49] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[49]),
        .Q(step_counter_local_next[49]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[4]),
        .Q(step_counter_local_next[4]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[50] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[50]),
        .Q(step_counter_local_next[50]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[51] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[51]),
        .Q(step_counter_local_next[51]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[52] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[52]),
        .Q(step_counter_local_next[52]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[53] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[53]),
        .Q(step_counter_local_next[53]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[54] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[54]),
        .Q(step_counter_local_next[54]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[55] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[55]),
        .Q(step_counter_local_next[55]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[56] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[56]),
        .Q(step_counter_local_next[56]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[57] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[57]),
        .Q(step_counter_local_next[57]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[58] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[58]),
        .Q(step_counter_local_next[58]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[59] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[59]),
        .Q(step_counter_local_next[59]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[5]),
        .Q(step_counter_local_next[5]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[60] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[60]),
        .Q(step_counter_local_next[60]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[61] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[61]),
        .Q(step_counter_local_next[61]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[62] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[62]),
        .Q(step_counter_local_next[62]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[63] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[63]),
        .Q(step_counter_local_next[63]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[6]),
        .Q(step_counter_local_next[6]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[7]),
        .Q(step_counter_local_next[7]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[8]),
        .Q(step_counter_local_next[8]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_next_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[9]),
        .Q(step_counter_local_next[9]),
        .R(\step_counter_local_next[63]_i_1_n_0 ));
  FDRE \step_counter_local_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[0]),
        .Q(step_counter_local[0]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[10]),
        .Q(step_counter_local[10]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[11]),
        .Q(step_counter_local[11]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[12]),
        .Q(step_counter_local[12]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[13]),
        .Q(step_counter_local[13]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[14]),
        .Q(step_counter_local[14]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[15]),
        .Q(step_counter_local[15]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[16]),
        .Q(step_counter_local[16]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[17]),
        .Q(step_counter_local[17]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[18]),
        .Q(step_counter_local[18]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[19]),
        .Q(step_counter_local[19]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[1]),
        .Q(step_counter_local[1]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[20]),
        .Q(step_counter_local[20]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[21]),
        .Q(step_counter_local[21]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[22]),
        .Q(step_counter_local[22]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[23]),
        .Q(step_counter_local[23]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[24]),
        .Q(step_counter_local[24]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[25]),
        .Q(step_counter_local[25]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[26]),
        .Q(step_counter_local[26]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[27]),
        .Q(step_counter_local[27]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[28]),
        .Q(step_counter_local[28]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[29]),
        .Q(step_counter_local[29]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[2]),
        .Q(step_counter_local[2]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[30]),
        .Q(step_counter_local[30]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[31]),
        .Q(step_counter_local[31]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[32]),
        .Q(step_counter_local[32]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[33]),
        .Q(step_counter_local[33]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[34]),
        .Q(step_counter_local[34]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[35]),
        .Q(step_counter_local[35]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[36]),
        .Q(step_counter_local[36]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[37]),
        .Q(step_counter_local[37]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[38]),
        .Q(step_counter_local[38]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[39] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[39]),
        .Q(step_counter_local[39]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[3]),
        .Q(step_counter_local[3]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[40] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[40]),
        .Q(step_counter_local[40]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[41] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[41]),
        .Q(step_counter_local[41]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[42] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[42]),
        .Q(step_counter_local[42]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[43] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[43]),
        .Q(step_counter_local[43]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[44] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[44]),
        .Q(step_counter_local[44]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[45] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[45]),
        .Q(step_counter_local[45]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[46] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[46]),
        .Q(step_counter_local[46]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[47] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[47]),
        .Q(step_counter_local[47]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[48] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[48]),
        .Q(step_counter_local[48]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[49] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[49]),
        .Q(step_counter_local[49]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[4]),
        .Q(step_counter_local[4]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[50] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[50]),
        .Q(step_counter_local[50]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[51] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[51]),
        .Q(step_counter_local[51]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[52] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[52]),
        .Q(step_counter_local[52]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[53] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[53]),
        .Q(step_counter_local[53]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[54] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[54]),
        .Q(step_counter_local[54]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[55] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[55]),
        .Q(step_counter_local[55]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[56] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[56]),
        .Q(step_counter_local[56]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[57] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[57]),
        .Q(step_counter_local[57]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[58] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[58]),
        .Q(step_counter_local[58]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[59] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[59]),
        .Q(step_counter_local[59]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[5]),
        .Q(step_counter_local[5]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[60] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[60]),
        .Q(step_counter_local[60]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[61] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[61]),
        .Q(step_counter_local[61]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[62] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[62]),
        .Q(step_counter_local[62]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[63] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[63]),
        .Q(step_counter_local[63]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[6]),
        .Q(step_counter_local[6]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[7]),
        .Q(step_counter_local[7]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[8]),
        .Q(step_counter_local[8]),
        .R(p_0_in));
  FDRE \step_counter_local_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_local_next[9]),
        .Q(step_counter_local[9]),
        .R(p_0_in));
  CARRY4 step_counter_next1_carry
       (.CI(1'b0),
        .CO({step_counter_next1_carry_n_0,step_counter_next1_carry_n_1,step_counter_next1_carry_n_2,step_counter_next1_carry_n_3}),
        .CYINIT(1'b1),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_step_counter_next1_carry_O_UNCONNECTED[3:0]),
        .S({step_counter_next1_carry_i_1_n_0,step_counter_next1_carry_i_2_n_0,step_counter_next1_carry_i_3_n_0,step_counter_next1_carry_i_4_n_0}));
  CARRY4 step_counter_next1_carry__0
       (.CI(step_counter_next1_carry_n_0),
        .CO({step_counter_next1_carry__0_n_0,step_counter_next1_carry__0_n_1,step_counter_next1_carry__0_n_2,step_counter_next1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_step_counter_next1_carry__0_O_UNCONNECTED[3:0]),
        .S({step_counter_next1_carry__0_i_1_n_0,step_counter_next1_carry__0_i_2_n_0,step_counter_next1_carry__0_i_3_n_0,step_counter_next1_carry__0_i_4_n_0}));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    step_counter_next1_carry__0_i_1
       (.I0(step_counter_local[21]),
        .I1(step_size_local[21]),
        .I2(step_size_local[23]),
        .I3(step_counter_local[23]),
        .I4(step_size_local[22]),
        .I5(step_counter_local[22]),
        .O(step_counter_next1_carry__0_i_1_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    step_counter_next1_carry__0_i_2
       (.I0(step_counter_local[18]),
        .I1(step_size_local[18]),
        .I2(step_size_local[20]),
        .I3(step_counter_local[20]),
        .I4(step_size_local[19]),
        .I5(step_counter_local[19]),
        .O(step_counter_next1_carry__0_i_2_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    step_counter_next1_carry__0_i_3
       (.I0(step_counter_local[15]),
        .I1(step_size_local[15]),
        .I2(step_size_local[17]),
        .I3(step_counter_local[17]),
        .I4(step_size_local[16]),
        .I5(step_counter_local[16]),
        .O(step_counter_next1_carry__0_i_3_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    step_counter_next1_carry__0_i_4
       (.I0(step_counter_local[12]),
        .I1(step_size_local[12]),
        .I2(step_size_local[14]),
        .I3(step_counter_local[14]),
        .I4(step_size_local[13]),
        .I5(step_counter_local[13]),
        .O(step_counter_next1_carry__0_i_4_n_0));
  CARRY4 step_counter_next1_carry__1
       (.CI(step_counter_next1_carry__0_n_0),
        .CO({step_counter_next1_carry__1_n_0,step_counter_next1_carry__1_n_1,step_counter_next1_carry__1_n_2,step_counter_next1_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_step_counter_next1_carry__1_O_UNCONNECTED[3:0]),
        .S({step_counter_next1_carry__1_i_1_n_0,step_counter_next1_carry__1_i_2_n_0,step_counter_next1_carry__1_i_3_n_0,step_counter_next1_carry__1_i_4_n_0}));
  LUT3 #(
    .INIT(8'h01)) 
    step_counter_next1_carry__1_i_1
       (.I0(step_counter_local[35]),
        .I1(step_counter_local[34]),
        .I2(step_counter_local[33]),
        .O(step_counter_next1_carry__1_i_1_n_0));
  LUT5 #(
    .INIT(32'h09000009)) 
    step_counter_next1_carry__1_i_2
       (.I0(step_counter_local[30]),
        .I1(step_size_local[30]),
        .I2(step_counter_local[32]),
        .I3(step_size_local[31]),
        .I4(step_counter_local[31]),
        .O(step_counter_next1_carry__1_i_2_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    step_counter_next1_carry__1_i_3
       (.I0(step_counter_local[27]),
        .I1(step_size_local[27]),
        .I2(step_size_local[29]),
        .I3(step_counter_local[29]),
        .I4(step_size_local[28]),
        .I5(step_counter_local[28]),
        .O(step_counter_next1_carry__1_i_3_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    step_counter_next1_carry__1_i_4
       (.I0(step_counter_local[24]),
        .I1(step_size_local[24]),
        .I2(step_size_local[26]),
        .I3(step_counter_local[26]),
        .I4(step_size_local[25]),
        .I5(step_counter_local[25]),
        .O(step_counter_next1_carry__1_i_4_n_0));
  CARRY4 step_counter_next1_carry__2
       (.CI(step_counter_next1_carry__1_n_0),
        .CO({step_counter_next1_carry__2_n_0,step_counter_next1_carry__2_n_1,step_counter_next1_carry__2_n_2,step_counter_next1_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_step_counter_next1_carry__2_O_UNCONNECTED[3:0]),
        .S({step_counter_next1_carry__2_i_1_n_0,step_counter_next1_carry__2_i_2_n_0,step_counter_next1_carry__2_i_3_n_0,step_counter_next1_carry__2_i_4_n_0}));
  LUT3 #(
    .INIT(8'h01)) 
    step_counter_next1_carry__2_i_1
       (.I0(step_counter_local[47]),
        .I1(step_counter_local[46]),
        .I2(step_counter_local[45]),
        .O(step_counter_next1_carry__2_i_1_n_0));
  LUT3 #(
    .INIT(8'h01)) 
    step_counter_next1_carry__2_i_2
       (.I0(step_counter_local[44]),
        .I1(step_counter_local[43]),
        .I2(step_counter_local[42]),
        .O(step_counter_next1_carry__2_i_2_n_0));
  LUT3 #(
    .INIT(8'h01)) 
    step_counter_next1_carry__2_i_3
       (.I0(step_counter_local[41]),
        .I1(step_counter_local[40]),
        .I2(step_counter_local[39]),
        .O(step_counter_next1_carry__2_i_3_n_0));
  LUT3 #(
    .INIT(8'h01)) 
    step_counter_next1_carry__2_i_4
       (.I0(step_counter_local[38]),
        .I1(step_counter_local[37]),
        .I2(step_counter_local[36]),
        .O(step_counter_next1_carry__2_i_4_n_0));
  CARRY4 step_counter_next1_carry__3
       (.CI(step_counter_next1_carry__2_n_0),
        .CO({step_counter_next1_carry__3_n_0,step_counter_next1_carry__3_n_1,step_counter_next1_carry__3_n_2,step_counter_next1_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_step_counter_next1_carry__3_O_UNCONNECTED[3:0]),
        .S({step_counter_next1_carry__3_i_1_n_0,step_counter_next1_carry__3_i_2_n_0,step_counter_next1_carry__3_i_3_n_0,step_counter_next1_carry__3_i_4_n_0}));
  LUT3 #(
    .INIT(8'h01)) 
    step_counter_next1_carry__3_i_1
       (.I0(step_counter_local[59]),
        .I1(step_counter_local[58]),
        .I2(step_counter_local[57]),
        .O(step_counter_next1_carry__3_i_1_n_0));
  LUT3 #(
    .INIT(8'h01)) 
    step_counter_next1_carry__3_i_2
       (.I0(step_counter_local[56]),
        .I1(step_counter_local[55]),
        .I2(step_counter_local[54]),
        .O(step_counter_next1_carry__3_i_2_n_0));
  LUT3 #(
    .INIT(8'h01)) 
    step_counter_next1_carry__3_i_3
       (.I0(step_counter_local[53]),
        .I1(step_counter_local[52]),
        .I2(step_counter_local[51]),
        .O(step_counter_next1_carry__3_i_3_n_0));
  LUT3 #(
    .INIT(8'h01)) 
    step_counter_next1_carry__3_i_4
       (.I0(step_counter_local[50]),
        .I1(step_counter_local[49]),
        .I2(step_counter_local[48]),
        .O(step_counter_next1_carry__3_i_4_n_0));
  CARRY4 step_counter_next1_carry__4
       (.CI(step_counter_next1_carry__3_n_0),
        .CO({NLW_step_counter_next1_carry__4_CO_UNCONNECTED[3:2],step_counter_next1_carry__4_n_2,step_counter_next1_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_step_counter_next1_carry__4_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,step_counter_next1_carry__4_i_1_n_0,step_counter_next1_carry__4_i_2_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    step_counter_next1_carry__4_i_1
       (.I0(step_counter_local[63]),
        .O(step_counter_next1_carry__4_i_1_n_0));
  LUT3 #(
    .INIT(8'h01)) 
    step_counter_next1_carry__4_i_2
       (.I0(step_counter_local[62]),
        .I1(step_counter_local[61]),
        .I2(step_counter_local[60]),
        .O(step_counter_next1_carry__4_i_2_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    step_counter_next1_carry_i_1
       (.I0(step_counter_local[9]),
        .I1(step_size_local[9]),
        .I2(step_size_local[11]),
        .I3(step_counter_local[11]),
        .I4(step_size_local[10]),
        .I5(step_counter_local[10]),
        .O(step_counter_next1_carry_i_1_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    step_counter_next1_carry_i_2
       (.I0(step_counter_local[6]),
        .I1(step_size_local[6]),
        .I2(step_size_local[8]),
        .I3(step_counter_local[8]),
        .I4(step_size_local[7]),
        .I5(step_counter_local[7]),
        .O(step_counter_next1_carry_i_2_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    step_counter_next1_carry_i_3
       (.I0(step_counter_local[3]),
        .I1(step_size_local[3]),
        .I2(step_size_local[5]),
        .I3(step_counter_local[5]),
        .I4(step_size_local[4]),
        .I5(step_counter_local[4]),
        .O(step_counter_next1_carry_i_3_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    step_counter_next1_carry_i_4
       (.I0(step_counter_local[0]),
        .I1(step_size_local[0]),
        .I2(step_size_local[2]),
        .I3(step_counter_local[2]),
        .I4(step_size_local[1]),
        .I5(step_counter_local[1]),
        .O(step_counter_next1_carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    \step_counter_next[3]_i_2 
       (.I0(step_counter[0]),
        .I1(step_counter_next1_carry__4_n_2),
        .O(\step_counter_next[3]_i_2_n_0 ));
  FDRE \step_counter_next_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[0]),
        .Q(\step_counter_next_reg_n_0_[0] ),
        .R(p_0_in));
  FDRE \step_counter_next_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[10]),
        .Q(\step_counter_next_reg_n_0_[10] ),
        .R(p_0_in));
  FDRE \step_counter_next_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[11]),
        .Q(\step_counter_next_reg_n_0_[11] ),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \step_counter_next_reg[11]_i_1 
       (.CI(\step_counter_next_reg[7]_i_1_n_0 ),
        .CO({\step_counter_next_reg[11]_i_1_n_0 ,\step_counter_next_reg[11]_i_1_n_1 ,\step_counter_next_reg[11]_i_1_n_2 ,\step_counter_next_reg[11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(step_counter_next[11:8]),
        .S(step_counter[11:8]));
  FDRE \step_counter_next_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[12]),
        .Q(\step_counter_next_reg_n_0_[12] ),
        .R(p_0_in));
  FDRE \step_counter_next_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[13]),
        .Q(\step_counter_next_reg_n_0_[13] ),
        .R(p_0_in));
  FDRE \step_counter_next_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[14]),
        .Q(\step_counter_next_reg_n_0_[14] ),
        .R(p_0_in));
  FDRE \step_counter_next_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[15]),
        .Q(\step_counter_next_reg_n_0_[15] ),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \step_counter_next_reg[15]_i_1 
       (.CI(\step_counter_next_reg[11]_i_1_n_0 ),
        .CO({\step_counter_next_reg[15]_i_1_n_0 ,\step_counter_next_reg[15]_i_1_n_1 ,\step_counter_next_reg[15]_i_1_n_2 ,\step_counter_next_reg[15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(step_counter_next[15:12]),
        .S(step_counter[15:12]));
  FDRE \step_counter_next_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[16]),
        .Q(\step_counter_next_reg_n_0_[16] ),
        .R(p_0_in));
  FDRE \step_counter_next_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[17]),
        .Q(\step_counter_next_reg_n_0_[17] ),
        .R(p_0_in));
  FDRE \step_counter_next_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[18]),
        .Q(\step_counter_next_reg_n_0_[18] ),
        .R(p_0_in));
  FDRE \step_counter_next_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[19]),
        .Q(\step_counter_next_reg_n_0_[19] ),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \step_counter_next_reg[19]_i_1 
       (.CI(\step_counter_next_reg[15]_i_1_n_0 ),
        .CO({\step_counter_next_reg[19]_i_1_n_0 ,\step_counter_next_reg[19]_i_1_n_1 ,\step_counter_next_reg[19]_i_1_n_2 ,\step_counter_next_reg[19]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(step_counter_next[19:16]),
        .S(step_counter[19:16]));
  FDRE \step_counter_next_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[1]),
        .Q(\step_counter_next_reg_n_0_[1] ),
        .R(p_0_in));
  FDRE \step_counter_next_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[20]),
        .Q(\step_counter_next_reg_n_0_[20] ),
        .R(p_0_in));
  FDRE \step_counter_next_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[21]),
        .Q(\step_counter_next_reg_n_0_[21] ),
        .R(p_0_in));
  FDRE \step_counter_next_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[22]),
        .Q(\step_counter_next_reg_n_0_[22] ),
        .R(p_0_in));
  FDRE \step_counter_next_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[23]),
        .Q(\step_counter_next_reg_n_0_[23] ),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \step_counter_next_reg[23]_i_1 
       (.CI(\step_counter_next_reg[19]_i_1_n_0 ),
        .CO({\step_counter_next_reg[23]_i_1_n_0 ,\step_counter_next_reg[23]_i_1_n_1 ,\step_counter_next_reg[23]_i_1_n_2 ,\step_counter_next_reg[23]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(step_counter_next[23:20]),
        .S(step_counter[23:20]));
  FDRE \step_counter_next_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[24]),
        .Q(\step_counter_next_reg_n_0_[24] ),
        .R(p_0_in));
  FDRE \step_counter_next_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[25]),
        .Q(\step_counter_next_reg_n_0_[25] ),
        .R(p_0_in));
  FDRE \step_counter_next_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[26]),
        .Q(\step_counter_next_reg_n_0_[26] ),
        .R(p_0_in));
  FDRE \step_counter_next_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[27]),
        .Q(\step_counter_next_reg_n_0_[27] ),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \step_counter_next_reg[27]_i_1 
       (.CI(\step_counter_next_reg[23]_i_1_n_0 ),
        .CO({\step_counter_next_reg[27]_i_1_n_0 ,\step_counter_next_reg[27]_i_1_n_1 ,\step_counter_next_reg[27]_i_1_n_2 ,\step_counter_next_reg[27]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(step_counter_next[27:24]),
        .S(step_counter[27:24]));
  FDRE \step_counter_next_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[28]),
        .Q(\step_counter_next_reg_n_0_[28] ),
        .R(p_0_in));
  FDRE \step_counter_next_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[29]),
        .Q(\step_counter_next_reg_n_0_[29] ),
        .R(p_0_in));
  FDRE \step_counter_next_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[2]),
        .Q(\step_counter_next_reg_n_0_[2] ),
        .R(p_0_in));
  FDRE \step_counter_next_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[30]),
        .Q(\step_counter_next_reg_n_0_[30] ),
        .R(p_0_in));
  FDRE \step_counter_next_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[31]),
        .Q(\step_counter_next_reg_n_0_[31] ),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \step_counter_next_reg[31]_i_1 
       (.CI(\step_counter_next_reg[27]_i_1_n_0 ),
        .CO({\NLW_step_counter_next_reg[31]_i_1_CO_UNCONNECTED [3],\step_counter_next_reg[31]_i_1_n_1 ,\step_counter_next_reg[31]_i_1_n_2 ,\step_counter_next_reg[31]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(step_counter_next[31:28]),
        .S(step_counter[31:28]));
  FDRE \step_counter_next_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[3]),
        .Q(\step_counter_next_reg_n_0_[3] ),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \step_counter_next_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\step_counter_next_reg[3]_i_1_n_0 ,\step_counter_next_reg[3]_i_1_n_1 ,\step_counter_next_reg[3]_i_1_n_2 ,\step_counter_next_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,step_counter[0]}),
        .O(step_counter_next[3:0]),
        .S({step_counter[3:1],\step_counter_next[3]_i_2_n_0 }));
  FDRE \step_counter_next_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[4]),
        .Q(\step_counter_next_reg_n_0_[4] ),
        .R(p_0_in));
  FDRE \step_counter_next_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[5]),
        .Q(\step_counter_next_reg_n_0_[5] ),
        .R(p_0_in));
  FDRE \step_counter_next_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[6]),
        .Q(\step_counter_next_reg_n_0_[6] ),
        .R(p_0_in));
  FDRE \step_counter_next_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[7]),
        .Q(\step_counter_next_reg_n_0_[7] ),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \step_counter_next_reg[7]_i_1 
       (.CI(\step_counter_next_reg[3]_i_1_n_0 ),
        .CO({\step_counter_next_reg[7]_i_1_n_0 ,\step_counter_next_reg[7]_i_1_n_1 ,\step_counter_next_reg[7]_i_1_n_2 ,\step_counter_next_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(step_counter_next[7:4]),
        .S(step_counter[7:4]));
  FDRE \step_counter_next_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[8]),
        .Q(\step_counter_next_reg_n_0_[8] ),
        .R(p_0_in));
  FDRE \step_counter_next_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(step_counter_next[9]),
        .Q(\step_counter_next_reg_n_0_[9] ),
        .R(p_0_in));
  LUT1 #(
    .INIT(2'h1)) 
    \step_counter_reg[31]_i_1 
       (.I0(aresetn),
        .O(p_0_in));
  FDRE \step_counter_reg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[0] ),
        .Q(step_counter[0]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[10] ),
        .Q(step_counter[10]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[11] ),
        .Q(step_counter[11]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[12] ),
        .Q(step_counter[12]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[13] ),
        .Q(step_counter[13]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[14] ),
        .Q(step_counter[14]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[15] ),
        .Q(step_counter[15]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[16] ),
        .Q(step_counter[16]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[17] ),
        .Q(step_counter[17]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[18] ),
        .Q(step_counter[18]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[19] ),
        .Q(step_counter[19]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[1] ),
        .Q(step_counter[1]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[20] ),
        .Q(step_counter[20]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[21] ),
        .Q(step_counter[21]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[22] ),
        .Q(step_counter[22]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[23] ),
        .Q(step_counter[23]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[24] ),
        .Q(step_counter[24]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[25] ),
        .Q(step_counter[25]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[26] ),
        .Q(step_counter[26]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[27] ),
        .Q(step_counter[27]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[28] ),
        .Q(step_counter[28]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[29] ),
        .Q(step_counter[29]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[2] ),
        .Q(step_counter[2]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[30] ),
        .Q(step_counter[30]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[31] ),
        .Q(step_counter[31]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[3] ),
        .Q(step_counter[3]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[4] ),
        .Q(step_counter[4]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[5] ),
        .Q(step_counter[5]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[6] ),
        .Q(step_counter[6]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[7] ),
        .Q(step_counter[7]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[8] ),
        .Q(step_counter[8]),
        .R(p_0_in));
  FDRE \step_counter_reg_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(\step_counter_next_reg_n_0_[9] ),
        .Q(step_counter[9]),
        .R(p_0_in));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[0]_i_1 
       (.I0(stepSize[0]),
        .O(step_size_local0[0]));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[12]_i_2 
       (.I0(stepSize[12]),
        .O(\step_size_local[12]_i_2_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[12]_i_3 
       (.I0(stepSize[11]),
        .O(\step_size_local[12]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[12]_i_4 
       (.I0(stepSize[10]),
        .O(\step_size_local[12]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[12]_i_5 
       (.I0(stepSize[9]),
        .O(\step_size_local[12]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[16]_i_2 
       (.I0(stepSize[16]),
        .O(\step_size_local[16]_i_2_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[16]_i_3 
       (.I0(stepSize[15]),
        .O(\step_size_local[16]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[16]_i_4 
       (.I0(stepSize[14]),
        .O(\step_size_local[16]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[16]_i_5 
       (.I0(stepSize[13]),
        .O(\step_size_local[16]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[20]_i_2 
       (.I0(stepSize[20]),
        .O(\step_size_local[20]_i_2_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[20]_i_3 
       (.I0(stepSize[19]),
        .O(\step_size_local[20]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[20]_i_4 
       (.I0(stepSize[18]),
        .O(\step_size_local[20]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[20]_i_5 
       (.I0(stepSize[17]),
        .O(\step_size_local[20]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[24]_i_2 
       (.I0(stepSize[24]),
        .O(\step_size_local[24]_i_2_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[24]_i_3 
       (.I0(stepSize[23]),
        .O(\step_size_local[24]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[24]_i_4 
       (.I0(stepSize[22]),
        .O(\step_size_local[24]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[24]_i_5 
       (.I0(stepSize[21]),
        .O(\step_size_local[24]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[28]_i_2 
       (.I0(stepSize[28]),
        .O(\step_size_local[28]_i_2_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[28]_i_3 
       (.I0(stepSize[27]),
        .O(\step_size_local[28]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[28]_i_4 
       (.I0(stepSize[26]),
        .O(\step_size_local[28]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[28]_i_5 
       (.I0(stepSize[25]),
        .O(\step_size_local[28]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[31]_i_2 
       (.I0(stepSize[30]),
        .O(\step_size_local[31]_i_2_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[31]_i_3 
       (.I0(stepSize[29]),
        .O(\step_size_local[31]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[4]_i_2 
       (.I0(stepSize[4]),
        .O(\step_size_local[4]_i_2_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[4]_i_3 
       (.I0(stepSize[3]),
        .O(\step_size_local[4]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[4]_i_4 
       (.I0(stepSize[2]),
        .O(\step_size_local[4]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[4]_i_5 
       (.I0(stepSize[1]),
        .O(\step_size_local[4]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[8]_i_2 
       (.I0(stepSize[8]),
        .O(\step_size_local[8]_i_2_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[8]_i_3 
       (.I0(stepSize[7]),
        .O(\step_size_local[8]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[8]_i_4 
       (.I0(stepSize[6]),
        .O(\step_size_local[8]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \step_size_local[8]_i_5 
       (.I0(stepSize[5]),
        .O(\step_size_local[8]_i_5_n_0 ));
  FDRE \step_size_local_reg[0] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[0]),
        .Q(step_size_local[0]),
        .R(1'b0));
  FDRE \step_size_local_reg[10] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[10]),
        .Q(step_size_local[10]),
        .R(1'b0));
  FDRE \step_size_local_reg[11] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[11]),
        .Q(step_size_local[11]),
        .R(1'b0));
  FDRE \step_size_local_reg[12] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[12]),
        .Q(step_size_local[12]),
        .R(1'b0));
  CARRY4 \step_size_local_reg[12]_i_1 
       (.CI(\step_size_local_reg[8]_i_1_n_0 ),
        .CO({\step_size_local_reg[12]_i_1_n_0 ,\step_size_local_reg[12]_i_1_n_1 ,\step_size_local_reg[12]_i_1_n_2 ,\step_size_local_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(stepSize[12:9]),
        .O(step_size_local0[12:9]),
        .S({\step_size_local[12]_i_2_n_0 ,\step_size_local[12]_i_3_n_0 ,\step_size_local[12]_i_4_n_0 ,\step_size_local[12]_i_5_n_0 }));
  FDRE \step_size_local_reg[13] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[13]),
        .Q(step_size_local[13]),
        .R(1'b0));
  FDRE \step_size_local_reg[14] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[14]),
        .Q(step_size_local[14]),
        .R(1'b0));
  FDRE \step_size_local_reg[15] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[15]),
        .Q(step_size_local[15]),
        .R(1'b0));
  FDRE \step_size_local_reg[16] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[16]),
        .Q(step_size_local[16]),
        .R(1'b0));
  CARRY4 \step_size_local_reg[16]_i_1 
       (.CI(\step_size_local_reg[12]_i_1_n_0 ),
        .CO({\step_size_local_reg[16]_i_1_n_0 ,\step_size_local_reg[16]_i_1_n_1 ,\step_size_local_reg[16]_i_1_n_2 ,\step_size_local_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(stepSize[16:13]),
        .O(step_size_local0[16:13]),
        .S({\step_size_local[16]_i_2_n_0 ,\step_size_local[16]_i_3_n_0 ,\step_size_local[16]_i_4_n_0 ,\step_size_local[16]_i_5_n_0 }));
  FDRE \step_size_local_reg[17] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[17]),
        .Q(step_size_local[17]),
        .R(1'b0));
  FDRE \step_size_local_reg[18] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[18]),
        .Q(step_size_local[18]),
        .R(1'b0));
  FDRE \step_size_local_reg[19] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[19]),
        .Q(step_size_local[19]),
        .R(1'b0));
  FDRE \step_size_local_reg[1] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[1]),
        .Q(step_size_local[1]),
        .R(1'b0));
  FDRE \step_size_local_reg[20] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[20]),
        .Q(step_size_local[20]),
        .R(1'b0));
  CARRY4 \step_size_local_reg[20]_i_1 
       (.CI(\step_size_local_reg[16]_i_1_n_0 ),
        .CO({\step_size_local_reg[20]_i_1_n_0 ,\step_size_local_reg[20]_i_1_n_1 ,\step_size_local_reg[20]_i_1_n_2 ,\step_size_local_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(stepSize[20:17]),
        .O(step_size_local0[20:17]),
        .S({\step_size_local[20]_i_2_n_0 ,\step_size_local[20]_i_3_n_0 ,\step_size_local[20]_i_4_n_0 ,\step_size_local[20]_i_5_n_0 }));
  FDRE \step_size_local_reg[21] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[21]),
        .Q(step_size_local[21]),
        .R(1'b0));
  FDRE \step_size_local_reg[22] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[22]),
        .Q(step_size_local[22]),
        .R(1'b0));
  FDRE \step_size_local_reg[23] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[23]),
        .Q(step_size_local[23]),
        .R(1'b0));
  FDRE \step_size_local_reg[24] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[24]),
        .Q(step_size_local[24]),
        .R(1'b0));
  CARRY4 \step_size_local_reg[24]_i_1 
       (.CI(\step_size_local_reg[20]_i_1_n_0 ),
        .CO({\step_size_local_reg[24]_i_1_n_0 ,\step_size_local_reg[24]_i_1_n_1 ,\step_size_local_reg[24]_i_1_n_2 ,\step_size_local_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(stepSize[24:21]),
        .O(step_size_local0[24:21]),
        .S({\step_size_local[24]_i_2_n_0 ,\step_size_local[24]_i_3_n_0 ,\step_size_local[24]_i_4_n_0 ,\step_size_local[24]_i_5_n_0 }));
  FDRE \step_size_local_reg[25] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[25]),
        .Q(step_size_local[25]),
        .R(1'b0));
  FDRE \step_size_local_reg[26] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[26]),
        .Q(step_size_local[26]),
        .R(1'b0));
  FDRE \step_size_local_reg[27] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[27]),
        .Q(step_size_local[27]),
        .R(1'b0));
  FDRE \step_size_local_reg[28] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[28]),
        .Q(step_size_local[28]),
        .R(1'b0));
  CARRY4 \step_size_local_reg[28]_i_1 
       (.CI(\step_size_local_reg[24]_i_1_n_0 ),
        .CO({\step_size_local_reg[28]_i_1_n_0 ,\step_size_local_reg[28]_i_1_n_1 ,\step_size_local_reg[28]_i_1_n_2 ,\step_size_local_reg[28]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(stepSize[28:25]),
        .O(step_size_local0[28:25]),
        .S({\step_size_local[28]_i_2_n_0 ,\step_size_local[28]_i_3_n_0 ,\step_size_local[28]_i_4_n_0 ,\step_size_local[28]_i_5_n_0 }));
  FDRE \step_size_local_reg[29] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[29]),
        .Q(step_size_local[29]),
        .R(1'b0));
  FDRE \step_size_local_reg[2] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[2]),
        .Q(step_size_local[2]),
        .R(1'b0));
  FDRE \step_size_local_reg[30] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[30]),
        .Q(step_size_local[30]),
        .R(1'b0));
  FDRE \step_size_local_reg[31] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[31]),
        .Q(step_size_local[31]),
        .R(1'b0));
  CARRY4 \step_size_local_reg[31]_i_1 
       (.CI(\step_size_local_reg[28]_i_1_n_0 ),
        .CO({\NLW_step_size_local_reg[31]_i_1_CO_UNCONNECTED [3:2],\step_size_local_reg[31]_i_1_n_2 ,\step_size_local_reg[31]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,stepSize[30:29]}),
        .O({\NLW_step_size_local_reg[31]_i_1_O_UNCONNECTED [3],step_size_local0[31:29]}),
        .S({1'b0,1'b1,\step_size_local[31]_i_2_n_0 ,\step_size_local[31]_i_3_n_0 }));
  FDRE \step_size_local_reg[3] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[3]),
        .Q(step_size_local[3]),
        .R(1'b0));
  FDRE \step_size_local_reg[4] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[4]),
        .Q(step_size_local[4]),
        .R(1'b0));
  CARRY4 \step_size_local_reg[4]_i_1 
       (.CI(1'b0),
        .CO({\step_size_local_reg[4]_i_1_n_0 ,\step_size_local_reg[4]_i_1_n_1 ,\step_size_local_reg[4]_i_1_n_2 ,\step_size_local_reg[4]_i_1_n_3 }),
        .CYINIT(stepSize[0]),
        .DI(stepSize[4:1]),
        .O(step_size_local0[4:1]),
        .S({\step_size_local[4]_i_2_n_0 ,\step_size_local[4]_i_3_n_0 ,\step_size_local[4]_i_4_n_0 ,\step_size_local[4]_i_5_n_0 }));
  FDRE \step_size_local_reg[5] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[5]),
        .Q(step_size_local[5]),
        .R(1'b0));
  FDRE \step_size_local_reg[6] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[6]),
        .Q(step_size_local[6]),
        .R(1'b0));
  FDRE \step_size_local_reg[7] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[7]),
        .Q(step_size_local[7]),
        .R(1'b0));
  FDRE \step_size_local_reg[8] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[8]),
        .Q(step_size_local[8]),
        .R(1'b0));
  CARRY4 \step_size_local_reg[8]_i_1 
       (.CI(\step_size_local_reg[4]_i_1_n_0 ),
        .CO({\step_size_local_reg[8]_i_1_n_0 ,\step_size_local_reg[8]_i_1_n_1 ,\step_size_local_reg[8]_i_1_n_2 ,\step_size_local_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(stepSize[8:5]),
        .O(step_size_local0[8:5]),
        .S({\step_size_local[8]_i_2_n_0 ,\step_size_local[8]_i_3_n_0 ,\step_size_local[8]_i_4_n_0 ,\step_size_local[8]_i_5_n_0 }));
  FDRE \step_size_local_reg[9] 
       (.C(clk),
        .CE(p_0_in),
        .D(step_size_local0[9]),
        .Q(step_size_local[9]),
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
