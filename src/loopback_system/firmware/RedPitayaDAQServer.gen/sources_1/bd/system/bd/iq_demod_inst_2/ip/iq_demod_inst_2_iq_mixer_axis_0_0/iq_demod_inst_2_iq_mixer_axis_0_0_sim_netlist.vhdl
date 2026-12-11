-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Tue Nov 24 07:28:18 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Vivado/xc7z020/loopback_system/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/bd/iq_demod_inst_2/ip/iq_demod_inst_2_iq_mixer_axis_0_0/iq_demod_inst_2_iq_mixer_axis_0_0_sim_netlist.vhdl
-- Design      : iq_demod_inst_2_iq_mixer_axis_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity iq_demod_inst_2_iq_mixer_axis_0_0_iq_mixer is
  port (
    m_axis_i_tdata : out STD_LOGIC_VECTOR ( 16 downto 0 );
    m_axis_q_tdata : out STD_LOGIC_VECTOR ( 16 downto 0 );
    m_axis_q_tvalid : out STD_LOGIC;
    s_axis_data_tvalid : in STD_LOGIC;
    aclk : in STD_LOGIC;
    s_axis_ref_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axis_data_tdata : in STD_LOGIC_VECTOR ( 15 downto 0 );
    aresetn : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of iq_demod_inst_2_iq_mixer_axis_0_0_iq_mixer : entity is "iq_mixer";
end iq_demod_inst_2_iq_mixer_axis_0_0_iq_mixer;

architecture STRUCTURE of iq_demod_inst_2_iq_mixer_axis_0_0_iq_mixer is
  signal i_rounded_n_100 : STD_LOGIC;
  signal i_rounded_n_101 : STD_LOGIC;
  signal i_rounded_n_102 : STD_LOGIC;
  signal i_rounded_n_103 : STD_LOGIC;
  signal i_rounded_n_104 : STD_LOGIC;
  signal i_rounded_n_105 : STD_LOGIC;
  signal i_rounded_n_91 : STD_LOGIC;
  signal i_rounded_n_92 : STD_LOGIC;
  signal i_rounded_n_93 : STD_LOGIC;
  signal i_rounded_n_94 : STD_LOGIC;
  signal i_rounded_n_95 : STD_LOGIC;
  signal i_rounded_n_96 : STD_LOGIC;
  signal i_rounded_n_97 : STD_LOGIC;
  signal i_rounded_n_98 : STD_LOGIC;
  signal i_rounded_n_99 : STD_LOGIC;
  signal mix_valid_i_1_n_0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal q_rounded_n_100 : STD_LOGIC;
  signal q_rounded_n_101 : STD_LOGIC;
  signal q_rounded_n_102 : STD_LOGIC;
  signal q_rounded_n_103 : STD_LOGIC;
  signal q_rounded_n_104 : STD_LOGIC;
  signal q_rounded_n_105 : STD_LOGIC;
  signal q_rounded_n_91 : STD_LOGIC;
  signal q_rounded_n_92 : STD_LOGIC;
  signal q_rounded_n_93 : STD_LOGIC;
  signal q_rounded_n_94 : STD_LOGIC;
  signal q_rounded_n_95 : STD_LOGIC;
  signal q_rounded_n_96 : STD_LOGIC;
  signal q_rounded_n_97 : STD_LOGIC;
  signal q_rounded_n_98 : STD_LOGIC;
  signal q_rounded_n_99 : STD_LOGIC;
  signal NLW_i_rounded_CARRYCASCOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_i_rounded_MULTSIGNOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_i_rounded_OVERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_i_rounded_PATTERNBDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_i_rounded_PATTERNDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_i_rounded_UNDERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_i_rounded_ACOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal NLW_i_rounded_BCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal NLW_i_rounded_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_i_rounded_P_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 32 );
  signal NLW_i_rounded_PCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal NLW_q_rounded_CARRYCASCOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_q_rounded_MULTSIGNOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_q_rounded_OVERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_q_rounded_PATTERNBDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_q_rounded_PATTERNDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_q_rounded_UNDERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_q_rounded_ACOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal NLW_q_rounded_BCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal NLW_q_rounded_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_q_rounded_P_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 32 );
  signal NLW_q_rounded_PCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 0 );
  attribute METHODOLOGY_DRC_VIOS : string;
  attribute METHODOLOGY_DRC_VIOS of i_rounded : label is "{SYNTH-12 {cell *THIS*}}";
  attribute METHODOLOGY_DRC_VIOS of q_rounded : label is "{SYNTH-12 {cell *THIS*}}";
