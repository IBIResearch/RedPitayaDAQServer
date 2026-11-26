//Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
//Date        : Tue Nov 24 07:24:16 2026
//Host        : Milu running 64-bit major release  (build 9200)
//Command     : generate_target new_waveform_gen_inst_0.bd
//Design      : new_waveform_gen_inst_0
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "new_waveform_gen_inst_0,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=new_waveform_gen_inst_0,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=11,numReposBlks=11,numNonXlnxBlks=2,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=1,numPkgbdBlks=0,bdsource=C_/Vivado/xc7z010clg400-1/firmware/RedPitayaDAQServer.srcs/sources_1/bd/new_waveform_gen/new_waveform_gen.bd,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "new_waveform_gen_inst_0.hwdef" *) 
module new_waveform_gen_inst_0
   (M01_AXIS_0_tdata,
    M01_AXIS_0_tvalid,
    M_AXIS_DOUT_0_tdata,
    aclk_0,
    amplitude,
    aresetn,
    freq,
    m_axis_dout_tvalid_0,
    phase,
    resync);
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M01_AXIS_0 TDATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M01_AXIS_0, CLK_DOMAIN /clk_wiz_0_clk_out1, FREQ_HZ 125000000, HAS_TKEEP 0, HAS_TLAST 0, HAS_TREADY 0, HAS_TSTRB 0, INSERT_VIP 0, LAYERED_METADATA undef, PHASE 0.0, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) output [31:0]M01_AXIS_0_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M01_AXIS_0 TVALID" *) output [0:0]M01_AXIS_0_tvalid;
  output [15:0]M_AXIS_DOUT_0_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ACLK_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ACLK_0, ASSOCIATED_BUSIF M01_AXIS_0, ASSOCIATED_RESET aresetn, CLK_DOMAIN /clk_wiz_0_clk_out1, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input aclk_0;
  input [15:0]amplitude;
  input [0:0]aresetn;
  input [47:0]freq;
  output m_axis_dout_tvalid_0;
  input [47:0]phase;
  input [0:0]resync;

  wire [31:0]Amp_phase_G_0_G;
  wire [0:0]Op1_0_1;
  wire [0:0]Op2_0_1;
  wire aclk_0_1;
  wire [15:0]amplitude_1;
  wire [31:0]axis_broadcaster_0_M00_AXIS_TDATA;
  wire [0:0]axis_broadcaster_0_M00_AXIS_TVALID;
  wire [63:32]axis_broadcaster_0_M01_AXIS_TDATA;
  wire [1:1]axis_broadcaster_0_M01_AXIS_TVALID;
  wire [31:0]axis_variable_0_m_axis_tdata;
  wire [47:0]axis_variable_A_channel_1_M_AXIS_TDATA;
  wire axis_variable_A_channel_1_M_AXIS_TVALID;
  wire [47:0]cmpy_0_m_axis_dout_tdata;
  wire cmpy_0_m_axis_dout_tvalid;
  wire [31:0]dds_compiler_A_channel_1_M_AXIS_DATA_TDATA;
  wire dds_compiler_A_channel_1_M_AXIS_DATA_TVALID;
  wire [47:0]freq_1;
  wire [47:0]phase_1;
  wire [0:0]util_vector_logic_0_Res;
  wire [0:0]util_vector_logic_1_Res;
  wire [0:0]xlconstant_0_dout;
  wire [15:0]xlslice_0_Dout;
  wire [15:0]xlslice_1_Dout;

  assign M01_AXIS_0_tdata[31:0] = axis_broadcaster_0_M01_AXIS_TDATA;
  assign M01_AXIS_0_tvalid[0] = axis_broadcaster_0_M01_AXIS_TVALID;
  assign M_AXIS_DOUT_0_tdata[15:0] = xlslice_1_Dout;
  assign Op1_0_1 = resync[0];
  assign Op2_0_1 = aresetn[0];
  assign aclk_0_1 = aclk_0;
  assign amplitude_1 = amplitude[15:0];
  assign freq_1 = freq[47:0];
  assign m_axis_dout_tvalid_0 = cmpy_0_m_axis_dout_tvalid;
  assign phase_1 = phase[47:0];
  new_waveform_gen_inst_0_Amp_phase_G_0_0 Amp_phase_G_0
       (.G(Amp_phase_G_0_G),
        .amplitude(amplitude_1),
        .aresetn(Op2_0_1),
        .clk(aclk_0_1),
        .phase(xlslice_0_Dout));
  new_waveform_gen_inst_0_axis_broadcaster_0_0 axis_broadcaster_0
       (.aclk(aclk_0_1),
        .aresetn(util_vector_logic_1_Res),
        .m_axis_tdata({axis_broadcaster_0_M01_AXIS_TDATA,axis_broadcaster_0_M00_AXIS_TDATA}),
        .m_axis_tvalid({axis_broadcaster_0_M01_AXIS_TVALID,axis_broadcaster_0_M00_AXIS_TVALID}),
        .s_axis_tdata(dds_compiler_A_channel_1_M_AXIS_DATA_TDATA),
        .s_axis_tvalid(dds_compiler_A_channel_1_M_AXIS_DATA_TVALID));
  new_waveform_gen_inst_0_axis_variable_0_0 axis_variable_0
       (.aclk(aclk_0_1),
        .aresetn(Op2_0_1),
        .cfg_data(Amp_phase_G_0_G),
        .m_axis_tdata(axis_variable_0_m_axis_tdata),
        .m_axis_tready(1'b1));
  new_waveform_gen_inst_0_axis_variable_A_channel_1_0 axis_variable_A_channel_1
       (.aclk(aclk_0_1),
        .aresetn(util_vector_logic_1_Res),
        .cfg_data(freq_1),
        .m_axis_tdata(axis_variable_A_channel_1_M_AXIS_TDATA),
        .m_axis_tready(1'b1),
        .m_axis_tvalid(axis_variable_A_channel_1_M_AXIS_TVALID));
  new_waveform_gen_inst_0_cmpy_0_0 cmpy_0
       (.aclk(aclk_0_1),
        .m_axis_dout_tdata(cmpy_0_m_axis_dout_tdata),
        .m_axis_dout_tvalid(cmpy_0_m_axis_dout_tvalid),
        .s_axis_a_tdata(axis_broadcaster_0_M00_AXIS_TDATA),
        .s_axis_a_tvalid(axis_broadcaster_0_M00_AXIS_TVALID),
        .s_axis_b_tdata(axis_variable_0_m_axis_tdata),
        .s_axis_b_tvalid(xlconstant_0_dout));
  new_waveform_gen_inst_0_dds_compiler_A_channel_1_0 dds_compiler_A_channel_1
       (.aclk(aclk_0_1),
        .aresetn(util_vector_logic_1_Res),
        .m_axis_data_tdata(dds_compiler_A_channel_1_M_AXIS_DATA_TDATA),
        .m_axis_data_tvalid(dds_compiler_A_channel_1_M_AXIS_DATA_TVALID),
        .s_axis_config_tdata(axis_variable_A_channel_1_M_AXIS_TDATA),
        .s_axis_config_tvalid(axis_variable_A_channel_1_M_AXIS_TVALID));
  new_waveform_gen_inst_0_util_vector_logic_0_0 util_vector_logic_0
       (.Op1(Op1_0_1),
        .Res(util_vector_logic_0_Res));
  new_waveform_gen_inst_0_util_vector_logic_1_0 util_vector_logic_1
       (.Op1(util_vector_logic_0_Res),
        .Op2(Op2_0_1),
        .Res(util_vector_logic_1_Res));
  new_waveform_gen_inst_0_xlconstant_0_0 xlconstant_0
       (.dout(xlconstant_0_dout));
  new_waveform_gen_inst_0_xlslice_0_0 xlslice_0
       (.Din(phase_1),
        .Dout(xlslice_0_Dout));
  new_waveform_gen_inst_0_xlslice_1_0 xlslice_1
       (.Din(cmpy_0_m_axis_dout_tdata),
        .Dout(xlslice_1_Dout));
endmodule
