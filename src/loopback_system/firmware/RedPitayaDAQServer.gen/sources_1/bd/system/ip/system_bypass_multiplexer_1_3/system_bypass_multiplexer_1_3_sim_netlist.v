// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:27:25 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top system_bypass_multiplexer_1_3 -prefix
//               system_bypass_multiplexer_1_3_ system_bypass_multiplexer_1_0_sim_netlist.v
// Design      : system_bypass_multiplexer_1_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module system_bypass_multiplexer_1_3_bypass_multiplexer
   (outsignal,
    clk,
    aresetn,
    insignal1,
    idx,
    insignal0);
  output [0:0]outsignal;
  input clk;
  input aresetn;
  input [0:0]insignal1;
  input idx;
  input [0:0]insignal0;

  wire aresetn;
  wire clk;
  wire idx;
  wire [0:0]insignal0;
  wire [0:0]insignal1;
  wire [0:0]outsignal;
  wire \signal[0]_i_1_n_0 ;

  LUT4 #(
    .INIT(16'hA808)) 
    \signal[0]_i_1 
       (.I0(aresetn),
        .I1(insignal1),
        .I2(idx),
        .I3(insignal0),
        .O(\signal[0]_i_1_n_0 ));
  FDRE \signal_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\signal[0]_i_1_n_0 ),
        .Q(outsignal),
        .R(1'b0));
endmodule

(* CHECK_LICENSE_TYPE = "system_bypass_multiplexer_1_0,bypass_multiplexer,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "bypass_multiplexer,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module system_bypass_multiplexer_1_3
   (insignal0,
    insignal1,
    outsignal,
    idx,
    clk,
    aresetn);
  input [0:0]insignal0;
  input [0:0]insignal1;
  output [0:0]outsignal;
  input idx;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input aresetn;

  wire aresetn;
  wire clk;
  wire idx;
  wire [0:0]insignal0;
  wire [0:0]insignal1;
  wire [0:0]outsignal;

  system_bypass_multiplexer_1_3_bypass_multiplexer inst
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
