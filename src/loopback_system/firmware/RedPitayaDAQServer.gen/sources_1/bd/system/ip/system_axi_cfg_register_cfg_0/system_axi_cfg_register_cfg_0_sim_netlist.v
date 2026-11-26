// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:39:24 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_axi_cfg_register_cfg_0/system_axi_cfg_register_cfg_0_sim_netlist.v
// Design      : system_axi_cfg_register_cfg_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "system_axi_cfg_register_cfg_0,axi_cfg_register,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "package_project" *) 
(* X_CORE_INFO = "axi_cfg_register,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module system_axi_cfg_register_cfg_0
   (aclk,
    aresetn,
    cfg_data,
    s_axi_awaddr,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_rready);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 aclk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF S_AXI, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input aresetn;
  output [127:0]cfg_data;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWADDR" *) input [31:0]s_axi_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWVALID" *) input s_axi_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWREADY" *) output s_axi_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WDATA" *) input [31:0]s_axi_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WSTRB" *) input [3:0]s_axi_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WVALID" *) input s_axi_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WREADY" *) output s_axi_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI BRESP" *) output [1:0]s_axi_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI BVALID" *) output s_axi_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI BREADY" *) input s_axi_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARADDR" *) input [31:0]s_axi_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARVALID" *) input s_axi_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARREADY" *) output s_axi_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) output [31:0]s_axi_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RRESP" *) output [1:0]s_axi_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RVALID" *) output s_axi_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RREADY" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXI, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 125000000, ID_WIDTH 0, ADDR_WIDTH 32, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input s_axi_rready;

  wire \<const0> ;
  wire \<const1> ;
  wire aclk;
  wire aresetn;
  wire [127:0]cfg_data;
  wire [31:0]s_axi_araddr;
  wire s_axi_arvalid;
  wire [31:0]s_axi_awaddr;
  wire s_axi_awready;
  wire s_axi_awvalid;
  wire s_axi_bready;
  wire s_axi_bvalid;
  wire [31:0]s_axi_rdata;
  wire s_axi_rready;
  wire s_axi_rvalid;
  wire [31:0]s_axi_wdata;
  wire [3:0]s_axi_wstrb;
  wire s_axi_wvalid;

  assign s_axi_arready = \<const1> ;
  assign s_axi_bresp[1] = \<const0> ;
  assign s_axi_bresp[0] = \<const0> ;
  assign s_axi_rresp[1] = \<const0> ;
  assign s_axi_rresp[0] = \<const0> ;
  assign s_axi_wready = s_axi_awready;
  GND GND
       (.G(\<const0> ));
  VCC VCC
       (.P(\<const1> ));
  system_axi_cfg_register_cfg_0_axi_cfg_register inst
       (.aclk(aclk),
        .aresetn(aresetn),
        .cfg_data(cfg_data),
        .s_axi_araddr(s_axi_araddr[3:2]),
        .s_axi_arvalid(s_axi_arvalid),
        .s_axi_awaddr(s_axi_awaddr[3:2]),
        .s_axi_awvalid(s_axi_awvalid),
        .s_axi_bready(s_axi_bready),
        .s_axi_bvalid(s_axi_bvalid),
        .s_axi_rdata(s_axi_rdata),
        .s_axi_rready(s_axi_rready),
        .s_axi_rvalid(s_axi_rvalid),
        .s_axi_wdata(s_axi_wdata),
        .s_axi_wstrb(s_axi_wstrb),
        .s_axi_wvalid(s_axi_wvalid));
  LUT2 #(
    .INIT(4'h8)) 
    s_axi_wready_INST_0
       (.I0(s_axi_awvalid),
        .I1(s_axi_wvalid),
        .O(s_axi_awready));
endmodule

(* ORIG_REF_NAME = "axi_cfg_register" *) 
module system_axi_cfg_register_cfg_0_axi_cfg_register
   (cfg_data,
    s_axi_bvalid,
    s_axi_rvalid,
    s_axi_rdata,
    s_axi_wdata,
    aclk,
    s_axi_awaddr,
    s_axi_awvalid,
    s_axi_wvalid,
    s_axi_wstrb,
    s_axi_araddr,
    s_axi_arvalid,
    aresetn,
    s_axi_bready,
    s_axi_rready);
  output [127:0]cfg_data;
  output s_axi_bvalid;
  output s_axi_rvalid;
  output [31:0]s_axi_rdata;
  input [31:0]s_axi_wdata;
  input aclk;
  input [1:0]s_axi_awaddr;
  input s_axi_awvalid;
  input s_axi_wvalid;
  input [3:0]s_axi_wstrb;
  input [1:0]s_axi_araddr;
  input s_axi_arvalid;
  input aresetn;
  input s_axi_bready;
  input s_axi_rready;

  wire CE0;
  wire CE010_out;
  wire CE012_out;
  wire CE014_out;
  wire CE016_out;
  wire CE019_out;
  wire CE021_out;
  wire CE023_out;
  wire CE025_out;
  wire CE028_out;
  wire CE030_out;
  wire CE032_out;
  wire CE034_out;
  wire CE03_out;
  wire CE06_out;
  wire R0;
  wire \WORDS[0].BITS[7].FDRE_inst_i_1_n_0 ;
  wire aclk;
  wire aresetn;
  wire [127:0]cfg_data;
  wire int_bvalid_reg_i_1_n_0;
  wire int_rvalid_reg_i_1_n_0;
  wire [31:0]p_0_in;
  wire [1:0]s_axi_araddr;
  wire s_axi_arvalid;
  wire [1:0]s_axi_awaddr;
  wire s_axi_awvalid;
  wire s_axi_bready;
  wire s_axi_bvalid;
  wire [31:0]s_axi_rdata;
  wire s_axi_rready;
  wire s_axi_rvalid;
  wire [31:0]s_axi_wdata;
  wire [3:0]s_axi_wstrb;
  wire s_axi_wvalid;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(\WORDS[0].BITS[7].FDRE_inst_i_1_n_0 ),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[0]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE03_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[10]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE03_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[11]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE03_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[12]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE03_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[13]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE03_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[14]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE03_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[15]),
        .R(R0));
  LUT5 #(
    .INIT(32'h10000000)) 
    \WORDS[0].BITS[15].FDRE_inst_i_1 
       (.I0(s_axi_awaddr[0]),
        .I1(s_axi_awaddr[1]),
        .I2(s_axi_awvalid),
        .I3(s_axi_wvalid),
        .I4(s_axi_wstrb[1]),
        .O(CE03_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE06_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[16]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE06_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[17]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE06_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[18]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE06_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[19]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(\WORDS[0].BITS[7].FDRE_inst_i_1_n_0 ),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[1]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE06_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[20]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE06_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[21]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE06_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[22]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE06_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[23]),
        .R(R0));
  LUT5 #(
    .INIT(32'h10000000)) 
    \WORDS[0].BITS[23].FDRE_inst_i_1 
       (.I0(s_axi_awaddr[0]),
        .I1(s_axi_awaddr[1]),
        .I2(s_axi_awvalid),
        .I3(s_axi_wvalid),
        .I4(s_axi_wstrb[2]),
        .O(CE06_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE010_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[24]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE010_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[25]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE010_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[26]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE010_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[27]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE010_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[28]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE010_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[29]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(\WORDS[0].BITS[7].FDRE_inst_i_1_n_0 ),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[2]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE010_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[30]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE010_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[31]),
        .R(R0));
  LUT5 #(
    .INIT(32'h10000000)) 
    \WORDS[0].BITS[31].FDRE_inst_i_1 
       (.I0(s_axi_awaddr[0]),
        .I1(s_axi_awaddr[1]),
        .I2(s_axi_awvalid),
        .I3(s_axi_wvalid),
        .I4(s_axi_wstrb[3]),
        .O(CE010_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(\WORDS[0].BITS[7].FDRE_inst_i_1_n_0 ),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[3]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(\WORDS[0].BITS[7].FDRE_inst_i_1_n_0 ),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[4]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(\WORDS[0].BITS[7].FDRE_inst_i_1_n_0 ),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[5]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(\WORDS[0].BITS[7].FDRE_inst_i_1_n_0 ),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[6]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(\WORDS[0].BITS[7].FDRE_inst_i_1_n_0 ),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[7]),
        .R(R0));
  LUT5 #(
    .INIT(32'h10000000)) 
    \WORDS[0].BITS[7].FDRE_inst_i_1 
       (.I0(s_axi_awaddr[0]),
        .I1(s_axi_awaddr[1]),
        .I2(s_axi_awvalid),
        .I3(s_axi_wvalid),
        .I4(s_axi_wstrb[0]),
        .O(\WORDS[0].BITS[7].FDRE_inst_i_1_n_0 ));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE03_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[8]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[0].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE03_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[9]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE012_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[32]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE014_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[42]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE014_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[43]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE014_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[44]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE014_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[45]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE014_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[46]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE014_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[47]),
        .R(R0));
  LUT5 #(
    .INIT(32'h20000000)) 
    \WORDS[1].BITS[15].FDRE_inst_i_1 
       (.I0(s_axi_awaddr[0]),
        .I1(s_axi_awaddr[1]),
        .I2(s_axi_awvalid),
        .I3(s_axi_wvalid),
        .I4(s_axi_wstrb[1]),
        .O(CE014_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE016_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[48]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE016_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[49]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE016_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[50]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE016_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[51]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE012_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[33]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE016_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[52]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE016_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[53]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE016_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[54]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE016_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[55]),
        .R(R0));
  LUT5 #(
    .INIT(32'h20000000)) 
    \WORDS[1].BITS[23].FDRE_inst_i_1 
       (.I0(s_axi_awaddr[0]),
        .I1(s_axi_awaddr[1]),
        .I2(s_axi_awvalid),
        .I3(s_axi_wvalid),
        .I4(s_axi_wstrb[2]),
        .O(CE016_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE019_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[56]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE019_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[57]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE019_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[58]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE019_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[59]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE019_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[60]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE019_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[61]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE012_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[34]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE019_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[62]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE019_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[63]),
        .R(R0));
  LUT5 #(
    .INIT(32'h20000000)) 
    \WORDS[1].BITS[31].FDRE_inst_i_1 
       (.I0(s_axi_awaddr[0]),
        .I1(s_axi_awaddr[1]),
        .I2(s_axi_awvalid),
        .I3(s_axi_wvalid),
        .I4(s_axi_wstrb[3]),
        .O(CE019_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE012_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[35]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE012_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[36]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE012_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[37]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE012_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[38]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE012_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[39]),
        .R(R0));
  LUT5 #(
    .INIT(32'h20000000)) 
    \WORDS[1].BITS[7].FDRE_inst_i_1 
       (.I0(s_axi_awaddr[0]),
        .I1(s_axi_awaddr[1]),
        .I2(s_axi_awvalid),
        .I3(s_axi_wvalid),
        .I4(s_axi_wstrb[0]),
        .O(CE012_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE014_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[40]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[1].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE014_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[41]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE021_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[64]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE023_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[74]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE023_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[75]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE023_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[76]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE023_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[77]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE023_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[78]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE023_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[79]),
        .R(R0));
  LUT5 #(
    .INIT(32'h20000000)) 
    \WORDS[2].BITS[15].FDRE_inst_i_1 
       (.I0(s_axi_awaddr[1]),
        .I1(s_axi_awaddr[0]),
        .I2(s_axi_awvalid),
        .I3(s_axi_wvalid),
        .I4(s_axi_wstrb[1]),
        .O(CE023_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE025_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[80]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE025_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[81]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE025_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[82]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE025_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[83]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE021_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[65]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE025_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[84]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE025_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[85]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE025_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[86]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE025_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[87]),
        .R(R0));
  LUT5 #(
    .INIT(32'h20000000)) 
    \WORDS[2].BITS[23].FDRE_inst_i_1 
       (.I0(s_axi_awaddr[1]),
        .I1(s_axi_awaddr[0]),
        .I2(s_axi_awvalid),
        .I3(s_axi_wvalid),
        .I4(s_axi_wstrb[2]),
        .O(CE025_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE028_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[88]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE028_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[89]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE028_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[90]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE028_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[91]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE028_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[92]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE028_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[93]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE021_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[66]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE028_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[94]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE028_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[95]),
        .R(R0));
  LUT5 #(
    .INIT(32'h20000000)) 
    \WORDS[2].BITS[31].FDRE_inst_i_1 
       (.I0(s_axi_awaddr[1]),
        .I1(s_axi_awaddr[0]),
        .I2(s_axi_awvalid),
        .I3(s_axi_wvalid),
        .I4(s_axi_wstrb[3]),
        .O(CE028_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE021_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[67]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE021_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[68]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE021_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[69]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE021_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[70]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE021_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[71]),
        .R(R0));
  LUT5 #(
    .INIT(32'h20000000)) 
    \WORDS[2].BITS[7].FDRE_inst_i_1 
       (.I0(s_axi_awaddr[1]),
        .I1(s_axi_awaddr[0]),
        .I2(s_axi_awvalid),
        .I3(s_axi_wvalid),
        .I4(s_axi_wstrb[0]),
        .O(CE021_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE023_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[72]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[2].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE023_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[73]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE030_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[96]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE032_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[106]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE032_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[107]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE032_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[108]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE032_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[109]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE032_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[110]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE032_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[111]),
        .R(R0));
  LUT5 #(
    .INIT(32'h80000000)) 
    \WORDS[3].BITS[15].FDRE_inst_i_1 
       (.I0(s_axi_awaddr[0]),
        .I1(s_axi_awaddr[1]),
        .I2(s_axi_awvalid),
        .I3(s_axi_wvalid),
        .I4(s_axi_wstrb[1]),
        .O(CE032_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE034_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[112]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE034_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[113]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE034_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[114]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE034_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[115]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE030_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[97]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE034_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[116]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE034_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[117]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE034_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[118]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE034_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[119]),
        .R(R0));
  LUT5 #(
    .INIT(32'h80000000)) 
    \WORDS[3].BITS[23].FDRE_inst_i_1 
       (.I0(s_axi_awaddr[0]),
        .I1(s_axi_awaddr[1]),
        .I2(s_axi_awvalid),
        .I3(s_axi_wvalid),
        .I4(s_axi_wstrb[2]),
        .O(CE034_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[120]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[121]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[122]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[123]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[124]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[125]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE030_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[98]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[126]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[127]),
        .R(R0));
  LUT1 #(
    .INIT(2'h1)) 
    \WORDS[3].BITS[31].FDRE_inst_i_1 
       (.I0(aresetn),
        .O(R0));
  LUT5 #(
    .INIT(32'h80000000)) 
    \WORDS[3].BITS[31].FDRE_inst_i_2 
       (.I0(s_axi_awaddr[0]),
        .I1(s_axi_awaddr[1]),
        .I2(s_axi_awvalid),
        .I3(s_axi_wvalid),
        .I4(s_axi_wstrb[3]),
        .O(CE0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE030_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[99]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE030_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[100]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE030_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[101]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE030_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[102]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE030_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[103]),
        .R(R0));
  LUT5 #(
    .INIT(32'h80000000)) 
    \WORDS[3].BITS[7].FDRE_inst_i_1 
       (.I0(s_axi_awaddr[0]),
        .I1(s_axi_awaddr[1]),
        .I2(s_axi_awvalid),
        .I3(s_axi_wvalid),
        .I4(s_axi_wstrb[0]),
        .O(CE030_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE032_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[104]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE032_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[105]),
        .R(R0));
  LUT5 #(
    .INIT(32'h00F08080)) 
    int_bvalid_reg_i_1
       (.I0(s_axi_awvalid),
        .I1(s_axi_wvalid),
        .I2(aresetn),
        .I3(s_axi_bready),
        .I4(s_axi_bvalid),
        .O(int_bvalid_reg_i_1_n_0));
  FDRE int_bvalid_reg_reg
       (.C(aclk),
        .CE(1'b1),
        .D(int_bvalid_reg_i_1_n_0),
        .Q(s_axi_bvalid),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[0]_i_1 
       (.I0(cfg_data[64]),
        .I1(cfg_data[96]),
        .I2(cfg_data[0]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[32]),
        .O(p_0_in[0]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[10]_i_1 
       (.I0(cfg_data[74]),
        .I1(cfg_data[106]),
        .I2(cfg_data[10]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[42]),
        .O(p_0_in[10]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[11]_i_1 
       (.I0(cfg_data[75]),
        .I1(cfg_data[107]),
        .I2(cfg_data[11]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[43]),
        .O(p_0_in[11]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[12]_i_1 
       (.I0(cfg_data[76]),
        .I1(cfg_data[108]),
        .I2(cfg_data[12]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[44]),
        .O(p_0_in[12]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[13]_i_1 
       (.I0(cfg_data[77]),
        .I1(cfg_data[109]),
        .I2(cfg_data[13]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[45]),
        .O(p_0_in[13]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[14]_i_1 
       (.I0(cfg_data[78]),
        .I1(cfg_data[110]),
        .I2(cfg_data[14]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[46]),
        .O(p_0_in[14]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[15]_i_1 
       (.I0(cfg_data[79]),
        .I1(cfg_data[111]),
        .I2(cfg_data[15]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[47]),
        .O(p_0_in[15]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[16]_i_1 
       (.I0(cfg_data[80]),
        .I1(cfg_data[112]),
        .I2(cfg_data[16]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[48]),
        .O(p_0_in[16]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[17]_i_1 
       (.I0(cfg_data[81]),
        .I1(cfg_data[113]),
        .I2(cfg_data[17]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[49]),
        .O(p_0_in[17]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[18]_i_1 
       (.I0(cfg_data[82]),
        .I1(cfg_data[114]),
        .I2(cfg_data[18]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[50]),
        .O(p_0_in[18]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[19]_i_1 
       (.I0(cfg_data[83]),
        .I1(cfg_data[115]),
        .I2(cfg_data[19]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[51]),
        .O(p_0_in[19]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[1]_i_1 
       (.I0(cfg_data[65]),
        .I1(cfg_data[97]),
        .I2(cfg_data[1]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[33]),
        .O(p_0_in[1]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[20]_i_1 
       (.I0(cfg_data[84]),
        .I1(cfg_data[116]),
        .I2(cfg_data[20]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[52]),
        .O(p_0_in[20]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[21]_i_1 
       (.I0(cfg_data[85]),
        .I1(cfg_data[117]),
        .I2(cfg_data[21]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[53]),
        .O(p_0_in[21]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[22]_i_1 
       (.I0(cfg_data[86]),
        .I1(cfg_data[118]),
        .I2(cfg_data[22]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[54]),
        .O(p_0_in[22]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[23]_i_1 
       (.I0(cfg_data[87]),
        .I1(cfg_data[119]),
        .I2(cfg_data[23]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[55]),
        .O(p_0_in[23]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[24]_i_1 
       (.I0(cfg_data[88]),
        .I1(cfg_data[120]),
        .I2(cfg_data[24]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[56]),
        .O(p_0_in[24]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[25]_i_1 
       (.I0(cfg_data[89]),
        .I1(cfg_data[121]),
        .I2(cfg_data[25]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[57]),
        .O(p_0_in[25]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[26]_i_1 
       (.I0(cfg_data[90]),
        .I1(cfg_data[122]),
        .I2(cfg_data[26]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[58]),
        .O(p_0_in[26]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[27]_i_1 
       (.I0(cfg_data[91]),
        .I1(cfg_data[123]),
        .I2(cfg_data[27]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[59]),
        .O(p_0_in[27]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[28]_i_1 
       (.I0(cfg_data[92]),
        .I1(cfg_data[124]),
        .I2(cfg_data[28]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[60]),
        .O(p_0_in[28]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[29]_i_1 
       (.I0(cfg_data[93]),
        .I1(cfg_data[125]),
        .I2(cfg_data[29]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[61]),
        .O(p_0_in[29]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[2]_i_1 
       (.I0(cfg_data[66]),
        .I1(cfg_data[98]),
        .I2(cfg_data[2]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[34]),
        .O(p_0_in[2]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[30]_i_1 
       (.I0(cfg_data[94]),
        .I1(cfg_data[126]),
        .I2(cfg_data[30]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[62]),
        .O(p_0_in[30]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[31]_i_1 
       (.I0(cfg_data[95]),
        .I1(cfg_data[127]),
        .I2(cfg_data[31]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[63]),
        .O(p_0_in[31]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[3]_i_1 
       (.I0(cfg_data[67]),
        .I1(cfg_data[99]),
        .I2(cfg_data[3]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[35]),
        .O(p_0_in[3]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[4]_i_1 
       (.I0(cfg_data[68]),
        .I1(cfg_data[100]),
        .I2(cfg_data[4]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[36]),
        .O(p_0_in[4]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[5]_i_1 
       (.I0(cfg_data[69]),
        .I1(cfg_data[101]),
        .I2(cfg_data[5]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[37]),
        .O(p_0_in[5]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[6]_i_1 
       (.I0(cfg_data[70]),
        .I1(cfg_data[102]),
        .I2(cfg_data[6]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[38]),
        .O(p_0_in[6]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[7]_i_1 
       (.I0(cfg_data[71]),
        .I1(cfg_data[103]),
        .I2(cfg_data[7]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[39]),
        .O(p_0_in[7]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[8]_i_1 
       (.I0(cfg_data[72]),
        .I1(cfg_data[104]),
        .I2(cfg_data[8]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[40]),
        .O(p_0_in[8]));
  LUT6 #(
    .INIT(64'hCCFFAAF0CC00AAF0)) 
    \int_rdata_reg[9]_i_1 
       (.I0(cfg_data[73]),
        .I1(cfg_data[105]),
        .I2(cfg_data[9]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[41]),
        .O(p_0_in[9]));
  FDRE \int_rdata_reg_reg[0] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[0]),
        .Q(s_axi_rdata[0]),
        .R(R0));
  FDRE \int_rdata_reg_reg[10] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[10]),
        .Q(s_axi_rdata[10]),
        .R(R0));
  FDRE \int_rdata_reg_reg[11] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[11]),
        .Q(s_axi_rdata[11]),
        .R(R0));
  FDRE \int_rdata_reg_reg[12] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[12]),
        .Q(s_axi_rdata[12]),
        .R(R0));
  FDRE \int_rdata_reg_reg[13] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[13]),
        .Q(s_axi_rdata[13]),
        .R(R0));
  FDRE \int_rdata_reg_reg[14] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[14]),
        .Q(s_axi_rdata[14]),
        .R(R0));
  FDRE \int_rdata_reg_reg[15] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[15]),
        .Q(s_axi_rdata[15]),
        .R(R0));
  FDRE \int_rdata_reg_reg[16] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[16]),
        .Q(s_axi_rdata[16]),
        .R(R0));
  FDRE \int_rdata_reg_reg[17] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[17]),
        .Q(s_axi_rdata[17]),
        .R(R0));
  FDRE \int_rdata_reg_reg[18] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[18]),
        .Q(s_axi_rdata[18]),
        .R(R0));
  FDRE \int_rdata_reg_reg[19] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[19]),
        .Q(s_axi_rdata[19]),
        .R(R0));
  FDRE \int_rdata_reg_reg[1] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[1]),
        .Q(s_axi_rdata[1]),
        .R(R0));
  FDRE \int_rdata_reg_reg[20] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[20]),
        .Q(s_axi_rdata[20]),
        .R(R0));
  FDRE \int_rdata_reg_reg[21] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[21]),
        .Q(s_axi_rdata[21]),
        .R(R0));
  FDRE \int_rdata_reg_reg[22] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[22]),
        .Q(s_axi_rdata[22]),
        .R(R0));
  FDRE \int_rdata_reg_reg[23] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[23]),
        .Q(s_axi_rdata[23]),
        .R(R0));
  FDRE \int_rdata_reg_reg[24] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[24]),
        .Q(s_axi_rdata[24]),
        .R(R0));
  FDRE \int_rdata_reg_reg[25] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[25]),
        .Q(s_axi_rdata[25]),
        .R(R0));
  FDRE \int_rdata_reg_reg[26] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[26]),
        .Q(s_axi_rdata[26]),
        .R(R0));
  FDRE \int_rdata_reg_reg[27] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[27]),
        .Q(s_axi_rdata[27]),
        .R(R0));
  FDRE \int_rdata_reg_reg[28] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[28]),
        .Q(s_axi_rdata[28]),
        .R(R0));
  FDRE \int_rdata_reg_reg[29] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[29]),
        .Q(s_axi_rdata[29]),
        .R(R0));
  FDRE \int_rdata_reg_reg[2] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[2]),
        .Q(s_axi_rdata[2]),
        .R(R0));
  FDRE \int_rdata_reg_reg[30] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[30]),
        .Q(s_axi_rdata[30]),
        .R(R0));
  FDRE \int_rdata_reg_reg[31] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[31]),
        .Q(s_axi_rdata[31]),
        .R(R0));
  FDRE \int_rdata_reg_reg[3] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[3]),
        .Q(s_axi_rdata[3]),
        .R(R0));
  FDRE \int_rdata_reg_reg[4] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[4]),
        .Q(s_axi_rdata[4]),
        .R(R0));
  FDRE \int_rdata_reg_reg[5] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[5]),
        .Q(s_axi_rdata[5]),
        .R(R0));
  FDRE \int_rdata_reg_reg[6] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[6]),
        .Q(s_axi_rdata[6]),
        .R(R0));
  FDRE \int_rdata_reg_reg[7] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[7]),
        .Q(s_axi_rdata[7]),
        .R(R0));
  FDRE \int_rdata_reg_reg[8] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[8]),
        .Q(s_axi_rdata[8]),
        .R(R0));
  FDRE \int_rdata_reg_reg[9] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(p_0_in[9]),
        .Q(s_axi_rdata[9]),
        .R(R0));
  LUT4 #(
    .INIT(16'h0C88)) 
    int_rvalid_reg_i_1
       (.I0(s_axi_arvalid),
        .I1(aresetn),
        .I2(s_axi_rready),
        .I3(s_axi_rvalid),
        .O(int_rvalid_reg_i_1_n_0));
  FDRE int_rvalid_reg_reg
       (.C(aclk),
        .CE(1'b1),
        .D(int_rvalid_reg_i_1_n_0),
        .Q(s_axi_rvalid),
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
