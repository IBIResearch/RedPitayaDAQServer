-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:30:44 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top system_axis_variable_decimation_B_3 -prefix
--               system_axis_variable_decimation_B_3_ system_axis_variable_decimation_B_0_sim_netlist.vhdl
-- Design      : system_axis_variable_decimation_B_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_axis_variable_decimation_B_3_axis_variable is
  port (
    m_axis_tdata : out STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axis_tvalid : out STD_LOGIC;
    cfg_data : in STD_LOGIC_VECTOR ( 15 downto 0 );
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    m_axis_tready : in STD_LOGIC
  );
end system_axis_variable_decimation_B_3_axis_variable;

architecture STRUCTURE of system_axis_variable_decimation_B_3_axis_variable is
  signal int_tvalid_reg_i_1_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_4_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_5_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_6_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_7_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_8_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_9_n_0 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_2_n_2 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_2_n_3 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_3_n_0 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_3_n_1 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_3_n_2 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_3_n_3 : STD_LOGIC;
  signal \^m_axis_tdata\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \^m_axis_tvalid\ : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal NLW_int_tvalid_reg_reg_i_2_CO_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal NLW_int_tvalid_reg_reg_i_2_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_int_tvalid_reg_reg_i_3_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
begin
  m_axis_tdata(15 downto 0) <= \^m_axis_tdata\(15 downto 0);
  m_axis_tvalid <= \^m_axis_tvalid\;
\int_tdata_reg[15]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => aresetn,
      O => p_0_in
    );
\int_tdata_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(0),
      Q => \^m_axis_tdata\(0),
      R => p_0_in
    );
\int_tdata_reg_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(10),
      Q => \^m_axis_tdata\(10),
      R => p_0_in
    );
\int_tdata_reg_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(11),
      Q => \^m_axis_tdata\(11),
      R => p_0_in
    );
\int_tdata_reg_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(12),
      Q => \^m_axis_tdata\(12),
      R => p_0_in
    );
\int_tdata_reg_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(13),
      Q => \^m_axis_tdata\(13),
      R => p_0_in
    );
\int_tdata_reg_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(14),
      Q => \^m_axis_tdata\(14),
      R => p_0_in
    );
\int_tdata_reg_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(15),
      Q => \^m_axis_tdata\(15),
      R => p_0_in
    );
\int_tdata_reg_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(1),
      Q => \^m_axis_tdata\(1),
      R => p_0_in
    );
\int_tdata_reg_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(2),
      Q => \^m_axis_tdata\(2),
      R => p_0_in
    );
\int_tdata_reg_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(3),
      Q => \^m_axis_tdata\(3),
      R => p_0_in
    );
\int_tdata_reg_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(4),
      Q => \^m_axis_tdata\(4),
      R => p_0_in
    );
\int_tdata_reg_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(5),
      Q => \^m_axis_tdata\(5),
      R => p_0_in
    );
\int_tdata_reg_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(6),
      Q => \^m_axis_tdata\(6),
      R => p_0_in
    );
\int_tdata_reg_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(7),
      Q => \^m_axis_tdata\(7),
      R => p_0_in
    );
\int_tdata_reg_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(8),
      Q => \^m_axis_tdata\(8),
      R => p_0_in
    );
\int_tdata_reg_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(9),
      Q => \^m_axis_tdata\(9),
      R => p_0_in
    );
int_tvalid_reg_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0C88"
    )
        port map (
      I0 => int_tvalid_reg_reg_i_2_n_2,
      I1 => aresetn,
      I2 => m_axis_tready,
      I3 => \^m_axis_tvalid\,
      O => int_tvalid_reg_i_1_n_0
    );
int_tvalid_reg_i_4: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => cfg_data(15),
      I1 => \^m_axis_tdata\(15),
      O => int_tvalid_reg_i_4_n_0
    );
int_tvalid_reg_i_5: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(12),
      I1 => cfg_data(12),
      I2 => cfg_data(14),
      I3 => \^m_axis_tdata\(14),
      I4 => cfg_data(13),
      I5 => \^m_axis_tdata\(13),
      O => int_tvalid_reg_i_5_n_0
    );
int_tvalid_reg_i_6: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(9),
      I1 => cfg_data(9),
      I2 => cfg_data(11),
      I3 => \^m_axis_tdata\(11),
      I4 => cfg_data(10),
      I5 => \^m_axis_tdata\(10),
      O => int_tvalid_reg_i_6_n_0
    );