begin
i_rounded: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 0,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 0,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => s_axis_data_tdata(15),
      A(28) => s_axis_data_tdata(15),
      A(27) => s_axis_data_tdata(15),
      A(26) => s_axis_data_tdata(15),
      A(25) => s_axis_data_tdata(15),
      A(24) => s_axis_data_tdata(15),
      A(23) => s_axis_data_tdata(15),
      A(22) => s_axis_data_tdata(15),
      A(21) => s_axis_data_tdata(15),
      A(20) => s_axis_data_tdata(15),
      A(19) => s_axis_data_tdata(15),
      A(18) => s_axis_data_tdata(15),
      A(17) => s_axis_data_tdata(15),
      A(16) => s_axis_data_tdata(15),
      A(15 downto 0) => s_axis_data_tdata(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => NLW_i_rounded_ACOUT_UNCONNECTED(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17) => s_axis_ref_tdata(15),
      B(16) => s_axis_ref_tdata(15),
      B(15 downto 0) => s_axis_ref_tdata(15 downto 0),
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => NLW_i_rounded_BCOUT_UNCONNECTED(17 downto 0),
      C(47 downto 0) => B"000000000000000000000000000000000100000000000000",
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_i_rounded_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_i_rounded_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '0',
      CEP => s_axis_data_tvalid,
      CLK => aclk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_i_rounded_MULTSIGNOUT_UNCONNECTED,
      OPMODE(6 downto 0) => B"0110101",
      OVERFLOW => NLW_i_rounded_OVERFLOW_UNCONNECTED,
      P(47 downto 32) => NLW_i_rounded_P_UNCONNECTED(47 downto 32),
      P(31 downto 15) => m_axis_i_tdata(16 downto 0),
      P(14) => i_rounded_n_91,
      P(13) => i_rounded_n_92,
      P(12) => i_rounded_n_93,
      P(11) => i_rounded_n_94,
      P(10) => i_rounded_n_95,
      P(9) => i_rounded_n_96,
      P(8) => i_rounded_n_97,
      P(7) => i_rounded_n_98,
      P(6) => i_rounded_n_99,
      P(5) => i_rounded_n_100,
      P(4) => i_rounded_n_101,
      P(3) => i_rounded_n_102,
      P(2) => i_rounded_n_103,
      P(1) => i_rounded_n_104,
      P(0) => i_rounded_n_105,
      PATTERNBDETECT => NLW_i_rounded_PATTERNBDETECT_UNCONNECTED,
      PATTERNDETECT => NLW_i_rounded_PATTERNDETECT_UNCONNECTED,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47 downto 0) => NLW_i_rounded_PCOUT_UNCONNECTED(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => p_0_in,
      UNDERFLOW => NLW_i_rounded_UNDERFLOW_UNCONNECTED
    );
i_rounded_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => aresetn,
      O => p_0_in
    );
mix_valid_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => s_axis_data_tvalid,
      I1 => aresetn,
      O => mix_valid_i_1_n_0
    );
mix_valid_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => mix_valid_i_1_n_0,
      Q => m_axis_q_tvalid,
      R => '0'
    );
