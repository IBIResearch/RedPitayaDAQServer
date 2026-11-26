// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:27:25 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top system_bypass_multiplexer_0_3 -prefix
//               system_bypass_multiplexer_0_3_ system_bypass_multiplexer_0_0_sim_netlist.v
// Design      : system_bypass_multiplexer_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module system_bypass_multiplexer_0_3_bypass_multiplexer
   (outsignal,
    insignal0,
    insignal1,
    idx,
    clk,
    aresetn);
  output [31:0]outsignal;
  input [31:0]insignal0;
  input [31:0]insignal1;
  input idx;
  input clk;
  input aresetn;

  wire aresetn;
  wire clk;
  wire idx;
  wire [31:0]insignal0;
  wire [31:0]insignal1;
  wire [31:0]outsignal;
  wire p_0_in;
  wire [31:0]p_1_in;

  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[0]_i_1 
       (.I0(insignal0[0]),
        .I1(insignal1[0]),
        .I2(idx),
        .O(p_1_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[10]_i_1 
       (.I0(insignal0[10]),
        .I1(insignal1[10]),
        .I2(idx),
        .O(p_1_in[10]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[11]_i_1 
       (.I0(insignal0[11]),
        .I1(insignal1[11]),
        .I2(idx),
        .O(p_1_in[11]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[12]_i_1 
       (.I0(insignal0[12]),
        .I1(insignal1[12]),
        .I2(idx),
        .O(p_1_in[12]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[13]_i_1 
       (.I0(insignal0[13]),
        .I1(insignal1[13]),
        .I2(idx),
        .O(p_1_in[13]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[14]_i_1 
       (.I0(insignal0[14]),
        .I1(insignal1[14]),
        .I2(idx),
        .O(p_1_in[14]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[15]_i_1 
       (.I0(insignal0[15]),
        .I1(insignal1[15]),
        .I2(idx),
        .O(p_1_in[15]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[16]_i_1 
       (.I0(insignal0[16]),
        .I1(insignal1[16]),
        .I2(idx),
        .O(p_1_in[16]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[17]_i_1 
       (.I0(insignal0[17]),
        .I1(insignal1[17]),
        .I2(idx),
        .O(p_1_in[17]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[18]_i_1 
       (.I0(insignal0[18]),
        .I1(insignal1[18]),
        .I2(idx),
        .O(p_1_in[18]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[19]_i_1 
       (.I0(insignal0[19]),
        .I1(insignal1[19]),
        .I2(idx),
        .O(p_1_in[19]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[1]_i_1 
       (.I0(insignal0[1]),
        .I1(insignal1[1]),
        .I2(idx),
        .O(p_1_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[20]_i_1 
       (.I0(insignal0[20]),
        .I1(insignal1[20]),
        .I2(idx),
        .O(p_1_in[20]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[21]_i_1 
       (.I0(insignal0[21]),
        .I1(insignal1[21]),
        .I2(idx),
        .O(p_1_in[21]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[22]_i_1 
       (.I0(insignal0[22]),
        .I1(insignal1[22]),
        .I2(idx),
        .O(p_1_in[22]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[23]_i_1 
       (.I0(insignal0[23]),
        .I1(insignal1[23]),
        .I2(idx),
        .O(p_1_in[23]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[24]_i_1 
       (.I0(insignal0[24]),
        .I1(insignal1[24]),
        .I2(idx),
        .O(p_1_in[24]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[25]_i_1 
       (.I0(insignal0[25]),
        .I1(insignal1[25]),
        .I2(idx),
        .O(p_1_in[25]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[26]_i_1 
       (.I0(insignal0[26]),
        .I1(insignal1[26]),
        .I2(idx),
        .O(p_1_in[26]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[27]_i_1 
       (.I0(insignal0[27]),
        .I1(insignal1[27]),
        .I2(idx),
        .O(p_1_in[27]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[28]_i_1 
       (.I0(insignal0[28]),
        .I1(insignal1[28]),
        .I2(idx),
        .O(p_1_in[28]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[29]_i_1 
       (.I0(insignal0[29]),
        .I1(insignal1[29]),
        .I2(idx),
        .O(p_1_in[29]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[2]_i_1 
       (.I0(insignal0[2]),
        .I1(insignal1[2]),
        .I2(idx),
        .O(p_1_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[30]_i_1 
       (.I0(insignal0[30]),
        .I1(insignal1[30]),
        .I2(idx),
        .O(p_1_in[30]));
  LUT1 #(
    .INIT(2'h1)) 
    \signal[31]_i_1 
       (.I0(aresetn),
        .O(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[31]_i_2 
       (.I0(insignal0[31]),
        .I1(insignal1[31]),
        .I2(idx),
        .O(p_1_in[31]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[3]_i_1 
       (.I0(insignal0[3]),
        .I1(insignal1[3]),
        .I2(idx),
        .O(p_1_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[4]_i_1 
       (.I0(insignal0[4]),
        .I1(insignal1[4]),
        .I2(idx),
        .O(p_1_in[4]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[5]_i_1 
       (.I0(insignal0[5]),
        .I1(insignal1[5]),
        .I2(idx),
        .O(p_1_in[5]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[6]_i_1 
       (.I0(insignal0[6]),
        .I1(insignal1[6]),
        .I2(idx),
        .O(p_1_in[6]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[7]_i_1 
       (.I0(insignal0[7]),
        .I1(insignal1[7]),
        .I2(idx),
        .O(p_1_in[7]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[8]_i_1 
       (.I0(insignal0[8]),
        .I1(insignal1[8]),
        .I2(idx),
        .O(p_1_in[8]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \signal[9]_i_1 
       (.I0(insignal0[9]),
        .I1(insignal1[9]),
        .I2(idx),
        .O(p_1_in[9]));
  FDRE \signal_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[0]),
        .Q(outsignal[0]),
        .R(p_0_in));
  FDRE \signal_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[10]),
        .Q(outsignal[10]),
        .R(p_0_in));
  FDRE \signal_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[11]),
        .Q(outsignal[11]),
        .R(p_0_in));
  FDRE \signal_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[12]),
        .Q(outsignal[12]),
        .R(p_0_in));
  FDRE \signal_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[13]),
        .Q(outsignal[13]),
        .R(p_0_in));
  FDRE \signal_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[14]),
        .Q(outsignal[14]),
        .R(p_0_in));
  FDRE \signal_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[15]),
        .Q(outsignal[15]),
        .R(p_0_in));
  FDRE \signal_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[16]),
        .Q(outsignal[16]),
        .R(p_0_in));
  FDRE \signal_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[17]),
        .Q(outsignal[17]),
        .R(p_0_in));
  FDRE \signal_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[18]),
        .Q(outsignal[18]),
        .R(p_0_in));
  FDRE \signal_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[19]),
        .Q(outsignal[19]),
        .R(p_0_in));
  FDRE \signal_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[1]),
        .Q(outsignal[1]),
        .R(p_0_in));
  FDRE \signal_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[20]),
        .Q(outsignal[20]),
        .R(p_0_in));
  FDRE \signal_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[21]),
        .Q(outsignal[21]),
        .R(p_0_in));
  FDRE \signal_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[22]),
        .Q(outsignal[22]),
        .R(p_0_in));
  FDRE \signal_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[23]),
        .Q(outsignal[23]),
        .R(p_0_in));
  FDRE \signal_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[24]),
        .Q(outsignal[24]),
        .R(p_0_in));
  FDRE \signal_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[25]),
        .Q(outsignal[25]),
        .R(p_0_in));
  FDRE \signal_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[26]),
        .Q(outsignal[26]),
        .R(p_0_in));
  FDRE \signal_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[27]),
        .Q(outsignal[27]),
        .R(p_0_in));
  FDRE \signal_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[28]),
        .Q(outsignal[28]),
        .R(p_0_in));
  FDRE \signal_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[29]),
        .Q(outsignal[29]),
        .R(p_0_in));
  FDRE \signal_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[2]),
        .Q(outsignal[2]),
        .R(p_0_in));
  FDRE \signal_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[30]),
        .Q(outsignal[30]),
        .R(p_0_in));
  FDRE \signal_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[31]),
        .Q(outsignal[31]),
        .R(p_0_in));
  FDRE \signal_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[3]),
        .Q(outsignal[3]),
        .R(p_0_in));
  FDRE \signal_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[4]),
        .Q(outsignal[4]),
        .R(p_0_in));
  FDRE \signal_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[5]),
        .Q(outsignal[5]),
        .R(p_0_in));
  FDRE \signal_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[6]),
        .Q(outsignal[6]),
        .R(p_0_in));
  FDRE \signal_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[7]),
        .Q(outsignal[7]),
        .R(p_0_in));
  FDRE \signal_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[8]),
        .Q(outsignal[8]),
        .R(p_0_in));
  FDRE \signal_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[9]),
        .Q(outsignal[9]),
        .R(p_0_in));
endmodule

(* CHECK_LICENSE_TYPE = "system_bypass_multiplexer_0_0,bypass_multiplexer,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "bypass_multiplexer,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module system_bypass_multiplexer_0_3
   (insignal0,
    insignal1,
    outsignal,
    idx,
    clk,
    aresetn);
  input [31:0]insignal0;
  input [31:0]insignal1;
  output [31:0]outsignal;
  input idx;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input aresetn;

  wire aresetn;
  wire clk;
  wire idx;
  wire [31:0]insignal0;
  wire [31:0]insignal1;
  wire [31:0]outsignal;

  system_bypass_multiplexer_0_3_bypass_multiplexer inst
       (.aresetn(aresetn),
        .clk(clk),
        .idx(idx),
        .insignal0(insignal0),
        .insignal1(insignal1),
        .outsignal(outsignal));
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
