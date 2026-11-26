// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:39:24 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_sequence_slice_0_0/system_sequence_slice_0_0_sim_netlist.v
// Design      : system_sequence_slice_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "system_sequence_slice_0_0,sequence_slice,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "sequence_slice,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module system_sequence_slice_0_0
   (clk,
    aresetn,
    seq_data,
    dac_value_0,
    dac_value_1,
    pdm_value_0,
    pdm_value_1,
    pdm_value_2,
    pdm_value_3,
    enable_dac,
    resync_dac,
    enable_pdm,
    enable_dac_ramp_down);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input aresetn;
  input [127:0]seq_data;
  output [15:0]dac_value_0;
  output [15:0]dac_value_1;
  output [10:0]pdm_value_0;
  output [10:0]pdm_value_1;
  output [10:0]pdm_value_2;
  output [10:0]pdm_value_3;
  output [1:0]enable_dac;
  output [1:0]resync_dac;
  output [3:0]enable_pdm;
  output [1:0]enable_dac_ramp_down;

  wire \<const0> ;
  wire aresetn;
  wire clk;
  wire [15:2]\^dac_value_0 ;
  wire [15:2]\^dac_value_1 ;
  wire [1:0]enable_dac;
  wire [1:0]enable_dac_ramp_down;
  wire [3:0]enable_pdm;
  wire [10:0]pdm_value_0;
  wire [10:0]pdm_value_1;
  wire [10:0]pdm_value_2;
  wire [10:0]pdm_value_3;
  wire [1:0]resync_dac;
  wire [127:0]seq_data;

  assign dac_value_0[15:2] = \^dac_value_0 [15:2];
  assign dac_value_0[1] = \<const0> ;
  assign dac_value_0[0] = \<const0> ;
  assign dac_value_1[15:2] = \^dac_value_1 [15:2];
  assign dac_value_1[1] = \<const0> ;
  assign dac_value_1[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  system_sequence_slice_0_0_sequence_slice inst
       (.Q({enable_dac_ramp_down,enable_pdm,enable_dac,pdm_value_3,pdm_value_2,pdm_value_1,pdm_value_0,resync_dac[1],\^dac_value_1 ,resync_dac[0],\^dac_value_0 }),
        .aresetn(aresetn),
        .clk(clk),
        .seq_data({seq_data[113:112],seq_data[101:96],seq_data[90:80],seq_data[74:64],seq_data[58:48],seq_data[42:32],seq_data[30:16],seq_data[14:0]}));
endmodule

(* ORIG_REF_NAME = "sequence_slice" *) 
module system_sequence_slice_0_0_sequence_slice
   (Q,
    seq_data,
    clk,
    aresetn);
  output [81:0]Q;
  input [81:0]seq_data;
  input clk;
  input aresetn;

  wire [81:0]Q;
  wire aresetn;
  wire clk;
  wire p_0_in;
  wire [81:0]seq_data;

  LUT1 #(
    .INIT(2'h1)) 
    \seq_data_int[13]_i_1 
       (.I0(aresetn),
        .O(p_0_in));
  FDRE \seq_data_int_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[0]),
        .Q(Q[0]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[100] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[78]),
        .Q(Q[78]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[101] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[79]),
        .Q(Q[79]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[10]),
        .Q(Q[10]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[112] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[80]),
        .Q(Q[80]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[113] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[81]),
        .Q(Q[81]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[11]),
        .Q(Q[11]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[12]),
        .Q(Q[12]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[13]),
        .Q(Q[13]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[14]),
        .Q(Q[14]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[15]),
        .Q(Q[15]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[16]),
        .Q(Q[16]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[17]),
        .Q(Q[17]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[18]),
        .Q(Q[18]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[1]),
        .Q(Q[1]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[19]),
        .Q(Q[19]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[20]),
        .Q(Q[20]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[21]),
        .Q(Q[21]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[22]),
        .Q(Q[22]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[23]),
        .Q(Q[23]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[24]),
        .Q(Q[24]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[25]),
        .Q(Q[25]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[26]),
        .Q(Q[26]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[27]),
        .Q(Q[27]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[28]),
        .Q(Q[28]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[2]),
        .Q(Q[2]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[29]),
        .Q(Q[29]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[30]),
        .Q(Q[30]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[31]),
        .Q(Q[31]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[32]),
        .Q(Q[32]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[33]),
        .Q(Q[33]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[34]),
        .Q(Q[34]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[35]),
        .Q(Q[35]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[36]),
        .Q(Q[36]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[39] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[37]),
        .Q(Q[37]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[3]),
        .Q(Q[3]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[40] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[38]),
        .Q(Q[38]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[41] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[39]),
        .Q(Q[39]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[42] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[40]),
        .Q(Q[40]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[48] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[41]),
        .Q(Q[41]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[49] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[42]),
        .Q(Q[42]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[4]),
        .Q(Q[4]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[50] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[43]),
        .Q(Q[43]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[51] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[44]),
        .Q(Q[44]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[52] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[45]),
        .Q(Q[45]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[53] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[46]),
        .Q(Q[46]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[54] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[47]),
        .Q(Q[47]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[55] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[48]),
        .Q(Q[48]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[56] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[49]),
        .Q(Q[49]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[57] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[50]),
        .Q(Q[50]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[58] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[51]),
        .Q(Q[51]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[5]),
        .Q(Q[5]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[64] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[52]),
        .Q(Q[52]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[65] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[53]),
        .Q(Q[53]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[66] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[54]),
        .Q(Q[54]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[67] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[55]),
        .Q(Q[55]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[68] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[56]),
        .Q(Q[56]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[69] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[57]),
        .Q(Q[57]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[6]),
        .Q(Q[6]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[70] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[58]),
        .Q(Q[58]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[71] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[59]),
        .Q(Q[59]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[72] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[60]),
        .Q(Q[60]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[73] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[61]),
        .Q(Q[61]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[74] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[62]),
        .Q(Q[62]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[7]),
        .Q(Q[7]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[80] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[63]),
        .Q(Q[63]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[81] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[64]),
        .Q(Q[64]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[82] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[65]),
        .Q(Q[65]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[83] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[66]),
        .Q(Q[66]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[84] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[67]),
        .Q(Q[67]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[85] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[68]),
        .Q(Q[68]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[86] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[69]),
        .Q(Q[69]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[87] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[70]),
        .Q(Q[70]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[88] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[71]),
        .Q(Q[71]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[89] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[72]),
        .Q(Q[72]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[8]),
        .Q(Q[8]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[90] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[73]),
        .Q(Q[73]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[96] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[74]),
        .Q(Q[74]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[97] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[75]),
        .Q(Q[75]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[98] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[76]),
        .Q(Q[76]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[99] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[77]),
        .Q(Q[77]),
        .R(p_0_in));
  FDRE \seq_data_int_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(seq_data[9]),
        .Q(Q[9]),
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
