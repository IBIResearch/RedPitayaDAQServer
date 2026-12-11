// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Tue Nov 24 07:28:33 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Vivado/xc7z020/loopback_system/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_fir_out_sat_0_2/system_fir_out_sat_0_2_sim_netlist.v
// Design      : system_fir_out_sat_0_2
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "system_fir_out_sat_0_2,fir_out_sat,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "fir_out_sat,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module system_fir_out_sat_0_2
   (fir_tdata,
    dout,
    sat_a,
    sat_b);
  input [47:0]fir_tdata;
  output [31:0]dout;
  output sat_a;
  output sat_b;

  wire [30:0]\^dout ;
  wire [47:0]fir_tdata;
  wire sat_a;
  wire sat_b;

  assign dout[31] = fir_tdata[41];
  assign dout[30:16] = \^dout [30:16];
  assign dout[15] = fir_tdata[17];
  assign dout[14:0] = \^dout [14:0];
  system_fir_out_sat_0_2_fir_out_sat inst
       (.dout({\^dout [30:16],\^dout [14:0]}),
        .fir_tdata({fir_tdata[41:24],fir_tdata[17:0]}),
        .sat_a(sat_a),
        .sat_b(sat_b));
endmodule

(* ORIG_REF_NAME = "fir_out_sat" *) 
module system_fir_out_sat_0_2_fir_out_sat
   (sat_a,
    sat_b,
    dout,
    fir_tdata);
  output sat_a;
  output sat_b;
  output [29:0]dout;
  input [35:0]fir_tdata;

  wire [29:0]dout;
  wire [35:0]fir_tdata;
  wire sat_a;
  wire sat_b;

  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[0]_INST_0 
       (.I0(fir_tdata[17]),
        .I1(fir_tdata[15]),
        .I2(fir_tdata[16]),
        .I3(fir_tdata[0]),
        .O(dout[0]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[10]_INST_0 
       (.I0(fir_tdata[17]),
        .I1(fir_tdata[15]),
        .I2(fir_tdata[16]),
        .I3(fir_tdata[10]),
        .O(dout[10]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[11]_INST_0 
       (.I0(fir_tdata[17]),
        .I1(fir_tdata[15]),
        .I2(fir_tdata[16]),
        .I3(fir_tdata[11]),
        .O(dout[11]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[12]_INST_0 
       (.I0(fir_tdata[17]),
        .I1(fir_tdata[15]),
        .I2(fir_tdata[16]),
        .I3(fir_tdata[12]),
        .O(dout[12]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[13]_INST_0 
       (.I0(fir_tdata[17]),
        .I1(fir_tdata[15]),
        .I2(fir_tdata[16]),
        .I3(fir_tdata[13]),
        .O(dout[13]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[14]_INST_0 
       (.I0(fir_tdata[17]),
        .I1(fir_tdata[15]),
        .I2(fir_tdata[16]),
        .I3(fir_tdata[14]),
        .O(dout[14]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[16]_INST_0 
       (.I0(fir_tdata[35]),
        .I1(fir_tdata[33]),
        .I2(fir_tdata[34]),
        .I3(fir_tdata[18]),
        .O(dout[15]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[17]_INST_0 
       (.I0(fir_tdata[35]),
        .I1(fir_tdata[33]),
        .I2(fir_tdata[34]),
        .I3(fir_tdata[19]),
        .O(dout[16]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[18]_INST_0 
       (.I0(fir_tdata[35]),
        .I1(fir_tdata[33]),
        .I2(fir_tdata[34]),
        .I3(fir_tdata[20]),
        .O(dout[17]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[19]_INST_0 
       (.I0(fir_tdata[35]),
        .I1(fir_tdata[33]),
        .I2(fir_tdata[34]),
        .I3(fir_tdata[21]),
        .O(dout[18]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[1]_INST_0 
       (.I0(fir_tdata[17]),
        .I1(fir_tdata[15]),
        .I2(fir_tdata[16]),
        .I3(fir_tdata[1]),
        .O(dout[1]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[20]_INST_0 
       (.I0(fir_tdata[35]),
        .I1(fir_tdata[33]),
        .I2(fir_tdata[34]),
        .I3(fir_tdata[22]),
        .O(dout[19]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[21]_INST_0 
       (.I0(fir_tdata[35]),
        .I1(fir_tdata[33]),
        .I2(fir_tdata[34]),
        .I3(fir_tdata[23]),
        .O(dout[20]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[22]_INST_0 
       (.I0(fir_tdata[35]),
        .I1(fir_tdata[33]),
        .I2(fir_tdata[34]),
        .I3(fir_tdata[24]),
        .O(dout[21]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[23]_INST_0 
       (.I0(fir_tdata[35]),
        .I1(fir_tdata[33]),
        .I2(fir_tdata[34]),
        .I3(fir_tdata[25]),
        .O(dout[22]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[24]_INST_0 
       (.I0(fir_tdata[35]),
        .I1(fir_tdata[33]),
        .I2(fir_tdata[34]),
        .I3(fir_tdata[26]),
        .O(dout[23]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[25]_INST_0 
       (.I0(fir_tdata[35]),
        .I1(fir_tdata[33]),
        .I2(fir_tdata[34]),
        .I3(fir_tdata[27]),
        .O(dout[24]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[26]_INST_0 
       (.I0(fir_tdata[35]),
        .I1(fir_tdata[33]),
        .I2(fir_tdata[34]),
        .I3(fir_tdata[28]),
        .O(dout[25]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[27]_INST_0 
       (.I0(fir_tdata[35]),
        .I1(fir_tdata[33]),
        .I2(fir_tdata[34]),
        .I3(fir_tdata[29]),
        .O(dout[26]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[28]_INST_0 
       (.I0(fir_tdata[35]),
        .I1(fir_tdata[33]),
        .I2(fir_tdata[34]),
        .I3(fir_tdata[30]),
        .O(dout[27]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[29]_INST_0 
       (.I0(fir_tdata[35]),
        .I1(fir_tdata[33]),
        .I2(fir_tdata[34]),
        .I3(fir_tdata[31]),
        .O(dout[28]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[2]_INST_0 
       (.I0(fir_tdata[17]),
        .I1(fir_tdata[15]),
        .I2(fir_tdata[16]),
        .I3(fir_tdata[2]),
        .O(dout[2]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[30]_INST_0 
       (.I0(fir_tdata[35]),
        .I1(fir_tdata[33]),
        .I2(fir_tdata[34]),
        .I3(fir_tdata[32]),
        .O(dout[29]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[3]_INST_0 
       (.I0(fir_tdata[17]),
        .I1(fir_tdata[15]),
        .I2(fir_tdata[16]),
        .I3(fir_tdata[3]),
        .O(dout[3]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[4]_INST_0 
       (.I0(fir_tdata[17]),
        .I1(fir_tdata[15]),
        .I2(fir_tdata[16]),
        .I3(fir_tdata[4]),
        .O(dout[4]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[5]_INST_0 
       (.I0(fir_tdata[17]),
        .I1(fir_tdata[15]),
        .I2(fir_tdata[16]),
        .I3(fir_tdata[5]),
        .O(dout[5]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[6]_INST_0 
       (.I0(fir_tdata[17]),
        .I1(fir_tdata[15]),
        .I2(fir_tdata[16]),
        .I3(fir_tdata[6]),
        .O(dout[6]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[7]_INST_0 
       (.I0(fir_tdata[17]),
        .I1(fir_tdata[15]),
        .I2(fir_tdata[16]),
        .I3(fir_tdata[7]),
        .O(dout[7]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[8]_INST_0 
       (.I0(fir_tdata[17]),
        .I1(fir_tdata[15]),
        .I2(fir_tdata[16]),
        .I3(fir_tdata[8]),
        .O(dout[8]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'hD554)) 
    \dout[9]_INST_0 
       (.I0(fir_tdata[17]),
        .I1(fir_tdata[15]),
        .I2(fir_tdata[16]),
        .I3(fir_tdata[9]),
        .O(dout[9]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h7E)) 
    sat_a__0
       (.I0(fir_tdata[17]),
        .I1(fir_tdata[15]),
        .I2(fir_tdata[16]),
        .O(sat_a));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'h7E)) 
    sat_b__0
       (.I0(fir_tdata[35]),
        .I1(fir_tdata[33]),
        .I2(fir_tdata[34]),
        .O(sat_b));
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
