//Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
//Date        : Tue Nov 24 07:24:12 2026
//Host        : Milu running 64-bit major release  (build 9200)
//Command     : generate_target signal_calib_inst_0.bd
//Design      : signal_calib_inst_0
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "signal_calib_inst_0,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=signal_calib_inst_0,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=2,numReposBlks=2,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=1,numPkgbdBlks=0,bdsource=/home/milna/RedPitayaDAQServer/build/fpga/xc7z010clg400-1/firmware/RedPitayaDAQServer.srcs/sources_1/bd/signal_calib/signal_calib.bd,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "signal_calib_inst_0.hwdef" *) 
module signal_calib_inst_0
   (aclk,
    calib_offset,
    limit_lower,
    limit_upper,
    signal_in,
    signal_out);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ACLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ACLK, CLK_DOMAIN /clk_wiz_0_clk_out1, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input aclk;
  input [15:0]calib_offset;
  input [15:0]limit_lower;
  input [15:0]limit_upper;
  input [18:0]signal_in;
  output [15:0]signal_out;

  wire aclk_1;
  wire [18:0]c_addsub_1_S;
  wire [15:0]calib_offset_1;
  wire [15:0]limit_lower_1;
  wire [15:0]limit_upper_1;
  wire [18:0]signal_in_1;
  wire [15:0]signal_limit_0_limited_signal;

  assign aclk_1 = aclk;
  assign calib_offset_1 = calib_offset[15:0];
  assign limit_lower_1 = limit_lower[15:0];
  assign limit_upper_1 = limit_upper[15:0];
  assign signal_in_1 = signal_in[18:0];
  assign signal_out[15:0] = signal_limit_0_limited_signal;
  signal_calib_inst_0_c_addsub_1_0 c_addsub_1
       (.A(signal_in_1),
        .B(calib_offset_1),
        .CLK(aclk_1),
        .S(c_addsub_1_S));
  signal_calib_inst_0_signal_limit_0_0 signal_limit_0
       (.clk(aclk_1),
        .limit_lower(limit_lower_1),
        .limit_upper(limit_upper_1),
        .limited_signal(signal_limit_0_limited_signal),
        .signal_in(c_addsub_1_S));
endmodule
