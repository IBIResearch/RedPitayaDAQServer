// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:43:15 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_axi_cfg_register_dac_0/system_axi_cfg_register_dac_0_sim_netlist.v
// Design      : system_axi_cfg_register_dac_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "system_axi_cfg_register_dac_0,axi_cfg_register,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "package_project" *) 
(* X_CORE_INFO = "axi_cfg_register,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module system_axi_cfg_register_dac_0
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
  output [1663:0]cfg_data;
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
  wire [1663:0]cfg_data;
  wire [31:0]s_axi_araddr;
  wire s_axi_arvalid;
  wire [31:0]s_axi_awaddr;
  wire s_axi_awvalid;
  wire s_axi_bready;
  wire s_axi_bvalid;
  wire [31:0]s_axi_rdata;
  wire s_axi_rready;
  wire s_axi_rvalid;
  wire [31:0]s_axi_wdata;
  wire s_axi_wready;
  wire [3:0]s_axi_wstrb;
  wire s_axi_wvalid;

  assign s_axi_arready = \<const1> ;
  assign s_axi_awready = s_axi_wready;
  assign s_axi_bresp[1] = \<const0> ;
  assign s_axi_bresp[0] = \<const0> ;
  assign s_axi_rresp[1] = \<const0> ;
  assign s_axi_rresp[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  VCC VCC
       (.P(\<const1> ));
  system_axi_cfg_register_dac_0_axi_cfg_register inst
       (.aclk(aclk),
        .aresetn(aresetn),
        .cfg_data(cfg_data),
        .s_axi_araddr(s_axi_araddr[7:2]),
        .s_axi_arvalid(s_axi_arvalid),
        .s_axi_awaddr(s_axi_awaddr[7:2]),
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
        .O(s_axi_wready));
endmodule

(* ORIG_REF_NAME = "axi_cfg_register" *) 
module system_axi_cfg_register_dac_0_axi_cfg_register
   (cfg_data,
    s_axi_bvalid,
    s_axi_rvalid,
    s_axi_rdata,
    s_axi_wdata,
    aclk,
    s_axi_awaddr,
    s_axi_wstrb,
    s_axi_awvalid,
    s_axi_wvalid,
    s_axi_araddr,
    s_axi_arvalid,
    aresetn,
    s_axi_bready,
    s_axi_rready);
  output [1663:0]cfg_data;
  output s_axi_bvalid;
  output s_axi_rvalid;
  output [31:0]s_axi_rdata;
  input [31:0]s_axi_wdata;
  input aclk;
  input [5:0]s_axi_awaddr;
  input [3:0]s_axi_wstrb;
  input s_axi_awvalid;
  input s_axi_wvalid;
  input [5:0]s_axi_araddr;
  input s_axi_arvalid;
  input aresetn;
  input s_axi_bready;
  input s_axi_rready;

  wire CE0;
  wire CE0101_out;
  wire CE0103_out;
  wire CE0105_out;
  wire CE0107_out;
  wire CE010_out;
  wire CE0110_out;
  wire CE0112_out;
  wire CE0114_out;
  wire CE0116_out;
  wire CE0119_out;
  wire CE0121_out;
  wire CE0123_out;
  wire CE0125_out;
  wire CE0128_out;
  wire CE012_out;
  wire CE0130_out;
  wire CE0132_out;
  wire CE0134_out;
  wire CE0137_out;
  wire CE0139_out;
  wire CE0141_out;
  wire CE0143_out;
  wire CE0146_out;
  wire CE0148_out;
  wire CE014_out;
  wire CE0150_out;
  wire CE0152_out;
  wire CE0155_out;
  wire CE0157_out;
  wire CE0159_out;
  wire CE0161_out;
  wire CE0164_out;
  wire CE0166_out;
  wire CE0168_out;
  wire CE016_out;
  wire CE0170_out;
  wire CE0173_out;
  wire CE0175_out;
  wire CE0177_out;
  wire CE0179_out;
  wire CE0182_out;
  wire CE0184_out;
  wire CE0186_out;
  wire CE0188_out;
  wire CE0192_out;
  wire CE0194_out;
  wire CE0196_out;
  wire CE0198_out;
  wire CE019_out;
  wire CE0201_out;
  wire CE0203_out;
  wire CE0205_out;
  wire CE0207_out;
  wire CE0210_out;
  wire CE0212_out;
  wire CE0214_out;
  wire CE0216_out;
  wire CE0219_out;
  wire CE021_out;
  wire CE0221_out;
  wire CE0223_out;
  wire CE0225_out;
  wire CE0228_out;
  wire CE0230_out;
  wire CE0232_out;
  wire CE0234_out;
  wire CE0237_out;
  wire CE0239_out;
  wire CE023_out;
  wire CE0241_out;
  wire CE0243_out;
  wire CE0246_out;
  wire CE0248_out;
  wire CE0250_out;
  wire CE0252_out;
  wire CE0255_out;
  wire CE0257_out;
  wire CE0259_out;
  wire CE025_out;
  wire CE0261_out;
  wire CE0264_out;
  wire CE0266_out;
  wire CE0268_out;
  wire CE0270_out;
  wire CE0273_out;
  wire CE0275_out;
  wire CE0277_out;
  wire CE0279_out;
  wire CE0283_out;
  wire CE0285_out;
  wire CE0287_out;
  wire CE0289_out;
  wire CE028_out;
  wire CE0292_out;
  wire CE0294_out;
  wire CE0296_out;
  wire CE0298_out;
  wire CE0301_out;
  wire CE0303_out;
  wire CE0305_out;
  wire CE0307_out;
  wire CE030_out;
  wire CE0310_out;
  wire CE0312_out;
  wire CE0314_out;
  wire CE0316_out;
  wire CE0319_out;
  wire CE0321_out;
  wire CE0323_out;
  wire CE0325_out;
  wire CE0328_out;
  wire CE032_out;
  wire CE0330_out;
  wire CE0332_out;
  wire CE0334_out;
  wire CE0337_out;
  wire CE0339_out;
  wire CE0341_out;
  wire CE0343_out;
  wire CE0346_out;
  wire CE0348_out;
  wire CE034_out;
  wire CE0350_out;
  wire CE0352_out;
  wire CE0355_out;
  wire CE0357_out;
  wire CE0359_out;
  wire CE0361_out;
  wire CE0364_out;
  wire CE0366_out;
  wire CE0368_out;
  wire CE0370_out;
  wire CE0374_out;
  wire CE0376_out;
  wire CE0378_out;
  wire CE037_out;
  wire CE0380_out;
  wire CE0383_out;
  wire CE0385_out;
  wire CE0387_out;
  wire CE0389_out;
  wire CE0392_out;
  wire CE0394_out;
  wire CE0396_out;
  wire CE0398_out;
  wire CE039_out;
  wire CE03_out;
  wire CE0401_out;
  wire CE0403_out;
  wire CE0405_out;
  wire CE0407_out;
  wire CE0410_out;
  wire CE0412_out;
  wire CE0414_out;
  wire CE0416_out;
  wire CE0419_out;
  wire CE041_out;
  wire CE0421_out;
  wire CE0423_out;
  wire CE0425_out;
  wire CE0428_out;
  wire CE0430_out;
  wire CE0432_out;
  wire CE0434_out;
  wire CE0437_out;
  wire CE0439_out;
  wire CE043_out;
  wire CE0441_out;
  wire CE0443_out;
  wire CE0446_out;
  wire CE0448_out;
  wire CE0450_out;
  wire CE0452_out;
  wire CE0455_out;
  wire CE0457_out;
  wire CE0459_out;
  wire CE0461_out;
  wire CE0465_out;
  wire CE0467_out;
  wire CE0469_out;
  wire CE046_out;
  wire CE0471_out;
  wire CE048_out;
  wire CE050_out;
  wire CE052_out;
  wire CE055_out;
  wire CE057_out;
  wire CE059_out;
  wire CE061_out;
  wire CE064_out;
  wire CE066_out;
  wire CE068_out;
  wire CE06_out;
  wire CE070_out;
  wire CE073_out;
  wire CE075_out;
  wire CE077_out;
  wire CE079_out;
  wire CE082_out;
  wire CE084_out;
  wire CE086_out;
  wire CE088_out;
  wire CE091_out;
  wire CE093_out;
  wire CE095_out;
  wire CE097_out;
  wire R0;
  wire \WORDS[0].BITS[7].FDRE_inst_i_1_n_0 ;
  wire \WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ;
  wire \WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ;
  wire \WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ;
  wire \WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ;
  wire aclk;
  wire aresetn;
  wire [1663:0]cfg_data;
  wire int_bvalid_reg_i_1_n_0;
  wire [31:0]int_data_mux;
  wire \int_rdata_reg[0]_i_12_n_0 ;
  wire \int_rdata_reg[0]_i_13_n_0 ;
  wire \int_rdata_reg[0]_i_14_n_0 ;
  wire \int_rdata_reg[0]_i_15_n_0 ;
  wire \int_rdata_reg[0]_i_16_n_0 ;
  wire \int_rdata_reg[0]_i_17_n_0 ;
  wire \int_rdata_reg[0]_i_18_n_0 ;
  wire \int_rdata_reg[0]_i_19_n_0 ;
  wire \int_rdata_reg[0]_i_20_n_0 ;
  wire \int_rdata_reg[0]_i_21_n_0 ;
  wire \int_rdata_reg[0]_i_22_n_0 ;
  wire \int_rdata_reg[0]_i_23_n_0 ;
  wire \int_rdata_reg[0]_i_2_n_0 ;
  wire \int_rdata_reg[10]_i_12_n_0 ;
  wire \int_rdata_reg[10]_i_13_n_0 ;
  wire \int_rdata_reg[10]_i_14_n_0 ;
  wire \int_rdata_reg[10]_i_15_n_0 ;
  wire \int_rdata_reg[10]_i_16_n_0 ;
  wire \int_rdata_reg[10]_i_17_n_0 ;
  wire \int_rdata_reg[10]_i_18_n_0 ;
  wire \int_rdata_reg[10]_i_19_n_0 ;
  wire \int_rdata_reg[10]_i_20_n_0 ;
  wire \int_rdata_reg[10]_i_21_n_0 ;
  wire \int_rdata_reg[10]_i_22_n_0 ;
  wire \int_rdata_reg[10]_i_23_n_0 ;
  wire \int_rdata_reg[10]_i_2_n_0 ;
  wire \int_rdata_reg[11]_i_12_n_0 ;
  wire \int_rdata_reg[11]_i_13_n_0 ;
  wire \int_rdata_reg[11]_i_14_n_0 ;
  wire \int_rdata_reg[11]_i_15_n_0 ;
  wire \int_rdata_reg[11]_i_16_n_0 ;
  wire \int_rdata_reg[11]_i_17_n_0 ;
  wire \int_rdata_reg[11]_i_18_n_0 ;
  wire \int_rdata_reg[11]_i_19_n_0 ;
  wire \int_rdata_reg[11]_i_20_n_0 ;
  wire \int_rdata_reg[11]_i_21_n_0 ;
  wire \int_rdata_reg[11]_i_22_n_0 ;
  wire \int_rdata_reg[11]_i_23_n_0 ;
  wire \int_rdata_reg[11]_i_2_n_0 ;
  wire \int_rdata_reg[12]_i_12_n_0 ;
  wire \int_rdata_reg[12]_i_13_n_0 ;
  wire \int_rdata_reg[12]_i_14_n_0 ;
  wire \int_rdata_reg[12]_i_15_n_0 ;
  wire \int_rdata_reg[12]_i_16_n_0 ;
  wire \int_rdata_reg[12]_i_17_n_0 ;
  wire \int_rdata_reg[12]_i_18_n_0 ;
  wire \int_rdata_reg[12]_i_19_n_0 ;
  wire \int_rdata_reg[12]_i_20_n_0 ;
  wire \int_rdata_reg[12]_i_21_n_0 ;
  wire \int_rdata_reg[12]_i_22_n_0 ;
  wire \int_rdata_reg[12]_i_23_n_0 ;
  wire \int_rdata_reg[12]_i_2_n_0 ;
  wire \int_rdata_reg[13]_i_12_n_0 ;
  wire \int_rdata_reg[13]_i_13_n_0 ;
  wire \int_rdata_reg[13]_i_14_n_0 ;
  wire \int_rdata_reg[13]_i_15_n_0 ;
  wire \int_rdata_reg[13]_i_16_n_0 ;
  wire \int_rdata_reg[13]_i_17_n_0 ;
  wire \int_rdata_reg[13]_i_18_n_0 ;
  wire \int_rdata_reg[13]_i_19_n_0 ;
  wire \int_rdata_reg[13]_i_20_n_0 ;
  wire \int_rdata_reg[13]_i_21_n_0 ;
  wire \int_rdata_reg[13]_i_22_n_0 ;
  wire \int_rdata_reg[13]_i_23_n_0 ;
  wire \int_rdata_reg[13]_i_2_n_0 ;
  wire \int_rdata_reg[14]_i_12_n_0 ;
  wire \int_rdata_reg[14]_i_13_n_0 ;
  wire \int_rdata_reg[14]_i_14_n_0 ;
  wire \int_rdata_reg[14]_i_15_n_0 ;
  wire \int_rdata_reg[14]_i_16_n_0 ;
  wire \int_rdata_reg[14]_i_17_n_0 ;
  wire \int_rdata_reg[14]_i_18_n_0 ;
  wire \int_rdata_reg[14]_i_19_n_0 ;
  wire \int_rdata_reg[14]_i_20_n_0 ;
  wire \int_rdata_reg[14]_i_21_n_0 ;
  wire \int_rdata_reg[14]_i_22_n_0 ;
  wire \int_rdata_reg[14]_i_23_n_0 ;
  wire \int_rdata_reg[14]_i_2_n_0 ;
  wire \int_rdata_reg[15]_i_12_n_0 ;
  wire \int_rdata_reg[15]_i_13_n_0 ;
  wire \int_rdata_reg[15]_i_14_n_0 ;
  wire \int_rdata_reg[15]_i_15_n_0 ;
  wire \int_rdata_reg[15]_i_16_n_0 ;
  wire \int_rdata_reg[15]_i_17_n_0 ;
  wire \int_rdata_reg[15]_i_18_n_0 ;
  wire \int_rdata_reg[15]_i_19_n_0 ;
  wire \int_rdata_reg[15]_i_20_n_0 ;
  wire \int_rdata_reg[15]_i_21_n_0 ;
  wire \int_rdata_reg[15]_i_22_n_0 ;
  wire \int_rdata_reg[15]_i_23_n_0 ;
  wire \int_rdata_reg[15]_i_2_n_0 ;
  wire \int_rdata_reg[16]_i_12_n_0 ;
  wire \int_rdata_reg[16]_i_13_n_0 ;
  wire \int_rdata_reg[16]_i_14_n_0 ;
  wire \int_rdata_reg[16]_i_15_n_0 ;
  wire \int_rdata_reg[16]_i_16_n_0 ;
  wire \int_rdata_reg[16]_i_17_n_0 ;
  wire \int_rdata_reg[16]_i_18_n_0 ;
  wire \int_rdata_reg[16]_i_19_n_0 ;
  wire \int_rdata_reg[16]_i_20_n_0 ;
  wire \int_rdata_reg[16]_i_21_n_0 ;
  wire \int_rdata_reg[16]_i_22_n_0 ;
  wire \int_rdata_reg[16]_i_23_n_0 ;
  wire \int_rdata_reg[16]_i_2_n_0 ;
  wire \int_rdata_reg[17]_i_12_n_0 ;
  wire \int_rdata_reg[17]_i_13_n_0 ;
  wire \int_rdata_reg[17]_i_14_n_0 ;
  wire \int_rdata_reg[17]_i_15_n_0 ;
  wire \int_rdata_reg[17]_i_16_n_0 ;
  wire \int_rdata_reg[17]_i_17_n_0 ;
  wire \int_rdata_reg[17]_i_18_n_0 ;
  wire \int_rdata_reg[17]_i_19_n_0 ;
  wire \int_rdata_reg[17]_i_20_n_0 ;
  wire \int_rdata_reg[17]_i_21_n_0 ;
  wire \int_rdata_reg[17]_i_22_n_0 ;
  wire \int_rdata_reg[17]_i_23_n_0 ;
  wire \int_rdata_reg[17]_i_2_n_0 ;
  wire \int_rdata_reg[18]_i_12_n_0 ;
  wire \int_rdata_reg[18]_i_13_n_0 ;
  wire \int_rdata_reg[18]_i_14_n_0 ;
  wire \int_rdata_reg[18]_i_15_n_0 ;
  wire \int_rdata_reg[18]_i_16_n_0 ;
  wire \int_rdata_reg[18]_i_17_n_0 ;
  wire \int_rdata_reg[18]_i_18_n_0 ;
  wire \int_rdata_reg[18]_i_19_n_0 ;
  wire \int_rdata_reg[18]_i_20_n_0 ;
  wire \int_rdata_reg[18]_i_21_n_0 ;
  wire \int_rdata_reg[18]_i_22_n_0 ;
  wire \int_rdata_reg[18]_i_23_n_0 ;
  wire \int_rdata_reg[18]_i_2_n_0 ;
  wire \int_rdata_reg[19]_i_12_n_0 ;
  wire \int_rdata_reg[19]_i_13_n_0 ;
  wire \int_rdata_reg[19]_i_14_n_0 ;
  wire \int_rdata_reg[19]_i_15_n_0 ;
  wire \int_rdata_reg[19]_i_16_n_0 ;
  wire \int_rdata_reg[19]_i_17_n_0 ;
  wire \int_rdata_reg[19]_i_18_n_0 ;
  wire \int_rdata_reg[19]_i_19_n_0 ;
  wire \int_rdata_reg[19]_i_20_n_0 ;
  wire \int_rdata_reg[19]_i_21_n_0 ;
  wire \int_rdata_reg[19]_i_22_n_0 ;
  wire \int_rdata_reg[19]_i_23_n_0 ;
  wire \int_rdata_reg[19]_i_2_n_0 ;
  wire \int_rdata_reg[1]_i_12_n_0 ;
  wire \int_rdata_reg[1]_i_13_n_0 ;
  wire \int_rdata_reg[1]_i_14_n_0 ;
  wire \int_rdata_reg[1]_i_15_n_0 ;
  wire \int_rdata_reg[1]_i_16_n_0 ;
  wire \int_rdata_reg[1]_i_17_n_0 ;
  wire \int_rdata_reg[1]_i_18_n_0 ;
  wire \int_rdata_reg[1]_i_19_n_0 ;
  wire \int_rdata_reg[1]_i_20_n_0 ;
  wire \int_rdata_reg[1]_i_21_n_0 ;
  wire \int_rdata_reg[1]_i_22_n_0 ;
  wire \int_rdata_reg[1]_i_23_n_0 ;
  wire \int_rdata_reg[1]_i_2_n_0 ;
  wire \int_rdata_reg[20]_i_12_n_0 ;
  wire \int_rdata_reg[20]_i_13_n_0 ;
  wire \int_rdata_reg[20]_i_14_n_0 ;
  wire \int_rdata_reg[20]_i_15_n_0 ;
  wire \int_rdata_reg[20]_i_16_n_0 ;
  wire \int_rdata_reg[20]_i_17_n_0 ;
  wire \int_rdata_reg[20]_i_18_n_0 ;
  wire \int_rdata_reg[20]_i_19_n_0 ;
  wire \int_rdata_reg[20]_i_20_n_0 ;
  wire \int_rdata_reg[20]_i_21_n_0 ;
  wire \int_rdata_reg[20]_i_22_n_0 ;
  wire \int_rdata_reg[20]_i_23_n_0 ;
  wire \int_rdata_reg[20]_i_2_n_0 ;
  wire \int_rdata_reg[21]_i_12_n_0 ;
  wire \int_rdata_reg[21]_i_13_n_0 ;
  wire \int_rdata_reg[21]_i_14_n_0 ;
  wire \int_rdata_reg[21]_i_15_n_0 ;
  wire \int_rdata_reg[21]_i_16_n_0 ;
  wire \int_rdata_reg[21]_i_17_n_0 ;
  wire \int_rdata_reg[21]_i_18_n_0 ;
  wire \int_rdata_reg[21]_i_19_n_0 ;
  wire \int_rdata_reg[21]_i_20_n_0 ;
  wire \int_rdata_reg[21]_i_21_n_0 ;
  wire \int_rdata_reg[21]_i_22_n_0 ;
  wire \int_rdata_reg[21]_i_23_n_0 ;
  wire \int_rdata_reg[21]_i_2_n_0 ;
  wire \int_rdata_reg[22]_i_12_n_0 ;
  wire \int_rdata_reg[22]_i_13_n_0 ;
  wire \int_rdata_reg[22]_i_14_n_0 ;
  wire \int_rdata_reg[22]_i_15_n_0 ;
  wire \int_rdata_reg[22]_i_16_n_0 ;
  wire \int_rdata_reg[22]_i_17_n_0 ;
  wire \int_rdata_reg[22]_i_18_n_0 ;
  wire \int_rdata_reg[22]_i_19_n_0 ;
  wire \int_rdata_reg[22]_i_20_n_0 ;
  wire \int_rdata_reg[22]_i_21_n_0 ;
  wire \int_rdata_reg[22]_i_22_n_0 ;
  wire \int_rdata_reg[22]_i_23_n_0 ;
  wire \int_rdata_reg[22]_i_2_n_0 ;
  wire \int_rdata_reg[23]_i_12_n_0 ;
  wire \int_rdata_reg[23]_i_13_n_0 ;
  wire \int_rdata_reg[23]_i_14_n_0 ;
  wire \int_rdata_reg[23]_i_15_n_0 ;
  wire \int_rdata_reg[23]_i_16_n_0 ;
  wire \int_rdata_reg[23]_i_17_n_0 ;
  wire \int_rdata_reg[23]_i_18_n_0 ;
  wire \int_rdata_reg[23]_i_19_n_0 ;
  wire \int_rdata_reg[23]_i_20_n_0 ;
  wire \int_rdata_reg[23]_i_21_n_0 ;
  wire \int_rdata_reg[23]_i_22_n_0 ;
  wire \int_rdata_reg[23]_i_23_n_0 ;
  wire \int_rdata_reg[23]_i_2_n_0 ;
  wire \int_rdata_reg[24]_i_12_n_0 ;
  wire \int_rdata_reg[24]_i_13_n_0 ;
  wire \int_rdata_reg[24]_i_14_n_0 ;
  wire \int_rdata_reg[24]_i_15_n_0 ;
  wire \int_rdata_reg[24]_i_16_n_0 ;
  wire \int_rdata_reg[24]_i_17_n_0 ;
  wire \int_rdata_reg[24]_i_18_n_0 ;
  wire \int_rdata_reg[24]_i_19_n_0 ;
  wire \int_rdata_reg[24]_i_20_n_0 ;
  wire \int_rdata_reg[24]_i_21_n_0 ;
  wire \int_rdata_reg[24]_i_22_n_0 ;
  wire \int_rdata_reg[24]_i_23_n_0 ;
  wire \int_rdata_reg[24]_i_2_n_0 ;
  wire \int_rdata_reg[25]_i_12_n_0 ;
  wire \int_rdata_reg[25]_i_13_n_0 ;
  wire \int_rdata_reg[25]_i_14_n_0 ;
  wire \int_rdata_reg[25]_i_15_n_0 ;
  wire \int_rdata_reg[25]_i_16_n_0 ;
  wire \int_rdata_reg[25]_i_17_n_0 ;
  wire \int_rdata_reg[25]_i_18_n_0 ;
  wire \int_rdata_reg[25]_i_19_n_0 ;
  wire \int_rdata_reg[25]_i_20_n_0 ;
  wire \int_rdata_reg[25]_i_21_n_0 ;
  wire \int_rdata_reg[25]_i_22_n_0 ;
  wire \int_rdata_reg[25]_i_23_n_0 ;
  wire \int_rdata_reg[25]_i_2_n_0 ;
  wire \int_rdata_reg[26]_i_12_n_0 ;
  wire \int_rdata_reg[26]_i_13_n_0 ;
  wire \int_rdata_reg[26]_i_14_n_0 ;
  wire \int_rdata_reg[26]_i_15_n_0 ;
  wire \int_rdata_reg[26]_i_16_n_0 ;
  wire \int_rdata_reg[26]_i_17_n_0 ;
  wire \int_rdata_reg[26]_i_18_n_0 ;
  wire \int_rdata_reg[26]_i_19_n_0 ;
  wire \int_rdata_reg[26]_i_20_n_0 ;
  wire \int_rdata_reg[26]_i_21_n_0 ;
  wire \int_rdata_reg[26]_i_22_n_0 ;
  wire \int_rdata_reg[26]_i_23_n_0 ;
  wire \int_rdata_reg[26]_i_2_n_0 ;
  wire \int_rdata_reg[27]_i_12_n_0 ;
  wire \int_rdata_reg[27]_i_13_n_0 ;
  wire \int_rdata_reg[27]_i_14_n_0 ;
  wire \int_rdata_reg[27]_i_15_n_0 ;
  wire \int_rdata_reg[27]_i_16_n_0 ;
  wire \int_rdata_reg[27]_i_17_n_0 ;
  wire \int_rdata_reg[27]_i_18_n_0 ;
  wire \int_rdata_reg[27]_i_19_n_0 ;
  wire \int_rdata_reg[27]_i_20_n_0 ;
  wire \int_rdata_reg[27]_i_21_n_0 ;
  wire \int_rdata_reg[27]_i_22_n_0 ;
  wire \int_rdata_reg[27]_i_23_n_0 ;
  wire \int_rdata_reg[27]_i_2_n_0 ;
  wire \int_rdata_reg[28]_i_12_n_0 ;
  wire \int_rdata_reg[28]_i_13_n_0 ;
  wire \int_rdata_reg[28]_i_14_n_0 ;
  wire \int_rdata_reg[28]_i_15_n_0 ;
  wire \int_rdata_reg[28]_i_16_n_0 ;
  wire \int_rdata_reg[28]_i_17_n_0 ;
  wire \int_rdata_reg[28]_i_18_n_0 ;
  wire \int_rdata_reg[28]_i_19_n_0 ;
  wire \int_rdata_reg[28]_i_20_n_0 ;
  wire \int_rdata_reg[28]_i_21_n_0 ;
  wire \int_rdata_reg[28]_i_22_n_0 ;
  wire \int_rdata_reg[28]_i_23_n_0 ;
  wire \int_rdata_reg[28]_i_2_n_0 ;
  wire \int_rdata_reg[29]_i_12_n_0 ;
  wire \int_rdata_reg[29]_i_13_n_0 ;
  wire \int_rdata_reg[29]_i_14_n_0 ;
  wire \int_rdata_reg[29]_i_15_n_0 ;
  wire \int_rdata_reg[29]_i_16_n_0 ;
  wire \int_rdata_reg[29]_i_17_n_0 ;
  wire \int_rdata_reg[29]_i_18_n_0 ;
  wire \int_rdata_reg[29]_i_19_n_0 ;
  wire \int_rdata_reg[29]_i_20_n_0 ;
  wire \int_rdata_reg[29]_i_21_n_0 ;
  wire \int_rdata_reg[29]_i_22_n_0 ;
  wire \int_rdata_reg[29]_i_23_n_0 ;
  wire \int_rdata_reg[29]_i_2_n_0 ;
  wire \int_rdata_reg[2]_i_12_n_0 ;
  wire \int_rdata_reg[2]_i_13_n_0 ;
  wire \int_rdata_reg[2]_i_14_n_0 ;
  wire \int_rdata_reg[2]_i_15_n_0 ;
  wire \int_rdata_reg[2]_i_16_n_0 ;
  wire \int_rdata_reg[2]_i_17_n_0 ;
  wire \int_rdata_reg[2]_i_18_n_0 ;
  wire \int_rdata_reg[2]_i_19_n_0 ;
  wire \int_rdata_reg[2]_i_20_n_0 ;
  wire \int_rdata_reg[2]_i_21_n_0 ;
  wire \int_rdata_reg[2]_i_22_n_0 ;
  wire \int_rdata_reg[2]_i_23_n_0 ;
  wire \int_rdata_reg[2]_i_2_n_0 ;
  wire \int_rdata_reg[30]_i_12_n_0 ;
  wire \int_rdata_reg[30]_i_13_n_0 ;
  wire \int_rdata_reg[30]_i_14_n_0 ;
  wire \int_rdata_reg[30]_i_15_n_0 ;
  wire \int_rdata_reg[30]_i_16_n_0 ;
  wire \int_rdata_reg[30]_i_17_n_0 ;
  wire \int_rdata_reg[30]_i_18_n_0 ;
  wire \int_rdata_reg[30]_i_19_n_0 ;
  wire \int_rdata_reg[30]_i_20_n_0 ;
  wire \int_rdata_reg[30]_i_21_n_0 ;
  wire \int_rdata_reg[30]_i_22_n_0 ;
  wire \int_rdata_reg[30]_i_23_n_0 ;
  wire \int_rdata_reg[30]_i_2_n_0 ;
  wire \int_rdata_reg[31]_i_12_n_0 ;
  wire \int_rdata_reg[31]_i_13_n_0 ;
  wire \int_rdata_reg[31]_i_14_n_0 ;
  wire \int_rdata_reg[31]_i_15_n_0 ;
  wire \int_rdata_reg[31]_i_16_n_0 ;
  wire \int_rdata_reg[31]_i_17_n_0 ;
  wire \int_rdata_reg[31]_i_18_n_0 ;
  wire \int_rdata_reg[31]_i_19_n_0 ;
  wire \int_rdata_reg[31]_i_20_n_0 ;
  wire \int_rdata_reg[31]_i_21_n_0 ;
  wire \int_rdata_reg[31]_i_22_n_0 ;
  wire \int_rdata_reg[31]_i_23_n_0 ;
  wire \int_rdata_reg[31]_i_2_n_0 ;
  wire \int_rdata_reg[3]_i_12_n_0 ;
  wire \int_rdata_reg[3]_i_13_n_0 ;
  wire \int_rdata_reg[3]_i_14_n_0 ;
  wire \int_rdata_reg[3]_i_15_n_0 ;
  wire \int_rdata_reg[3]_i_16_n_0 ;
  wire \int_rdata_reg[3]_i_17_n_0 ;
  wire \int_rdata_reg[3]_i_18_n_0 ;
  wire \int_rdata_reg[3]_i_19_n_0 ;
  wire \int_rdata_reg[3]_i_20_n_0 ;
  wire \int_rdata_reg[3]_i_21_n_0 ;
  wire \int_rdata_reg[3]_i_22_n_0 ;
  wire \int_rdata_reg[3]_i_23_n_0 ;
  wire \int_rdata_reg[3]_i_2_n_0 ;
  wire \int_rdata_reg[4]_i_12_n_0 ;
  wire \int_rdata_reg[4]_i_13_n_0 ;
  wire \int_rdata_reg[4]_i_14_n_0 ;
  wire \int_rdata_reg[4]_i_15_n_0 ;
  wire \int_rdata_reg[4]_i_16_n_0 ;
  wire \int_rdata_reg[4]_i_17_n_0 ;
  wire \int_rdata_reg[4]_i_18_n_0 ;
  wire \int_rdata_reg[4]_i_19_n_0 ;
  wire \int_rdata_reg[4]_i_20_n_0 ;
  wire \int_rdata_reg[4]_i_21_n_0 ;
  wire \int_rdata_reg[4]_i_22_n_0 ;
  wire \int_rdata_reg[4]_i_23_n_0 ;
  wire \int_rdata_reg[4]_i_2_n_0 ;
  wire \int_rdata_reg[5]_i_12_n_0 ;
  wire \int_rdata_reg[5]_i_13_n_0 ;
  wire \int_rdata_reg[5]_i_14_n_0 ;
  wire \int_rdata_reg[5]_i_15_n_0 ;
  wire \int_rdata_reg[5]_i_16_n_0 ;
  wire \int_rdata_reg[5]_i_17_n_0 ;
  wire \int_rdata_reg[5]_i_18_n_0 ;
  wire \int_rdata_reg[5]_i_19_n_0 ;
  wire \int_rdata_reg[5]_i_20_n_0 ;
  wire \int_rdata_reg[5]_i_21_n_0 ;
  wire \int_rdata_reg[5]_i_22_n_0 ;
  wire \int_rdata_reg[5]_i_23_n_0 ;
  wire \int_rdata_reg[5]_i_2_n_0 ;
  wire \int_rdata_reg[6]_i_12_n_0 ;
  wire \int_rdata_reg[6]_i_13_n_0 ;
  wire \int_rdata_reg[6]_i_14_n_0 ;
  wire \int_rdata_reg[6]_i_15_n_0 ;
  wire \int_rdata_reg[6]_i_16_n_0 ;
  wire \int_rdata_reg[6]_i_17_n_0 ;
  wire \int_rdata_reg[6]_i_18_n_0 ;
  wire \int_rdata_reg[6]_i_19_n_0 ;
  wire \int_rdata_reg[6]_i_20_n_0 ;
  wire \int_rdata_reg[6]_i_21_n_0 ;
  wire \int_rdata_reg[6]_i_22_n_0 ;
  wire \int_rdata_reg[6]_i_23_n_0 ;
  wire \int_rdata_reg[6]_i_2_n_0 ;
  wire \int_rdata_reg[7]_i_12_n_0 ;
  wire \int_rdata_reg[7]_i_13_n_0 ;
  wire \int_rdata_reg[7]_i_14_n_0 ;
  wire \int_rdata_reg[7]_i_15_n_0 ;
  wire \int_rdata_reg[7]_i_16_n_0 ;
  wire \int_rdata_reg[7]_i_17_n_0 ;
  wire \int_rdata_reg[7]_i_18_n_0 ;
  wire \int_rdata_reg[7]_i_19_n_0 ;
  wire \int_rdata_reg[7]_i_20_n_0 ;
  wire \int_rdata_reg[7]_i_21_n_0 ;
  wire \int_rdata_reg[7]_i_22_n_0 ;
  wire \int_rdata_reg[7]_i_23_n_0 ;
  wire \int_rdata_reg[7]_i_2_n_0 ;
  wire \int_rdata_reg[8]_i_12_n_0 ;
  wire \int_rdata_reg[8]_i_13_n_0 ;
  wire \int_rdata_reg[8]_i_14_n_0 ;
  wire \int_rdata_reg[8]_i_15_n_0 ;
  wire \int_rdata_reg[8]_i_16_n_0 ;
  wire \int_rdata_reg[8]_i_17_n_0 ;
  wire \int_rdata_reg[8]_i_18_n_0 ;
  wire \int_rdata_reg[8]_i_19_n_0 ;
  wire \int_rdata_reg[8]_i_20_n_0 ;
  wire \int_rdata_reg[8]_i_21_n_0 ;
  wire \int_rdata_reg[8]_i_22_n_0 ;
  wire \int_rdata_reg[8]_i_23_n_0 ;
  wire \int_rdata_reg[8]_i_2_n_0 ;
  wire \int_rdata_reg[9]_i_12_n_0 ;
  wire \int_rdata_reg[9]_i_13_n_0 ;
  wire \int_rdata_reg[9]_i_14_n_0 ;
  wire \int_rdata_reg[9]_i_15_n_0 ;
  wire \int_rdata_reg[9]_i_16_n_0 ;
  wire \int_rdata_reg[9]_i_17_n_0 ;
  wire \int_rdata_reg[9]_i_18_n_0 ;
  wire \int_rdata_reg[9]_i_19_n_0 ;
  wire \int_rdata_reg[9]_i_20_n_0 ;
  wire \int_rdata_reg[9]_i_21_n_0 ;
  wire \int_rdata_reg[9]_i_22_n_0 ;
  wire \int_rdata_reg[9]_i_23_n_0 ;
  wire \int_rdata_reg[9]_i_2_n_0 ;
  wire \int_rdata_reg_reg[0]_i_10_n_0 ;
  wire \int_rdata_reg_reg[0]_i_11_n_0 ;
  wire \int_rdata_reg_reg[0]_i_3_n_0 ;
  wire \int_rdata_reg_reg[0]_i_4_n_0 ;
  wire \int_rdata_reg_reg[0]_i_5_n_0 ;
  wire \int_rdata_reg_reg[0]_i_6_n_0 ;
  wire \int_rdata_reg_reg[0]_i_7_n_0 ;
  wire \int_rdata_reg_reg[0]_i_8_n_0 ;
  wire \int_rdata_reg_reg[0]_i_9_n_0 ;
  wire \int_rdata_reg_reg[10]_i_10_n_0 ;
  wire \int_rdata_reg_reg[10]_i_11_n_0 ;
  wire \int_rdata_reg_reg[10]_i_3_n_0 ;
  wire \int_rdata_reg_reg[10]_i_4_n_0 ;
  wire \int_rdata_reg_reg[10]_i_5_n_0 ;
  wire \int_rdata_reg_reg[10]_i_6_n_0 ;
  wire \int_rdata_reg_reg[10]_i_7_n_0 ;
  wire \int_rdata_reg_reg[10]_i_8_n_0 ;
  wire \int_rdata_reg_reg[10]_i_9_n_0 ;
  wire \int_rdata_reg_reg[11]_i_10_n_0 ;
  wire \int_rdata_reg_reg[11]_i_11_n_0 ;
  wire \int_rdata_reg_reg[11]_i_3_n_0 ;
  wire \int_rdata_reg_reg[11]_i_4_n_0 ;
  wire \int_rdata_reg_reg[11]_i_5_n_0 ;
  wire \int_rdata_reg_reg[11]_i_6_n_0 ;
  wire \int_rdata_reg_reg[11]_i_7_n_0 ;
  wire \int_rdata_reg_reg[11]_i_8_n_0 ;
  wire \int_rdata_reg_reg[11]_i_9_n_0 ;
  wire \int_rdata_reg_reg[12]_i_10_n_0 ;
  wire \int_rdata_reg_reg[12]_i_11_n_0 ;
  wire \int_rdata_reg_reg[12]_i_3_n_0 ;
  wire \int_rdata_reg_reg[12]_i_4_n_0 ;
  wire \int_rdata_reg_reg[12]_i_5_n_0 ;
  wire \int_rdata_reg_reg[12]_i_6_n_0 ;
  wire \int_rdata_reg_reg[12]_i_7_n_0 ;
  wire \int_rdata_reg_reg[12]_i_8_n_0 ;
  wire \int_rdata_reg_reg[12]_i_9_n_0 ;
  wire \int_rdata_reg_reg[13]_i_10_n_0 ;
  wire \int_rdata_reg_reg[13]_i_11_n_0 ;
  wire \int_rdata_reg_reg[13]_i_3_n_0 ;
  wire \int_rdata_reg_reg[13]_i_4_n_0 ;
  wire \int_rdata_reg_reg[13]_i_5_n_0 ;
  wire \int_rdata_reg_reg[13]_i_6_n_0 ;
  wire \int_rdata_reg_reg[13]_i_7_n_0 ;
  wire \int_rdata_reg_reg[13]_i_8_n_0 ;
  wire \int_rdata_reg_reg[13]_i_9_n_0 ;
  wire \int_rdata_reg_reg[14]_i_10_n_0 ;
  wire \int_rdata_reg_reg[14]_i_11_n_0 ;
  wire \int_rdata_reg_reg[14]_i_3_n_0 ;
  wire \int_rdata_reg_reg[14]_i_4_n_0 ;
  wire \int_rdata_reg_reg[14]_i_5_n_0 ;
  wire \int_rdata_reg_reg[14]_i_6_n_0 ;
  wire \int_rdata_reg_reg[14]_i_7_n_0 ;
  wire \int_rdata_reg_reg[14]_i_8_n_0 ;
  wire \int_rdata_reg_reg[14]_i_9_n_0 ;
  wire \int_rdata_reg_reg[15]_i_10_n_0 ;
  wire \int_rdata_reg_reg[15]_i_11_n_0 ;
  wire \int_rdata_reg_reg[15]_i_3_n_0 ;
  wire \int_rdata_reg_reg[15]_i_4_n_0 ;
  wire \int_rdata_reg_reg[15]_i_5_n_0 ;
  wire \int_rdata_reg_reg[15]_i_6_n_0 ;
  wire \int_rdata_reg_reg[15]_i_7_n_0 ;
  wire \int_rdata_reg_reg[15]_i_8_n_0 ;
  wire \int_rdata_reg_reg[15]_i_9_n_0 ;
  wire \int_rdata_reg_reg[16]_i_10_n_0 ;
  wire \int_rdata_reg_reg[16]_i_11_n_0 ;
  wire \int_rdata_reg_reg[16]_i_3_n_0 ;
  wire \int_rdata_reg_reg[16]_i_4_n_0 ;
  wire \int_rdata_reg_reg[16]_i_5_n_0 ;
  wire \int_rdata_reg_reg[16]_i_6_n_0 ;
  wire \int_rdata_reg_reg[16]_i_7_n_0 ;
  wire \int_rdata_reg_reg[16]_i_8_n_0 ;
  wire \int_rdata_reg_reg[16]_i_9_n_0 ;
  wire \int_rdata_reg_reg[17]_i_10_n_0 ;
  wire \int_rdata_reg_reg[17]_i_11_n_0 ;
  wire \int_rdata_reg_reg[17]_i_3_n_0 ;
  wire \int_rdata_reg_reg[17]_i_4_n_0 ;
  wire \int_rdata_reg_reg[17]_i_5_n_0 ;
  wire \int_rdata_reg_reg[17]_i_6_n_0 ;
  wire \int_rdata_reg_reg[17]_i_7_n_0 ;
  wire \int_rdata_reg_reg[17]_i_8_n_0 ;
  wire \int_rdata_reg_reg[17]_i_9_n_0 ;
  wire \int_rdata_reg_reg[18]_i_10_n_0 ;
  wire \int_rdata_reg_reg[18]_i_11_n_0 ;
  wire \int_rdata_reg_reg[18]_i_3_n_0 ;
  wire \int_rdata_reg_reg[18]_i_4_n_0 ;
  wire \int_rdata_reg_reg[18]_i_5_n_0 ;
  wire \int_rdata_reg_reg[18]_i_6_n_0 ;
  wire \int_rdata_reg_reg[18]_i_7_n_0 ;
  wire \int_rdata_reg_reg[18]_i_8_n_0 ;
  wire \int_rdata_reg_reg[18]_i_9_n_0 ;
  wire \int_rdata_reg_reg[19]_i_10_n_0 ;
  wire \int_rdata_reg_reg[19]_i_11_n_0 ;
  wire \int_rdata_reg_reg[19]_i_3_n_0 ;
  wire \int_rdata_reg_reg[19]_i_4_n_0 ;
  wire \int_rdata_reg_reg[19]_i_5_n_0 ;
  wire \int_rdata_reg_reg[19]_i_6_n_0 ;
  wire \int_rdata_reg_reg[19]_i_7_n_0 ;
  wire \int_rdata_reg_reg[19]_i_8_n_0 ;
  wire \int_rdata_reg_reg[19]_i_9_n_0 ;
  wire \int_rdata_reg_reg[1]_i_10_n_0 ;
  wire \int_rdata_reg_reg[1]_i_11_n_0 ;
  wire \int_rdata_reg_reg[1]_i_3_n_0 ;
  wire \int_rdata_reg_reg[1]_i_4_n_0 ;
  wire \int_rdata_reg_reg[1]_i_5_n_0 ;
  wire \int_rdata_reg_reg[1]_i_6_n_0 ;
  wire \int_rdata_reg_reg[1]_i_7_n_0 ;
  wire \int_rdata_reg_reg[1]_i_8_n_0 ;
  wire \int_rdata_reg_reg[1]_i_9_n_0 ;
  wire \int_rdata_reg_reg[20]_i_10_n_0 ;
  wire \int_rdata_reg_reg[20]_i_11_n_0 ;
  wire \int_rdata_reg_reg[20]_i_3_n_0 ;
  wire \int_rdata_reg_reg[20]_i_4_n_0 ;
  wire \int_rdata_reg_reg[20]_i_5_n_0 ;
  wire \int_rdata_reg_reg[20]_i_6_n_0 ;
  wire \int_rdata_reg_reg[20]_i_7_n_0 ;
  wire \int_rdata_reg_reg[20]_i_8_n_0 ;
  wire \int_rdata_reg_reg[20]_i_9_n_0 ;
  wire \int_rdata_reg_reg[21]_i_10_n_0 ;
  wire \int_rdata_reg_reg[21]_i_11_n_0 ;
  wire \int_rdata_reg_reg[21]_i_3_n_0 ;
  wire \int_rdata_reg_reg[21]_i_4_n_0 ;
  wire \int_rdata_reg_reg[21]_i_5_n_0 ;
  wire \int_rdata_reg_reg[21]_i_6_n_0 ;
  wire \int_rdata_reg_reg[21]_i_7_n_0 ;
  wire \int_rdata_reg_reg[21]_i_8_n_0 ;
  wire \int_rdata_reg_reg[21]_i_9_n_0 ;
  wire \int_rdata_reg_reg[22]_i_10_n_0 ;
  wire \int_rdata_reg_reg[22]_i_11_n_0 ;
  wire \int_rdata_reg_reg[22]_i_3_n_0 ;
  wire \int_rdata_reg_reg[22]_i_4_n_0 ;
  wire \int_rdata_reg_reg[22]_i_5_n_0 ;
  wire \int_rdata_reg_reg[22]_i_6_n_0 ;
  wire \int_rdata_reg_reg[22]_i_7_n_0 ;
  wire \int_rdata_reg_reg[22]_i_8_n_0 ;
  wire \int_rdata_reg_reg[22]_i_9_n_0 ;
  wire \int_rdata_reg_reg[23]_i_10_n_0 ;
  wire \int_rdata_reg_reg[23]_i_11_n_0 ;
  wire \int_rdata_reg_reg[23]_i_3_n_0 ;
  wire \int_rdata_reg_reg[23]_i_4_n_0 ;
  wire \int_rdata_reg_reg[23]_i_5_n_0 ;
  wire \int_rdata_reg_reg[23]_i_6_n_0 ;
  wire \int_rdata_reg_reg[23]_i_7_n_0 ;
  wire \int_rdata_reg_reg[23]_i_8_n_0 ;
  wire \int_rdata_reg_reg[23]_i_9_n_0 ;
  wire \int_rdata_reg_reg[24]_i_10_n_0 ;
  wire \int_rdata_reg_reg[24]_i_11_n_0 ;
  wire \int_rdata_reg_reg[24]_i_3_n_0 ;
  wire \int_rdata_reg_reg[24]_i_4_n_0 ;
  wire \int_rdata_reg_reg[24]_i_5_n_0 ;
  wire \int_rdata_reg_reg[24]_i_6_n_0 ;
  wire \int_rdata_reg_reg[24]_i_7_n_0 ;
  wire \int_rdata_reg_reg[24]_i_8_n_0 ;
  wire \int_rdata_reg_reg[24]_i_9_n_0 ;
  wire \int_rdata_reg_reg[25]_i_10_n_0 ;
  wire \int_rdata_reg_reg[25]_i_11_n_0 ;
  wire \int_rdata_reg_reg[25]_i_3_n_0 ;
  wire \int_rdata_reg_reg[25]_i_4_n_0 ;
  wire \int_rdata_reg_reg[25]_i_5_n_0 ;
  wire \int_rdata_reg_reg[25]_i_6_n_0 ;
  wire \int_rdata_reg_reg[25]_i_7_n_0 ;
  wire \int_rdata_reg_reg[25]_i_8_n_0 ;
  wire \int_rdata_reg_reg[25]_i_9_n_0 ;
  wire \int_rdata_reg_reg[26]_i_10_n_0 ;
  wire \int_rdata_reg_reg[26]_i_11_n_0 ;
  wire \int_rdata_reg_reg[26]_i_3_n_0 ;
  wire \int_rdata_reg_reg[26]_i_4_n_0 ;
  wire \int_rdata_reg_reg[26]_i_5_n_0 ;
  wire \int_rdata_reg_reg[26]_i_6_n_0 ;
  wire \int_rdata_reg_reg[26]_i_7_n_0 ;
  wire \int_rdata_reg_reg[26]_i_8_n_0 ;
  wire \int_rdata_reg_reg[26]_i_9_n_0 ;
  wire \int_rdata_reg_reg[27]_i_10_n_0 ;
  wire \int_rdata_reg_reg[27]_i_11_n_0 ;
  wire \int_rdata_reg_reg[27]_i_3_n_0 ;
  wire \int_rdata_reg_reg[27]_i_4_n_0 ;
  wire \int_rdata_reg_reg[27]_i_5_n_0 ;
  wire \int_rdata_reg_reg[27]_i_6_n_0 ;
  wire \int_rdata_reg_reg[27]_i_7_n_0 ;
  wire \int_rdata_reg_reg[27]_i_8_n_0 ;
  wire \int_rdata_reg_reg[27]_i_9_n_0 ;
  wire \int_rdata_reg_reg[28]_i_10_n_0 ;
  wire \int_rdata_reg_reg[28]_i_11_n_0 ;
  wire \int_rdata_reg_reg[28]_i_3_n_0 ;
  wire \int_rdata_reg_reg[28]_i_4_n_0 ;
  wire \int_rdata_reg_reg[28]_i_5_n_0 ;
  wire \int_rdata_reg_reg[28]_i_6_n_0 ;
  wire \int_rdata_reg_reg[28]_i_7_n_0 ;
  wire \int_rdata_reg_reg[28]_i_8_n_0 ;
  wire \int_rdata_reg_reg[28]_i_9_n_0 ;
  wire \int_rdata_reg_reg[29]_i_10_n_0 ;
  wire \int_rdata_reg_reg[29]_i_11_n_0 ;
  wire \int_rdata_reg_reg[29]_i_3_n_0 ;
  wire \int_rdata_reg_reg[29]_i_4_n_0 ;
  wire \int_rdata_reg_reg[29]_i_5_n_0 ;
  wire \int_rdata_reg_reg[29]_i_6_n_0 ;
  wire \int_rdata_reg_reg[29]_i_7_n_0 ;
  wire \int_rdata_reg_reg[29]_i_8_n_0 ;
  wire \int_rdata_reg_reg[29]_i_9_n_0 ;
  wire \int_rdata_reg_reg[2]_i_10_n_0 ;
  wire \int_rdata_reg_reg[2]_i_11_n_0 ;
  wire \int_rdata_reg_reg[2]_i_3_n_0 ;
  wire \int_rdata_reg_reg[2]_i_4_n_0 ;
  wire \int_rdata_reg_reg[2]_i_5_n_0 ;
  wire \int_rdata_reg_reg[2]_i_6_n_0 ;
  wire \int_rdata_reg_reg[2]_i_7_n_0 ;
  wire \int_rdata_reg_reg[2]_i_8_n_0 ;
  wire \int_rdata_reg_reg[2]_i_9_n_0 ;
  wire \int_rdata_reg_reg[30]_i_10_n_0 ;
  wire \int_rdata_reg_reg[30]_i_11_n_0 ;
  wire \int_rdata_reg_reg[30]_i_3_n_0 ;
  wire \int_rdata_reg_reg[30]_i_4_n_0 ;
  wire \int_rdata_reg_reg[30]_i_5_n_0 ;
  wire \int_rdata_reg_reg[30]_i_6_n_0 ;
  wire \int_rdata_reg_reg[30]_i_7_n_0 ;
  wire \int_rdata_reg_reg[30]_i_8_n_0 ;
  wire \int_rdata_reg_reg[30]_i_9_n_0 ;
  wire \int_rdata_reg_reg[31]_i_10_n_0 ;
  wire \int_rdata_reg_reg[31]_i_11_n_0 ;
  wire \int_rdata_reg_reg[31]_i_3_n_0 ;
  wire \int_rdata_reg_reg[31]_i_4_n_0 ;
  wire \int_rdata_reg_reg[31]_i_5_n_0 ;
  wire \int_rdata_reg_reg[31]_i_6_n_0 ;
  wire \int_rdata_reg_reg[31]_i_7_n_0 ;
  wire \int_rdata_reg_reg[31]_i_8_n_0 ;
  wire \int_rdata_reg_reg[31]_i_9_n_0 ;
  wire \int_rdata_reg_reg[3]_i_10_n_0 ;
  wire \int_rdata_reg_reg[3]_i_11_n_0 ;
  wire \int_rdata_reg_reg[3]_i_3_n_0 ;
  wire \int_rdata_reg_reg[3]_i_4_n_0 ;
  wire \int_rdata_reg_reg[3]_i_5_n_0 ;
  wire \int_rdata_reg_reg[3]_i_6_n_0 ;
  wire \int_rdata_reg_reg[3]_i_7_n_0 ;
  wire \int_rdata_reg_reg[3]_i_8_n_0 ;
  wire \int_rdata_reg_reg[3]_i_9_n_0 ;
  wire \int_rdata_reg_reg[4]_i_10_n_0 ;
  wire \int_rdata_reg_reg[4]_i_11_n_0 ;
  wire \int_rdata_reg_reg[4]_i_3_n_0 ;
  wire \int_rdata_reg_reg[4]_i_4_n_0 ;
  wire \int_rdata_reg_reg[4]_i_5_n_0 ;
  wire \int_rdata_reg_reg[4]_i_6_n_0 ;
  wire \int_rdata_reg_reg[4]_i_7_n_0 ;
  wire \int_rdata_reg_reg[4]_i_8_n_0 ;
  wire \int_rdata_reg_reg[4]_i_9_n_0 ;
  wire \int_rdata_reg_reg[5]_i_10_n_0 ;
  wire \int_rdata_reg_reg[5]_i_11_n_0 ;
  wire \int_rdata_reg_reg[5]_i_3_n_0 ;
  wire \int_rdata_reg_reg[5]_i_4_n_0 ;
  wire \int_rdata_reg_reg[5]_i_5_n_0 ;
  wire \int_rdata_reg_reg[5]_i_6_n_0 ;
  wire \int_rdata_reg_reg[5]_i_7_n_0 ;
  wire \int_rdata_reg_reg[5]_i_8_n_0 ;
  wire \int_rdata_reg_reg[5]_i_9_n_0 ;
  wire \int_rdata_reg_reg[6]_i_10_n_0 ;
  wire \int_rdata_reg_reg[6]_i_11_n_0 ;
  wire \int_rdata_reg_reg[6]_i_3_n_0 ;
  wire \int_rdata_reg_reg[6]_i_4_n_0 ;
  wire \int_rdata_reg_reg[6]_i_5_n_0 ;
  wire \int_rdata_reg_reg[6]_i_6_n_0 ;
  wire \int_rdata_reg_reg[6]_i_7_n_0 ;
  wire \int_rdata_reg_reg[6]_i_8_n_0 ;
  wire \int_rdata_reg_reg[6]_i_9_n_0 ;
  wire \int_rdata_reg_reg[7]_i_10_n_0 ;
  wire \int_rdata_reg_reg[7]_i_11_n_0 ;
  wire \int_rdata_reg_reg[7]_i_3_n_0 ;
  wire \int_rdata_reg_reg[7]_i_4_n_0 ;
  wire \int_rdata_reg_reg[7]_i_5_n_0 ;
  wire \int_rdata_reg_reg[7]_i_6_n_0 ;
  wire \int_rdata_reg_reg[7]_i_7_n_0 ;
  wire \int_rdata_reg_reg[7]_i_8_n_0 ;
  wire \int_rdata_reg_reg[7]_i_9_n_0 ;
  wire \int_rdata_reg_reg[8]_i_10_n_0 ;
  wire \int_rdata_reg_reg[8]_i_11_n_0 ;
  wire \int_rdata_reg_reg[8]_i_3_n_0 ;
  wire \int_rdata_reg_reg[8]_i_4_n_0 ;
  wire \int_rdata_reg_reg[8]_i_5_n_0 ;
  wire \int_rdata_reg_reg[8]_i_6_n_0 ;
  wire \int_rdata_reg_reg[8]_i_7_n_0 ;
  wire \int_rdata_reg_reg[8]_i_8_n_0 ;
  wire \int_rdata_reg_reg[8]_i_9_n_0 ;
  wire \int_rdata_reg_reg[9]_i_10_n_0 ;
  wire \int_rdata_reg_reg[9]_i_11_n_0 ;
  wire \int_rdata_reg_reg[9]_i_3_n_0 ;
  wire \int_rdata_reg_reg[9]_i_4_n_0 ;
  wire \int_rdata_reg_reg[9]_i_5_n_0 ;
  wire \int_rdata_reg_reg[9]_i_6_n_0 ;
  wire \int_rdata_reg_reg[9]_i_7_n_0 ;
  wire \int_rdata_reg_reg[9]_i_8_n_0 ;
  wire \int_rdata_reg_reg[9]_i_9_n_0 ;
  wire int_rvalid_reg_i_1_n_0;
  wire [5:0]s_axi_araddr;
  wire s_axi_arvalid;
  wire [5:0]s_axi_awaddr;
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
  LUT6 #(
    .INIT(64'h0000000200000000)) 
    \WORDS[0].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[1]),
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
  LUT6 #(
    .INIT(64'h0000000200000000)) 
    \WORDS[0].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[2]),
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
  LUT6 #(
    .INIT(64'h0000000200000000)) 
    \WORDS[0].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[3]),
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
  LUT6 #(
    .INIT(64'h0000000200000000)) 
    \WORDS[0].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[0]),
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
    \WORDS[10].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE093_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[320]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE095_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[330]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE095_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[331]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE095_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[332]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE095_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[333]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE095_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[334]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE095_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[335]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[10].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[1]),
        .O(CE095_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE097_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[336]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE097_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[337]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE097_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[338]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE097_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[339]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE093_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[321]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE097_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[340]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE097_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[341]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE097_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[342]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE097_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[343]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[10].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[2]),
        .O(CE097_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0101_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[344]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0101_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[345]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0101_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[346]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0101_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[347]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0101_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[348]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0101_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[349]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE093_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[322]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0101_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[350]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0101_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[351]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[10].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[3]),
        .O(CE0101_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE093_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[323]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE093_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[324]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE093_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[325]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE093_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[326]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE093_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[327]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[10].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[0]),
        .O(CE093_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE095_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[328]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[10].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE095_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[329]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0103_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[352]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0105_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[362]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0105_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[363]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0105_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[364]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0105_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[365]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0105_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[366]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0105_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[367]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[11].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[1]),
        .O(CE0105_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0107_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[368]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0107_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[369]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0107_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[370]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0107_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[371]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0103_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[353]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0107_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[372]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0107_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[373]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0107_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[374]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0107_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[375]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[11].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[2]),
        .O(CE0107_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0110_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[376]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0110_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[377]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0110_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[378]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0110_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[379]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0110_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[380]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0110_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[381]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0103_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[354]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0110_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[382]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0110_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[383]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[11].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[3]),
        .O(CE0110_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0103_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[355]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0103_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[356]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0103_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[357]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0103_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[358]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0103_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[359]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[11].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[0]),
        .O(CE0103_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0105_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[360]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[11].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0105_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[361]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0112_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[384]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0114_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[394]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0114_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[395]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0114_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[396]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0114_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[397]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0114_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[398]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0114_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[399]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[12].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[1]),
        .O(CE0114_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0116_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[400]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0116_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[401]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0116_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[402]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0116_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[403]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0112_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[385]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0116_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[404]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0116_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[405]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0116_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[406]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0116_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[407]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[12].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[2]),
        .O(CE0116_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0119_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[408]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0119_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[409]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0119_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[410]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0119_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[411]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0119_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[412]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0119_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[413]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0112_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[386]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0119_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[414]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0119_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[415]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[12].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[3]),
        .O(CE0119_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0112_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[387]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0112_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[388]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0112_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[389]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0112_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[390]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0112_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[391]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[12].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[0]),
        .O(CE0112_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0114_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[392]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[12].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0114_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[393]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0121_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[416]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0123_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[426]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0123_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[427]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0123_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[428]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0123_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[429]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0123_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[430]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0123_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[431]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[13].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[1]),
        .O(CE0123_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0125_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[432]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0125_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[433]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0125_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[434]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0125_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[435]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0121_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[417]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0125_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[436]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0125_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[437]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0125_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[438]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0125_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[439]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[13].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[2]),
        .O(CE0125_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0128_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[440]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0128_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[441]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0128_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[442]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0128_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[443]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0128_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[444]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0128_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[445]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0121_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[418]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0128_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[446]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0128_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[447]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[13].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[3]),
        .O(CE0128_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0121_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[419]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0121_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[420]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0121_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[421]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0121_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[422]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0121_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[423]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[13].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[0]),
        .O(CE0121_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0123_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[424]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[13].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0123_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[425]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0130_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[448]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0132_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[458]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0132_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[459]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0132_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[460]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0132_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[461]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0132_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[462]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0132_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[463]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[14].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[1]),
        .O(CE0132_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0134_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[464]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0134_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[465]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0134_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[466]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0134_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[467]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0130_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[449]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0134_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[468]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0134_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[469]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0134_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[470]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0134_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[471]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[14].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[2]),
        .O(CE0134_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0137_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[472]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0137_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[473]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0137_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[474]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0137_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[475]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0137_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[476]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0137_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[477]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0130_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[450]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0137_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[478]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0137_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[479]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[14].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[3]),
        .O(CE0137_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0130_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[451]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0130_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[452]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0130_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[453]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0130_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[454]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0130_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[455]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[14].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[0]),
        .O(CE0130_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0132_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[456]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[14].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0132_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[457]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0139_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[480]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0141_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[490]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0141_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[491]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0141_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[492]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0141_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[493]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0141_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[494]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0141_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[495]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[15].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[1]),
        .O(CE0141_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0143_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[496]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0143_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[497]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0143_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[498]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0143_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[499]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0139_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[481]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0143_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[500]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0143_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[501]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0143_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[502]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0143_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[503]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[15].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[2]),
        .O(CE0143_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0146_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[504]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0146_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[505]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0146_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[506]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0146_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[507]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0146_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[508]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0146_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[509]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0139_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[482]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0146_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[510]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0146_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[511]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[15].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[3]),
        .O(CE0146_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0139_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[483]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0139_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[484]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0139_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[485]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0139_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[486]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0139_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[487]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[15].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[0]),
        .O(CE0139_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0141_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[488]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[15].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0141_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[489]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0148_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[512]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0150_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[522]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0150_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[523]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0150_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[524]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0150_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[525]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0150_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[526]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0150_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[527]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[16].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[1]),
        .O(CE0150_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0152_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[528]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0152_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[529]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0152_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[530]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0152_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[531]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0148_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[513]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0152_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[532]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0152_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[533]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0152_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[534]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0152_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[535]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[16].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[2]),
        .O(CE0152_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0155_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[536]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0155_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[537]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0155_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[538]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0155_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[539]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0155_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[540]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0155_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[541]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0148_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[514]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0155_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[542]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0155_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[543]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[16].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[3]),
        .O(CE0155_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0148_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[515]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0148_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[516]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0148_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[517]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0148_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[518]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0148_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[519]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[16].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[0]),
        .O(CE0148_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0150_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[520]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[16].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0150_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[521]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0157_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[544]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0159_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[554]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0159_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[555]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0159_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[556]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0159_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[557]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0159_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[558]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0159_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[559]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[17].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[1]),
        .O(CE0159_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0161_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[560]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0161_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[561]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0161_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[562]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0161_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[563]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0157_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[545]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0161_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[564]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0161_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[565]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0161_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[566]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0161_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[567]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[17].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[2]),
        .O(CE0161_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0164_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[568]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0164_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[569]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0164_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[570]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0164_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[571]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0164_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[572]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0164_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[573]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0157_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[546]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0164_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[574]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0164_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[575]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[17].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[3]),
        .O(CE0164_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0157_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[547]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0157_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[548]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0157_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[549]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0157_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[550]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0157_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[551]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[17].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[0]),
        .O(CE0157_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0159_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[552]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[17].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0159_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[553]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0166_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[576]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0168_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[586]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0168_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[587]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0168_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[588]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0168_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[589]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0168_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[590]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0168_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[591]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[18].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[1]),
        .O(CE0168_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0170_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[592]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0170_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[593]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0170_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[594]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0170_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[595]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0166_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[577]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0170_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[596]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0170_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[597]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0170_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[598]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0170_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[599]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[18].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[2]),
        .O(CE0170_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0173_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[600]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0173_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[601]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0173_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[602]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0173_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[603]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0173_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[604]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0173_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[605]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0166_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[578]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0173_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[606]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0173_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[607]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[18].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[3]),
        .O(CE0173_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0166_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[579]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0166_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[580]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0166_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[581]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0166_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[582]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0166_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[583]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[18].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[0]),
        .O(CE0166_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0168_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[584]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[18].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0168_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[585]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0175_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[608]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0177_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[618]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0177_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[619]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0177_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[620]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0177_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[621]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0177_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[622]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0177_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[623]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[19].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[1]),
        .O(CE0177_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0179_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[624]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0179_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[625]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0179_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[626]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0179_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[627]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0175_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[609]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0179_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[628]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0179_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[629]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0179_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[630]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0179_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[631]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[19].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[2]),
        .O(CE0179_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0182_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[632]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0182_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[633]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0182_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[634]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0182_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[635]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0182_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[636]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0182_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[637]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0175_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[610]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0182_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[638]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0182_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[639]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[19].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[3]),
        .O(CE0182_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0175_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[611]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0175_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[612]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0175_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[613]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0175_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[614]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0175_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[615]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[19].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[0]),
        .O(CE0175_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0177_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[616]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[19].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0177_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[617]),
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
  LUT6 #(
    .INIT(64'h0000000200000000)) 
    \WORDS[1].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[1]),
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
  LUT6 #(
    .INIT(64'h0000000200000000)) 
    \WORDS[1].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[2]),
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
  LUT6 #(
    .INIT(64'h0000000200000000)) 
    \WORDS[1].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[3]),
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
  LUT6 #(
    .INIT(64'h0000000200000000)) 
    \WORDS[1].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[0]),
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
    \WORDS[20].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0184_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[640]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0186_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[650]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0186_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[651]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0186_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[652]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0186_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[653]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0186_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[654]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0186_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[655]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[20].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[1]),
        .O(CE0186_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0188_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[656]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0188_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[657]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0188_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[658]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0188_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[659]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0184_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[641]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0188_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[660]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0188_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[661]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0188_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[662]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0188_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[663]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[20].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[2]),
        .O(CE0188_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0192_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[664]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0192_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[665]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0192_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[666]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0192_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[667]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0192_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[668]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0192_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[669]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0184_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[642]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0192_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[670]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0192_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[671]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[20].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[3]),
        .O(CE0192_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0184_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[643]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0184_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[644]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0184_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[645]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0184_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[646]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0184_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[647]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[20].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[0]),
        .O(CE0184_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0186_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[648]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[20].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0186_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[649]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0194_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[672]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0196_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[682]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0196_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[683]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0196_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[684]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0196_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[685]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0196_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[686]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0196_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[687]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[21].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[1]),
        .O(CE0196_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0198_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[688]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0198_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[689]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0198_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[690]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0198_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[691]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0194_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[673]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0198_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[692]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0198_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[693]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0198_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[694]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0198_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[695]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[21].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[2]),
        .O(CE0198_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0201_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[696]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0201_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[697]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0201_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[698]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0201_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[699]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0201_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[700]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0201_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[701]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0194_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[674]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0201_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[702]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0201_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[703]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[21].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[3]),
        .O(CE0201_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0194_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[675]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0194_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[676]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0194_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[677]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0194_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[678]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0194_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[679]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[21].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[0]),
        .O(CE0194_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0196_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[680]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[21].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0196_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[681]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0203_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[704]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0205_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[714]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0205_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[715]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0205_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[716]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0205_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[717]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0205_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[718]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0205_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[719]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[22].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[1]),
        .O(CE0205_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0207_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[720]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0207_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[721]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0207_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[722]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0207_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[723]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0203_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[705]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0207_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[724]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0207_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[725]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0207_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[726]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0207_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[727]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[22].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[2]),
        .O(CE0207_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0210_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[728]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0210_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[729]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0210_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[730]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0210_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[731]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0210_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[732]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0210_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[733]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0203_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[706]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0210_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[734]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0210_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[735]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[22].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[3]),
        .O(CE0210_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0203_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[707]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0203_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[708]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0203_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[709]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0203_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[710]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0203_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[711]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[22].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[0]),
        .O(CE0203_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0205_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[712]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[22].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0205_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[713]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0212_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[736]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0214_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[746]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0214_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[747]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0214_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[748]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0214_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[749]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0214_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[750]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0214_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[751]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[23].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[1]),
        .O(CE0214_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0216_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[752]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0216_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[753]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0216_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[754]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0216_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[755]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0212_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[737]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0216_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[756]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0216_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[757]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0216_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[758]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0216_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[759]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[23].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[2]),
        .O(CE0216_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0219_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[760]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0219_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[761]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0219_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[762]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0219_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[763]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0219_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[764]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0219_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[765]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0212_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[738]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0219_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[766]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0219_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[767]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[23].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[3]),
        .O(CE0219_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0212_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[739]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0212_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[740]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0212_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[741]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0212_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[742]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0212_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[743]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[23].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[0]),
        .O(CE0212_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0214_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[744]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[23].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0214_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[745]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0221_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[768]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0223_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[778]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0223_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[779]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0223_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[780]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0223_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[781]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0223_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[782]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0223_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[783]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[24].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[1]),
        .O(CE0223_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0225_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[784]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0225_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[785]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0225_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[786]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0225_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[787]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0221_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[769]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0225_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[788]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0225_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[789]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0225_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[790]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0225_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[791]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[24].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[2]),
        .O(CE0225_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0228_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[792]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0228_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[793]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0228_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[794]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0228_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[795]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0228_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[796]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0228_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[797]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0221_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[770]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0228_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[798]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0228_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[799]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[24].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[3]),
        .O(CE0228_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0221_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[771]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0221_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[772]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0221_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[773]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0221_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[774]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0221_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[775]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[24].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[0]),
        .O(CE0221_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0223_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[776]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[24].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0223_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[777]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0230_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[800]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0232_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[810]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0232_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[811]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0232_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[812]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0232_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[813]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0232_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[814]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0232_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[815]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[25].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[1]),
        .O(CE0232_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0234_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[816]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0234_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[817]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0234_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[818]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0234_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[819]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0230_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[801]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0234_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[820]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0234_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[821]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0234_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[822]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0234_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[823]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[25].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[2]),
        .O(CE0234_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0237_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[824]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0237_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[825]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0237_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[826]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0237_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[827]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0237_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[828]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0237_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[829]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0230_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[802]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0237_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[830]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0237_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[831]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[25].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[3]),
        .O(CE0237_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0230_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[803]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0230_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[804]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0230_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[805]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0230_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[806]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0230_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[807]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[25].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[0]),
        .O(CE0230_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0232_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[808]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[25].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0232_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[809]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0239_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[832]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0241_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[842]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0241_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[843]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0241_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[844]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0241_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[845]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0241_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[846]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0241_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[847]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[26].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[1]),
        .O(CE0241_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0243_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[848]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0243_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[849]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0243_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[850]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0243_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[851]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0239_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[833]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0243_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[852]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0243_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[853]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0243_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[854]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0243_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[855]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[26].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[2]),
        .O(CE0243_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0246_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[856]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0246_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[857]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0246_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[858]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0246_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[859]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0246_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[860]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0246_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[861]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0239_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[834]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0246_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[862]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0246_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[863]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[26].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[3]),
        .O(CE0246_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0239_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[835]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0239_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[836]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0239_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[837]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0239_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[838]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0239_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[839]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[26].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[0]),
        .O(CE0239_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0241_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[840]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[26].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0241_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[841]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0248_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[864]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0250_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[874]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0250_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[875]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0250_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[876]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0250_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[877]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0250_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[878]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0250_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[879]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[27].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[1]),
        .O(CE0250_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0252_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[880]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0252_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[881]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0252_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[882]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0252_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[883]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0248_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[865]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0252_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[884]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0252_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[885]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0252_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[886]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0252_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[887]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[27].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[2]),
        .O(CE0252_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0255_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[888]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0255_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[889]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0255_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[890]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0255_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[891]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0255_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[892]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0255_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[893]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0248_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[866]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0255_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[894]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0255_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[895]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[27].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[3]),
        .O(CE0255_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0248_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[867]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0248_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[868]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0248_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[869]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0248_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[870]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0248_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[871]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[27].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[0]),
        .O(CE0248_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0250_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[872]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[27].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0250_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[873]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0257_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[896]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0259_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[906]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0259_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[907]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0259_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[908]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0259_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[909]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0259_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[910]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0259_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[911]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[28].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[1]),
        .O(CE0259_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0261_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[912]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0261_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[913]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0261_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[914]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0261_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[915]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0257_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[897]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0261_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[916]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0261_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[917]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0261_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[918]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0261_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[919]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[28].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[2]),
        .O(CE0261_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0264_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[920]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0264_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[921]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0264_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[922]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0264_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[923]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0264_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[924]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0264_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[925]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0257_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[898]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0264_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[926]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0264_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[927]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[28].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[3]),
        .O(CE0264_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0257_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[899]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0257_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[900]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0257_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[901]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0257_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[902]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0257_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[903]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[28].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[0]),
        .O(CE0257_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0259_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[904]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[28].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0259_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[905]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0266_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[928]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0268_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[938]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0268_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[939]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0268_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[940]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0268_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[941]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0268_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[942]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0268_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[943]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[29].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[1]),
        .O(CE0268_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0270_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[944]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0270_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[945]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0270_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[946]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0270_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[947]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0266_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[929]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0270_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[948]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0270_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[949]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0270_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[950]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0270_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[951]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[29].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[2]),
        .O(CE0270_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0273_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[952]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0273_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[953]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0273_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[954]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0273_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[955]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0273_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[956]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0273_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[957]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0266_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[930]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0273_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[958]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0273_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[959]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[29].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[3]),
        .O(CE0273_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0266_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[931]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0266_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[932]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0266_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[933]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0266_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[934]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0266_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[935]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[29].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[0]),
        .O(CE0266_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0268_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[936]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[29].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0268_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[937]),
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
  LUT6 #(
    .INIT(64'h0000000200000000)) 
    \WORDS[2].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[1]),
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
  LUT6 #(
    .INIT(64'h0000000200000000)) 
    \WORDS[2].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[2]),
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
  LUT6 #(
    .INIT(64'h0000000200000000)) 
    \WORDS[2].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[3]),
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
  LUT6 #(
    .INIT(64'h0000000200000000)) 
    \WORDS[2].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[0]),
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
    \WORDS[30].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0275_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[960]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0277_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[970]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0277_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[971]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0277_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[972]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0277_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[973]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0277_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[974]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0277_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[975]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[30].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[1]),
        .O(CE0277_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0279_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[976]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0279_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[977]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0279_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[978]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0279_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[979]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0275_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[961]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0279_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[980]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0279_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[981]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0279_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[982]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0279_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[983]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[30].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[2]),
        .O(CE0279_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0283_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[984]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0283_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[985]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0283_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[986]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0283_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[987]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0283_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[988]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0283_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[989]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0275_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[962]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0283_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[990]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0283_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[991]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[30].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[3]),
        .O(CE0283_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0275_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[963]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0275_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[964]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0275_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[965]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0275_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[966]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0275_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[967]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[30].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[0]),
        .O(CE0275_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0277_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[968]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[30].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0277_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[969]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0285_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[992]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0287_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[1002]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0287_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[1003]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0287_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[1004]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0287_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[1005]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0287_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[1006]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0287_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[1007]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[31].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[1]),
        .O(CE0287_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0289_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[1008]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0289_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[1009]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0289_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[1010]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0289_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[1011]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0285_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[993]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0289_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[1012]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0289_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[1013]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0289_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[1014]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0289_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[1015]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[31].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[2]),
        .O(CE0289_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0292_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[1016]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0292_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[1017]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0292_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[1018]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0292_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[1019]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0292_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[1020]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0292_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[1021]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0285_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[994]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0292_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[1022]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0292_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[1023]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[31].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[3]),
        .O(CE0292_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0285_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[995]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0285_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[996]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0285_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[997]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0285_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[998]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0285_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[999]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[31].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[0]),
        .O(CE0285_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0287_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[1000]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[31].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0287_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[1001]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0294_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[1024]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0296_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[1034]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0296_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[1035]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0296_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[1036]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0296_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[1037]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0296_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[1038]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0296_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[1039]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[32].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[4]),
        .I2(s_axi_awaddr[5]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[1]),
        .O(CE0296_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0298_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[1040]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0298_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[1041]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0298_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[1042]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0298_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[1043]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0294_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[1025]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0298_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[1044]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0298_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[1045]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0298_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[1046]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0298_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[1047]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[32].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[4]),
        .I2(s_axi_awaddr[5]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[2]),
        .O(CE0298_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0301_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[1048]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0301_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[1049]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0301_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[1050]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0301_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[1051]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0301_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[1052]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0301_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[1053]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0294_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[1026]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0301_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[1054]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0301_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[1055]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[32].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[4]),
        .I2(s_axi_awaddr[5]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[3]),
        .O(CE0301_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0294_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[1027]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0294_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[1028]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0294_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[1029]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0294_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[1030]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0294_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[1031]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[32].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[4]),
        .I2(s_axi_awaddr[5]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[0]),
        .O(CE0294_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0296_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[1032]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[32].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0296_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[1033]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0303_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[1056]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0305_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[1066]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0305_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[1067]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0305_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[1068]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0305_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[1069]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0305_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[1070]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0305_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[1071]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[33].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[4]),
        .I2(s_axi_awaddr[5]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[1]),
        .O(CE0305_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0307_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[1072]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0307_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[1073]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0307_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[1074]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0307_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[1075]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0303_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[1057]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0307_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[1076]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0307_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[1077]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0307_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[1078]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0307_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[1079]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[33].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[4]),
        .I2(s_axi_awaddr[5]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[2]),
        .O(CE0307_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0310_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[1080]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0310_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[1081]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0310_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[1082]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0310_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[1083]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0310_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[1084]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0310_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[1085]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0303_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[1058]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0310_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[1086]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0310_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[1087]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[33].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[4]),
        .I2(s_axi_awaddr[5]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[3]),
        .O(CE0310_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0303_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[1059]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0303_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[1060]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0303_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[1061]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0303_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[1062]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0303_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[1063]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[33].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[4]),
        .I2(s_axi_awaddr[5]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[0]),
        .O(CE0303_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0305_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[1064]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[33].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0305_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[1065]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0312_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[1088]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0314_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[1098]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0314_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[1099]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0314_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[1100]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0314_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[1101]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0314_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[1102]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0314_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[1103]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[34].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[4]),
        .I2(s_axi_awaddr[5]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[1]),
        .O(CE0314_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0316_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[1104]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0316_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[1105]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0316_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[1106]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0316_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[1107]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0312_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[1089]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0316_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[1108]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0316_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[1109]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0316_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[1110]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0316_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[1111]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[34].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[4]),
        .I2(s_axi_awaddr[5]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[2]),
        .O(CE0316_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0319_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[1112]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0319_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[1113]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0319_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[1114]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0319_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[1115]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0319_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[1116]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0319_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[1117]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0312_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[1090]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0319_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[1118]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0319_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[1119]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[34].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[4]),
        .I2(s_axi_awaddr[5]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[3]),
        .O(CE0319_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0312_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[1091]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0312_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[1092]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0312_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[1093]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0312_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[1094]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0312_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[1095]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[34].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[4]),
        .I2(s_axi_awaddr[5]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[0]),
        .O(CE0312_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0314_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[1096]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[34].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0314_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[1097]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0321_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[1120]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0323_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[1130]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0323_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[1131]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0323_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[1132]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0323_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[1133]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0323_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[1134]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0323_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[1135]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[35].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[4]),
        .I2(s_axi_awaddr[5]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[1]),
        .O(CE0323_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0325_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[1136]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0325_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[1137]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0325_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[1138]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0325_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[1139]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0321_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[1121]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0325_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[1140]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0325_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[1141]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0325_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[1142]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0325_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[1143]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[35].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[4]),
        .I2(s_axi_awaddr[5]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[2]),
        .O(CE0325_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0328_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[1144]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0328_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[1145]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0328_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[1146]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0328_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[1147]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0328_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[1148]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0328_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[1149]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0321_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[1122]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0328_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[1150]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0328_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[1151]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[35].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[4]),
        .I2(s_axi_awaddr[5]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[3]),
        .O(CE0328_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0321_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[1123]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0321_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[1124]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0321_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[1125]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0321_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[1126]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0321_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[1127]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[35].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[4]),
        .I2(s_axi_awaddr[5]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[0]),
        .O(CE0321_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0323_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[1128]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[35].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0323_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[1129]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0330_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[1152]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0332_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[1162]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0332_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[1163]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0332_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[1164]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0332_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[1165]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0332_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[1166]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0332_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[1167]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[36].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[1]),
        .O(CE0332_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0334_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[1168]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0334_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[1169]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0334_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[1170]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0334_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[1171]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0330_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[1153]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0334_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[1172]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0334_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[1173]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0334_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[1174]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0334_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[1175]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[36].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[2]),
        .O(CE0334_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0337_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[1176]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0337_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[1177]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0337_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[1178]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0337_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[1179]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0337_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[1180]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0337_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[1181]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0330_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[1154]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0337_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[1182]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0337_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[1183]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[36].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[3]),
        .O(CE0337_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0330_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[1155]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0330_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[1156]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0330_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[1157]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0330_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[1158]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0330_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[1159]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[36].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[0]),
        .O(CE0330_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0332_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[1160]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[36].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0332_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[1161]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0339_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[1184]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0341_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[1194]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0341_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[1195]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0341_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[1196]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0341_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[1197]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0341_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[1198]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0341_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[1199]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[37].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[1]),
        .O(CE0341_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0343_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[1200]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0343_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[1201]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0343_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[1202]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0343_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[1203]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0339_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[1185]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0343_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[1204]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0343_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[1205]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0343_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[1206]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0343_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[1207]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[37].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[2]),
        .O(CE0343_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0346_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[1208]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0346_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[1209]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0346_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[1210]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0346_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[1211]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0346_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[1212]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0346_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[1213]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0339_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[1186]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0346_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[1214]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0346_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[1215]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[37].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[3]),
        .O(CE0346_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0339_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[1187]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0339_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[1188]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0339_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[1189]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0339_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[1190]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0339_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[1191]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[37].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[0]),
        .O(CE0339_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0341_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[1192]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[37].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0341_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[1193]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0348_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[1216]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0350_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[1226]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0350_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[1227]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0350_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[1228]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0350_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[1229]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0350_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[1230]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0350_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[1231]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[38].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[1]),
        .O(CE0350_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0352_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[1232]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0352_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[1233]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0352_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[1234]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0352_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[1235]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0348_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[1217]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0352_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[1236]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0352_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[1237]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0352_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[1238]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0352_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[1239]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[38].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[2]),
        .O(CE0352_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0355_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[1240]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0355_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[1241]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0355_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[1242]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0355_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[1243]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0355_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[1244]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0355_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[1245]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0348_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[1218]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0355_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[1246]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0355_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[1247]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[38].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[3]),
        .O(CE0355_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0348_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[1219]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0348_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[1220]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0348_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[1221]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0348_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[1222]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0348_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[1223]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[38].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[0]),
        .O(CE0348_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0350_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[1224]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[38].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0350_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[1225]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0357_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[1248]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0359_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[1258]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0359_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[1259]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0359_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[1260]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0359_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[1261]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0359_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[1262]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0359_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[1263]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[39].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[1]),
        .O(CE0359_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0361_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[1264]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0361_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[1265]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0361_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[1266]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0361_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[1267]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0357_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[1249]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0361_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[1268]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0361_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[1269]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0361_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[1270]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0361_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[1271]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[39].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[2]),
        .O(CE0361_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0364_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[1272]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0364_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[1273]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0364_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[1274]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0364_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[1275]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0364_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[1276]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0364_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[1277]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0357_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[1250]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0364_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[1278]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0364_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[1279]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[39].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[3]),
        .O(CE0364_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0357_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[1251]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0357_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[1252]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0357_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[1253]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0357_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[1254]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0357_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[1255]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[39].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[0]),
        .O(CE0357_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0359_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[1256]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[39].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0359_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[1257]),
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
  LUT6 #(
    .INIT(64'h0000000200000000)) 
    \WORDS[3].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[1]),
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
  LUT6 #(
    .INIT(64'h0000000200000000)) 
    \WORDS[3].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[2]),
        .O(CE034_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[3].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE037_out),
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
        .CE(CE037_out),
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
        .CE(CE037_out),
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
        .CE(CE037_out),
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
        .CE(CE037_out),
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
        .CE(CE037_out),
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
        .CE(CE037_out),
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
        .CE(CE037_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[127]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000000200000000)) 
    \WORDS[3].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[3]),
        .O(CE037_out));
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
  LUT6 #(
    .INIT(64'h0000000200000000)) 
    \WORDS[3].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[0]),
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
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0366_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[1280]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0368_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[1290]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0368_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[1291]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0368_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[1292]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0368_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[1293]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0368_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[1294]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0368_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[1295]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[40].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[1]),
        .O(CE0368_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0370_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[1296]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0370_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[1297]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0370_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[1298]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0370_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[1299]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0366_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[1281]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0370_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[1300]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0370_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[1301]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0370_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[1302]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0370_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[1303]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[40].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[2]),
        .O(CE0370_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0374_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[1304]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0374_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[1305]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0374_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[1306]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0374_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[1307]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0374_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[1308]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0374_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[1309]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0366_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[1282]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0374_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[1310]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0374_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[1311]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[40].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[3]),
        .O(CE0374_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0366_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[1283]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0366_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[1284]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0366_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[1285]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0366_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[1286]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0366_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[1287]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[40].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[0]),
        .O(CE0366_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0368_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[1288]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[40].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0368_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[1289]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0376_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[1312]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0378_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[1322]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0378_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[1323]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0378_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[1324]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0378_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[1325]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0378_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[1326]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0378_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[1327]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[41].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[1]),
        .O(CE0378_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0380_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[1328]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0380_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[1329]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0380_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[1330]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0380_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[1331]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0376_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[1313]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0380_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[1332]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0380_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[1333]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0380_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[1334]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0380_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[1335]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[41].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[2]),
        .O(CE0380_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0383_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[1336]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0383_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[1337]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0383_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[1338]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0383_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[1339]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0383_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[1340]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0383_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[1341]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0376_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[1314]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0383_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[1342]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0383_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[1343]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[41].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[3]),
        .O(CE0383_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0376_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[1315]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0376_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[1316]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0376_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[1317]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0376_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[1318]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0376_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[1319]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[41].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[0]),
        .O(CE0376_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0378_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[1320]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[41].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0378_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[1321]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0385_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[1344]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0387_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[1354]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0387_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[1355]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0387_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[1356]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0387_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[1357]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0387_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[1358]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0387_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[1359]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[42].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[1]),
        .O(CE0387_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0389_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[1360]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0389_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[1361]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0389_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[1362]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0389_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[1363]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0385_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[1345]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0389_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[1364]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0389_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[1365]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0389_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[1366]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0389_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[1367]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[42].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[2]),
        .O(CE0389_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0392_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[1368]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0392_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[1369]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0392_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[1370]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0392_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[1371]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0392_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[1372]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0392_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[1373]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0385_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[1346]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0392_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[1374]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0392_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[1375]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[42].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[3]),
        .O(CE0392_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0385_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[1347]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0385_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[1348]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0385_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[1349]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0385_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[1350]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0385_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[1351]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[42].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[0]),
        .O(CE0385_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0387_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[1352]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[42].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0387_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[1353]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0394_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[1376]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0396_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[1386]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0396_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[1387]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0396_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[1388]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0396_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[1389]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0396_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[1390]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0396_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[1391]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[43].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[1]),
        .O(CE0396_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0398_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[1392]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0398_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[1393]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0398_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[1394]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0398_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[1395]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0394_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[1377]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0398_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[1396]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0398_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[1397]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0398_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[1398]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0398_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[1399]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[43].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[2]),
        .O(CE0398_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0401_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[1400]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0401_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[1401]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0401_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[1402]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0401_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[1403]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0401_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[1404]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0401_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[1405]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0394_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[1378]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0401_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[1406]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0401_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[1407]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[43].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[3]),
        .O(CE0401_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0394_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[1379]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0394_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[1380]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0394_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[1381]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0394_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[1382]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0394_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[1383]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \WORDS[43].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[0]),
        .O(CE0394_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0396_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[1384]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[43].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0396_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[1385]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0403_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[1408]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0405_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[1418]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0405_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[1419]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0405_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[1420]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0405_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[1421]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0405_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[1422]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0405_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[1423]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[44].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[1]),
        .O(CE0405_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0407_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[1424]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0407_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[1425]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0407_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[1426]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0407_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[1427]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0403_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[1409]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0407_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[1428]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0407_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[1429]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0407_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[1430]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0407_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[1431]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[44].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[2]),
        .O(CE0407_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0410_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[1432]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0410_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[1433]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0410_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[1434]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0410_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[1435]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0410_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[1436]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0410_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[1437]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0403_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[1410]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0410_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[1438]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0410_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[1439]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[44].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[3]),
        .O(CE0410_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0403_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[1411]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0403_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[1412]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0403_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[1413]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0403_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[1414]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0403_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[1415]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[44].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[0]),
        .O(CE0403_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0405_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[1416]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[44].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0405_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[1417]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0412_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[1440]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0414_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[1450]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0414_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[1451]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0414_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[1452]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0414_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[1453]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0414_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[1454]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0414_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[1455]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[45].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[1]),
        .O(CE0414_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0416_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[1456]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0416_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[1457]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0416_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[1458]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0416_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[1459]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0412_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[1441]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0416_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[1460]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0416_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[1461]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0416_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[1462]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0416_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[1463]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[45].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[2]),
        .O(CE0416_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0419_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[1464]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0419_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[1465]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0419_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[1466]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0419_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[1467]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0419_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[1468]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0419_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[1469]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0412_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[1442]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0419_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[1470]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0419_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[1471]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[45].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[3]),
        .O(CE0419_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0412_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[1443]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0412_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[1444]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0412_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[1445]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0412_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[1446]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0412_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[1447]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[45].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[0]),
        .O(CE0412_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0414_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[1448]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[45].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0414_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[1449]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0421_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[1472]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0423_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[1482]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0423_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[1483]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0423_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[1484]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0423_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[1485]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0423_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[1486]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0423_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[1487]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[46].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[1]),
        .O(CE0423_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0425_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[1488]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0425_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[1489]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0425_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[1490]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0425_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[1491]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0421_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[1473]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0425_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[1492]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0425_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[1493]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0425_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[1494]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0425_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[1495]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[46].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[2]),
        .O(CE0425_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0428_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[1496]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0428_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[1497]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0428_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[1498]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0428_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[1499]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0428_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[1500]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0428_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[1501]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0421_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[1474]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0428_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[1502]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0428_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[1503]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[46].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[3]),
        .O(CE0428_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0421_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[1475]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0421_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[1476]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0421_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[1477]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0421_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[1478]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0421_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[1479]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[46].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[0]),
        .O(CE0421_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0423_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[1480]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[46].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0423_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[1481]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0430_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[1504]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0432_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[1514]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0432_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[1515]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0432_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[1516]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0432_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[1517]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0432_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[1518]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0432_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[1519]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[47].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[1]),
        .O(CE0432_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0434_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[1520]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0434_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[1521]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0434_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[1522]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0434_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[1523]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0430_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[1505]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0434_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[1524]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0434_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[1525]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0434_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[1526]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0434_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[1527]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[47].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[2]),
        .O(CE0434_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0437_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[1528]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0437_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[1529]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0437_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[1530]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0437_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[1531]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0437_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[1532]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0437_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[1533]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0430_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[1506]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0437_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[1534]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0437_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[1535]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[47].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[3]),
        .O(CE0437_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0430_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[1507]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0430_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[1508]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0430_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[1509]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0430_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[1510]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0430_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[1511]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \WORDS[47].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[4]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_wstrb[0]),
        .O(CE0430_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0432_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[1512]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[47].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0432_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[1513]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0439_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[1536]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0441_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[1546]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0441_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[1547]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0441_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[1548]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0441_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[1549]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0441_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[1550]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0441_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[1551]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[48].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[1]),
        .O(CE0441_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0443_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[1552]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0443_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[1553]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0443_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[1554]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0443_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[1555]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0439_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[1537]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0443_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[1556]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0443_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[1557]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0443_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[1558]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0443_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[1559]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[48].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[2]),
        .O(CE0443_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0446_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[1560]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0446_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[1561]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0446_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[1562]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0446_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[1563]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0446_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[1564]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0446_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[1565]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0439_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[1538]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0446_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[1566]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0446_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[1567]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[48].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[3]),
        .O(CE0446_out));
  LUT4 #(
    .INIT(16'h0040)) 
    \WORDS[48].BITS[31].FDRE_inst_i_2 
       (.I0(s_axi_awaddr[1]),
        .I1(s_axi_awvalid),
        .I2(s_axi_wvalid),
        .I3(s_axi_awaddr[0]),
        .O(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0439_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[1539]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0439_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[1540]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0439_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[1541]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0439_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[1542]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0439_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[1543]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[48].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[0]),
        .O(CE0439_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0441_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[1544]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[48].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0441_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[1545]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0448_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[1568]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0450_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[1578]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0450_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[1579]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0450_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[1580]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0450_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[1581]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0450_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[1582]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0450_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[1583]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[49].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[1]),
        .O(CE0450_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0452_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[1584]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0452_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[1585]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0452_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[1586]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0452_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[1587]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0448_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[1569]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0452_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[1588]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0452_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[1589]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0452_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[1590]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0452_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[1591]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[49].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[2]),
        .O(CE0452_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0455_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[1592]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0455_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[1593]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0455_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[1594]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0455_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[1595]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0455_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[1596]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0455_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[1597]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0448_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[1570]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0455_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[1598]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0455_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[1599]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[49].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[3]),
        .O(CE0455_out));
  LUT4 #(
    .INIT(16'h4000)) 
    \WORDS[49].BITS[31].FDRE_inst_i_2 
       (.I0(s_axi_awaddr[1]),
        .I1(s_axi_awvalid),
        .I2(s_axi_wvalid),
        .I3(s_axi_awaddr[0]),
        .O(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0448_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[1571]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0448_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[1572]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0448_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[1573]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0448_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[1574]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0448_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[1575]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[49].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[0]),
        .O(CE0448_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0450_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[1576]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[49].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0450_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[1577]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE039_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[128]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE041_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[138]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE041_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[139]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE041_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[140]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE041_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[141]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE041_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[142]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE041_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[143]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[4].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[1]),
        .O(CE041_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE043_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[144]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE043_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[145]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE043_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[146]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE043_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[147]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE039_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[129]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE043_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[148]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE043_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[149]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE043_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[150]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE043_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[151]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[4].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[2]),
        .O(CE043_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE046_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[152]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE046_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[153]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE046_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[154]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE046_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[155]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE046_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[156]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE046_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[157]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE039_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[130]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE046_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[158]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE046_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[159]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[4].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[3]),
        .O(CE046_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE039_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[131]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE039_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[132]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE039_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[133]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE039_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[134]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE039_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[135]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[4].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[0]),
        .O(CE039_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE041_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[136]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[4].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE041_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[137]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0457_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[1600]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0459_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[1610]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0459_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[1611]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0459_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[1612]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0459_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[1613]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0459_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[1614]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0459_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[1615]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[50].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[1]),
        .O(CE0459_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0461_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[1616]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0461_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[1617]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0461_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[1618]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0461_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[1619]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0457_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[1601]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0461_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[1620]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0461_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[1621]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0461_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[1622]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0461_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[1623]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[50].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[2]),
        .O(CE0461_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0465_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[1624]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0465_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[1625]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0465_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[1626]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0465_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[1627]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0465_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[1628]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0465_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[1629]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0457_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[1602]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0465_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[1630]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0465_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[1631]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[50].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[3]),
        .O(CE0465_out));
  LUT4 #(
    .INIT(16'h4000)) 
    \WORDS[50].BITS[31].FDRE_inst_i_2 
       (.I0(s_axi_awaddr[0]),
        .I1(s_axi_awaddr[1]),
        .I2(s_axi_wvalid),
        .I3(s_axi_awvalid),
        .O(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0457_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[1603]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0457_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[1604]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0457_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[1605]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0457_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[1606]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0457_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[1607]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[50].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[0]),
        .O(CE0457_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0459_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[1608]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[50].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0459_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[1609]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE0467_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[1632]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE0469_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[1642]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE0469_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[1643]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE0469_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[1644]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE0469_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[1645]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE0469_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[1646]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE0469_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[1647]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[51].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[1]),
        .O(CE0469_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE0471_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[1648]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE0471_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[1649]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE0471_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[1650]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE0471_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[1651]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE0467_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[1633]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE0471_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[1652]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE0471_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[1653]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE0471_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[1654]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE0471_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[1655]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[51].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[2]),
        .O(CE0471_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE0),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[1656]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE0),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[1657]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE0),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[1658]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE0),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[1659]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE0),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[1660]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE0),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[1661]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE0467_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[1634]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE0),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[1662]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE0),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[1663]),
        .R(R0));
  LUT1 #(
    .INIT(2'h1)) 
    \WORDS[51].BITS[31].FDRE_inst_i_1 
       (.I0(aresetn),
        .O(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[51].BITS[31].FDRE_inst_i_2 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[3]),
        .O(CE0));
  LUT4 #(
    .INIT(16'h8000)) 
    \WORDS[51].BITS[31].FDRE_inst_i_3 
       (.I0(s_axi_wvalid),
        .I1(s_axi_awvalid),
        .I2(s_axi_awaddr[0]),
        .I3(s_axi_awaddr[1]),
        .O(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE0467_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[1635]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE0467_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[1636]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE0467_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[1637]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE0467_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[1638]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE0467_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[1639]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \WORDS[51].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[4]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_wstrb[0]),
        .O(CE0467_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE0469_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[1640]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[51].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE0469_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[1641]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE048_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[160]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE050_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[170]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE050_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[171]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE050_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[172]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE050_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[173]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE050_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[174]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE050_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[175]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[5].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[1]),
        .O(CE050_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE052_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[176]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE052_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[177]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE052_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[178]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE052_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[179]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE048_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[161]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE052_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[180]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE052_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[181]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE052_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[182]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE052_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[183]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[5].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[2]),
        .O(CE052_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE055_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[184]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE055_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[185]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE055_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[186]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE055_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[187]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE055_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[188]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE055_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[189]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE048_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[162]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE055_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[190]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE055_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[191]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[5].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[3]),
        .O(CE055_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE048_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[163]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE048_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[164]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE048_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[165]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE048_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[166]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE048_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[167]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[5].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[0]),
        .O(CE048_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE050_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[168]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[5].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE050_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[169]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE057_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[192]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE059_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[202]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE059_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[203]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE059_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[204]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE059_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[205]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE059_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[206]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE059_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[207]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[6].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[1]),
        .O(CE059_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE061_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[208]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE061_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[209]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE061_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[210]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE061_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[211]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE057_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[193]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE061_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[212]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE061_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[213]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE061_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[214]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE061_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[215]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[6].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[2]),
        .O(CE061_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE064_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[216]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE064_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[217]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE064_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[218]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE064_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[219]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE064_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[220]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE064_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[221]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE057_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[194]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE064_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[222]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE064_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[223]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[6].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[3]),
        .O(CE064_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE057_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[195]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE057_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[196]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE057_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[197]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE057_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[198]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE057_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[199]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[6].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[50].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[0]),
        .O(CE057_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE059_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[200]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[6].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE059_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[201]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE066_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[224]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE068_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[234]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE068_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[235]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE068_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[236]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE068_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[237]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE068_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[238]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE068_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[239]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[7].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[1]),
        .O(CE068_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE070_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[240]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE070_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[241]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE070_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[242]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE070_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[243]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE066_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[225]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE070_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[244]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE070_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[245]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE070_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[246]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE070_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[247]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[7].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[2]),
        .O(CE070_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE073_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[248]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE073_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[249]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE073_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[250]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE073_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[251]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE073_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[252]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE073_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[253]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE066_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[226]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE073_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[254]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE073_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[255]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[7].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[3]),
        .O(CE073_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE066_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[227]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE066_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[228]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE066_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[229]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE066_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[230]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE066_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[231]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[7].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[51].BITS[31].FDRE_inst_i_3_n_0 ),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[0]),
        .O(CE066_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE068_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[232]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[7].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE068_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[233]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE075_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[256]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE077_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[266]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE077_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[267]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE077_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[268]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE077_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[269]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE077_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[270]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE077_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[271]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[8].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[1]),
        .O(CE077_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE079_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[272]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE079_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[273]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE079_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[274]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE079_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[275]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE075_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[257]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE079_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[276]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE079_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[277]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE079_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[278]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE079_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[279]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[8].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[2]),
        .O(CE079_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE082_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[280]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE082_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[281]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE082_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[282]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE082_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[283]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE082_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[284]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE082_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[285]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE075_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[258]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE082_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[286]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE082_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[287]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[8].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[3]),
        .O(CE082_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE075_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[259]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE075_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[260]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE075_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[261]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE075_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[262]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE075_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[263]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[8].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[48].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[0]),
        .O(CE075_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE077_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[264]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[8].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE077_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[265]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[0].FDRE_inst 
       (.C(aclk),
        .CE(CE084_out),
        .D(s_axi_wdata[0]),
        .Q(cfg_data[288]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[10].FDRE_inst 
       (.C(aclk),
        .CE(CE086_out),
        .D(s_axi_wdata[10]),
        .Q(cfg_data[298]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[11].FDRE_inst 
       (.C(aclk),
        .CE(CE086_out),
        .D(s_axi_wdata[11]),
        .Q(cfg_data[299]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[12].FDRE_inst 
       (.C(aclk),
        .CE(CE086_out),
        .D(s_axi_wdata[12]),
        .Q(cfg_data[300]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[13].FDRE_inst 
       (.C(aclk),
        .CE(CE086_out),
        .D(s_axi_wdata[13]),
        .Q(cfg_data[301]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[14].FDRE_inst 
       (.C(aclk),
        .CE(CE086_out),
        .D(s_axi_wdata[14]),
        .Q(cfg_data[302]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[15].FDRE_inst 
       (.C(aclk),
        .CE(CE086_out),
        .D(s_axi_wdata[15]),
        .Q(cfg_data[303]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[9].BITS[15].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[1]),
        .O(CE086_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[16].FDRE_inst 
       (.C(aclk),
        .CE(CE088_out),
        .D(s_axi_wdata[16]),
        .Q(cfg_data[304]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[17].FDRE_inst 
       (.C(aclk),
        .CE(CE088_out),
        .D(s_axi_wdata[17]),
        .Q(cfg_data[305]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[18].FDRE_inst 
       (.C(aclk),
        .CE(CE088_out),
        .D(s_axi_wdata[18]),
        .Q(cfg_data[306]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[19].FDRE_inst 
       (.C(aclk),
        .CE(CE088_out),
        .D(s_axi_wdata[19]),
        .Q(cfg_data[307]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[1].FDRE_inst 
       (.C(aclk),
        .CE(CE084_out),
        .D(s_axi_wdata[1]),
        .Q(cfg_data[289]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[20].FDRE_inst 
       (.C(aclk),
        .CE(CE088_out),
        .D(s_axi_wdata[20]),
        .Q(cfg_data[308]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[21].FDRE_inst 
       (.C(aclk),
        .CE(CE088_out),
        .D(s_axi_wdata[21]),
        .Q(cfg_data[309]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[22].FDRE_inst 
       (.C(aclk),
        .CE(CE088_out),
        .D(s_axi_wdata[22]),
        .Q(cfg_data[310]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[23].FDRE_inst 
       (.C(aclk),
        .CE(CE088_out),
        .D(s_axi_wdata[23]),
        .Q(cfg_data[311]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[9].BITS[23].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[2]),
        .O(CE088_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[24].FDRE_inst 
       (.C(aclk),
        .CE(CE091_out),
        .D(s_axi_wdata[24]),
        .Q(cfg_data[312]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[25].FDRE_inst 
       (.C(aclk),
        .CE(CE091_out),
        .D(s_axi_wdata[25]),
        .Q(cfg_data[313]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[26].FDRE_inst 
       (.C(aclk),
        .CE(CE091_out),
        .D(s_axi_wdata[26]),
        .Q(cfg_data[314]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[27].FDRE_inst 
       (.C(aclk),
        .CE(CE091_out),
        .D(s_axi_wdata[27]),
        .Q(cfg_data[315]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[28].FDRE_inst 
       (.C(aclk),
        .CE(CE091_out),
        .D(s_axi_wdata[28]),
        .Q(cfg_data[316]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[29].FDRE_inst 
       (.C(aclk),
        .CE(CE091_out),
        .D(s_axi_wdata[29]),
        .Q(cfg_data[317]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[2].FDRE_inst 
       (.C(aclk),
        .CE(CE084_out),
        .D(s_axi_wdata[2]),
        .Q(cfg_data[290]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[30].FDRE_inst 
       (.C(aclk),
        .CE(CE091_out),
        .D(s_axi_wdata[30]),
        .Q(cfg_data[318]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[31].FDRE_inst 
       (.C(aclk),
        .CE(CE091_out),
        .D(s_axi_wdata[31]),
        .Q(cfg_data[319]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[9].BITS[31].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[3]),
        .O(CE091_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[3].FDRE_inst 
       (.C(aclk),
        .CE(CE084_out),
        .D(s_axi_wdata[3]),
        .Q(cfg_data[291]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[4].FDRE_inst 
       (.C(aclk),
        .CE(CE084_out),
        .D(s_axi_wdata[4]),
        .Q(cfg_data[292]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[5].FDRE_inst 
       (.C(aclk),
        .CE(CE084_out),
        .D(s_axi_wdata[5]),
        .Q(cfg_data[293]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[6].FDRE_inst 
       (.C(aclk),
        .CE(CE084_out),
        .D(s_axi_wdata[6]),
        .Q(cfg_data[294]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[7].FDRE_inst 
       (.C(aclk),
        .CE(CE084_out),
        .D(s_axi_wdata[7]),
        .Q(cfg_data[295]),
        .R(R0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \WORDS[9].BITS[7].FDRE_inst_i_1 
       (.I0(\WORDS[49].BITS[31].FDRE_inst_i_2_n_0 ),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_wstrb[0]),
        .O(CE084_out));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[8].FDRE_inst 
       (.C(aclk),
        .CE(CE086_out),
        .D(s_axi_wdata[8]),
        .Q(cfg_data[296]),
        .R(R0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \WORDS[9].BITS[9].FDRE_inst 
       (.C(aclk),
        .CE(CE086_out),
        .D(s_axi_wdata[9]),
        .Q(cfg_data[297]),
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
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[0]_i_1 
       (.I0(\int_rdata_reg[0]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[0]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[0]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[0]_i_5_n_0 ),
        .O(int_data_mux[0]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[0]_i_12 
       (.I0(cfg_data[1120]),
        .I1(cfg_data[1088]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1056]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1024]),
        .O(\int_rdata_reg[0]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[0]_i_13 
       (.I0(cfg_data[1248]),
        .I1(cfg_data[1216]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1184]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1152]),
        .O(\int_rdata_reg[0]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[0]_i_14 
       (.I0(cfg_data[1376]),
        .I1(cfg_data[1344]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1312]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1280]),
        .O(\int_rdata_reg[0]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[0]_i_15 
       (.I0(cfg_data[1504]),
        .I1(cfg_data[1472]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1440]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1408]),
        .O(\int_rdata_reg[0]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[0]_i_16 
       (.I0(cfg_data[608]),
        .I1(cfg_data[576]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[544]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[512]),
        .O(\int_rdata_reg[0]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[0]_i_17 
       (.I0(cfg_data[736]),
        .I1(cfg_data[704]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[672]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[640]),
        .O(\int_rdata_reg[0]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[0]_i_18 
       (.I0(cfg_data[864]),
        .I1(cfg_data[832]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[800]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[768]),
        .O(\int_rdata_reg[0]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[0]_i_19 
       (.I0(cfg_data[992]),
        .I1(cfg_data[960]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[928]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[896]),
        .O(\int_rdata_reg[0]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[0]_i_2 
       (.I0(cfg_data[1632]),
        .I1(cfg_data[1600]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1568]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1536]),
        .O(\int_rdata_reg[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[0]_i_20 
       (.I0(cfg_data[96]),
        .I1(cfg_data[64]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[32]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[0]),
        .O(\int_rdata_reg[0]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[0]_i_21 
       (.I0(cfg_data[224]),
        .I1(cfg_data[192]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[160]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[128]),
        .O(\int_rdata_reg[0]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[0]_i_22 
       (.I0(cfg_data[352]),
        .I1(cfg_data[320]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[288]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[256]),
        .O(\int_rdata_reg[0]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[0]_i_23 
       (.I0(cfg_data[480]),
        .I1(cfg_data[448]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[416]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[384]),
        .O(\int_rdata_reg[0]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[10]_i_1 
       (.I0(\int_rdata_reg[10]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[10]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[10]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[10]_i_5_n_0 ),
        .O(int_data_mux[10]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[10]_i_12 
       (.I0(cfg_data[1130]),
        .I1(cfg_data[1098]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1066]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1034]),
        .O(\int_rdata_reg[10]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[10]_i_13 
       (.I0(cfg_data[1258]),
        .I1(cfg_data[1226]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1194]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1162]),
        .O(\int_rdata_reg[10]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[10]_i_14 
       (.I0(cfg_data[1386]),
        .I1(cfg_data[1354]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1322]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1290]),
        .O(\int_rdata_reg[10]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[10]_i_15 
       (.I0(cfg_data[1514]),
        .I1(cfg_data[1482]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1450]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1418]),
        .O(\int_rdata_reg[10]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[10]_i_16 
       (.I0(cfg_data[618]),
        .I1(cfg_data[586]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[554]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[522]),
        .O(\int_rdata_reg[10]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[10]_i_17 
       (.I0(cfg_data[746]),
        .I1(cfg_data[714]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[682]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[650]),
        .O(\int_rdata_reg[10]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[10]_i_18 
       (.I0(cfg_data[874]),
        .I1(cfg_data[842]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[810]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[778]),
        .O(\int_rdata_reg[10]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[10]_i_19 
       (.I0(cfg_data[1002]),
        .I1(cfg_data[970]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[938]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[906]),
        .O(\int_rdata_reg[10]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[10]_i_2 
       (.I0(cfg_data[1642]),
        .I1(cfg_data[1610]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1578]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1546]),
        .O(\int_rdata_reg[10]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[10]_i_20 
       (.I0(cfg_data[106]),
        .I1(cfg_data[74]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[42]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[10]),
        .O(\int_rdata_reg[10]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[10]_i_21 
       (.I0(cfg_data[234]),
        .I1(cfg_data[202]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[170]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[138]),
        .O(\int_rdata_reg[10]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[10]_i_22 
       (.I0(cfg_data[362]),
        .I1(cfg_data[330]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[298]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[266]),
        .O(\int_rdata_reg[10]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[10]_i_23 
       (.I0(cfg_data[490]),
        .I1(cfg_data[458]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[426]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[394]),
        .O(\int_rdata_reg[10]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[11]_i_1 
       (.I0(\int_rdata_reg[11]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[11]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[11]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[11]_i_5_n_0 ),
        .O(int_data_mux[11]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[11]_i_12 
       (.I0(cfg_data[1131]),
        .I1(cfg_data[1099]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1067]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1035]),
        .O(\int_rdata_reg[11]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[11]_i_13 
       (.I0(cfg_data[1259]),
        .I1(cfg_data[1227]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1195]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1163]),
        .O(\int_rdata_reg[11]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[11]_i_14 
       (.I0(cfg_data[1387]),
        .I1(cfg_data[1355]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1323]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1291]),
        .O(\int_rdata_reg[11]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[11]_i_15 
       (.I0(cfg_data[1515]),
        .I1(cfg_data[1483]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1451]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1419]),
        .O(\int_rdata_reg[11]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[11]_i_16 
       (.I0(cfg_data[619]),
        .I1(cfg_data[587]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[555]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[523]),
        .O(\int_rdata_reg[11]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[11]_i_17 
       (.I0(cfg_data[747]),
        .I1(cfg_data[715]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[683]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[651]),
        .O(\int_rdata_reg[11]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[11]_i_18 
       (.I0(cfg_data[875]),
        .I1(cfg_data[843]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[811]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[779]),
        .O(\int_rdata_reg[11]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[11]_i_19 
       (.I0(cfg_data[1003]),
        .I1(cfg_data[971]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[939]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[907]),
        .O(\int_rdata_reg[11]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[11]_i_2 
       (.I0(cfg_data[1643]),
        .I1(cfg_data[1611]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1579]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1547]),
        .O(\int_rdata_reg[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[11]_i_20 
       (.I0(cfg_data[107]),
        .I1(cfg_data[75]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[43]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[11]),
        .O(\int_rdata_reg[11]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[11]_i_21 
       (.I0(cfg_data[235]),
        .I1(cfg_data[203]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[171]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[139]),
        .O(\int_rdata_reg[11]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[11]_i_22 
       (.I0(cfg_data[363]),
        .I1(cfg_data[331]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[299]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[267]),
        .O(\int_rdata_reg[11]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[11]_i_23 
       (.I0(cfg_data[491]),
        .I1(cfg_data[459]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[427]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[395]),
        .O(\int_rdata_reg[11]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[12]_i_1 
       (.I0(\int_rdata_reg[12]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[12]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[12]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[12]_i_5_n_0 ),
        .O(int_data_mux[12]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[12]_i_12 
       (.I0(cfg_data[1132]),
        .I1(cfg_data[1100]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1068]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1036]),
        .O(\int_rdata_reg[12]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[12]_i_13 
       (.I0(cfg_data[1260]),
        .I1(cfg_data[1228]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1196]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1164]),
        .O(\int_rdata_reg[12]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[12]_i_14 
       (.I0(cfg_data[1388]),
        .I1(cfg_data[1356]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1324]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1292]),
        .O(\int_rdata_reg[12]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[12]_i_15 
       (.I0(cfg_data[1516]),
        .I1(cfg_data[1484]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1452]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1420]),
        .O(\int_rdata_reg[12]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[12]_i_16 
       (.I0(cfg_data[620]),
        .I1(cfg_data[588]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[556]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[524]),
        .O(\int_rdata_reg[12]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[12]_i_17 
       (.I0(cfg_data[748]),
        .I1(cfg_data[716]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[684]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[652]),
        .O(\int_rdata_reg[12]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[12]_i_18 
       (.I0(cfg_data[876]),
        .I1(cfg_data[844]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[812]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[780]),
        .O(\int_rdata_reg[12]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[12]_i_19 
       (.I0(cfg_data[1004]),
        .I1(cfg_data[972]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[940]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[908]),
        .O(\int_rdata_reg[12]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[12]_i_2 
       (.I0(cfg_data[1644]),
        .I1(cfg_data[1612]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1580]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1548]),
        .O(\int_rdata_reg[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[12]_i_20 
       (.I0(cfg_data[108]),
        .I1(cfg_data[76]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[44]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[12]),
        .O(\int_rdata_reg[12]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[12]_i_21 
       (.I0(cfg_data[236]),
        .I1(cfg_data[204]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[172]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[140]),
        .O(\int_rdata_reg[12]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[12]_i_22 
       (.I0(cfg_data[364]),
        .I1(cfg_data[332]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[300]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[268]),
        .O(\int_rdata_reg[12]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[12]_i_23 
       (.I0(cfg_data[492]),
        .I1(cfg_data[460]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[428]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[396]),
        .O(\int_rdata_reg[12]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[13]_i_1 
       (.I0(\int_rdata_reg[13]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[13]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[13]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[13]_i_5_n_0 ),
        .O(int_data_mux[13]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[13]_i_12 
       (.I0(cfg_data[1133]),
        .I1(cfg_data[1101]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1069]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1037]),
        .O(\int_rdata_reg[13]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[13]_i_13 
       (.I0(cfg_data[1261]),
        .I1(cfg_data[1229]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1197]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1165]),
        .O(\int_rdata_reg[13]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[13]_i_14 
       (.I0(cfg_data[1389]),
        .I1(cfg_data[1357]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1325]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1293]),
        .O(\int_rdata_reg[13]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[13]_i_15 
       (.I0(cfg_data[1517]),
        .I1(cfg_data[1485]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1453]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1421]),
        .O(\int_rdata_reg[13]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[13]_i_16 
       (.I0(cfg_data[621]),
        .I1(cfg_data[589]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[557]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[525]),
        .O(\int_rdata_reg[13]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[13]_i_17 
       (.I0(cfg_data[749]),
        .I1(cfg_data[717]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[685]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[653]),
        .O(\int_rdata_reg[13]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[13]_i_18 
       (.I0(cfg_data[877]),
        .I1(cfg_data[845]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[813]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[781]),
        .O(\int_rdata_reg[13]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[13]_i_19 
       (.I0(cfg_data[1005]),
        .I1(cfg_data[973]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[941]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[909]),
        .O(\int_rdata_reg[13]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[13]_i_2 
       (.I0(cfg_data[1645]),
        .I1(cfg_data[1613]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1581]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1549]),
        .O(\int_rdata_reg[13]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[13]_i_20 
       (.I0(cfg_data[109]),
        .I1(cfg_data[77]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[45]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[13]),
        .O(\int_rdata_reg[13]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[13]_i_21 
       (.I0(cfg_data[237]),
        .I1(cfg_data[205]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[173]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[141]),
        .O(\int_rdata_reg[13]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[13]_i_22 
       (.I0(cfg_data[365]),
        .I1(cfg_data[333]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[301]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[269]),
        .O(\int_rdata_reg[13]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[13]_i_23 
       (.I0(cfg_data[493]),
        .I1(cfg_data[461]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[429]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[397]),
        .O(\int_rdata_reg[13]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[14]_i_1 
       (.I0(\int_rdata_reg[14]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[14]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[14]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[14]_i_5_n_0 ),
        .O(int_data_mux[14]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[14]_i_12 
       (.I0(cfg_data[1134]),
        .I1(cfg_data[1102]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1070]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1038]),
        .O(\int_rdata_reg[14]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[14]_i_13 
       (.I0(cfg_data[1262]),
        .I1(cfg_data[1230]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1198]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1166]),
        .O(\int_rdata_reg[14]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[14]_i_14 
       (.I0(cfg_data[1390]),
        .I1(cfg_data[1358]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1326]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1294]),
        .O(\int_rdata_reg[14]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[14]_i_15 
       (.I0(cfg_data[1518]),
        .I1(cfg_data[1486]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1454]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1422]),
        .O(\int_rdata_reg[14]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[14]_i_16 
       (.I0(cfg_data[622]),
        .I1(cfg_data[590]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[558]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[526]),
        .O(\int_rdata_reg[14]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[14]_i_17 
       (.I0(cfg_data[750]),
        .I1(cfg_data[718]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[686]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[654]),
        .O(\int_rdata_reg[14]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[14]_i_18 
       (.I0(cfg_data[878]),
        .I1(cfg_data[846]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[814]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[782]),
        .O(\int_rdata_reg[14]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[14]_i_19 
       (.I0(cfg_data[1006]),
        .I1(cfg_data[974]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[942]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[910]),
        .O(\int_rdata_reg[14]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[14]_i_2 
       (.I0(cfg_data[1646]),
        .I1(cfg_data[1614]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1582]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1550]),
        .O(\int_rdata_reg[14]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[14]_i_20 
       (.I0(cfg_data[110]),
        .I1(cfg_data[78]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[46]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[14]),
        .O(\int_rdata_reg[14]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[14]_i_21 
       (.I0(cfg_data[238]),
        .I1(cfg_data[206]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[174]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[142]),
        .O(\int_rdata_reg[14]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[14]_i_22 
       (.I0(cfg_data[366]),
        .I1(cfg_data[334]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[302]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[270]),
        .O(\int_rdata_reg[14]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[14]_i_23 
       (.I0(cfg_data[494]),
        .I1(cfg_data[462]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[430]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[398]),
        .O(\int_rdata_reg[14]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[15]_i_1 
       (.I0(\int_rdata_reg[15]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[15]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[15]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[15]_i_5_n_0 ),
        .O(int_data_mux[15]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[15]_i_12 
       (.I0(cfg_data[1135]),
        .I1(cfg_data[1103]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1071]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1039]),
        .O(\int_rdata_reg[15]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[15]_i_13 
       (.I0(cfg_data[1263]),
        .I1(cfg_data[1231]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1199]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1167]),
        .O(\int_rdata_reg[15]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[15]_i_14 
       (.I0(cfg_data[1391]),
        .I1(cfg_data[1359]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1327]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1295]),
        .O(\int_rdata_reg[15]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[15]_i_15 
       (.I0(cfg_data[1519]),
        .I1(cfg_data[1487]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1455]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1423]),
        .O(\int_rdata_reg[15]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[15]_i_16 
       (.I0(cfg_data[623]),
        .I1(cfg_data[591]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[559]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[527]),
        .O(\int_rdata_reg[15]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[15]_i_17 
       (.I0(cfg_data[751]),
        .I1(cfg_data[719]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[687]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[655]),
        .O(\int_rdata_reg[15]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[15]_i_18 
       (.I0(cfg_data[879]),
        .I1(cfg_data[847]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[815]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[783]),
        .O(\int_rdata_reg[15]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[15]_i_19 
       (.I0(cfg_data[1007]),
        .I1(cfg_data[975]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[943]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[911]),
        .O(\int_rdata_reg[15]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[15]_i_2 
       (.I0(cfg_data[1647]),
        .I1(cfg_data[1615]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1583]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1551]),
        .O(\int_rdata_reg[15]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[15]_i_20 
       (.I0(cfg_data[111]),
        .I1(cfg_data[79]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[47]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[15]),
        .O(\int_rdata_reg[15]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[15]_i_21 
       (.I0(cfg_data[239]),
        .I1(cfg_data[207]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[175]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[143]),
        .O(\int_rdata_reg[15]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[15]_i_22 
       (.I0(cfg_data[367]),
        .I1(cfg_data[335]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[303]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[271]),
        .O(\int_rdata_reg[15]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[15]_i_23 
       (.I0(cfg_data[495]),
        .I1(cfg_data[463]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[431]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[399]),
        .O(\int_rdata_reg[15]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[16]_i_1 
       (.I0(\int_rdata_reg[16]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[16]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[16]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[16]_i_5_n_0 ),
        .O(int_data_mux[16]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[16]_i_12 
       (.I0(cfg_data[1136]),
        .I1(cfg_data[1104]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1072]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1040]),
        .O(\int_rdata_reg[16]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[16]_i_13 
       (.I0(cfg_data[1264]),
        .I1(cfg_data[1232]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1200]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1168]),
        .O(\int_rdata_reg[16]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[16]_i_14 
       (.I0(cfg_data[1392]),
        .I1(cfg_data[1360]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1328]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1296]),
        .O(\int_rdata_reg[16]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[16]_i_15 
       (.I0(cfg_data[1520]),
        .I1(cfg_data[1488]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1456]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1424]),
        .O(\int_rdata_reg[16]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[16]_i_16 
       (.I0(cfg_data[624]),
        .I1(cfg_data[592]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[560]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[528]),
        .O(\int_rdata_reg[16]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[16]_i_17 
       (.I0(cfg_data[752]),
        .I1(cfg_data[720]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[688]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[656]),
        .O(\int_rdata_reg[16]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[16]_i_18 
       (.I0(cfg_data[880]),
        .I1(cfg_data[848]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[816]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[784]),
        .O(\int_rdata_reg[16]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[16]_i_19 
       (.I0(cfg_data[1008]),
        .I1(cfg_data[976]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[944]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[912]),
        .O(\int_rdata_reg[16]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[16]_i_2 
       (.I0(cfg_data[1648]),
        .I1(cfg_data[1616]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1584]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1552]),
        .O(\int_rdata_reg[16]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[16]_i_20 
       (.I0(cfg_data[112]),
        .I1(cfg_data[80]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[48]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[16]),
        .O(\int_rdata_reg[16]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[16]_i_21 
       (.I0(cfg_data[240]),
        .I1(cfg_data[208]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[176]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[144]),
        .O(\int_rdata_reg[16]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[16]_i_22 
       (.I0(cfg_data[368]),
        .I1(cfg_data[336]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[304]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[272]),
        .O(\int_rdata_reg[16]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[16]_i_23 
       (.I0(cfg_data[496]),
        .I1(cfg_data[464]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[432]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[400]),
        .O(\int_rdata_reg[16]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[17]_i_1 
       (.I0(\int_rdata_reg[17]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[17]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[17]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[17]_i_5_n_0 ),
        .O(int_data_mux[17]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[17]_i_12 
       (.I0(cfg_data[1137]),
        .I1(cfg_data[1105]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1073]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1041]),
        .O(\int_rdata_reg[17]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[17]_i_13 
       (.I0(cfg_data[1265]),
        .I1(cfg_data[1233]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1201]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1169]),
        .O(\int_rdata_reg[17]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[17]_i_14 
       (.I0(cfg_data[1393]),
        .I1(cfg_data[1361]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1329]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1297]),
        .O(\int_rdata_reg[17]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[17]_i_15 
       (.I0(cfg_data[1521]),
        .I1(cfg_data[1489]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1457]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1425]),
        .O(\int_rdata_reg[17]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[17]_i_16 
       (.I0(cfg_data[625]),
        .I1(cfg_data[593]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[561]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[529]),
        .O(\int_rdata_reg[17]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[17]_i_17 
       (.I0(cfg_data[753]),
        .I1(cfg_data[721]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[689]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[657]),
        .O(\int_rdata_reg[17]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[17]_i_18 
       (.I0(cfg_data[881]),
        .I1(cfg_data[849]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[817]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[785]),
        .O(\int_rdata_reg[17]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[17]_i_19 
       (.I0(cfg_data[1009]),
        .I1(cfg_data[977]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[945]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[913]),
        .O(\int_rdata_reg[17]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[17]_i_2 
       (.I0(cfg_data[1649]),
        .I1(cfg_data[1617]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1585]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1553]),
        .O(\int_rdata_reg[17]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[17]_i_20 
       (.I0(cfg_data[113]),
        .I1(cfg_data[81]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[49]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[17]),
        .O(\int_rdata_reg[17]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[17]_i_21 
       (.I0(cfg_data[241]),
        .I1(cfg_data[209]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[177]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[145]),
        .O(\int_rdata_reg[17]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[17]_i_22 
       (.I0(cfg_data[369]),
        .I1(cfg_data[337]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[305]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[273]),
        .O(\int_rdata_reg[17]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[17]_i_23 
       (.I0(cfg_data[497]),
        .I1(cfg_data[465]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[433]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[401]),
        .O(\int_rdata_reg[17]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[18]_i_1 
       (.I0(\int_rdata_reg[18]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[18]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[18]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[18]_i_5_n_0 ),
        .O(int_data_mux[18]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[18]_i_12 
       (.I0(cfg_data[1138]),
        .I1(cfg_data[1106]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1074]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1042]),
        .O(\int_rdata_reg[18]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[18]_i_13 
       (.I0(cfg_data[1266]),
        .I1(cfg_data[1234]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1202]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1170]),
        .O(\int_rdata_reg[18]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[18]_i_14 
       (.I0(cfg_data[1394]),
        .I1(cfg_data[1362]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1330]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1298]),
        .O(\int_rdata_reg[18]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[18]_i_15 
       (.I0(cfg_data[1522]),
        .I1(cfg_data[1490]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1458]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1426]),
        .O(\int_rdata_reg[18]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[18]_i_16 
       (.I0(cfg_data[626]),
        .I1(cfg_data[594]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[562]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[530]),
        .O(\int_rdata_reg[18]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[18]_i_17 
       (.I0(cfg_data[754]),
        .I1(cfg_data[722]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[690]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[658]),
        .O(\int_rdata_reg[18]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[18]_i_18 
       (.I0(cfg_data[882]),
        .I1(cfg_data[850]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[818]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[786]),
        .O(\int_rdata_reg[18]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[18]_i_19 
       (.I0(cfg_data[1010]),
        .I1(cfg_data[978]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[946]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[914]),
        .O(\int_rdata_reg[18]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[18]_i_2 
       (.I0(cfg_data[1650]),
        .I1(cfg_data[1618]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1586]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1554]),
        .O(\int_rdata_reg[18]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[18]_i_20 
       (.I0(cfg_data[114]),
        .I1(cfg_data[82]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[50]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[18]),
        .O(\int_rdata_reg[18]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[18]_i_21 
       (.I0(cfg_data[242]),
        .I1(cfg_data[210]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[178]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[146]),
        .O(\int_rdata_reg[18]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[18]_i_22 
       (.I0(cfg_data[370]),
        .I1(cfg_data[338]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[306]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[274]),
        .O(\int_rdata_reg[18]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[18]_i_23 
       (.I0(cfg_data[498]),
        .I1(cfg_data[466]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[434]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[402]),
        .O(\int_rdata_reg[18]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[19]_i_1 
       (.I0(\int_rdata_reg[19]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[19]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[19]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[19]_i_5_n_0 ),
        .O(int_data_mux[19]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[19]_i_12 
       (.I0(cfg_data[1139]),
        .I1(cfg_data[1107]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1075]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1043]),
        .O(\int_rdata_reg[19]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[19]_i_13 
       (.I0(cfg_data[1267]),
        .I1(cfg_data[1235]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1203]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1171]),
        .O(\int_rdata_reg[19]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[19]_i_14 
       (.I0(cfg_data[1395]),
        .I1(cfg_data[1363]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1331]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1299]),
        .O(\int_rdata_reg[19]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[19]_i_15 
       (.I0(cfg_data[1523]),
        .I1(cfg_data[1491]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1459]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1427]),
        .O(\int_rdata_reg[19]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[19]_i_16 
       (.I0(cfg_data[627]),
        .I1(cfg_data[595]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[563]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[531]),
        .O(\int_rdata_reg[19]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[19]_i_17 
       (.I0(cfg_data[755]),
        .I1(cfg_data[723]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[691]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[659]),
        .O(\int_rdata_reg[19]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[19]_i_18 
       (.I0(cfg_data[883]),
        .I1(cfg_data[851]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[819]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[787]),
        .O(\int_rdata_reg[19]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[19]_i_19 
       (.I0(cfg_data[1011]),
        .I1(cfg_data[979]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[947]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[915]),
        .O(\int_rdata_reg[19]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[19]_i_2 
       (.I0(cfg_data[1651]),
        .I1(cfg_data[1619]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1587]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1555]),
        .O(\int_rdata_reg[19]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[19]_i_20 
       (.I0(cfg_data[115]),
        .I1(cfg_data[83]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[51]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[19]),
        .O(\int_rdata_reg[19]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[19]_i_21 
       (.I0(cfg_data[243]),
        .I1(cfg_data[211]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[179]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[147]),
        .O(\int_rdata_reg[19]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[19]_i_22 
       (.I0(cfg_data[371]),
        .I1(cfg_data[339]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[307]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[275]),
        .O(\int_rdata_reg[19]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[19]_i_23 
       (.I0(cfg_data[499]),
        .I1(cfg_data[467]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[435]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[403]),
        .O(\int_rdata_reg[19]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[1]_i_1 
       (.I0(\int_rdata_reg[1]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[1]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[1]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[1]_i_5_n_0 ),
        .O(int_data_mux[1]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[1]_i_12 
       (.I0(cfg_data[1121]),
        .I1(cfg_data[1089]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1057]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1025]),
        .O(\int_rdata_reg[1]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[1]_i_13 
       (.I0(cfg_data[1249]),
        .I1(cfg_data[1217]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1185]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1153]),
        .O(\int_rdata_reg[1]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[1]_i_14 
       (.I0(cfg_data[1377]),
        .I1(cfg_data[1345]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1313]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1281]),
        .O(\int_rdata_reg[1]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[1]_i_15 
       (.I0(cfg_data[1505]),
        .I1(cfg_data[1473]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1441]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1409]),
        .O(\int_rdata_reg[1]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[1]_i_16 
       (.I0(cfg_data[609]),
        .I1(cfg_data[577]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[545]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[513]),
        .O(\int_rdata_reg[1]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[1]_i_17 
       (.I0(cfg_data[737]),
        .I1(cfg_data[705]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[673]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[641]),
        .O(\int_rdata_reg[1]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[1]_i_18 
       (.I0(cfg_data[865]),
        .I1(cfg_data[833]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[801]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[769]),
        .O(\int_rdata_reg[1]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[1]_i_19 
       (.I0(cfg_data[993]),
        .I1(cfg_data[961]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[929]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[897]),
        .O(\int_rdata_reg[1]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[1]_i_2 
       (.I0(cfg_data[1633]),
        .I1(cfg_data[1601]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1569]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1537]),
        .O(\int_rdata_reg[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[1]_i_20 
       (.I0(cfg_data[97]),
        .I1(cfg_data[65]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[33]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1]),
        .O(\int_rdata_reg[1]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[1]_i_21 
       (.I0(cfg_data[225]),
        .I1(cfg_data[193]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[161]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[129]),
        .O(\int_rdata_reg[1]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[1]_i_22 
       (.I0(cfg_data[353]),
        .I1(cfg_data[321]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[289]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[257]),
        .O(\int_rdata_reg[1]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[1]_i_23 
       (.I0(cfg_data[481]),
        .I1(cfg_data[449]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[417]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[385]),
        .O(\int_rdata_reg[1]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[20]_i_1 
       (.I0(\int_rdata_reg[20]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[20]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[20]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[20]_i_5_n_0 ),
        .O(int_data_mux[20]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[20]_i_12 
       (.I0(cfg_data[1140]),
        .I1(cfg_data[1108]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1076]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1044]),
        .O(\int_rdata_reg[20]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[20]_i_13 
       (.I0(cfg_data[1268]),
        .I1(cfg_data[1236]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1204]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1172]),
        .O(\int_rdata_reg[20]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[20]_i_14 
       (.I0(cfg_data[1396]),
        .I1(cfg_data[1364]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1332]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1300]),
        .O(\int_rdata_reg[20]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[20]_i_15 
       (.I0(cfg_data[1524]),
        .I1(cfg_data[1492]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1460]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1428]),
        .O(\int_rdata_reg[20]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[20]_i_16 
       (.I0(cfg_data[628]),
        .I1(cfg_data[596]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[564]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[532]),
        .O(\int_rdata_reg[20]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[20]_i_17 
       (.I0(cfg_data[756]),
        .I1(cfg_data[724]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[692]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[660]),
        .O(\int_rdata_reg[20]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[20]_i_18 
       (.I0(cfg_data[884]),
        .I1(cfg_data[852]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[820]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[788]),
        .O(\int_rdata_reg[20]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[20]_i_19 
       (.I0(cfg_data[1012]),
        .I1(cfg_data[980]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[948]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[916]),
        .O(\int_rdata_reg[20]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[20]_i_2 
       (.I0(cfg_data[1652]),
        .I1(cfg_data[1620]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1588]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1556]),
        .O(\int_rdata_reg[20]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[20]_i_20 
       (.I0(cfg_data[116]),
        .I1(cfg_data[84]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[52]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[20]),
        .O(\int_rdata_reg[20]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[20]_i_21 
       (.I0(cfg_data[244]),
        .I1(cfg_data[212]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[180]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[148]),
        .O(\int_rdata_reg[20]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[20]_i_22 
       (.I0(cfg_data[372]),
        .I1(cfg_data[340]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[308]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[276]),
        .O(\int_rdata_reg[20]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[20]_i_23 
       (.I0(cfg_data[500]),
        .I1(cfg_data[468]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[436]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[404]),
        .O(\int_rdata_reg[20]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[21]_i_1 
       (.I0(\int_rdata_reg[21]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[21]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[21]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[21]_i_5_n_0 ),
        .O(int_data_mux[21]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[21]_i_12 
       (.I0(cfg_data[1141]),
        .I1(cfg_data[1109]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1077]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1045]),
        .O(\int_rdata_reg[21]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[21]_i_13 
       (.I0(cfg_data[1269]),
        .I1(cfg_data[1237]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1205]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1173]),
        .O(\int_rdata_reg[21]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[21]_i_14 
       (.I0(cfg_data[1397]),
        .I1(cfg_data[1365]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1333]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1301]),
        .O(\int_rdata_reg[21]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[21]_i_15 
       (.I0(cfg_data[1525]),
        .I1(cfg_data[1493]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1461]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1429]),
        .O(\int_rdata_reg[21]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[21]_i_16 
       (.I0(cfg_data[629]),
        .I1(cfg_data[597]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[565]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[533]),
        .O(\int_rdata_reg[21]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[21]_i_17 
       (.I0(cfg_data[757]),
        .I1(cfg_data[725]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[693]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[661]),
        .O(\int_rdata_reg[21]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[21]_i_18 
       (.I0(cfg_data[885]),
        .I1(cfg_data[853]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[821]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[789]),
        .O(\int_rdata_reg[21]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[21]_i_19 
       (.I0(cfg_data[1013]),
        .I1(cfg_data[981]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[949]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[917]),
        .O(\int_rdata_reg[21]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[21]_i_2 
       (.I0(cfg_data[1653]),
        .I1(cfg_data[1621]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1589]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1557]),
        .O(\int_rdata_reg[21]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[21]_i_20 
       (.I0(cfg_data[117]),
        .I1(cfg_data[85]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[53]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[21]),
        .O(\int_rdata_reg[21]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[21]_i_21 
       (.I0(cfg_data[245]),
        .I1(cfg_data[213]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[181]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[149]),
        .O(\int_rdata_reg[21]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[21]_i_22 
       (.I0(cfg_data[373]),
        .I1(cfg_data[341]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[309]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[277]),
        .O(\int_rdata_reg[21]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[21]_i_23 
       (.I0(cfg_data[501]),
        .I1(cfg_data[469]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[437]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[405]),
        .O(\int_rdata_reg[21]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[22]_i_1 
       (.I0(\int_rdata_reg[22]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[22]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[22]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[22]_i_5_n_0 ),
        .O(int_data_mux[22]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[22]_i_12 
       (.I0(cfg_data[1142]),
        .I1(cfg_data[1110]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1078]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1046]),
        .O(\int_rdata_reg[22]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[22]_i_13 
       (.I0(cfg_data[1270]),
        .I1(cfg_data[1238]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1206]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1174]),
        .O(\int_rdata_reg[22]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[22]_i_14 
       (.I0(cfg_data[1398]),
        .I1(cfg_data[1366]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1334]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1302]),
        .O(\int_rdata_reg[22]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[22]_i_15 
       (.I0(cfg_data[1526]),
        .I1(cfg_data[1494]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1462]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1430]),
        .O(\int_rdata_reg[22]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[22]_i_16 
       (.I0(cfg_data[630]),
        .I1(cfg_data[598]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[566]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[534]),
        .O(\int_rdata_reg[22]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[22]_i_17 
       (.I0(cfg_data[758]),
        .I1(cfg_data[726]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[694]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[662]),
        .O(\int_rdata_reg[22]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[22]_i_18 
       (.I0(cfg_data[886]),
        .I1(cfg_data[854]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[822]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[790]),
        .O(\int_rdata_reg[22]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[22]_i_19 
       (.I0(cfg_data[1014]),
        .I1(cfg_data[982]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[950]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[918]),
        .O(\int_rdata_reg[22]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[22]_i_2 
       (.I0(cfg_data[1654]),
        .I1(cfg_data[1622]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1590]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1558]),
        .O(\int_rdata_reg[22]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[22]_i_20 
       (.I0(cfg_data[118]),
        .I1(cfg_data[86]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[54]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[22]),
        .O(\int_rdata_reg[22]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[22]_i_21 
       (.I0(cfg_data[246]),
        .I1(cfg_data[214]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[182]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[150]),
        .O(\int_rdata_reg[22]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[22]_i_22 
       (.I0(cfg_data[374]),
        .I1(cfg_data[342]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[310]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[278]),
        .O(\int_rdata_reg[22]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[22]_i_23 
       (.I0(cfg_data[502]),
        .I1(cfg_data[470]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[438]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[406]),
        .O(\int_rdata_reg[22]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[23]_i_1 
       (.I0(\int_rdata_reg[23]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[23]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[23]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[23]_i_5_n_0 ),
        .O(int_data_mux[23]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[23]_i_12 
       (.I0(cfg_data[1143]),
        .I1(cfg_data[1111]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1079]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1047]),
        .O(\int_rdata_reg[23]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[23]_i_13 
       (.I0(cfg_data[1271]),
        .I1(cfg_data[1239]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1207]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1175]),
        .O(\int_rdata_reg[23]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[23]_i_14 
       (.I0(cfg_data[1399]),
        .I1(cfg_data[1367]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1335]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1303]),
        .O(\int_rdata_reg[23]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[23]_i_15 
       (.I0(cfg_data[1527]),
        .I1(cfg_data[1495]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1463]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1431]),
        .O(\int_rdata_reg[23]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[23]_i_16 
       (.I0(cfg_data[631]),
        .I1(cfg_data[599]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[567]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[535]),
        .O(\int_rdata_reg[23]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[23]_i_17 
       (.I0(cfg_data[759]),
        .I1(cfg_data[727]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[695]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[663]),
        .O(\int_rdata_reg[23]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[23]_i_18 
       (.I0(cfg_data[887]),
        .I1(cfg_data[855]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[823]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[791]),
        .O(\int_rdata_reg[23]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[23]_i_19 
       (.I0(cfg_data[1015]),
        .I1(cfg_data[983]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[951]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[919]),
        .O(\int_rdata_reg[23]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[23]_i_2 
       (.I0(cfg_data[1655]),
        .I1(cfg_data[1623]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1591]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1559]),
        .O(\int_rdata_reg[23]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[23]_i_20 
       (.I0(cfg_data[119]),
        .I1(cfg_data[87]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[55]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[23]),
        .O(\int_rdata_reg[23]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[23]_i_21 
       (.I0(cfg_data[247]),
        .I1(cfg_data[215]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[183]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[151]),
        .O(\int_rdata_reg[23]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[23]_i_22 
       (.I0(cfg_data[375]),
        .I1(cfg_data[343]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[311]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[279]),
        .O(\int_rdata_reg[23]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[23]_i_23 
       (.I0(cfg_data[503]),
        .I1(cfg_data[471]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[439]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[407]),
        .O(\int_rdata_reg[23]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[24]_i_1 
       (.I0(\int_rdata_reg[24]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[24]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[24]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[24]_i_5_n_0 ),
        .O(int_data_mux[24]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[24]_i_12 
       (.I0(cfg_data[1144]),
        .I1(cfg_data[1112]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1080]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1048]),
        .O(\int_rdata_reg[24]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[24]_i_13 
       (.I0(cfg_data[1272]),
        .I1(cfg_data[1240]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1208]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1176]),
        .O(\int_rdata_reg[24]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[24]_i_14 
       (.I0(cfg_data[1400]),
        .I1(cfg_data[1368]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1336]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1304]),
        .O(\int_rdata_reg[24]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[24]_i_15 
       (.I0(cfg_data[1528]),
        .I1(cfg_data[1496]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1464]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1432]),
        .O(\int_rdata_reg[24]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[24]_i_16 
       (.I0(cfg_data[632]),
        .I1(cfg_data[600]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[568]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[536]),
        .O(\int_rdata_reg[24]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[24]_i_17 
       (.I0(cfg_data[760]),
        .I1(cfg_data[728]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[696]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[664]),
        .O(\int_rdata_reg[24]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[24]_i_18 
       (.I0(cfg_data[888]),
        .I1(cfg_data[856]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[824]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[792]),
        .O(\int_rdata_reg[24]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[24]_i_19 
       (.I0(cfg_data[1016]),
        .I1(cfg_data[984]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[952]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[920]),
        .O(\int_rdata_reg[24]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[24]_i_2 
       (.I0(cfg_data[1656]),
        .I1(cfg_data[1624]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1592]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1560]),
        .O(\int_rdata_reg[24]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[24]_i_20 
       (.I0(cfg_data[120]),
        .I1(cfg_data[88]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[56]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[24]),
        .O(\int_rdata_reg[24]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[24]_i_21 
       (.I0(cfg_data[248]),
        .I1(cfg_data[216]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[184]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[152]),
        .O(\int_rdata_reg[24]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[24]_i_22 
       (.I0(cfg_data[376]),
        .I1(cfg_data[344]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[312]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[280]),
        .O(\int_rdata_reg[24]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[24]_i_23 
       (.I0(cfg_data[504]),
        .I1(cfg_data[472]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[440]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[408]),
        .O(\int_rdata_reg[24]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[25]_i_1 
       (.I0(\int_rdata_reg[25]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[25]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[25]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[25]_i_5_n_0 ),
        .O(int_data_mux[25]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[25]_i_12 
       (.I0(cfg_data[1145]),
        .I1(cfg_data[1113]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1081]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1049]),
        .O(\int_rdata_reg[25]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[25]_i_13 
       (.I0(cfg_data[1273]),
        .I1(cfg_data[1241]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1209]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1177]),
        .O(\int_rdata_reg[25]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[25]_i_14 
       (.I0(cfg_data[1401]),
        .I1(cfg_data[1369]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1337]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1305]),
        .O(\int_rdata_reg[25]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[25]_i_15 
       (.I0(cfg_data[1529]),
        .I1(cfg_data[1497]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1465]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1433]),
        .O(\int_rdata_reg[25]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[25]_i_16 
       (.I0(cfg_data[633]),
        .I1(cfg_data[601]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[569]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[537]),
        .O(\int_rdata_reg[25]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[25]_i_17 
       (.I0(cfg_data[761]),
        .I1(cfg_data[729]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[697]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[665]),
        .O(\int_rdata_reg[25]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[25]_i_18 
       (.I0(cfg_data[889]),
        .I1(cfg_data[857]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[825]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[793]),
        .O(\int_rdata_reg[25]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[25]_i_19 
       (.I0(cfg_data[1017]),
        .I1(cfg_data[985]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[953]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[921]),
        .O(\int_rdata_reg[25]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[25]_i_2 
       (.I0(cfg_data[1657]),
        .I1(cfg_data[1625]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1593]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1561]),
        .O(\int_rdata_reg[25]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[25]_i_20 
       (.I0(cfg_data[121]),
        .I1(cfg_data[89]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[57]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[25]),
        .O(\int_rdata_reg[25]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[25]_i_21 
       (.I0(cfg_data[249]),
        .I1(cfg_data[217]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[185]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[153]),
        .O(\int_rdata_reg[25]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[25]_i_22 
       (.I0(cfg_data[377]),
        .I1(cfg_data[345]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[313]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[281]),
        .O(\int_rdata_reg[25]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[25]_i_23 
       (.I0(cfg_data[505]),
        .I1(cfg_data[473]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[441]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[409]),
        .O(\int_rdata_reg[25]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[26]_i_1 
       (.I0(\int_rdata_reg[26]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[26]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[26]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[26]_i_5_n_0 ),
        .O(int_data_mux[26]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[26]_i_12 
       (.I0(cfg_data[1146]),
        .I1(cfg_data[1114]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1082]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1050]),
        .O(\int_rdata_reg[26]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[26]_i_13 
       (.I0(cfg_data[1274]),
        .I1(cfg_data[1242]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1210]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1178]),
        .O(\int_rdata_reg[26]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[26]_i_14 
       (.I0(cfg_data[1402]),
        .I1(cfg_data[1370]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1338]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1306]),
        .O(\int_rdata_reg[26]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[26]_i_15 
       (.I0(cfg_data[1530]),
        .I1(cfg_data[1498]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1466]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1434]),
        .O(\int_rdata_reg[26]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[26]_i_16 
       (.I0(cfg_data[634]),
        .I1(cfg_data[602]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[570]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[538]),
        .O(\int_rdata_reg[26]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[26]_i_17 
       (.I0(cfg_data[762]),
        .I1(cfg_data[730]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[698]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[666]),
        .O(\int_rdata_reg[26]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[26]_i_18 
       (.I0(cfg_data[890]),
        .I1(cfg_data[858]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[826]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[794]),
        .O(\int_rdata_reg[26]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[26]_i_19 
       (.I0(cfg_data[1018]),
        .I1(cfg_data[986]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[954]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[922]),
        .O(\int_rdata_reg[26]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[26]_i_2 
       (.I0(cfg_data[1658]),
        .I1(cfg_data[1626]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1594]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1562]),
        .O(\int_rdata_reg[26]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[26]_i_20 
       (.I0(cfg_data[122]),
        .I1(cfg_data[90]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[58]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[26]),
        .O(\int_rdata_reg[26]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[26]_i_21 
       (.I0(cfg_data[250]),
        .I1(cfg_data[218]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[186]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[154]),
        .O(\int_rdata_reg[26]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[26]_i_22 
       (.I0(cfg_data[378]),
        .I1(cfg_data[346]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[314]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[282]),
        .O(\int_rdata_reg[26]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[26]_i_23 
       (.I0(cfg_data[506]),
        .I1(cfg_data[474]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[442]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[410]),
        .O(\int_rdata_reg[26]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[27]_i_1 
       (.I0(\int_rdata_reg[27]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[27]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[27]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[27]_i_5_n_0 ),
        .O(int_data_mux[27]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[27]_i_12 
       (.I0(cfg_data[1147]),
        .I1(cfg_data[1115]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1083]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1051]),
        .O(\int_rdata_reg[27]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[27]_i_13 
       (.I0(cfg_data[1275]),
        .I1(cfg_data[1243]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1211]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1179]),
        .O(\int_rdata_reg[27]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[27]_i_14 
       (.I0(cfg_data[1403]),
        .I1(cfg_data[1371]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1339]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1307]),
        .O(\int_rdata_reg[27]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[27]_i_15 
       (.I0(cfg_data[1531]),
        .I1(cfg_data[1499]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1467]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1435]),
        .O(\int_rdata_reg[27]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[27]_i_16 
       (.I0(cfg_data[635]),
        .I1(cfg_data[603]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[571]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[539]),
        .O(\int_rdata_reg[27]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[27]_i_17 
       (.I0(cfg_data[763]),
        .I1(cfg_data[731]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[699]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[667]),
        .O(\int_rdata_reg[27]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[27]_i_18 
       (.I0(cfg_data[891]),
        .I1(cfg_data[859]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[827]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[795]),
        .O(\int_rdata_reg[27]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[27]_i_19 
       (.I0(cfg_data[1019]),
        .I1(cfg_data[987]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[955]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[923]),
        .O(\int_rdata_reg[27]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[27]_i_2 
       (.I0(cfg_data[1659]),
        .I1(cfg_data[1627]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1595]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1563]),
        .O(\int_rdata_reg[27]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[27]_i_20 
       (.I0(cfg_data[123]),
        .I1(cfg_data[91]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[59]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[27]),
        .O(\int_rdata_reg[27]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[27]_i_21 
       (.I0(cfg_data[251]),
        .I1(cfg_data[219]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[187]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[155]),
        .O(\int_rdata_reg[27]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[27]_i_22 
       (.I0(cfg_data[379]),
        .I1(cfg_data[347]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[315]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[283]),
        .O(\int_rdata_reg[27]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[27]_i_23 
       (.I0(cfg_data[507]),
        .I1(cfg_data[475]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[443]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[411]),
        .O(\int_rdata_reg[27]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[28]_i_1 
       (.I0(\int_rdata_reg[28]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[28]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[28]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[28]_i_5_n_0 ),
        .O(int_data_mux[28]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[28]_i_12 
       (.I0(cfg_data[1148]),
        .I1(cfg_data[1116]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1084]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1052]),
        .O(\int_rdata_reg[28]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[28]_i_13 
       (.I0(cfg_data[1276]),
        .I1(cfg_data[1244]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1212]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1180]),
        .O(\int_rdata_reg[28]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[28]_i_14 
       (.I0(cfg_data[1404]),
        .I1(cfg_data[1372]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1340]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1308]),
        .O(\int_rdata_reg[28]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[28]_i_15 
       (.I0(cfg_data[1532]),
        .I1(cfg_data[1500]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1468]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1436]),
        .O(\int_rdata_reg[28]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[28]_i_16 
       (.I0(cfg_data[636]),
        .I1(cfg_data[604]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[572]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[540]),
        .O(\int_rdata_reg[28]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[28]_i_17 
       (.I0(cfg_data[764]),
        .I1(cfg_data[732]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[700]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[668]),
        .O(\int_rdata_reg[28]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[28]_i_18 
       (.I0(cfg_data[892]),
        .I1(cfg_data[860]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[828]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[796]),
        .O(\int_rdata_reg[28]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[28]_i_19 
       (.I0(cfg_data[1020]),
        .I1(cfg_data[988]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[956]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[924]),
        .O(\int_rdata_reg[28]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[28]_i_2 
       (.I0(cfg_data[1660]),
        .I1(cfg_data[1628]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1596]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1564]),
        .O(\int_rdata_reg[28]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[28]_i_20 
       (.I0(cfg_data[124]),
        .I1(cfg_data[92]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[60]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[28]),
        .O(\int_rdata_reg[28]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[28]_i_21 
       (.I0(cfg_data[252]),
        .I1(cfg_data[220]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[188]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[156]),
        .O(\int_rdata_reg[28]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[28]_i_22 
       (.I0(cfg_data[380]),
        .I1(cfg_data[348]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[316]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[284]),
        .O(\int_rdata_reg[28]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[28]_i_23 
       (.I0(cfg_data[508]),
        .I1(cfg_data[476]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[444]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[412]),
        .O(\int_rdata_reg[28]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[29]_i_1 
       (.I0(\int_rdata_reg[29]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[29]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[29]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[29]_i_5_n_0 ),
        .O(int_data_mux[29]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[29]_i_12 
       (.I0(cfg_data[1149]),
        .I1(cfg_data[1117]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1085]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1053]),
        .O(\int_rdata_reg[29]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[29]_i_13 
       (.I0(cfg_data[1277]),
        .I1(cfg_data[1245]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1213]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1181]),
        .O(\int_rdata_reg[29]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[29]_i_14 
       (.I0(cfg_data[1405]),
        .I1(cfg_data[1373]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1341]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1309]),
        .O(\int_rdata_reg[29]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[29]_i_15 
       (.I0(cfg_data[1533]),
        .I1(cfg_data[1501]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1469]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1437]),
        .O(\int_rdata_reg[29]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[29]_i_16 
       (.I0(cfg_data[637]),
        .I1(cfg_data[605]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[573]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[541]),
        .O(\int_rdata_reg[29]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[29]_i_17 
       (.I0(cfg_data[765]),
        .I1(cfg_data[733]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[701]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[669]),
        .O(\int_rdata_reg[29]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[29]_i_18 
       (.I0(cfg_data[893]),
        .I1(cfg_data[861]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[829]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[797]),
        .O(\int_rdata_reg[29]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[29]_i_19 
       (.I0(cfg_data[1021]),
        .I1(cfg_data[989]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[957]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[925]),
        .O(\int_rdata_reg[29]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[29]_i_2 
       (.I0(cfg_data[1661]),
        .I1(cfg_data[1629]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1597]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1565]),
        .O(\int_rdata_reg[29]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[29]_i_20 
       (.I0(cfg_data[125]),
        .I1(cfg_data[93]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[61]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[29]),
        .O(\int_rdata_reg[29]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[29]_i_21 
       (.I0(cfg_data[253]),
        .I1(cfg_data[221]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[189]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[157]),
        .O(\int_rdata_reg[29]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[29]_i_22 
       (.I0(cfg_data[381]),
        .I1(cfg_data[349]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[317]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[285]),
        .O(\int_rdata_reg[29]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[29]_i_23 
       (.I0(cfg_data[509]),
        .I1(cfg_data[477]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[445]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[413]),
        .O(\int_rdata_reg[29]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[2]_i_1 
       (.I0(\int_rdata_reg[2]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[2]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[2]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[2]_i_5_n_0 ),
        .O(int_data_mux[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[2]_i_12 
       (.I0(cfg_data[1122]),
        .I1(cfg_data[1090]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1058]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1026]),
        .O(\int_rdata_reg[2]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[2]_i_13 
       (.I0(cfg_data[1250]),
        .I1(cfg_data[1218]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1186]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1154]),
        .O(\int_rdata_reg[2]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[2]_i_14 
       (.I0(cfg_data[1378]),
        .I1(cfg_data[1346]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1314]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1282]),
        .O(\int_rdata_reg[2]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[2]_i_15 
       (.I0(cfg_data[1506]),
        .I1(cfg_data[1474]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1442]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1410]),
        .O(\int_rdata_reg[2]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[2]_i_16 
       (.I0(cfg_data[610]),
        .I1(cfg_data[578]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[546]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[514]),
        .O(\int_rdata_reg[2]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[2]_i_17 
       (.I0(cfg_data[738]),
        .I1(cfg_data[706]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[674]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[642]),
        .O(\int_rdata_reg[2]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[2]_i_18 
       (.I0(cfg_data[866]),
        .I1(cfg_data[834]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[802]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[770]),
        .O(\int_rdata_reg[2]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[2]_i_19 
       (.I0(cfg_data[994]),
        .I1(cfg_data[962]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[930]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[898]),
        .O(\int_rdata_reg[2]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[2]_i_2 
       (.I0(cfg_data[1634]),
        .I1(cfg_data[1602]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1570]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1538]),
        .O(\int_rdata_reg[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[2]_i_20 
       (.I0(cfg_data[98]),
        .I1(cfg_data[66]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[34]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[2]),
        .O(\int_rdata_reg[2]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[2]_i_21 
       (.I0(cfg_data[226]),
        .I1(cfg_data[194]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[162]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[130]),
        .O(\int_rdata_reg[2]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[2]_i_22 
       (.I0(cfg_data[354]),
        .I1(cfg_data[322]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[290]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[258]),
        .O(\int_rdata_reg[2]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[2]_i_23 
       (.I0(cfg_data[482]),
        .I1(cfg_data[450]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[418]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[386]),
        .O(\int_rdata_reg[2]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[30]_i_1 
       (.I0(\int_rdata_reg[30]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[30]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[30]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[30]_i_5_n_0 ),
        .O(int_data_mux[30]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[30]_i_12 
       (.I0(cfg_data[1150]),
        .I1(cfg_data[1118]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1086]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1054]),
        .O(\int_rdata_reg[30]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[30]_i_13 
       (.I0(cfg_data[1278]),
        .I1(cfg_data[1246]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1214]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1182]),
        .O(\int_rdata_reg[30]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[30]_i_14 
       (.I0(cfg_data[1406]),
        .I1(cfg_data[1374]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1342]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1310]),
        .O(\int_rdata_reg[30]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[30]_i_15 
       (.I0(cfg_data[1534]),
        .I1(cfg_data[1502]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1470]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1438]),
        .O(\int_rdata_reg[30]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[30]_i_16 
       (.I0(cfg_data[638]),
        .I1(cfg_data[606]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[574]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[542]),
        .O(\int_rdata_reg[30]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[30]_i_17 
       (.I0(cfg_data[766]),
        .I1(cfg_data[734]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[702]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[670]),
        .O(\int_rdata_reg[30]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[30]_i_18 
       (.I0(cfg_data[894]),
        .I1(cfg_data[862]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[830]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[798]),
        .O(\int_rdata_reg[30]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[30]_i_19 
       (.I0(cfg_data[1022]),
        .I1(cfg_data[990]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[958]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[926]),
        .O(\int_rdata_reg[30]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[30]_i_2 
       (.I0(cfg_data[1662]),
        .I1(cfg_data[1630]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1598]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1566]),
        .O(\int_rdata_reg[30]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[30]_i_20 
       (.I0(cfg_data[126]),
        .I1(cfg_data[94]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[62]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[30]),
        .O(\int_rdata_reg[30]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[30]_i_21 
       (.I0(cfg_data[254]),
        .I1(cfg_data[222]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[190]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[158]),
        .O(\int_rdata_reg[30]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[30]_i_22 
       (.I0(cfg_data[382]),
        .I1(cfg_data[350]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[318]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[286]),
        .O(\int_rdata_reg[30]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[30]_i_23 
       (.I0(cfg_data[510]),
        .I1(cfg_data[478]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[446]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[414]),
        .O(\int_rdata_reg[30]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[31]_i_1 
       (.I0(\int_rdata_reg[31]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[31]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[31]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[31]_i_5_n_0 ),
        .O(int_data_mux[31]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[31]_i_12 
       (.I0(cfg_data[1151]),
        .I1(cfg_data[1119]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1087]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1055]),
        .O(\int_rdata_reg[31]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[31]_i_13 
       (.I0(cfg_data[1279]),
        .I1(cfg_data[1247]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1215]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1183]),
        .O(\int_rdata_reg[31]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[31]_i_14 
       (.I0(cfg_data[1407]),
        .I1(cfg_data[1375]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1343]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1311]),
        .O(\int_rdata_reg[31]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[31]_i_15 
       (.I0(cfg_data[1535]),
        .I1(cfg_data[1503]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1471]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1439]),
        .O(\int_rdata_reg[31]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[31]_i_16 
       (.I0(cfg_data[639]),
        .I1(cfg_data[607]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[575]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[543]),
        .O(\int_rdata_reg[31]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[31]_i_17 
       (.I0(cfg_data[767]),
        .I1(cfg_data[735]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[703]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[671]),
        .O(\int_rdata_reg[31]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[31]_i_18 
       (.I0(cfg_data[895]),
        .I1(cfg_data[863]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[831]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[799]),
        .O(\int_rdata_reg[31]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[31]_i_19 
       (.I0(cfg_data[1023]),
        .I1(cfg_data[991]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[959]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[927]),
        .O(\int_rdata_reg[31]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[31]_i_2 
       (.I0(cfg_data[1663]),
        .I1(cfg_data[1631]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1599]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1567]),
        .O(\int_rdata_reg[31]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[31]_i_20 
       (.I0(cfg_data[127]),
        .I1(cfg_data[95]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[63]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[31]),
        .O(\int_rdata_reg[31]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[31]_i_21 
       (.I0(cfg_data[255]),
        .I1(cfg_data[223]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[191]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[159]),
        .O(\int_rdata_reg[31]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[31]_i_22 
       (.I0(cfg_data[383]),
        .I1(cfg_data[351]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[319]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[287]),
        .O(\int_rdata_reg[31]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[31]_i_23 
       (.I0(cfg_data[511]),
        .I1(cfg_data[479]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[447]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[415]),
        .O(\int_rdata_reg[31]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[3]_i_1 
       (.I0(\int_rdata_reg[3]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[3]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[3]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[3]_i_5_n_0 ),
        .O(int_data_mux[3]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[3]_i_12 
       (.I0(cfg_data[1123]),
        .I1(cfg_data[1091]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1059]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1027]),
        .O(\int_rdata_reg[3]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[3]_i_13 
       (.I0(cfg_data[1251]),
        .I1(cfg_data[1219]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1187]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1155]),
        .O(\int_rdata_reg[3]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[3]_i_14 
       (.I0(cfg_data[1379]),
        .I1(cfg_data[1347]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1315]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1283]),
        .O(\int_rdata_reg[3]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[3]_i_15 
       (.I0(cfg_data[1507]),
        .I1(cfg_data[1475]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1443]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1411]),
        .O(\int_rdata_reg[3]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[3]_i_16 
       (.I0(cfg_data[611]),
        .I1(cfg_data[579]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[547]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[515]),
        .O(\int_rdata_reg[3]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[3]_i_17 
       (.I0(cfg_data[739]),
        .I1(cfg_data[707]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[675]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[643]),
        .O(\int_rdata_reg[3]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[3]_i_18 
       (.I0(cfg_data[867]),
        .I1(cfg_data[835]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[803]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[771]),
        .O(\int_rdata_reg[3]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[3]_i_19 
       (.I0(cfg_data[995]),
        .I1(cfg_data[963]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[931]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[899]),
        .O(\int_rdata_reg[3]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[3]_i_2 
       (.I0(cfg_data[1635]),
        .I1(cfg_data[1603]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1571]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1539]),
        .O(\int_rdata_reg[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[3]_i_20 
       (.I0(cfg_data[99]),
        .I1(cfg_data[67]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[35]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[3]),
        .O(\int_rdata_reg[3]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[3]_i_21 
       (.I0(cfg_data[227]),
        .I1(cfg_data[195]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[163]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[131]),
        .O(\int_rdata_reg[3]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[3]_i_22 
       (.I0(cfg_data[355]),
        .I1(cfg_data[323]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[291]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[259]),
        .O(\int_rdata_reg[3]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[3]_i_23 
       (.I0(cfg_data[483]),
        .I1(cfg_data[451]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[419]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[387]),
        .O(\int_rdata_reg[3]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[4]_i_1 
       (.I0(\int_rdata_reg[4]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[4]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[4]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[4]_i_5_n_0 ),
        .O(int_data_mux[4]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[4]_i_12 
       (.I0(cfg_data[1124]),
        .I1(cfg_data[1092]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1060]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1028]),
        .O(\int_rdata_reg[4]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[4]_i_13 
       (.I0(cfg_data[1252]),
        .I1(cfg_data[1220]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1188]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1156]),
        .O(\int_rdata_reg[4]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[4]_i_14 
       (.I0(cfg_data[1380]),
        .I1(cfg_data[1348]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1316]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1284]),
        .O(\int_rdata_reg[4]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[4]_i_15 
       (.I0(cfg_data[1508]),
        .I1(cfg_data[1476]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1444]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1412]),
        .O(\int_rdata_reg[4]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[4]_i_16 
       (.I0(cfg_data[612]),
        .I1(cfg_data[580]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[548]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[516]),
        .O(\int_rdata_reg[4]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[4]_i_17 
       (.I0(cfg_data[740]),
        .I1(cfg_data[708]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[676]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[644]),
        .O(\int_rdata_reg[4]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[4]_i_18 
       (.I0(cfg_data[868]),
        .I1(cfg_data[836]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[804]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[772]),
        .O(\int_rdata_reg[4]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[4]_i_19 
       (.I0(cfg_data[996]),
        .I1(cfg_data[964]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[932]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[900]),
        .O(\int_rdata_reg[4]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[4]_i_2 
       (.I0(cfg_data[1636]),
        .I1(cfg_data[1604]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1572]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1540]),
        .O(\int_rdata_reg[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[4]_i_20 
       (.I0(cfg_data[100]),
        .I1(cfg_data[68]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[36]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[4]),
        .O(\int_rdata_reg[4]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[4]_i_21 
       (.I0(cfg_data[228]),
        .I1(cfg_data[196]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[164]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[132]),
        .O(\int_rdata_reg[4]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[4]_i_22 
       (.I0(cfg_data[356]),
        .I1(cfg_data[324]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[292]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[260]),
        .O(\int_rdata_reg[4]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[4]_i_23 
       (.I0(cfg_data[484]),
        .I1(cfg_data[452]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[420]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[388]),
        .O(\int_rdata_reg[4]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[5]_i_1 
       (.I0(\int_rdata_reg[5]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[5]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[5]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[5]_i_5_n_0 ),
        .O(int_data_mux[5]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[5]_i_12 
       (.I0(cfg_data[1125]),
        .I1(cfg_data[1093]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1061]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1029]),
        .O(\int_rdata_reg[5]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[5]_i_13 
       (.I0(cfg_data[1253]),
        .I1(cfg_data[1221]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1189]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1157]),
        .O(\int_rdata_reg[5]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[5]_i_14 
       (.I0(cfg_data[1381]),
        .I1(cfg_data[1349]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1317]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1285]),
        .O(\int_rdata_reg[5]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[5]_i_15 
       (.I0(cfg_data[1509]),
        .I1(cfg_data[1477]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1445]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1413]),
        .O(\int_rdata_reg[5]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[5]_i_16 
       (.I0(cfg_data[613]),
        .I1(cfg_data[581]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[549]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[517]),
        .O(\int_rdata_reg[5]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[5]_i_17 
       (.I0(cfg_data[741]),
        .I1(cfg_data[709]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[677]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[645]),
        .O(\int_rdata_reg[5]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[5]_i_18 
       (.I0(cfg_data[869]),
        .I1(cfg_data[837]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[805]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[773]),
        .O(\int_rdata_reg[5]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[5]_i_19 
       (.I0(cfg_data[997]),
        .I1(cfg_data[965]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[933]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[901]),
        .O(\int_rdata_reg[5]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[5]_i_2 
       (.I0(cfg_data[1637]),
        .I1(cfg_data[1605]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1573]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1541]),
        .O(\int_rdata_reg[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[5]_i_20 
       (.I0(cfg_data[101]),
        .I1(cfg_data[69]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[37]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[5]),
        .O(\int_rdata_reg[5]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[5]_i_21 
       (.I0(cfg_data[229]),
        .I1(cfg_data[197]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[165]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[133]),
        .O(\int_rdata_reg[5]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[5]_i_22 
       (.I0(cfg_data[357]),
        .I1(cfg_data[325]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[293]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[261]),
        .O(\int_rdata_reg[5]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[5]_i_23 
       (.I0(cfg_data[485]),
        .I1(cfg_data[453]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[421]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[389]),
        .O(\int_rdata_reg[5]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[6]_i_1 
       (.I0(\int_rdata_reg[6]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[6]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[6]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[6]_i_5_n_0 ),
        .O(int_data_mux[6]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[6]_i_12 
       (.I0(cfg_data[1126]),
        .I1(cfg_data[1094]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1062]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1030]),
        .O(\int_rdata_reg[6]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[6]_i_13 
       (.I0(cfg_data[1254]),
        .I1(cfg_data[1222]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1190]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1158]),
        .O(\int_rdata_reg[6]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[6]_i_14 
       (.I0(cfg_data[1382]),
        .I1(cfg_data[1350]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1318]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1286]),
        .O(\int_rdata_reg[6]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[6]_i_15 
       (.I0(cfg_data[1510]),
        .I1(cfg_data[1478]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1446]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1414]),
        .O(\int_rdata_reg[6]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[6]_i_16 
       (.I0(cfg_data[614]),
        .I1(cfg_data[582]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[550]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[518]),
        .O(\int_rdata_reg[6]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[6]_i_17 
       (.I0(cfg_data[742]),
        .I1(cfg_data[710]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[678]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[646]),
        .O(\int_rdata_reg[6]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[6]_i_18 
       (.I0(cfg_data[870]),
        .I1(cfg_data[838]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[806]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[774]),
        .O(\int_rdata_reg[6]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[6]_i_19 
       (.I0(cfg_data[998]),
        .I1(cfg_data[966]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[934]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[902]),
        .O(\int_rdata_reg[6]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[6]_i_2 
       (.I0(cfg_data[1638]),
        .I1(cfg_data[1606]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1574]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1542]),
        .O(\int_rdata_reg[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[6]_i_20 
       (.I0(cfg_data[102]),
        .I1(cfg_data[70]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[38]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[6]),
        .O(\int_rdata_reg[6]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[6]_i_21 
       (.I0(cfg_data[230]),
        .I1(cfg_data[198]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[166]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[134]),
        .O(\int_rdata_reg[6]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[6]_i_22 
       (.I0(cfg_data[358]),
        .I1(cfg_data[326]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[294]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[262]),
        .O(\int_rdata_reg[6]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[6]_i_23 
       (.I0(cfg_data[486]),
        .I1(cfg_data[454]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[422]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[390]),
        .O(\int_rdata_reg[6]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[7]_i_1 
       (.I0(\int_rdata_reg[7]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[7]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[7]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[7]_i_5_n_0 ),
        .O(int_data_mux[7]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[7]_i_12 
       (.I0(cfg_data[1127]),
        .I1(cfg_data[1095]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1063]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1031]),
        .O(\int_rdata_reg[7]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[7]_i_13 
       (.I0(cfg_data[1255]),
        .I1(cfg_data[1223]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1191]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1159]),
        .O(\int_rdata_reg[7]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[7]_i_14 
       (.I0(cfg_data[1383]),
        .I1(cfg_data[1351]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1319]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1287]),
        .O(\int_rdata_reg[7]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[7]_i_15 
       (.I0(cfg_data[1511]),
        .I1(cfg_data[1479]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1447]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1415]),
        .O(\int_rdata_reg[7]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[7]_i_16 
       (.I0(cfg_data[615]),
        .I1(cfg_data[583]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[551]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[519]),
        .O(\int_rdata_reg[7]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[7]_i_17 
       (.I0(cfg_data[743]),
        .I1(cfg_data[711]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[679]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[647]),
        .O(\int_rdata_reg[7]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[7]_i_18 
       (.I0(cfg_data[871]),
        .I1(cfg_data[839]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[807]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[775]),
        .O(\int_rdata_reg[7]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[7]_i_19 
       (.I0(cfg_data[999]),
        .I1(cfg_data[967]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[935]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[903]),
        .O(\int_rdata_reg[7]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[7]_i_2 
       (.I0(cfg_data[1639]),
        .I1(cfg_data[1607]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1575]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1543]),
        .O(\int_rdata_reg[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[7]_i_20 
       (.I0(cfg_data[103]),
        .I1(cfg_data[71]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[39]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[7]),
        .O(\int_rdata_reg[7]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[7]_i_21 
       (.I0(cfg_data[231]),
        .I1(cfg_data[199]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[167]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[135]),
        .O(\int_rdata_reg[7]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[7]_i_22 
       (.I0(cfg_data[359]),
        .I1(cfg_data[327]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[295]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[263]),
        .O(\int_rdata_reg[7]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[7]_i_23 
       (.I0(cfg_data[487]),
        .I1(cfg_data[455]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[423]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[391]),
        .O(\int_rdata_reg[7]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[8]_i_1 
       (.I0(\int_rdata_reg[8]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[8]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[8]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[8]_i_5_n_0 ),
        .O(int_data_mux[8]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[8]_i_12 
       (.I0(cfg_data[1128]),
        .I1(cfg_data[1096]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1064]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1032]),
        .O(\int_rdata_reg[8]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[8]_i_13 
       (.I0(cfg_data[1256]),
        .I1(cfg_data[1224]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1192]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1160]),
        .O(\int_rdata_reg[8]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[8]_i_14 
       (.I0(cfg_data[1384]),
        .I1(cfg_data[1352]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1320]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1288]),
        .O(\int_rdata_reg[8]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[8]_i_15 
       (.I0(cfg_data[1512]),
        .I1(cfg_data[1480]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1448]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1416]),
        .O(\int_rdata_reg[8]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[8]_i_16 
       (.I0(cfg_data[616]),
        .I1(cfg_data[584]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[552]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[520]),
        .O(\int_rdata_reg[8]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[8]_i_17 
       (.I0(cfg_data[744]),
        .I1(cfg_data[712]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[680]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[648]),
        .O(\int_rdata_reg[8]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[8]_i_18 
       (.I0(cfg_data[872]),
        .I1(cfg_data[840]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[808]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[776]),
        .O(\int_rdata_reg[8]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[8]_i_19 
       (.I0(cfg_data[1000]),
        .I1(cfg_data[968]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[936]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[904]),
        .O(\int_rdata_reg[8]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[8]_i_2 
       (.I0(cfg_data[1640]),
        .I1(cfg_data[1608]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1576]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1544]),
        .O(\int_rdata_reg[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[8]_i_20 
       (.I0(cfg_data[104]),
        .I1(cfg_data[72]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[40]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[8]),
        .O(\int_rdata_reg[8]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[8]_i_21 
       (.I0(cfg_data[232]),
        .I1(cfg_data[200]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[168]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[136]),
        .O(\int_rdata_reg[8]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[8]_i_22 
       (.I0(cfg_data[360]),
        .I1(cfg_data[328]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[296]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[264]),
        .O(\int_rdata_reg[8]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[8]_i_23 
       (.I0(cfg_data[488]),
        .I1(cfg_data[456]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[424]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[392]),
        .O(\int_rdata_reg[8]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[9]_i_1 
       (.I0(\int_rdata_reg[9]_i_2_n_0 ),
        .I1(\int_rdata_reg_reg[9]_i_3_n_0 ),
        .I2(s_axi_araddr[5]),
        .I3(\int_rdata_reg_reg[9]_i_4_n_0 ),
        .I4(s_axi_araddr[4]),
        .I5(\int_rdata_reg_reg[9]_i_5_n_0 ),
        .O(int_data_mux[9]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[9]_i_12 
       (.I0(cfg_data[1129]),
        .I1(cfg_data[1097]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1065]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1033]),
        .O(\int_rdata_reg[9]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[9]_i_13 
       (.I0(cfg_data[1257]),
        .I1(cfg_data[1225]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1193]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1161]),
        .O(\int_rdata_reg[9]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[9]_i_14 
       (.I0(cfg_data[1385]),
        .I1(cfg_data[1353]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1321]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1289]),
        .O(\int_rdata_reg[9]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[9]_i_15 
       (.I0(cfg_data[1513]),
        .I1(cfg_data[1481]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1449]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1417]),
        .O(\int_rdata_reg[9]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[9]_i_16 
       (.I0(cfg_data[617]),
        .I1(cfg_data[585]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[553]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[521]),
        .O(\int_rdata_reg[9]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[9]_i_17 
       (.I0(cfg_data[745]),
        .I1(cfg_data[713]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[681]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[649]),
        .O(\int_rdata_reg[9]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[9]_i_18 
       (.I0(cfg_data[873]),
        .I1(cfg_data[841]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[809]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[777]),
        .O(\int_rdata_reg[9]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[9]_i_19 
       (.I0(cfg_data[1001]),
        .I1(cfg_data[969]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[937]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[905]),
        .O(\int_rdata_reg[9]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[9]_i_2 
       (.I0(cfg_data[1641]),
        .I1(cfg_data[1609]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[1577]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[1545]),
        .O(\int_rdata_reg[9]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[9]_i_20 
       (.I0(cfg_data[105]),
        .I1(cfg_data[73]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[41]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[9]),
        .O(\int_rdata_reg[9]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[9]_i_21 
       (.I0(cfg_data[233]),
        .I1(cfg_data[201]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[169]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[137]),
        .O(\int_rdata_reg[9]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[9]_i_22 
       (.I0(cfg_data[361]),
        .I1(cfg_data[329]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[297]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[265]),
        .O(\int_rdata_reg[9]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \int_rdata_reg[9]_i_23 
       (.I0(cfg_data[489]),
        .I1(cfg_data[457]),
        .I2(s_axi_araddr[1]),
        .I3(cfg_data[425]),
        .I4(s_axi_araddr[0]),
        .I5(cfg_data[393]),
        .O(\int_rdata_reg[9]_i_23_n_0 ));
  FDRE \int_rdata_reg_reg[0] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[0]),
        .Q(s_axi_rdata[0]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[0]_i_10 
       (.I0(\int_rdata_reg[0]_i_20_n_0 ),
        .I1(\int_rdata_reg[0]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[0]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[0]_i_11 
       (.I0(\int_rdata_reg[0]_i_22_n_0 ),
        .I1(\int_rdata_reg[0]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[0]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[0]_i_3 
       (.I0(\int_rdata_reg_reg[0]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[0]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[0]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[0]_i_4 
       (.I0(\int_rdata_reg_reg[0]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[0]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[0]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[0]_i_5 
       (.I0(\int_rdata_reg_reg[0]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[0]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[0]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[0]_i_6 
       (.I0(\int_rdata_reg[0]_i_12_n_0 ),
        .I1(\int_rdata_reg[0]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[0]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[0]_i_7 
       (.I0(\int_rdata_reg[0]_i_14_n_0 ),
        .I1(\int_rdata_reg[0]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[0]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[0]_i_8 
       (.I0(\int_rdata_reg[0]_i_16_n_0 ),
        .I1(\int_rdata_reg[0]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[0]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[0]_i_9 
       (.I0(\int_rdata_reg[0]_i_18_n_0 ),
        .I1(\int_rdata_reg[0]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[0]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[10] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[10]),
        .Q(s_axi_rdata[10]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[10]_i_10 
       (.I0(\int_rdata_reg[10]_i_20_n_0 ),
        .I1(\int_rdata_reg[10]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[10]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[10]_i_11 
       (.I0(\int_rdata_reg[10]_i_22_n_0 ),
        .I1(\int_rdata_reg[10]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[10]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[10]_i_3 
       (.I0(\int_rdata_reg_reg[10]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[10]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[10]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[10]_i_4 
       (.I0(\int_rdata_reg_reg[10]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[10]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[10]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[10]_i_5 
       (.I0(\int_rdata_reg_reg[10]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[10]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[10]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[10]_i_6 
       (.I0(\int_rdata_reg[10]_i_12_n_0 ),
        .I1(\int_rdata_reg[10]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[10]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[10]_i_7 
       (.I0(\int_rdata_reg[10]_i_14_n_0 ),
        .I1(\int_rdata_reg[10]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[10]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[10]_i_8 
       (.I0(\int_rdata_reg[10]_i_16_n_0 ),
        .I1(\int_rdata_reg[10]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[10]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[10]_i_9 
       (.I0(\int_rdata_reg[10]_i_18_n_0 ),
        .I1(\int_rdata_reg[10]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[10]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[11] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[11]),
        .Q(s_axi_rdata[11]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[11]_i_10 
       (.I0(\int_rdata_reg[11]_i_20_n_0 ),
        .I1(\int_rdata_reg[11]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[11]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[11]_i_11 
       (.I0(\int_rdata_reg[11]_i_22_n_0 ),
        .I1(\int_rdata_reg[11]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[11]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[11]_i_3 
       (.I0(\int_rdata_reg_reg[11]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[11]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[11]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[11]_i_4 
       (.I0(\int_rdata_reg_reg[11]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[11]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[11]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[11]_i_5 
       (.I0(\int_rdata_reg_reg[11]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[11]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[11]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[11]_i_6 
       (.I0(\int_rdata_reg[11]_i_12_n_0 ),
        .I1(\int_rdata_reg[11]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[11]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[11]_i_7 
       (.I0(\int_rdata_reg[11]_i_14_n_0 ),
        .I1(\int_rdata_reg[11]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[11]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[11]_i_8 
       (.I0(\int_rdata_reg[11]_i_16_n_0 ),
        .I1(\int_rdata_reg[11]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[11]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[11]_i_9 
       (.I0(\int_rdata_reg[11]_i_18_n_0 ),
        .I1(\int_rdata_reg[11]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[11]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[12] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[12]),
        .Q(s_axi_rdata[12]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[12]_i_10 
       (.I0(\int_rdata_reg[12]_i_20_n_0 ),
        .I1(\int_rdata_reg[12]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[12]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[12]_i_11 
       (.I0(\int_rdata_reg[12]_i_22_n_0 ),
        .I1(\int_rdata_reg[12]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[12]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[12]_i_3 
       (.I0(\int_rdata_reg_reg[12]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[12]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[12]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[12]_i_4 
       (.I0(\int_rdata_reg_reg[12]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[12]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[12]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[12]_i_5 
       (.I0(\int_rdata_reg_reg[12]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[12]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[12]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[12]_i_6 
       (.I0(\int_rdata_reg[12]_i_12_n_0 ),
        .I1(\int_rdata_reg[12]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[12]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[12]_i_7 
       (.I0(\int_rdata_reg[12]_i_14_n_0 ),
        .I1(\int_rdata_reg[12]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[12]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[12]_i_8 
       (.I0(\int_rdata_reg[12]_i_16_n_0 ),
        .I1(\int_rdata_reg[12]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[12]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[12]_i_9 
       (.I0(\int_rdata_reg[12]_i_18_n_0 ),
        .I1(\int_rdata_reg[12]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[12]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[13] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[13]),
        .Q(s_axi_rdata[13]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[13]_i_10 
       (.I0(\int_rdata_reg[13]_i_20_n_0 ),
        .I1(\int_rdata_reg[13]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[13]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[13]_i_11 
       (.I0(\int_rdata_reg[13]_i_22_n_0 ),
        .I1(\int_rdata_reg[13]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[13]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[13]_i_3 
       (.I0(\int_rdata_reg_reg[13]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[13]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[13]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[13]_i_4 
       (.I0(\int_rdata_reg_reg[13]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[13]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[13]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[13]_i_5 
       (.I0(\int_rdata_reg_reg[13]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[13]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[13]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[13]_i_6 
       (.I0(\int_rdata_reg[13]_i_12_n_0 ),
        .I1(\int_rdata_reg[13]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[13]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[13]_i_7 
       (.I0(\int_rdata_reg[13]_i_14_n_0 ),
        .I1(\int_rdata_reg[13]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[13]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[13]_i_8 
       (.I0(\int_rdata_reg[13]_i_16_n_0 ),
        .I1(\int_rdata_reg[13]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[13]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[13]_i_9 
       (.I0(\int_rdata_reg[13]_i_18_n_0 ),
        .I1(\int_rdata_reg[13]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[13]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[14] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[14]),
        .Q(s_axi_rdata[14]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[14]_i_10 
       (.I0(\int_rdata_reg[14]_i_20_n_0 ),
        .I1(\int_rdata_reg[14]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[14]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[14]_i_11 
       (.I0(\int_rdata_reg[14]_i_22_n_0 ),
        .I1(\int_rdata_reg[14]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[14]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[14]_i_3 
       (.I0(\int_rdata_reg_reg[14]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[14]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[14]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[14]_i_4 
       (.I0(\int_rdata_reg_reg[14]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[14]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[14]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[14]_i_5 
       (.I0(\int_rdata_reg_reg[14]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[14]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[14]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[14]_i_6 
       (.I0(\int_rdata_reg[14]_i_12_n_0 ),
        .I1(\int_rdata_reg[14]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[14]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[14]_i_7 
       (.I0(\int_rdata_reg[14]_i_14_n_0 ),
        .I1(\int_rdata_reg[14]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[14]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[14]_i_8 
       (.I0(\int_rdata_reg[14]_i_16_n_0 ),
        .I1(\int_rdata_reg[14]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[14]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[14]_i_9 
       (.I0(\int_rdata_reg[14]_i_18_n_0 ),
        .I1(\int_rdata_reg[14]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[14]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[15] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[15]),
        .Q(s_axi_rdata[15]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[15]_i_10 
       (.I0(\int_rdata_reg[15]_i_20_n_0 ),
        .I1(\int_rdata_reg[15]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[15]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[15]_i_11 
       (.I0(\int_rdata_reg[15]_i_22_n_0 ),
        .I1(\int_rdata_reg[15]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[15]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[15]_i_3 
       (.I0(\int_rdata_reg_reg[15]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[15]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[15]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[15]_i_4 
       (.I0(\int_rdata_reg_reg[15]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[15]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[15]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[15]_i_5 
       (.I0(\int_rdata_reg_reg[15]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[15]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[15]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[15]_i_6 
       (.I0(\int_rdata_reg[15]_i_12_n_0 ),
        .I1(\int_rdata_reg[15]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[15]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[15]_i_7 
       (.I0(\int_rdata_reg[15]_i_14_n_0 ),
        .I1(\int_rdata_reg[15]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[15]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[15]_i_8 
       (.I0(\int_rdata_reg[15]_i_16_n_0 ),
        .I1(\int_rdata_reg[15]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[15]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[15]_i_9 
       (.I0(\int_rdata_reg[15]_i_18_n_0 ),
        .I1(\int_rdata_reg[15]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[15]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[16] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[16]),
        .Q(s_axi_rdata[16]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[16]_i_10 
       (.I0(\int_rdata_reg[16]_i_20_n_0 ),
        .I1(\int_rdata_reg[16]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[16]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[16]_i_11 
       (.I0(\int_rdata_reg[16]_i_22_n_0 ),
        .I1(\int_rdata_reg[16]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[16]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[16]_i_3 
       (.I0(\int_rdata_reg_reg[16]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[16]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[16]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[16]_i_4 
       (.I0(\int_rdata_reg_reg[16]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[16]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[16]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[16]_i_5 
       (.I0(\int_rdata_reg_reg[16]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[16]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[16]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[16]_i_6 
       (.I0(\int_rdata_reg[16]_i_12_n_0 ),
        .I1(\int_rdata_reg[16]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[16]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[16]_i_7 
       (.I0(\int_rdata_reg[16]_i_14_n_0 ),
        .I1(\int_rdata_reg[16]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[16]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[16]_i_8 
       (.I0(\int_rdata_reg[16]_i_16_n_0 ),
        .I1(\int_rdata_reg[16]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[16]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[16]_i_9 
       (.I0(\int_rdata_reg[16]_i_18_n_0 ),
        .I1(\int_rdata_reg[16]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[16]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[17] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[17]),
        .Q(s_axi_rdata[17]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[17]_i_10 
       (.I0(\int_rdata_reg[17]_i_20_n_0 ),
        .I1(\int_rdata_reg[17]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[17]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[17]_i_11 
       (.I0(\int_rdata_reg[17]_i_22_n_0 ),
        .I1(\int_rdata_reg[17]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[17]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[17]_i_3 
       (.I0(\int_rdata_reg_reg[17]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[17]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[17]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[17]_i_4 
       (.I0(\int_rdata_reg_reg[17]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[17]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[17]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[17]_i_5 
       (.I0(\int_rdata_reg_reg[17]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[17]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[17]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[17]_i_6 
       (.I0(\int_rdata_reg[17]_i_12_n_0 ),
        .I1(\int_rdata_reg[17]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[17]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[17]_i_7 
       (.I0(\int_rdata_reg[17]_i_14_n_0 ),
        .I1(\int_rdata_reg[17]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[17]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[17]_i_8 
       (.I0(\int_rdata_reg[17]_i_16_n_0 ),
        .I1(\int_rdata_reg[17]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[17]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[17]_i_9 
       (.I0(\int_rdata_reg[17]_i_18_n_0 ),
        .I1(\int_rdata_reg[17]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[17]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[18] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[18]),
        .Q(s_axi_rdata[18]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[18]_i_10 
       (.I0(\int_rdata_reg[18]_i_20_n_0 ),
        .I1(\int_rdata_reg[18]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[18]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[18]_i_11 
       (.I0(\int_rdata_reg[18]_i_22_n_0 ),
        .I1(\int_rdata_reg[18]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[18]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[18]_i_3 
       (.I0(\int_rdata_reg_reg[18]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[18]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[18]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[18]_i_4 
       (.I0(\int_rdata_reg_reg[18]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[18]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[18]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[18]_i_5 
       (.I0(\int_rdata_reg_reg[18]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[18]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[18]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[18]_i_6 
       (.I0(\int_rdata_reg[18]_i_12_n_0 ),
        .I1(\int_rdata_reg[18]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[18]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[18]_i_7 
       (.I0(\int_rdata_reg[18]_i_14_n_0 ),
        .I1(\int_rdata_reg[18]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[18]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[18]_i_8 
       (.I0(\int_rdata_reg[18]_i_16_n_0 ),
        .I1(\int_rdata_reg[18]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[18]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[18]_i_9 
       (.I0(\int_rdata_reg[18]_i_18_n_0 ),
        .I1(\int_rdata_reg[18]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[18]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[19] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[19]),
        .Q(s_axi_rdata[19]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[19]_i_10 
       (.I0(\int_rdata_reg[19]_i_20_n_0 ),
        .I1(\int_rdata_reg[19]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[19]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[19]_i_11 
       (.I0(\int_rdata_reg[19]_i_22_n_0 ),
        .I1(\int_rdata_reg[19]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[19]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[19]_i_3 
       (.I0(\int_rdata_reg_reg[19]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[19]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[19]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[19]_i_4 
       (.I0(\int_rdata_reg_reg[19]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[19]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[19]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[19]_i_5 
       (.I0(\int_rdata_reg_reg[19]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[19]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[19]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[19]_i_6 
       (.I0(\int_rdata_reg[19]_i_12_n_0 ),
        .I1(\int_rdata_reg[19]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[19]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[19]_i_7 
       (.I0(\int_rdata_reg[19]_i_14_n_0 ),
        .I1(\int_rdata_reg[19]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[19]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[19]_i_8 
       (.I0(\int_rdata_reg[19]_i_16_n_0 ),
        .I1(\int_rdata_reg[19]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[19]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[19]_i_9 
       (.I0(\int_rdata_reg[19]_i_18_n_0 ),
        .I1(\int_rdata_reg[19]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[19]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[1] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[1]),
        .Q(s_axi_rdata[1]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[1]_i_10 
       (.I0(\int_rdata_reg[1]_i_20_n_0 ),
        .I1(\int_rdata_reg[1]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[1]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[1]_i_11 
       (.I0(\int_rdata_reg[1]_i_22_n_0 ),
        .I1(\int_rdata_reg[1]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[1]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[1]_i_3 
       (.I0(\int_rdata_reg_reg[1]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[1]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[1]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[1]_i_4 
       (.I0(\int_rdata_reg_reg[1]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[1]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[1]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[1]_i_5 
       (.I0(\int_rdata_reg_reg[1]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[1]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[1]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[1]_i_6 
       (.I0(\int_rdata_reg[1]_i_12_n_0 ),
        .I1(\int_rdata_reg[1]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[1]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[1]_i_7 
       (.I0(\int_rdata_reg[1]_i_14_n_0 ),
        .I1(\int_rdata_reg[1]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[1]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[1]_i_8 
       (.I0(\int_rdata_reg[1]_i_16_n_0 ),
        .I1(\int_rdata_reg[1]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[1]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[1]_i_9 
       (.I0(\int_rdata_reg[1]_i_18_n_0 ),
        .I1(\int_rdata_reg[1]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[1]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[20] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[20]),
        .Q(s_axi_rdata[20]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[20]_i_10 
       (.I0(\int_rdata_reg[20]_i_20_n_0 ),
        .I1(\int_rdata_reg[20]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[20]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[20]_i_11 
       (.I0(\int_rdata_reg[20]_i_22_n_0 ),
        .I1(\int_rdata_reg[20]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[20]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[20]_i_3 
       (.I0(\int_rdata_reg_reg[20]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[20]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[20]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[20]_i_4 
       (.I0(\int_rdata_reg_reg[20]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[20]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[20]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[20]_i_5 
       (.I0(\int_rdata_reg_reg[20]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[20]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[20]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[20]_i_6 
       (.I0(\int_rdata_reg[20]_i_12_n_0 ),
        .I1(\int_rdata_reg[20]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[20]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[20]_i_7 
       (.I0(\int_rdata_reg[20]_i_14_n_0 ),
        .I1(\int_rdata_reg[20]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[20]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[20]_i_8 
       (.I0(\int_rdata_reg[20]_i_16_n_0 ),
        .I1(\int_rdata_reg[20]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[20]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[20]_i_9 
       (.I0(\int_rdata_reg[20]_i_18_n_0 ),
        .I1(\int_rdata_reg[20]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[20]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[21] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[21]),
        .Q(s_axi_rdata[21]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[21]_i_10 
       (.I0(\int_rdata_reg[21]_i_20_n_0 ),
        .I1(\int_rdata_reg[21]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[21]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[21]_i_11 
       (.I0(\int_rdata_reg[21]_i_22_n_0 ),
        .I1(\int_rdata_reg[21]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[21]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[21]_i_3 
       (.I0(\int_rdata_reg_reg[21]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[21]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[21]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[21]_i_4 
       (.I0(\int_rdata_reg_reg[21]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[21]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[21]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[21]_i_5 
       (.I0(\int_rdata_reg_reg[21]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[21]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[21]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[21]_i_6 
       (.I0(\int_rdata_reg[21]_i_12_n_0 ),
        .I1(\int_rdata_reg[21]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[21]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[21]_i_7 
       (.I0(\int_rdata_reg[21]_i_14_n_0 ),
        .I1(\int_rdata_reg[21]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[21]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[21]_i_8 
       (.I0(\int_rdata_reg[21]_i_16_n_0 ),
        .I1(\int_rdata_reg[21]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[21]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[21]_i_9 
       (.I0(\int_rdata_reg[21]_i_18_n_0 ),
        .I1(\int_rdata_reg[21]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[21]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[22] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[22]),
        .Q(s_axi_rdata[22]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[22]_i_10 
       (.I0(\int_rdata_reg[22]_i_20_n_0 ),
        .I1(\int_rdata_reg[22]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[22]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[22]_i_11 
       (.I0(\int_rdata_reg[22]_i_22_n_0 ),
        .I1(\int_rdata_reg[22]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[22]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[22]_i_3 
       (.I0(\int_rdata_reg_reg[22]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[22]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[22]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[22]_i_4 
       (.I0(\int_rdata_reg_reg[22]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[22]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[22]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[22]_i_5 
       (.I0(\int_rdata_reg_reg[22]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[22]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[22]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[22]_i_6 
       (.I0(\int_rdata_reg[22]_i_12_n_0 ),
        .I1(\int_rdata_reg[22]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[22]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[22]_i_7 
       (.I0(\int_rdata_reg[22]_i_14_n_0 ),
        .I1(\int_rdata_reg[22]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[22]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[22]_i_8 
       (.I0(\int_rdata_reg[22]_i_16_n_0 ),
        .I1(\int_rdata_reg[22]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[22]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[22]_i_9 
       (.I0(\int_rdata_reg[22]_i_18_n_0 ),
        .I1(\int_rdata_reg[22]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[22]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[23] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[23]),
        .Q(s_axi_rdata[23]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[23]_i_10 
       (.I0(\int_rdata_reg[23]_i_20_n_0 ),
        .I1(\int_rdata_reg[23]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[23]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[23]_i_11 
       (.I0(\int_rdata_reg[23]_i_22_n_0 ),
        .I1(\int_rdata_reg[23]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[23]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[23]_i_3 
       (.I0(\int_rdata_reg_reg[23]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[23]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[23]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[23]_i_4 
       (.I0(\int_rdata_reg_reg[23]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[23]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[23]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[23]_i_5 
       (.I0(\int_rdata_reg_reg[23]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[23]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[23]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[23]_i_6 
       (.I0(\int_rdata_reg[23]_i_12_n_0 ),
        .I1(\int_rdata_reg[23]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[23]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[23]_i_7 
       (.I0(\int_rdata_reg[23]_i_14_n_0 ),
        .I1(\int_rdata_reg[23]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[23]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[23]_i_8 
       (.I0(\int_rdata_reg[23]_i_16_n_0 ),
        .I1(\int_rdata_reg[23]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[23]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[23]_i_9 
       (.I0(\int_rdata_reg[23]_i_18_n_0 ),
        .I1(\int_rdata_reg[23]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[23]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[24] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[24]),
        .Q(s_axi_rdata[24]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[24]_i_10 
       (.I0(\int_rdata_reg[24]_i_20_n_0 ),
        .I1(\int_rdata_reg[24]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[24]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[24]_i_11 
       (.I0(\int_rdata_reg[24]_i_22_n_0 ),
        .I1(\int_rdata_reg[24]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[24]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[24]_i_3 
       (.I0(\int_rdata_reg_reg[24]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[24]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[24]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[24]_i_4 
       (.I0(\int_rdata_reg_reg[24]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[24]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[24]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[24]_i_5 
       (.I0(\int_rdata_reg_reg[24]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[24]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[24]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[24]_i_6 
       (.I0(\int_rdata_reg[24]_i_12_n_0 ),
        .I1(\int_rdata_reg[24]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[24]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[24]_i_7 
       (.I0(\int_rdata_reg[24]_i_14_n_0 ),
        .I1(\int_rdata_reg[24]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[24]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[24]_i_8 
       (.I0(\int_rdata_reg[24]_i_16_n_0 ),
        .I1(\int_rdata_reg[24]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[24]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[24]_i_9 
       (.I0(\int_rdata_reg[24]_i_18_n_0 ),
        .I1(\int_rdata_reg[24]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[24]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[25] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[25]),
        .Q(s_axi_rdata[25]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[25]_i_10 
       (.I0(\int_rdata_reg[25]_i_20_n_0 ),
        .I1(\int_rdata_reg[25]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[25]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[25]_i_11 
       (.I0(\int_rdata_reg[25]_i_22_n_0 ),
        .I1(\int_rdata_reg[25]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[25]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[25]_i_3 
       (.I0(\int_rdata_reg_reg[25]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[25]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[25]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[25]_i_4 
       (.I0(\int_rdata_reg_reg[25]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[25]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[25]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[25]_i_5 
       (.I0(\int_rdata_reg_reg[25]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[25]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[25]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[25]_i_6 
       (.I0(\int_rdata_reg[25]_i_12_n_0 ),
        .I1(\int_rdata_reg[25]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[25]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[25]_i_7 
       (.I0(\int_rdata_reg[25]_i_14_n_0 ),
        .I1(\int_rdata_reg[25]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[25]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[25]_i_8 
       (.I0(\int_rdata_reg[25]_i_16_n_0 ),
        .I1(\int_rdata_reg[25]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[25]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[25]_i_9 
       (.I0(\int_rdata_reg[25]_i_18_n_0 ),
        .I1(\int_rdata_reg[25]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[25]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[26] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[26]),
        .Q(s_axi_rdata[26]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[26]_i_10 
       (.I0(\int_rdata_reg[26]_i_20_n_0 ),
        .I1(\int_rdata_reg[26]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[26]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[26]_i_11 
       (.I0(\int_rdata_reg[26]_i_22_n_0 ),
        .I1(\int_rdata_reg[26]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[26]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[26]_i_3 
       (.I0(\int_rdata_reg_reg[26]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[26]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[26]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[26]_i_4 
       (.I0(\int_rdata_reg_reg[26]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[26]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[26]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[26]_i_5 
       (.I0(\int_rdata_reg_reg[26]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[26]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[26]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[26]_i_6 
       (.I0(\int_rdata_reg[26]_i_12_n_0 ),
        .I1(\int_rdata_reg[26]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[26]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[26]_i_7 
       (.I0(\int_rdata_reg[26]_i_14_n_0 ),
        .I1(\int_rdata_reg[26]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[26]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[26]_i_8 
       (.I0(\int_rdata_reg[26]_i_16_n_0 ),
        .I1(\int_rdata_reg[26]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[26]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[26]_i_9 
       (.I0(\int_rdata_reg[26]_i_18_n_0 ),
        .I1(\int_rdata_reg[26]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[26]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[27] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[27]),
        .Q(s_axi_rdata[27]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[27]_i_10 
       (.I0(\int_rdata_reg[27]_i_20_n_0 ),
        .I1(\int_rdata_reg[27]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[27]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[27]_i_11 
       (.I0(\int_rdata_reg[27]_i_22_n_0 ),
        .I1(\int_rdata_reg[27]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[27]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[27]_i_3 
       (.I0(\int_rdata_reg_reg[27]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[27]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[27]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[27]_i_4 
       (.I0(\int_rdata_reg_reg[27]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[27]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[27]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[27]_i_5 
       (.I0(\int_rdata_reg_reg[27]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[27]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[27]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[27]_i_6 
       (.I0(\int_rdata_reg[27]_i_12_n_0 ),
        .I1(\int_rdata_reg[27]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[27]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[27]_i_7 
       (.I0(\int_rdata_reg[27]_i_14_n_0 ),
        .I1(\int_rdata_reg[27]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[27]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[27]_i_8 
       (.I0(\int_rdata_reg[27]_i_16_n_0 ),
        .I1(\int_rdata_reg[27]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[27]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[27]_i_9 
       (.I0(\int_rdata_reg[27]_i_18_n_0 ),
        .I1(\int_rdata_reg[27]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[27]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[28] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[28]),
        .Q(s_axi_rdata[28]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[28]_i_10 
       (.I0(\int_rdata_reg[28]_i_20_n_0 ),
        .I1(\int_rdata_reg[28]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[28]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[28]_i_11 
       (.I0(\int_rdata_reg[28]_i_22_n_0 ),
        .I1(\int_rdata_reg[28]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[28]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[28]_i_3 
       (.I0(\int_rdata_reg_reg[28]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[28]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[28]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[28]_i_4 
       (.I0(\int_rdata_reg_reg[28]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[28]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[28]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[28]_i_5 
       (.I0(\int_rdata_reg_reg[28]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[28]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[28]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[28]_i_6 
       (.I0(\int_rdata_reg[28]_i_12_n_0 ),
        .I1(\int_rdata_reg[28]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[28]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[28]_i_7 
       (.I0(\int_rdata_reg[28]_i_14_n_0 ),
        .I1(\int_rdata_reg[28]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[28]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[28]_i_8 
       (.I0(\int_rdata_reg[28]_i_16_n_0 ),
        .I1(\int_rdata_reg[28]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[28]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[28]_i_9 
       (.I0(\int_rdata_reg[28]_i_18_n_0 ),
        .I1(\int_rdata_reg[28]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[28]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[29] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[29]),
        .Q(s_axi_rdata[29]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[29]_i_10 
       (.I0(\int_rdata_reg[29]_i_20_n_0 ),
        .I1(\int_rdata_reg[29]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[29]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[29]_i_11 
       (.I0(\int_rdata_reg[29]_i_22_n_0 ),
        .I1(\int_rdata_reg[29]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[29]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[29]_i_3 
       (.I0(\int_rdata_reg_reg[29]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[29]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[29]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[29]_i_4 
       (.I0(\int_rdata_reg_reg[29]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[29]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[29]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[29]_i_5 
       (.I0(\int_rdata_reg_reg[29]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[29]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[29]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[29]_i_6 
       (.I0(\int_rdata_reg[29]_i_12_n_0 ),
        .I1(\int_rdata_reg[29]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[29]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[29]_i_7 
       (.I0(\int_rdata_reg[29]_i_14_n_0 ),
        .I1(\int_rdata_reg[29]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[29]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[29]_i_8 
       (.I0(\int_rdata_reg[29]_i_16_n_0 ),
        .I1(\int_rdata_reg[29]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[29]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[29]_i_9 
       (.I0(\int_rdata_reg[29]_i_18_n_0 ),
        .I1(\int_rdata_reg[29]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[29]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[2] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[2]),
        .Q(s_axi_rdata[2]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[2]_i_10 
       (.I0(\int_rdata_reg[2]_i_20_n_0 ),
        .I1(\int_rdata_reg[2]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[2]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[2]_i_11 
       (.I0(\int_rdata_reg[2]_i_22_n_0 ),
        .I1(\int_rdata_reg[2]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[2]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[2]_i_3 
       (.I0(\int_rdata_reg_reg[2]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[2]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[2]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[2]_i_4 
       (.I0(\int_rdata_reg_reg[2]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[2]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[2]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[2]_i_5 
       (.I0(\int_rdata_reg_reg[2]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[2]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[2]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[2]_i_6 
       (.I0(\int_rdata_reg[2]_i_12_n_0 ),
        .I1(\int_rdata_reg[2]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[2]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[2]_i_7 
       (.I0(\int_rdata_reg[2]_i_14_n_0 ),
        .I1(\int_rdata_reg[2]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[2]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[2]_i_8 
       (.I0(\int_rdata_reg[2]_i_16_n_0 ),
        .I1(\int_rdata_reg[2]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[2]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[2]_i_9 
       (.I0(\int_rdata_reg[2]_i_18_n_0 ),
        .I1(\int_rdata_reg[2]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[2]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[30] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[30]),
        .Q(s_axi_rdata[30]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[30]_i_10 
       (.I0(\int_rdata_reg[30]_i_20_n_0 ),
        .I1(\int_rdata_reg[30]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[30]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[30]_i_11 
       (.I0(\int_rdata_reg[30]_i_22_n_0 ),
        .I1(\int_rdata_reg[30]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[30]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[30]_i_3 
       (.I0(\int_rdata_reg_reg[30]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[30]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[30]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[30]_i_4 
       (.I0(\int_rdata_reg_reg[30]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[30]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[30]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[30]_i_5 
       (.I0(\int_rdata_reg_reg[30]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[30]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[30]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[30]_i_6 
       (.I0(\int_rdata_reg[30]_i_12_n_0 ),
        .I1(\int_rdata_reg[30]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[30]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[30]_i_7 
       (.I0(\int_rdata_reg[30]_i_14_n_0 ),
        .I1(\int_rdata_reg[30]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[30]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[30]_i_8 
       (.I0(\int_rdata_reg[30]_i_16_n_0 ),
        .I1(\int_rdata_reg[30]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[30]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[30]_i_9 
       (.I0(\int_rdata_reg[30]_i_18_n_0 ),
        .I1(\int_rdata_reg[30]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[30]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[31] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[31]),
        .Q(s_axi_rdata[31]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[31]_i_10 
       (.I0(\int_rdata_reg[31]_i_20_n_0 ),
        .I1(\int_rdata_reg[31]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[31]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[31]_i_11 
       (.I0(\int_rdata_reg[31]_i_22_n_0 ),
        .I1(\int_rdata_reg[31]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[31]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[31]_i_3 
       (.I0(\int_rdata_reg_reg[31]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[31]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[31]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[31]_i_4 
       (.I0(\int_rdata_reg_reg[31]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[31]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[31]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[31]_i_5 
       (.I0(\int_rdata_reg_reg[31]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[31]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[31]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[31]_i_6 
       (.I0(\int_rdata_reg[31]_i_12_n_0 ),
        .I1(\int_rdata_reg[31]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[31]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[31]_i_7 
       (.I0(\int_rdata_reg[31]_i_14_n_0 ),
        .I1(\int_rdata_reg[31]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[31]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[31]_i_8 
       (.I0(\int_rdata_reg[31]_i_16_n_0 ),
        .I1(\int_rdata_reg[31]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[31]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[31]_i_9 
       (.I0(\int_rdata_reg[31]_i_18_n_0 ),
        .I1(\int_rdata_reg[31]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[31]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[3] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[3]),
        .Q(s_axi_rdata[3]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[3]_i_10 
       (.I0(\int_rdata_reg[3]_i_20_n_0 ),
        .I1(\int_rdata_reg[3]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[3]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[3]_i_11 
       (.I0(\int_rdata_reg[3]_i_22_n_0 ),
        .I1(\int_rdata_reg[3]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[3]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[3]_i_3 
       (.I0(\int_rdata_reg_reg[3]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[3]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[3]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[3]_i_4 
       (.I0(\int_rdata_reg_reg[3]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[3]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[3]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[3]_i_5 
       (.I0(\int_rdata_reg_reg[3]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[3]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[3]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[3]_i_6 
       (.I0(\int_rdata_reg[3]_i_12_n_0 ),
        .I1(\int_rdata_reg[3]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[3]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[3]_i_7 
       (.I0(\int_rdata_reg[3]_i_14_n_0 ),
        .I1(\int_rdata_reg[3]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[3]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[3]_i_8 
       (.I0(\int_rdata_reg[3]_i_16_n_0 ),
        .I1(\int_rdata_reg[3]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[3]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[3]_i_9 
       (.I0(\int_rdata_reg[3]_i_18_n_0 ),
        .I1(\int_rdata_reg[3]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[3]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[4] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[4]),
        .Q(s_axi_rdata[4]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[4]_i_10 
       (.I0(\int_rdata_reg[4]_i_20_n_0 ),
        .I1(\int_rdata_reg[4]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[4]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[4]_i_11 
       (.I0(\int_rdata_reg[4]_i_22_n_0 ),
        .I1(\int_rdata_reg[4]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[4]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[4]_i_3 
       (.I0(\int_rdata_reg_reg[4]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[4]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[4]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[4]_i_4 
       (.I0(\int_rdata_reg_reg[4]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[4]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[4]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[4]_i_5 
       (.I0(\int_rdata_reg_reg[4]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[4]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[4]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[4]_i_6 
       (.I0(\int_rdata_reg[4]_i_12_n_0 ),
        .I1(\int_rdata_reg[4]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[4]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[4]_i_7 
       (.I0(\int_rdata_reg[4]_i_14_n_0 ),
        .I1(\int_rdata_reg[4]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[4]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[4]_i_8 
       (.I0(\int_rdata_reg[4]_i_16_n_0 ),
        .I1(\int_rdata_reg[4]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[4]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[4]_i_9 
       (.I0(\int_rdata_reg[4]_i_18_n_0 ),
        .I1(\int_rdata_reg[4]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[4]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[5] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[5]),
        .Q(s_axi_rdata[5]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[5]_i_10 
       (.I0(\int_rdata_reg[5]_i_20_n_0 ),
        .I1(\int_rdata_reg[5]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[5]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[5]_i_11 
       (.I0(\int_rdata_reg[5]_i_22_n_0 ),
        .I1(\int_rdata_reg[5]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[5]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[5]_i_3 
       (.I0(\int_rdata_reg_reg[5]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[5]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[5]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[5]_i_4 
       (.I0(\int_rdata_reg_reg[5]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[5]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[5]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[5]_i_5 
       (.I0(\int_rdata_reg_reg[5]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[5]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[5]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[5]_i_6 
       (.I0(\int_rdata_reg[5]_i_12_n_0 ),
        .I1(\int_rdata_reg[5]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[5]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[5]_i_7 
       (.I0(\int_rdata_reg[5]_i_14_n_0 ),
        .I1(\int_rdata_reg[5]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[5]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[5]_i_8 
       (.I0(\int_rdata_reg[5]_i_16_n_0 ),
        .I1(\int_rdata_reg[5]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[5]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[5]_i_9 
       (.I0(\int_rdata_reg[5]_i_18_n_0 ),
        .I1(\int_rdata_reg[5]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[5]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[6] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[6]),
        .Q(s_axi_rdata[6]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[6]_i_10 
       (.I0(\int_rdata_reg[6]_i_20_n_0 ),
        .I1(\int_rdata_reg[6]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[6]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[6]_i_11 
       (.I0(\int_rdata_reg[6]_i_22_n_0 ),
        .I1(\int_rdata_reg[6]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[6]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[6]_i_3 
       (.I0(\int_rdata_reg_reg[6]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[6]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[6]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[6]_i_4 
       (.I0(\int_rdata_reg_reg[6]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[6]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[6]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[6]_i_5 
       (.I0(\int_rdata_reg_reg[6]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[6]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[6]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[6]_i_6 
       (.I0(\int_rdata_reg[6]_i_12_n_0 ),
        .I1(\int_rdata_reg[6]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[6]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[6]_i_7 
       (.I0(\int_rdata_reg[6]_i_14_n_0 ),
        .I1(\int_rdata_reg[6]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[6]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[6]_i_8 
       (.I0(\int_rdata_reg[6]_i_16_n_0 ),
        .I1(\int_rdata_reg[6]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[6]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[6]_i_9 
       (.I0(\int_rdata_reg[6]_i_18_n_0 ),
        .I1(\int_rdata_reg[6]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[6]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[7] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[7]),
        .Q(s_axi_rdata[7]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[7]_i_10 
       (.I0(\int_rdata_reg[7]_i_20_n_0 ),
        .I1(\int_rdata_reg[7]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[7]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[7]_i_11 
       (.I0(\int_rdata_reg[7]_i_22_n_0 ),
        .I1(\int_rdata_reg[7]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[7]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[7]_i_3 
       (.I0(\int_rdata_reg_reg[7]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[7]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[7]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[7]_i_4 
       (.I0(\int_rdata_reg_reg[7]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[7]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[7]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[7]_i_5 
       (.I0(\int_rdata_reg_reg[7]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[7]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[7]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[7]_i_6 
       (.I0(\int_rdata_reg[7]_i_12_n_0 ),
        .I1(\int_rdata_reg[7]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[7]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[7]_i_7 
       (.I0(\int_rdata_reg[7]_i_14_n_0 ),
        .I1(\int_rdata_reg[7]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[7]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[7]_i_8 
       (.I0(\int_rdata_reg[7]_i_16_n_0 ),
        .I1(\int_rdata_reg[7]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[7]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[7]_i_9 
       (.I0(\int_rdata_reg[7]_i_18_n_0 ),
        .I1(\int_rdata_reg[7]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[7]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[8] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[8]),
        .Q(s_axi_rdata[8]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[8]_i_10 
       (.I0(\int_rdata_reg[8]_i_20_n_0 ),
        .I1(\int_rdata_reg[8]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[8]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[8]_i_11 
       (.I0(\int_rdata_reg[8]_i_22_n_0 ),
        .I1(\int_rdata_reg[8]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[8]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[8]_i_3 
       (.I0(\int_rdata_reg_reg[8]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[8]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[8]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[8]_i_4 
       (.I0(\int_rdata_reg_reg[8]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[8]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[8]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[8]_i_5 
       (.I0(\int_rdata_reg_reg[8]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[8]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[8]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[8]_i_6 
       (.I0(\int_rdata_reg[8]_i_12_n_0 ),
        .I1(\int_rdata_reg[8]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[8]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[8]_i_7 
       (.I0(\int_rdata_reg[8]_i_14_n_0 ),
        .I1(\int_rdata_reg[8]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[8]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[8]_i_8 
       (.I0(\int_rdata_reg[8]_i_16_n_0 ),
        .I1(\int_rdata_reg[8]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[8]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[8]_i_9 
       (.I0(\int_rdata_reg[8]_i_18_n_0 ),
        .I1(\int_rdata_reg[8]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[8]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
  FDRE \int_rdata_reg_reg[9] 
       (.C(aclk),
        .CE(s_axi_arvalid),
        .D(int_data_mux[9]),
        .Q(s_axi_rdata[9]),
        .R(R0));
  MUXF7 \int_rdata_reg_reg[9]_i_10 
       (.I0(\int_rdata_reg[9]_i_20_n_0 ),
        .I1(\int_rdata_reg[9]_i_21_n_0 ),
        .O(\int_rdata_reg_reg[9]_i_10_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[9]_i_11 
       (.I0(\int_rdata_reg[9]_i_22_n_0 ),
        .I1(\int_rdata_reg[9]_i_23_n_0 ),
        .O(\int_rdata_reg_reg[9]_i_11_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF8 \int_rdata_reg_reg[9]_i_3 
       (.I0(\int_rdata_reg_reg[9]_i_6_n_0 ),
        .I1(\int_rdata_reg_reg[9]_i_7_n_0 ),
        .O(\int_rdata_reg_reg[9]_i_3_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[9]_i_4 
       (.I0(\int_rdata_reg_reg[9]_i_8_n_0 ),
        .I1(\int_rdata_reg_reg[9]_i_9_n_0 ),
        .O(\int_rdata_reg_reg[9]_i_4_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF8 \int_rdata_reg_reg[9]_i_5 
       (.I0(\int_rdata_reg_reg[9]_i_10_n_0 ),
        .I1(\int_rdata_reg_reg[9]_i_11_n_0 ),
        .O(\int_rdata_reg_reg[9]_i_5_n_0 ),
        .S(s_axi_araddr[3]));
  MUXF7 \int_rdata_reg_reg[9]_i_6 
       (.I0(\int_rdata_reg[9]_i_12_n_0 ),
        .I1(\int_rdata_reg[9]_i_13_n_0 ),
        .O(\int_rdata_reg_reg[9]_i_6_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[9]_i_7 
       (.I0(\int_rdata_reg[9]_i_14_n_0 ),
        .I1(\int_rdata_reg[9]_i_15_n_0 ),
        .O(\int_rdata_reg_reg[9]_i_7_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[9]_i_8 
       (.I0(\int_rdata_reg[9]_i_16_n_0 ),
        .I1(\int_rdata_reg[9]_i_17_n_0 ),
        .O(\int_rdata_reg_reg[9]_i_8_n_0 ),
        .S(s_axi_araddr[2]));
  MUXF7 \int_rdata_reg_reg[9]_i_9 
       (.I0(\int_rdata_reg[9]_i_18_n_0 ),
        .I1(\int_rdata_reg[9]_i_19_n_0 ),
        .O(\int_rdata_reg_reg[9]_i_9_n_0 ),
        .S(s_axi_araddr[2]));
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
