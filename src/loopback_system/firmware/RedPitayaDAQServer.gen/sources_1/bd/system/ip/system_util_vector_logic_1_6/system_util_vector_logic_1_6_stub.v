// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:27:25 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub -rename_top system_util_vector_logic_1_6 -prefix
//               system_util_vector_logic_1_6_ system_util_vector_logic_1_3_stub.v
// Design      : system_util_vector_logic_1_3
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "util_vector_logic_v2_0_1_util_vector_logic,Vivado 2021.2" *)
module system_util_vector_logic_1_6(Op1, Op2, Res)
/* synthesis syn_black_box black_box_pad_pin="Op1[7:0],Op2[7:0],Res[7:0]" */;
  input [7:0]Op1;
  input [7:0]Op2;
  output [7:0]Res;
endmodule
