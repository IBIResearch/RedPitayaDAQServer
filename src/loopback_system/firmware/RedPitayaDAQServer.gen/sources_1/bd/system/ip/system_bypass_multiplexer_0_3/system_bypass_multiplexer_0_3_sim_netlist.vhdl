-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:27:25 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top system_bypass_multiplexer_0_3 -prefix
--               system_bypass_multiplexer_0_3_ system_bypass_multiplexer_0_0_sim_netlist.vhdl
-- Design      : system_bypass_multiplexer_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_bypass_multiplexer_0_3_bypass_multiplexer is
  port (
    outsignal : out STD_LOGIC_VECTOR ( 31 downto 0 );
    insignal0 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    insignal1 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    idx : in STD_LOGIC;
    clk : in STD_LOGIC;
    aresetn : in STD_LOGIC
  );
end system_bypass_multiplexer_0_3_bypass_multiplexer;

architecture STRUCTURE of system_bypass_multiplexer_0_3_bypass_multiplexer is
  signal p_0_in : STD_LOGIC;
  signal p_1_in : STD_LOGIC_VECTOR ( 31 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \signal[0]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \signal[10]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \signal[11]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \signal[12]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \signal[13]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \signal[14]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \signal[15]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \signal[16]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \signal[17]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \signal[18]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \signal[19]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \signal[1]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \signal[20]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \signal[21]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \signal[22]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \signal[23]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \signal[24]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \signal[25]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \signal[26]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \signal[27]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \signal[28]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \signal[29]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \signal[2]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \signal[30]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \signal[31]_i_2\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \signal[3]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \signal[4]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \signal[5]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \signal[6]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \signal[7]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \signal[8]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \signal[9]_i_1\ : label is "soft_lutpair4";
begin
\signal[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(0),
      I1 => insignal1(0),
      I2 => idx,
      O => p_1_in(0)
    );
\signal[10]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(10),
      I1 => insignal1(10),
      I2 => idx,
      O => p_1_in(10)
    );
\signal[11]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(11),
      I1 => insignal1(11),
      I2 => idx,
      O => p_1_in(11)
    );
\signal[12]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(12),
      I1 => insignal1(12),
      I2 => idx,
      O => p_1_in(12)
    );
\signal[13]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(13),
      I1 => insignal1(13),
      I2 => idx,
      O => p_1_in(13)
    );
\signal[14]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(14),
      I1 => insignal1(14),
      I2 => idx,
      O => p_1_in(14)
    );
\signal[15]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(15),
      I1 => insignal1(15),
      I2 => idx,
      O => p_1_in(15)
    );
\signal[16]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(16),
      I1 => insignal1(16),
      I2 => idx,
      O => p_1_in(16)
    );
\signal[17]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(17),
      I1 => insignal1(17),
      I2 => idx,
      O => p_1_in(17)
    );
\signal[18]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(18),
      I1 => insignal1(18),
      I2 => idx,
      O => p_1_in(18)
    );
\signal[19]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(19),
      I1 => insignal1(19),
      I2 => idx,
      O => p_1_in(19)
    );
\signal[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(1),
      I1 => insignal1(1),
      I2 => idx,
      O => p_1_in(1)
    );
\signal[20]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(20),
      I1 => insignal1(20),
      I2 => idx,
      O => p_1_in(20)
    );
\signal[21]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(21),
      I1 => insignal1(21),
      I2 => idx,
      O => p_1_in(21)
    );
\signal[22]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(22),
      I1 => insignal1(22),
      I2 => idx,
      O => p_1_in(22)
    );
\signal[23]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(23),
      I1 => insignal1(23),
      I2 => idx,
      O => p_1_in(23)
    );
\signal[24]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(24),
      I1 => insignal1(24),
      I2 => idx,
      O => p_1_in(24)
    );
\signal[25]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(25),
      I1 => insignal1(25),
      I2 => idx,
      O => p_1_in(25)
    );
\signal[26]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(26),
      I1 => insignal1(26),
      I2 => idx,
      O => p_1_in(26)
    );
\signal[27]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(27),
      I1 => insignal1(27),
      I2 => idx,
      O => p_1_in(27)
    );
\signal[28]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(28),
      I1 => insignal1(28),
      I2 => idx,
      O => p_1_in(28)
    );
\signal[29]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(29),
      I1 => insignal1(29),
      I2 => idx,
      O => p_1_in(29)
    );
\signal[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(2),
      I1 => insignal1(2),
      I2 => idx,
      O => p_1_in(2)
    );
\signal[30]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(30),
      I1 => insignal1(30),
      I2 => idx,
      O => p_1_in(30)
    );
\signal[31]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => aresetn,
      O => p_0_in
    );
\signal[31]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(31),
      I1 => insignal1(31),
      I2 => idx,
      O => p_1_in(31)
    );
