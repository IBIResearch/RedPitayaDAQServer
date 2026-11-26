// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:43:28 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_signal_cfg_slice_0_1/system_signal_cfg_slice_0_1_sim_netlist.v
// Design      : system_signal_cfg_slice_0_1
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "system_signal_cfg_slice_0_1,signal_cfg_slice,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "signal_cfg_slice,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module system_signal_cfg_slice_0_1
   (cfg_data,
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
    comp_3_phase);
  input [831:0]cfg_data;
  output [47:0]ramp_freq;
  output [15:0]offset;
  output [15:0]calib_scale;
  output [15:0]calib_offset;
  output [15:0]calib_limit_lower;
  output [15:0]calib_limit_upper;
  output [47:0]comp_0_cfg;
  output [15:0]comp_0_amp;
  output [47:0]comp_0_freq;
  output [47:0]comp_0_phase;
  output [47:0]comp_1_cfg;
  output [15:0]comp_1_amp;
  output [47:0]comp_1_freq;
  output [47:0]comp_1_phase;
  output [47:0]comp_2_cfg;
  output [15:0]comp_2_amp;
  output [47:0]comp_2_freq;
  output [47:0]comp_2_phase;
  output [47:0]comp_3_cfg;
  output [15:0]comp_3_amp;
  output [47:0]comp_3_freq;
  output [47:0]comp_3_phase;

  wire [831:0]cfg_data;

  assign calib_limit_lower[15:0] = cfg_data[383:368];
  assign calib_limit_upper[15:0] = cfg_data[447:432];
  assign calib_offset[15:0] = cfg_data[255:240];
  assign calib_scale[15:0] = cfg_data[191:176];
  assign comp_0_amp[15:0] = cfg_data[127:112];
  assign comp_0_cfg[47:0] = cfg_data[111:64];
  assign comp_0_freq[47:0] = cfg_data[175:128];
  assign comp_0_phase[47:0] = cfg_data[239:192];
  assign comp_1_amp[15:0] = cfg_data[319:304];
  assign comp_1_cfg[47:0] = cfg_data[303:256];
  assign comp_1_freq[47:0] = cfg_data[367:320];
  assign comp_1_phase[47:0] = cfg_data[431:384];
  assign comp_2_amp[15:0] = cfg_data[511:496];
  assign comp_2_cfg[47:0] = cfg_data[495:448];
  assign comp_2_freq[47:0] = cfg_data[559:512];
  assign comp_2_phase[47:0] = cfg_data[623:576];
  assign comp_3_amp[15:0] = cfg_data[703:688];
  assign comp_3_cfg[47:0] = cfg_data[687:640];
  assign comp_3_freq[47:0] = cfg_data[751:704];
  assign comp_3_phase[47:0] = cfg_data[815:768];
  assign offset[15:0] = cfg_data[63:48];
  assign ramp_freq[47:0] = cfg_data[47:0];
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