int_tvalid_reg_i_7: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(6),
      I1 => cfg_data(6),
      I2 => cfg_data(8),
      I3 => \^m_axis_tdata\(8),
      I4 => cfg_data(7),
      I5 => \^m_axis_tdata\(7),
      O => int_tvalid_reg_i_7_n_0
    );
int_tvalid_reg_i_8: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(3),
      I1 => cfg_data(3),
      I2 => cfg_data(5),
      I3 => \^m_axis_tdata\(5),
      I4 => cfg_data(4),
      I5 => \^m_axis_tdata\(4),
      O => int_tvalid_reg_i_8_n_0
    );
int_tvalid_reg_i_9: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(0),
      I1 => cfg_data(0),
      I2 => cfg_data(2),
      I3 => \^m_axis_tdata\(2),
      I4 => cfg_data(1),
      I5 => \^m_axis_tdata\(1),
      O => int_tvalid_reg_i_9_n_0
    );
int_tvalid_reg_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => int_tvalid_reg_i_1_n_0,
      Q => \^m_axis_tvalid\,
      R => '0'
    );
int_tvalid_reg_reg_i_2: unisim.vcomponents.CARRY4
     port map (
      CI => int_tvalid_reg_reg_i_3_n_0,
      CO(3 downto 2) => NLW_int_tvalid_reg_reg_i_2_CO_UNCONNECTED(3 downto 2),
      CO(1) => int_tvalid_reg_reg_i_2_n_2,
      CO(0) => int_tvalid_reg_reg_i_2_n_3,
      CYINIT => '0',
      DI(3 downto 0) => B"0011",
      O(3 downto 0) => NLW_int_tvalid_reg_reg_i_2_O_UNCONNECTED(3 downto 0),
      S(3 downto 2) => B"00",
      S(1) => int_tvalid_reg_i_4_n_0,
      S(0) => int_tvalid_reg_i_5_n_0
    );
int_tvalid_reg_reg_i_3: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => int_tvalid_reg_reg_i_3_n_0,
      CO(2) => int_tvalid_reg_reg_i_3_n_1,
      CO(1) => int_tvalid_reg_reg_i_3_n_2,
      CO(0) => int_tvalid_reg_reg_i_3_n_3,
      CYINIT => '0',
      DI(3 downto 0) => B"1111",
      O(3 downto 0) => NLW_int_tvalid_reg_reg_i_3_O_UNCONNECTED(3 downto 0),
      S(3) => int_tvalid_reg_i_6_n_0,
      S(2) => int_tvalid_reg_i_7_n_0,
      S(1) => int_tvalid_reg_i_8_n_0,
      S(0) => int_tvalid_reg_i_9_n_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_axis_variable_decimation_B_3 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    cfg_data : in STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axis_tready : in STD_LOGIC;
    m_axis_tdata : out STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axis_tvalid : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of system_axis_variable_decimation_B_3 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of system_axis_variable_decimation_B_3 : entity is "system_axis_variable_decimation_B_0,axis_variable,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of system_axis_variable_decimation_B_3 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of system_axis_variable_decimation_B_3 : entity is "package_project";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of system_axis_variable_decimation_B_3 : entity is "axis_variable,Vivado 2021.2";
end system_axis_variable_decimation_B_3;

architecture STRUCTURE of system_axis_variable_decimation_B_3 is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of aclk : signal is "xilinx.com:signal:clock:1.0 aclk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk : signal is "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF M_AXIS, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of aresetn : signal is "xilinx.com:signal:reset:1.0 aresetn RST";
  attribute X_INTERFACE_PARAMETER of aresetn : signal is "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_tready : signal is "xilinx.com:interface:axis:1.0 M_AXIS TREADY";
  attribute X_INTERFACE_INFO of m_axis_tvalid : signal is "xilinx.com:interface:axis:1.0 M_AXIS TVALID";
  attribute X_INTERFACE_PARAMETER of m_axis_tvalid : signal is "XIL_INTERFACENAME M_AXIS, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_tdata : signal is "xilinx.com:interface:axis:1.0 M_AXIS TDATA";
begin
inst: entity work.system_axis_variable_decimation_B_3_axis_variable
     port map (
      aclk => aclk,
      aresetn => aresetn,
      cfg_data(15 downto 0) => cfg_data(15 downto 0),
      m_axis_tdata(15 downto 0) => m_axis_tdata(15 downto 0),
      m_axis_tready => m_axis_tready,
      m_axis_tvalid => m_axis_tvalid
    );
end STRUCTURE;