\signal[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(3),
      I1 => insignal1(3),
      I2 => idx,
      O => p_1_in(3)
    );
\signal[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(4),
      I1 => insignal1(4),
      I2 => idx,
      O => p_1_in(4)
    );
\signal[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(5),
      I1 => insignal1(5),
      I2 => idx,
      O => p_1_in(5)
    );
\signal[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(6),
      I1 => insignal1(6),
      I2 => idx,
      O => p_1_in(6)
    );
\signal[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(7),
      I1 => insignal1(7),
      I2 => idx,
      O => p_1_in(7)
    );
\signal[8]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(8),
      I1 => insignal1(8),
      I2 => idx,
      O => p_1_in(8)
    );
\signal[9]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => insignal0(9),
      I1 => insignal1(9),
      I2 => idx,
      O => p_1_in(9)
    );
\signal_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(0),
      Q => outsignal(0),
      R => p_0_in
    );
\signal_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(10),
      Q => outsignal(10),
      R => p_0_in
    );
\signal_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(11),
      Q => outsignal(11),
      R => p_0_in
    );
\signal_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(12),
      Q => outsignal(12),
      R => p_0_in
    );
\signal_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(13),
      Q => outsignal(13),
      R => p_0_in
    );
\signal_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(14),
      Q => outsignal(14),
      R => p_0_in
    );
\signal_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(15),
      Q => outsignal(15),
      R => p_0_in
    );
\signal_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(16),
      Q => outsignal(16),
      R => p_0_in
    );
\signal_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(17),
      Q => outsignal(17),
      R => p_0_in
    );
\signal_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(18),
      Q => outsignal(18),
      R => p_0_in
    );
\signal_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(19),
      Q => outsignal(19),
      R => p_0_in
    );
\signal_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(1),
      Q => outsignal(1),
      R => p_0_in
    );
\signal_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(20),
      Q => outsignal(20),
      R => p_0_in
    );
\signal_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(21),
      Q => outsignal(21),
      R => p_0_in
    );
\signal_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(22),
      Q => outsignal(22),
      R => p_0_in
    );
\signal_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(23),
      Q => outsignal(23),
      R => p_0_in
    );
\signal_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(24),
      Q => outsignal(24),
      R => p_0_in
    );
\signal_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(25),
      Q => outsignal(25),
      R => p_0_in
    );
\signal_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(26),
      Q => outsignal(26),
      R => p_0_in
    );
\signal_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(27),
      Q => outsignal(27),
      R => p_0_in
    );
\signal_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(28),
      Q => outsignal(28),
      R => p_0_in
    );
\signal_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(29),
      Q => outsignal(29),
      R => p_0_in
    );
\signal_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(2),
      Q => outsignal(2),
      R => p_0_in
    );
\signal_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(30),
      Q => outsignal(30),
      R => p_0_in
    );
\signal_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(31),
      Q => outsignal(31),
      R => p_0_in
    );
\signal_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(3),
      Q => outsignal(3),
      R => p_0_in
    );
\signal_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(4),
      Q => outsignal(4),
      R => p_0_in
    );
\signal_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(5),
      Q => outsignal(5),
      R => p_0_in
    );
\signal_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(6),
      Q => outsignal(6),
      R => p_0_in
    );
\signal_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(7),
      Q => outsignal(7),
      R => p_0_in
    );
\signal_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(8),
      Q => outsignal(8),
      R => p_0_in
    );
\signal_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(9),
      Q => outsignal(9),
      R => p_0_in
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_bypass_multiplexer_0_3 is
  port (
    insignal0 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    insignal1 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    outsignal : out STD_LOGIC_VECTOR ( 31 downto 0 );
    idx : in STD_LOGIC;
    clk : in STD_LOGIC;
    aresetn : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of system_bypass_multiplexer_0_3 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of system_bypass_multiplexer_0_3 : entity is "system_bypass_multiplexer_0_0,bypass_multiplexer,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of system_bypass_multiplexer_0_3 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of system_bypass_multiplexer_0_3 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of system_bypass_multiplexer_0_3 : entity is "bypass_multiplexer,Vivado 2021.2";
end system_bypass_multiplexer_0_3;

architecture STRUCTURE of system_bypass_multiplexer_0_3 is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of aresetn : signal is "xilinx.com:signal:reset:1.0 aresetn RST";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aresetn : signal is "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
begin
inst: entity work.system_bypass_multiplexer_0_3_bypass_multiplexer
     port map (
      aresetn => aresetn,
      clk => clk,
      idx => idx,
      insignal0(31 downto 0) => insignal0(31 downto 0),
      insignal1(31 downto 0) => insignal1(31 downto 0),
      outsignal(31 downto 0) => outsignal(31 downto 0)
    );
end STRUCTURE;
