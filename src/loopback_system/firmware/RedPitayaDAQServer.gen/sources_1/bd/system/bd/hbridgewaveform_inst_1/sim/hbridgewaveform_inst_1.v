//Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
//Date        : Tue Nov 24 07:24:11 2026
//Host        : Milu running 64-bit major release  (build 9200)
//Command     : generate_target hbridgewaveform_inst_1.bd
//Design      : hbridgewaveform_inst_1
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "hbridgewaveform_inst_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=hbridgewaveform_inst_1,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=11,numReposBlks=11,numNonXlnxBlks=1,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=1,numPkgbdBlks=0,bdsource=/home/milna/RedPitayaDAQServer/build/fpga/xc7z010clg400-1/firmware/RedPitayaDAQServer.srcs/sources_1/bd/hbridgewaveform/hbridgewaveform.bd,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "hbridgewaveform_inst_1.hwdef" *) 
module hbridgewaveform_inst_1
   (H1out,
    H2out,
    aclk,
    aresetn,
    enable_All,
    enable_H1,
    enable_H2,
    freq,
    phase,
    pulswidth,
    resync);
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.H1OUT DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.H1OUT, LAYERED_METADATA undef" *) output [0:0]H1out;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.H2OUT DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.H2OUT, LAYERED_METADATA undef" *) output [0:0]H2out;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ACLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ACLK, ASSOCIATED_RESET aresetn, CLK_DOMAIN /clk_wiz_0_clk_out1, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.ARESETN RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.ARESETN, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input aresetn;
  input enable_All;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.ENABLE_H1 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.ENABLE_H1, LAYERED_METADATA undef" *) input enable_H1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.ENABLE_H2 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.ENABLE_H2, LAYERED_METADATA undef" *) input enable_H2;
  input [47:0]freq;
  input [47:0]phase;
  input [15:0]pulswidth;
  input resync;

  wire aresetn_1;
  wire [95:0]axis_variable_A_channel_1_M_AXIS_TDATA;
  wire axis_variable_A_channel_1_M_AXIS_TVALID;
  wire clk_wiz_0_clk_internal;
  wire [47:0]dds_compiler_A_channel_1_M_AXIS_PHASE_TDATA;
  wire dds_compiler_A_channel_1_M_AXIS_PHASE_TVALID;
  wire enable_All_1;
  wire enable_H1_1;
  wire enable_H2_1;
  wire [47:0]freq_1;
  wire hbridge_signalgen_0_upgraded_ipi_H1;
  wire hbridge_signalgen_0_upgraded_ipi_H2;
  wire [47:0]phase_1;
  wire [15:0]pulswidth_1;
  wire resync_1;
  wire [0:0]util_vector_logic_0_Res;
  wire [0:0]util_vector_logic_1_Res;
  wire [0:0]util_vector_logic_2_Res;
  wire [0:0]util_vector_logic_3_Res;
  wire [0:0]util_vector_logic_4_Res;
  wire [0:0]util_vector_logic_5_Res;
  wire [95:0]xlconcat_A_channel_1_dout;
  wire [13:0]xlslice_0_Dout;

  assign H1out[0] = util_vector_logic_4_Res;
  assign H2out[0] = util_vector_logic_5_Res;
  assign aresetn_1 = aresetn;
  assign clk_wiz_0_clk_internal = aclk;
  assign enable_All_1 = enable_All;
  assign enable_H1_1 = enable_H1;
  assign enable_H2_1 = enable_H2;
  assign freq_1 = freq[47:0];
  assign phase_1 = phase[47:0];
  assign pulswidth_1 = pulswidth[15:0];
  assign resync_1 = resync;
  hbridgewaveform_inst_1_axis_variable_A_channel_1_0 axis_variable_A_channel_1
       (.aclk(clk_wiz_0_clk_internal),
        .aresetn(aresetn_1),
        .cfg_data(xlconcat_A_channel_1_dout),
        .m_axis_tdata(axis_variable_A_channel_1_M_AXIS_TDATA),
        .m_axis_tready(1'b1),
        .m_axis_tvalid(axis_variable_A_channel_1_M_AXIS_TVALID));
  hbridgewaveform_inst_1_dds_compiler_A_channel_1_0 dds_compiler_A_channel_1
       (.aclk(clk_wiz_0_clk_internal),
        .aresetn(util_vector_logic_1_Res),
        .m_axis_phase_tdata(dds_compiler_A_channel_1_M_AXIS_PHASE_TDATA),
        .m_axis_phase_tvalid(dds_compiler_A_channel_1_M_AXIS_PHASE_TVALID),
        .s_axis_config_tdata(axis_variable_A_channel_1_M_AXIS_TDATA),
        .s_axis_config_tvalid(axis_variable_A_channel_1_M_AXIS_TVALID));
  hbridgewaveform_inst_1_hbridge_signalgen_0_upgraded_ipi_0 hbridge_signalgen_0_upgraded_ipi
       (.H1(hbridge_signalgen_0_upgraded_ipi_H1),
        .H2(hbridge_signalgen_0_upgraded_ipi_H2),
        .aresetn(aresetn_1),
        .cfg_data(xlslice_0_Dout),
        .clk(clk_wiz_0_clk_internal),
        .s_axis_tdata_phase(dds_compiler_A_channel_1_M_AXIS_PHASE_TDATA),
        .s_axis_tvalid_phase(dds_compiler_A_channel_1_M_AXIS_PHASE_TVALID));
  hbridgewaveform_inst_1_util_vector_logic_0_0 util_vector_logic_0
       (.Op1(resync_1),
        .Res(util_vector_logic_0_Res));
  hbridgewaveform_inst_1_util_vector_logic_1_0 util_vector_logic_1
       (.Op1(util_vector_logic_0_Res),
        .Op2(aresetn_1),
        .Res(util_vector_logic_1_Res));
  hbridgewaveform_inst_1_util_vector_logic_2_0 util_vector_logic_2
       (.Op1(enable_H1_1),
        .Op2(hbridge_signalgen_0_upgraded_ipi_H1),
        .Res(util_vector_logic_2_Res));
  hbridgewaveform_inst_1_util_vector_logic_3_0 util_vector_logic_3
       (.Op1(enable_H2_1),
        .Op2(hbridge_signalgen_0_upgraded_ipi_H2),
        .Res(util_vector_logic_3_Res));
  hbridgewaveform_inst_1_util_vector_logic_4_0 util_vector_logic_4
       (.Op1(enable_All_1),
        .Op2(util_vector_logic_2_Res),
        .Res(util_vector_logic_4_Res));
  hbridgewaveform_inst_1_util_vector_logic_5_0 util_vector_logic_5
       (.Op1(enable_All_1),
        .Op2(util_vector_logic_3_Res),
        .Res(util_vector_logic_5_Res));
  hbridgewaveform_inst_1_xlconcat_A_channel_1_0 xlconcat_A_channel_1
       (.In0(freq_1),
        .In1(phase_1),
        .dout(xlconcat_A_channel_1_dout));
  hbridgewaveform_inst_1_xlslice_0_0 xlslice_0
       (.Din(pulswidth_1),
        .Dout(xlslice_0_Dout));
endmodule