q_rounded: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 0,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 0,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => s_axis_data_tdata(15),
      A(28) => s_axis_data_tdata(15),
      A(27) => s_axis_data_tdata(15),
      A(26) => s_axis_data_tdata(15),
      A(25) => s_axis_data_tdata(15),
      A(24) => s_axis_data_tdata(15),
      A(23) => s_axis_data_tdata(15),
      A(22) => s_axis_data_tdata(15),
      A(21) => s_axis_data_tdata(15),
      A(20) => s_axis_data_tdata(15),
      A(19) => s_axis_data_tdata(15),
      A(18) => s_axis_data_tdata(15),
      A(17) => s_axis_data_tdata(15),
      A(16) => s_axis_data_tdata(15),
      A(15 downto 0) => s_axis_data_tdata(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => NLW_q_rounded_ACOUT_UNCONNECTED(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17) => s_axis_ref_tdata(31),
      B(16) => s_axis_ref_tdata(31),
      B(15 downto 0) => s_axis_ref_tdata(31 downto 16),
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => NLW_q_rounded_BCOUT_UNCONNECTED(17 downto 0),
      C(47 downto 0) => B"000000000000000000000000000000000100000000000000",
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_q_rounded_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_q_rounded_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => '0',
      CEP => s_axis_data_tvalid,
      CLK => aclk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_q_rounded_MULTSIGNOUT_UNCONNECTED,
      OPMODE(6 downto 0) => B"0110101",
      OVERFLOW => NLW_q_rounded_OVERFLOW_UNCONNECTED,
      P(47 downto 32) => NLW_q_rounded_P_UNCONNECTED(47 downto 32),
      P(31 downto 15) => m_axis_q_tdata(16 downto 0),
      P(14) => q_rounded_n_91,
      P(13) => q_rounded_n_92,
      P(12) => q_rounded_n_93,
      P(11) => q_rounded_n_94,
      P(10) => q_rounded_n_95,
      P(9) => q_rounded_n_96,
      P(8) => q_rounded_n_97,
      P(7) => q_rounded_n_98,
      P(6) => q_rounded_n_99,
      P(5) => q_rounded_n_100,
      P(4) => q_rounded_n_101,
      P(3) => q_rounded_n_102,
      P(2) => q_rounded_n_103,
      P(1) => q_rounded_n_104,
      P(0) => q_rounded_n_105,
      PATTERNBDETECT => NLW_q_rounded_PATTERNBDETECT_UNCONNECTED,
      PATTERNDETECT => NLW_q_rounded_PATTERNDETECT_UNCONNECTED,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47 downto 0) => NLW_q_rounded_PCOUT_UNCONNECTED(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => p_0_in,
      UNDERFLOW => NLW_q_rounded_UNDERFLOW_UNCONNECTED
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity iq_demod_inst_2_iq_mixer_axis_0_0_iq_mixer_axis is
  port (
    m_axis_i_tdata : out STD_LOGIC_VECTOR ( 16 downto 0 );
    m_axis_q_tdata : out STD_LOGIC_VECTOR ( 16 downto 0 );
    m_axis_q_tvalid : out STD_LOGIC;
    s_axis_data_tvalid : in STD_LOGIC;
    aclk : in STD_LOGIC;
    s_axis_ref_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axis_data_tdata : in STD_LOGIC_VECTOR ( 15 downto 0 );
    aresetn : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of iq_demod_inst_2_iq_mixer_axis_0_0_iq_mixer_axis : entity is "iq_mixer_axis";
end iq_demod_inst_2_iq_mixer_axis_0_0_iq_mixer_axis;

architecture STRUCTURE of iq_demod_inst_2_iq_mixer_axis_0_0_iq_mixer_axis is
begin
mixer: entity work.iq_demod_inst_2_iq_mixer_axis_0_0_iq_mixer
     port map (
      aclk => aclk,
      aresetn => aresetn,
      m_axis_i_tdata(16 downto 0) => m_axis_i_tdata(16 downto 0),
      m_axis_q_tdata(16 downto 0) => m_axis_q_tdata(16 downto 0),
      m_axis_q_tvalid => m_axis_q_tvalid,
      s_axis_data_tdata(15 downto 0) => s_axis_data_tdata(15 downto 0),
      s_axis_data_tvalid => s_axis_data_tvalid,
      s_axis_ref_tdata(31 downto 0) => s_axis_ref_tdata(31 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity iq_demod_inst_2_iq_mixer_axis_0_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axis_data_tdata : in STD_LOGIC_VECTOR ( 23 downto 0 );
    s_axis_data_tvalid : in STD_LOGIC;
    s_axis_ref_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axis_ref_tvalid : in STD_LOGIC;
    m_axis_i_tdata : out STD_LOGIC_VECTOR ( 23 downto 0 );
    m_axis_i_tvalid : out STD_LOGIC;
    m_axis_q_tdata : out STD_LOGIC_VECTOR ( 23 downto 0 );
    m_axis_q_tvalid : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of iq_demod_inst_2_iq_mixer_axis_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of iq_demod_inst_2_iq_mixer_axis_0_0 : entity is "iq_demod_inst_2_iq_mixer_axis_0_0,iq_mixer_axis,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of iq_demod_inst_2_iq_mixer_axis_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of iq_demod_inst_2_iq_mixer_axis_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of iq_demod_inst_2_iq_mixer_axis_0_0 : entity is "iq_mixer_axis,Vivado 2021.2";
end iq_demod_inst_2_iq_mixer_axis_0_0;

architecture STRUCTURE of iq_demod_inst_2_iq_mixer_axis_0_0 is
  signal \^m_axis_i_tdata\ : STD_LOGIC_VECTOR ( 23 downto 0 );
  signal \^m_axis_q_tdata\ : STD_LOGIC_VECTOR ( 23 downto 0 );
  signal \^m_axis_q_tvalid\ : STD_LOGIC;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of aclk : signal is "xilinx.com:signal:clock:1.0 aclk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk : signal is "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF S_AXIS_DATA:S_AXIS_REF:M_AXIS_I:M_AXIS_Q, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of aresetn : signal is "xilinx.com:signal:reset:1.0 aresetn RST";
  attribute X_INTERFACE_PARAMETER of aresetn : signal is "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_i_tvalid : signal is "xilinx.com:interface:axis:1.0 M_AXIS_I TVALID";
  attribute X_INTERFACE_PARAMETER of m_axis_i_tvalid : signal is "XIL_INTERFACENAME M_AXIS_I, TDATA_NUM_BYTES 3, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_q_tvalid : signal is "xilinx.com:interface:axis:1.0 M_AXIS_Q TVALID";
  attribute X_INTERFACE_PARAMETER of m_axis_q_tvalid : signal is "XIL_INTERFACENAME M_AXIS_Q, TDATA_NUM_BYTES 3, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axis_data_tvalid : signal is "xilinx.com:interface:axis:1.0 S_AXIS_DATA TVALID";
  attribute X_INTERFACE_PARAMETER of s_axis_data_tvalid : signal is "XIL_INTERFACENAME S_AXIS_DATA, TDATA_NUM_BYTES 3, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axis_ref_tvalid : signal is "xilinx.com:interface:axis:1.0 S_AXIS_REF TVALID";
  attribute X_INTERFACE_PARAMETER of s_axis_ref_tvalid : signal is "XIL_INTERFACENAME S_AXIS_REF, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_i_tdata : signal is "xilinx.com:interface:axis:1.0 M_AXIS_I TDATA";
  attribute X_INTERFACE_INFO of m_axis_q_tdata : signal is "xilinx.com:interface:axis:1.0 M_AXIS_Q TDATA";
  attribute X_INTERFACE_INFO of s_axis_data_tdata : signal is "xilinx.com:interface:axis:1.0 S_AXIS_DATA TDATA";
  attribute X_INTERFACE_INFO of s_axis_ref_tdata : signal is "xilinx.com:interface:axis:1.0 S_AXIS_REF TDATA";
begin
  m_axis_i_tdata(23) <= \^m_axis_i_tdata\(23);
  m_axis_i_tdata(22) <= \^m_axis_i_tdata\(23);
  m_axis_i_tdata(21) <= \^m_axis_i_tdata\(23);
  m_axis_i_tdata(20) <= \^m_axis_i_tdata\(23);
  m_axis_i_tdata(19) <= \^m_axis_i_tdata\(23);
  m_axis_i_tdata(18) <= \^m_axis_i_tdata\(23);
  m_axis_i_tdata(17) <= \^m_axis_i_tdata\(23);
  m_axis_i_tdata(16) <= \^m_axis_i_tdata\(23);
  m_axis_i_tdata(15 downto 0) <= \^m_axis_i_tdata\(15 downto 0);
  m_axis_i_tvalid <= \^m_axis_q_tvalid\;
  m_axis_q_tdata(23) <= \^m_axis_q_tdata\(23);
  m_axis_q_tdata(22) <= \^m_axis_q_tdata\(23);
  m_axis_q_tdata(21) <= \^m_axis_q_tdata\(23);
  m_axis_q_tdata(20) <= \^m_axis_q_tdata\(23);
  m_axis_q_tdata(19) <= \^m_axis_q_tdata\(23);
  m_axis_q_tdata(18) <= \^m_axis_q_tdata\(23);
  m_axis_q_tdata(17) <= \^m_axis_q_tdata\(23);
  m_axis_q_tdata(16) <= \^m_axis_q_tdata\(23);
  m_axis_q_tdata(15 downto 0) <= \^m_axis_q_tdata\(15 downto 0);
  m_axis_q_tvalid <= \^m_axis_q_tvalid\;
inst: entity work.iq_demod_inst_2_iq_mixer_axis_0_0_iq_mixer_axis
     port map (
      aclk => aclk,
      aresetn => aresetn,
      m_axis_i_tdata(16) => \^m_axis_i_tdata\(23),
      m_axis_i_tdata(15 downto 0) => \^m_axis_i_tdata\(15 downto 0),
      m_axis_q_tdata(16) => \^m_axis_q_tdata\(23),
      m_axis_q_tdata(15 downto 0) => \^m_axis_q_tdata\(15 downto 0),
      m_axis_q_tvalid => \^m_axis_q_tvalid\,
      s_axis_data_tdata(15 downto 0) => s_axis_data_tdata(15 downto 0),
      s_axis_data_tvalid => s_axis_data_tvalid,
      s_axis_ref_tdata(31 downto 0) => s_axis_ref_tdata(31 downto 0)
    );
end STRUCTURE;
