// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:37:56 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_wave_awg_composer_0_0/system_wave_awg_composer_0_0_sim_netlist.v
// Design      : system_wave_awg_composer_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "system_wave_awg_composer_0_0,wave_awg_composer,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "wave_awg_composer,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module system_wave_awg_composer_0_0
   (odd,
    aclk,
    aresetn,
    wave_in,
    wave_out);
  input odd;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 aclk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aclk, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input aresetn;
  input [31:0]wave_in;
  output [15:0]wave_out;

  wire aclk;
  wire aresetn;
  wire odd;
  wire [31:0]wave_in;
  wire [15:0]wave_out;

  system_wave_awg_composer_0_0_wave_awg_composer inst
       (.aclk(aclk),
        .aresetn(aresetn),
        .odd(odd),
        .wave_in(wave_in),
        .wave_out(wave_out));
endmodule

(* ORIG_REF_NAME = "wave_awg_composer" *) 
module system_wave_awg_composer_0_0_wave_awg_composer
   (wave_out,
    wave_in,
    odd,
    aclk,
    aresetn);
  output [15:0]wave_out;
  input [31:0]wave_in;
  input odd;
  input aclk;
  input aresetn;

  wire aclk;
  wire aresetn;
  wire odd;
  wire p_0_in;
  wire [15:0]p_1_in;
  wire [31:0]wave_in;
  wire [15:0]wave_out;

  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \wave_int[0]_i_1 
       (.I0(wave_in[16]),
        .I1(odd),
        .I2(wave_in[0]),
        .O(p_1_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \wave_int[10]_i_1 
       (.I0(wave_in[26]),
        .I1(odd),
        .I2(wave_in[10]),
        .O(p_1_in[10]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \wave_int[11]_i_1 
       (.I0(wave_in[27]),
        .I1(odd),
        .I2(wave_in[11]),
        .O(p_1_in[11]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \wave_int[12]_i_1 
       (.I0(wave_in[28]),
        .I1(odd),
        .I2(wave_in[12]),
        .O(p_1_in[12]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \wave_int[13]_i_1 
       (.I0(wave_in[29]),
        .I1(odd),
        .I2(wave_in[13]),
        .O(p_1_in[13]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \wave_int[14]_i_1 
       (.I0(wave_in[30]),
        .I1(odd),
        .I2(wave_in[14]),
        .O(p_1_in[14]));
  LUT1 #(
    .INIT(2'h1)) 
    \wave_int[15]_i_1 
       (.I0(aresetn),
        .O(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \wave_int[15]_i_2 
       (.I0(wave_in[31]),
        .I1(odd),
        .I2(wave_in[15]),
        .O(p_1_in[15]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \wave_int[1]_i_1 
       (.I0(wave_in[17]),
        .I1(odd),
        .I2(wave_in[1]),
        .O(p_1_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \wave_int[2]_i_1 
       (.I0(wave_in[18]),
        .I1(odd),
        .I2(wave_in[2]),
        .O(p_1_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \wave_int[3]_i_1 
       (.I0(wave_in[19]),
        .I1(odd),
        .I2(wave_in[3]),
        .O(p_1_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \wave_int[4]_i_1 
       (.I0(wave_in[20]),
        .I1(odd),
        .I2(wave_in[4]),
        .O(p_1_in[4]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \wave_int[5]_i_1 
       (.I0(wave_in[21]),
        .I1(odd),
        .I2(wave_in[5]),
        .O(p_1_in[5]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \wave_int[6]_i_1 
       (.I0(wave_in[22]),
        .I1(odd),
        .I2(wave_in[6]),
        .O(p_1_in[6]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \wave_int[7]_i_1 
       (.I0(wave_in[23]),
        .I1(odd),
        .I2(wave_in[7]),
        .O(p_1_in[7]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \wave_int[8]_i_1 
       (.I0(wave_in[24]),
        .I1(odd),
        .I2(wave_in[8]),
        .O(p_1_in[8]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \wave_int[9]_i_1 
       (.I0(wave_in[25]),
        .I1(odd),
        .I2(wave_in[9]),
        .O(p_1_in[9]));
  FDRE \wave_int_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[0]),
        .Q(wave_out[0]),
        .R(p_0_in));
  FDRE \wave_int_reg[10] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[10]),
        .Q(wave_out[10]),
        .R(p_0_in));
  FDRE \wave_int_reg[11] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[11]),
        .Q(wave_out[11]),
        .R(p_0_in));
  FDRE \wave_int_reg[12] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[12]),
        .Q(wave_out[12]),
        .R(p_0_in));
  FDRE \wave_int_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[13]),
        .Q(wave_out[13]),
        .R(p_0_in));
  FDRE \wave_int_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[14]),
        .Q(wave_out[14]),
        .R(p_0_in));
  FDRE \wave_int_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[15]),
        .Q(wave_out[15]),
        .R(p_0_in));
  FDRE \wave_int_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[1]),
        .Q(wave_out[1]),
        .R(p_0_in));
  FDRE \wave_int_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[2]),
        .Q(wave_out[2]),
        .R(p_0_in));
  FDRE \wave_int_reg[3] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[3]),
        .Q(wave_out[3]),
        .R(p_0_in));
  FDRE \wave_int_reg[4] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[4]),
        .Q(wave_out[4]),
        .R(p_0_in));
  FDRE \wave_int_reg[5] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[5]),
        .Q(wave_out[5]),
        .R(p_0_in));
  FDRE \wave_int_reg[6] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[6]),
        .Q(wave_out[6]),
        .R(p_0_in));
  FDRE \wave_int_reg[7] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[7]),
        .Q(wave_out[7]),
        .R(p_0_in));
  FDRE \wave_int_reg[8] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[8]),
        .Q(wave_out[8]),
        .R(p_0_in));
  FDRE \wave_int_reg[9] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_1_in[9]),
        .Q(wave_out[9]),
        .R(p_0_in));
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
