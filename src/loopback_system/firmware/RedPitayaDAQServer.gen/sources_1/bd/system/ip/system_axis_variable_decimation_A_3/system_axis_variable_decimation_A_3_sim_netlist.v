// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:30:44 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top system_axis_variable_decimation_A_3 -prefix
//               system_axis_variable_decimation_A_3_ system_axis_variable_decimation_B_0_sim_netlist.v
// Design      : system_axis_variable_decimation_B_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module system_axis_variable_decimation_A_3_axis_variable
   (m_axis_tdata,
    m_axis_tvalid,
    cfg_data,
    aclk,
    aresetn,
    m_axis_tready);
  output [15:0]m_axis_tdata;
  output m_axis_tvalid;
  input [15:0]cfg_data;
  input aclk;
  input aresetn;
  input m_axis_tready;

  wire aclk;
  wire aresetn;
  wire [15:0]cfg_data;
  wire int_tvalid_reg_i_1_n_0;
  wire int_tvalid_reg_i_4_n_0;
  wire int_tvalid_reg_i_5_n_0;
  wire int_tvalid_reg_i_6_n_0;
  wire int_tvalid_reg_i_7_n_0;
  wire int_tvalid_reg_i_8_n_0;
  wire int_tvalid_reg_i_9_n_0;
  wire int_tvalid_reg_reg_i_2_n_2;
  wire int_tvalid_reg_reg_i_2_n_3;
  wire int_tvalid_reg_reg_i_3_n_0;
  wire int_tvalid_reg_reg_i_3_n_1;
  wire int_tvalid_reg_reg_i_3_n_2;
  wire int_tvalid_reg_reg_i_3_n_3;
  wire [15:0]m_axis_tdata;
  wire m_axis_tready;
  wire m_axis_tvalid;
  wire p_0_in;
  wire [3:2]NLW_int_tvalid_reg_reg_i_2_CO_UNCONNECTED;
  wire [3:0]NLW_int_tvalid_reg_reg_i_2_O_UNCONNECTED;
  wire [3:0]NLW_int_tvalid_reg_reg_i_3_O_UNCONNECTED;

  LUT1 #(
    .INIT(2'h1)) 
    \int_tdata_reg[15]_i_1 
       (.I0(aresetn),
        .O(p_0_in));
  FDRE \int_tdata_reg_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[0]),
        .Q(m_axis_tdata[0]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[10] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[10]),
        .Q(m_axis_tdata[10]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[11] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[11]),
        .Q(m_axis_tdata[11]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[12] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[12]),
        .Q(m_axis_tdata[12]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[13]),
        .Q(m_axis_tdata[13]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[14]),
        .Q(m_axis_tdata[14]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[15]),
        .Q(m_axis_tdata[15]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[1]),
        .Q(m_axis_tdata[1]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[2]),
        .Q(m_axis_tdata[2]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[3] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[3]),
        .Q(m_axis_tdata[3]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[4] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[4]),
        .Q(m_axis_tdata[4]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[5] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[5]),
        .Q(m_axis_tdata[5]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[6] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[6]),
        .Q(m_axis_tdata[6]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[7] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[7]),
        .Q(m_axis_tdata[7]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[8] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[8]),
        .Q(m_axis_tdata[8]),
        .R(p_0_in));
  FDRE \int_tdata_reg_reg[9] 
       (.C(aclk),
        .CE(1'b1),
        .D(cfg_data[9]),
        .Q(m_axis_tdata[9]),
        .R(p_0_in));
  LUT4 #(
    .INIT(16'h0C88)) 
    int_tvalid_reg_i_1
       (.I0(int_tvalid_reg_reg_i_2_n_2),
        .I1(aresetn),
        .I2(m_axis_tready),
        .I3(m_axis_tvalid),
        .O(int_tvalid_reg_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    int_tvalid_reg_i_4
       (.I0(cfg_data[15]),
        .I1(m_axis_tdata[15]),
        .O(int_tvalid_reg_i_4_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    int_tvalid_reg_i_5
       (.I0(m_axis_tdata[12]),
        .I1(cfg_data[12]),
        .I2(cfg_data[14]),
        .I3(m_axis_tdata[14]),
        .I4(cfg_data[13]),
        .I5(m_axis_tdata[13]),
        .O(int_tvalid_reg_i_5_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    int_tvalid_reg_i_6
       (.I0(m_axis_tdata[9]),
        .I1(cfg_data[9]),
        .I2(cfg_data[11]),
        .I3(m_axis_tdata[11]),
        .I4(cfg_data[10]),
        .I5(m_axis_tdata[10]),
        .O(int_tvalid_reg_i_6_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    int_tvalid_reg_i_7
       (.I0(m_axis_tdata[6]),
        .I1(cfg_data[6]),
        .I2(cfg_data[8]),
        .I3(m_axis_tdata[8]),
        .I4(cfg_data[7]),
        .I5(m_axis_tdata[7]),
        .O(int_tvalid_reg_i_7_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    int_tvalid_reg_i_8
       (.I0(m_axis_tdata[3]),
        .I1(cfg_data[3]),
        .I2(cfg_data[5]),
        .I3(m_axis_tdata[5]),
        .I4(cfg_data[4]),
        .I5(m_axis_tdata[4]),
        .O(int_tvalid_reg_i_8_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    int_tvalid_reg_i_9
       (.I0(m_axis_tdata[0]),
        .I1(cfg_data[0]),
        .I2(cfg_data[2]),
        .I3(m_axis_tdata[2]),
        .I4(cfg_data[1]),
        .I5(m_axis_tdata[1]),
        .O(int_tvalid_reg_i_9_n_0));
  FDRE int_tvalid_reg_reg
       (.C(aclk),
        .CE(1'b1),
        .D(int_tvalid_reg_i_1_n_0),
        .Q(m_axis_tvalid),
        .R(1'b0));
  CARRY4 int_tvalid_reg_reg_i_2
       (.CI(int_tvalid_reg_reg_i_3_n_0),
        .CO({NLW_int_tvalid_reg_reg_i_2_CO_UNCONNECTED[3:2],int_tvalid_reg_reg_i_2_n_2,int_tvalid_reg_reg_i_2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b1,1'b1}),
        .O(NLW_int_tvalid_reg_reg_i_2_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,int_tvalid_reg_i_4_n_0,int_tvalid_reg_i_5_n_0}));
  CARRY4 int_tvalid_reg_reg_i_3
       (.CI(1'b0),
        .CO({int_tvalid_reg_reg_i_3_n_0,int_tvalid_reg_reg_i_3_n_1,int_tvalid_reg_reg_i_3_n_2,int_tvalid_reg_reg_i_3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b1,1'b1,1'b1,1'b1}),
        .O(NLW_int_tvalid_reg_reg_i_3_O_UNCONNECTED[3:0]),
        .S({int_tvalid_reg_i_6_n_0,int_tvalid_reg_i_7_n_0,int_tvalid_reg_i_8_n_0,int_tvalid_reg_i_9_n_0}));
endmodule

(* CHECK_LICENSE_TYPE = "system_axis_variable_decimation_B_0,axis_variable,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "package_project" *) 
(* X_CORE_INFO = "axis_variable,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module system_axis_variable_decimation_A_3
   (aclk,
    aresetn,
    cfg_data,
    m_axis_tready,
    m_axis_tdata,
    m_axis_tvalid);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 aclk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF M_AXIS, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input aresetn;
  input [15:0]cfg_data;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS TREADY" *) input m_axis_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS TDATA" *) output [15:0]m_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS TVALID" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M_AXIS, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA undef, INSERT_VIP 0" *) output m_axis_tvalid;

  wire aclk;
  wire aresetn;
  wire [15:0]cfg_data;
  wire [15:0]m_axis_tdata;
  wire m_axis_tready;
  wire m_axis_tvalid;

  system_axis_variable_decimation_A_3_axis_variable inst
       (.aclk(aclk),
        .aresetn(aresetn),
        .cfg_data(cfg_data),
        .m_axis_tdata(m_axis_tdata),
        .m_axis_tready(m_axis_tready),
        .m_axis_tvalid(m_axis_tvalid));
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
