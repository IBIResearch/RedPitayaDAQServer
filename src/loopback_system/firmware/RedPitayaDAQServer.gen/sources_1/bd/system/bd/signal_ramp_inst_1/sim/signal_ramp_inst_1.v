//Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
//Date        : Tue Nov 24 07:24:12 2026
//Host        : Milu running 64-bit major release  (build 9200)
//Command     : generate_target signal_ramp_inst_1.bd
//Design      : signal_ramp_inst_1
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "signal_ramp_inst_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=signal_ramp_inst_1,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=6,numReposBlks=6,numNonXlnxBlks=1,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=1,numPkgbdBlks=0,bdsource=/home/milna/RedPitayaDAQServer/build/fpga/xc7z010clg400-1/firmware/RedPitayaDAQServer.srcs/sources_1/bd/signal_ramp/signal_ramp.bd,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "signal_ramp_inst_1.hwdef" *) 
module signal_ramp_inst_1
   (aclk,
    aresetn,
    enableRamping,
    freq,
    ramp_state,
    signal_in,
    signal_out,
    startRampDown);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ACLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ACLK, ASSOCIATED_RESET aresetn, CLK_DOMAIN /clk_wiz_0_clk_out1, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.ARESETN RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.ARESETN, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input aresetn;
  input enableRamping;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.FREQ DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.FREQ, LAYERED_METADATA undef" *) input [47:0]freq;
  output [1:0]ramp_state;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.SIGNAL_IN DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.SIGNAL_IN, LAYERED_METADATA undef" *) input [18:0]signal_in;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.SIGNAL_OUT DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.SIGNAL_OUT, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value data} bitwidth {attribs {resolve_type generated dependency bitwidth format long minimum {} maximum {}} value 19} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} integer {signed {attribs {resolve_type generated dependency signed format bool minimum {} maximum {}} value TRUE}}}} DATA_WIDTH 19}" *) output [18:0]signal_out;
  input startRampDown;

  wire aclk_1;
  wire aresetn_1;
  wire [47:0]axis_variable_0_M_AXIS_TDATA;
  wire axis_variable_0_M_AXIS_TVALID;
  wire [47:0]dds_compiler_0_M_AXIS_PHASE_TDATA;
  wire dds_compiler_0_M_AXIS_PHASE_TVALID;
  wire enableRamping_1;
  wire [47:0]freq_1;
  wire [18:0]signal_in_1;
  wire [15:0]signal_ramper_0_ramp;
  wire [18:0]signal_ramper_0_rampState;
  wire [1:0]signal_ramper_0_rampState1;
  wire startRampDown_1;
  wire [0:0]util_vector_logic_0_Res;
  wire [0:0]xlslice_0_Dout;

  assign aclk_1 = aclk;
  assign aresetn_1 = aresetn;
  assign enableRamping_1 = enableRamping;
  assign freq_1 = freq[47:0];
  assign ramp_state[1:0] = signal_ramper_0_rampState1;
  assign signal_in_1 = signal_in[18:0];
  assign signal_out[18:0] = signal_ramper_0_rampState;
  assign startRampDown_1 = startRampDown;
  signal_ramp_inst_1_axis_variable_0_0 axis_variable_0
       (.aclk(aclk_1),
        .aresetn(aresetn_1),
        .cfg_data(freq_1),
        .m_axis_tdata(axis_variable_0_M_AXIS_TDATA),
        .m_axis_tready(1'b1),
        .m_axis_tvalid(axis_variable_0_M_AXIS_TVALID));
  signal_ramp_inst_1_dds_compiler_0_0 dds_compiler_0
       (.aclk(aclk_1),
        .aresetn(util_vector_logic_0_Res),
        .m_axis_phase_tdata(dds_compiler_0_M_AXIS_PHASE_TDATA),
        .m_axis_phase_tvalid(dds_compiler_0_M_AXIS_PHASE_TVALID),
        .s_axis_config_tdata(axis_variable_0_M_AXIS_TDATA),
        .s_axis_config_tvalid(axis_variable_0_M_AXIS_TVALID));
  signal_ramp_inst_1_mult_gen_0_0 mult_gen_0
       (.A(signal_in_1),
        .B(signal_ramper_0_ramp),
        .CLK(aclk_1),
        .P(signal_ramper_0_rampState));
  signal_ramp_inst_1_signal_ramper_0_0 signal_ramper_0
       (.aresetn(aresetn_1),
        .clk(aclk_1),
        .enableRamping(enableRamping_1),
        .ramp(signal_ramper_0_ramp),
        .rampState(signal_ramper_0_rampState1),
        .s_axis_tdata_phase(dds_compiler_0_M_AXIS_PHASE_TDATA),
        .s_axis_tvalid_phase(dds_compiler_0_M_AXIS_PHASE_TVALID),
        .startRampDown(startRampDown_1));
  signal_ramp_inst_1_util_vector_logic_0_0 util_vector_logic_0
       (.Op1(aresetn_1),
        .Op2(xlslice_0_Dout),
        .Res(util_vector_logic_0_Res));
  signal_ramp_inst_1_xlslice_0_0 xlslice_0
       (.Din(signal_ramper_0_rampState1),
        .Dout(xlslice_0_Dout));
endmodule
