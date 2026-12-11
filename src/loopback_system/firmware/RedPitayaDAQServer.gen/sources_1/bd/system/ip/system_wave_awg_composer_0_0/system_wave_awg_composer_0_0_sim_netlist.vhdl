-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:37:56 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_wave_awg_composer_0_0/system_wave_awg_composer_0_0_sim_netlist.vhdl
-- Design      : system_wave_awg_composer_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_wave_awg_composer_0_0_wave_awg_composer is
  port (
    wave_out : out STD_LOGIC_VECTOR ( 15 downto 0 );
    wave_in : in STD_LOGIC_VECTOR ( 31 downto 0 );
    odd : in STD_LOGIC;
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of system_wave_awg_composer_0_0_wave_awg_composer : entity is "wave_awg_composer";
end system_wave_awg_composer_0_0_wave_awg_composer;

architecture STRUCTURE of system_wave_awg_composer_0_0_wave_awg_composer is
  signal p_0_in : STD_LOGIC;
  signal p_1_in : STD_LOGIC_VECTOR ( 15 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \wave_int[0]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \wave_int[10]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \wave_int[11]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \wave_int[12]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \wave_int[13]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \wave_int[14]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \wave_int[15]_i_2\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \wave_int[1]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \wave_int[2]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \wave_int[3]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \wave_int[4]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \wave_int[5]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \wave_int[6]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \wave_int[7]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \wave_int[8]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \wave_int[9]_i_1\ : label is "soft_lutpair4";
begin
\wave_int[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wave_in(16),
      I1 => odd,
      I2 => wave_in(0),
      O => p_1_in(0)
    );
\wave_int[10]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wave_in(26),
      I1 => odd,
      I2 => wave_in(10),
      O => p_1_in(10)
    );
\wave_int[11]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wave_in(27),
      I1 => odd,
      I2 => wave_in(11),
      O => p_1_in(11)
    );
\wave_int[12]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wave_in(28),
      I1 => odd,
      I2 => wave_in(12),
      O => p_1_in(12)
    );
\wave_int[13]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wave_in(29),
      I1 => odd,
      I2 => wave_in(13),
      O => p_1_in(13)
    );
\wave_int[14]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wave_in(30),
      I1 => odd,
      I2 => wave_in(14),
      O => p_1_in(14)
    );
\wave_int[15]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => aresetn,
      O => p_0_in
    );
\wave_int[15]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wave_in(31),
      I1 => odd,
      I2 => wave_in(15),
      O => p_1_in(15)
    );
\wave_int[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wave_in(17),
      I1 => odd,
      I2 => wave_in(1),
      O => p_1_in(1)
    );
\wave_int[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wave_in(18),
      I1 => odd,
      I2 => wave_in(2),
      O => p_1_in(2)
    );
\wave_int[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wave_in(19),
      I1 => odd,
      I2 => wave_in(3),
      O => p_1_in(3)
    );
\wave_int[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wave_in(20),
      I1 => odd,
      I2 => wave_in(4),
      O => p_1_in(4)
    );
\wave_int[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wave_in(21),
      I1 => odd,
      I2 => wave_in(5),
      O => p_1_in(5)
    );
\wave_int[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wave_in(22),
      I1 => odd,
      I2 => wave_in(6),
      O => p_1_in(6)
    );
\wave_int[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wave_in(23),
      I1 => odd,
      I2 => wave_in(7),
      O => p_1_in(7)
    );
\wave_int[8]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wave_in(24),
      I1 => odd,
      I2 => wave_in(8),
      O => p_1_in(8)
    );
\wave_int[9]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wave_in(25),
      I1 => odd,
      I2 => wave_in(9),
      O => p_1_in(9)
    );
\wave_int_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(0),
      Q => wave_out(0),
      R => p_0_in
    );
\wave_int_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(10),
      Q => wave_out(10),
      R => p_0_in
    );
\wave_int_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(11),
      Q => wave_out(11),
      R => p_0_in
    );
\wave_int_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(12),
      Q => wave_out(12),
      R => p_0_in
    );
\wave_int_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(13),
      Q => wave_out(13),
      R => p_0_in
    );
\wave_int_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(14),
      Q => wave_out(14),
      R => p_0_in
    );
\wave_int_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(15),
      Q => wave_out(15),
      R => p_0_in
    );
\wave_int_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(1),
      Q => wave_out(1),
      R => p_0_in
    );
\wave_int_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(2),
      Q => wave_out(2),
      R => p_0_in
    );
\wave_int_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(3),
      Q => wave_out(3),
      R => p_0_in
    );
\wave_int_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(4),
      Q => wave_out(4),
      R => p_0_in
    );
\wave_int_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(5),
      Q => wave_out(5),
      R => p_0_in
    );
\wave_int_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(6),
      Q => wave_out(6),
      R => p_0_in
    );
\wave_int_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(7),
      Q => wave_out(7),
      R => p_0_in
    );
\wave_int_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(8),
      Q => wave_out(8),
      R => p_0_in
    );
\wave_int_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(9),
      Q => wave_out(9),
      R => p_0_in
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_wave_awg_composer_0_0 is
  port (
    odd : in STD_LOGIC;
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    wave_in : in STD_LOGIC_VECTOR ( 31 downto 0 );
    wave_out : out STD_LOGIC_VECTOR ( 15 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of system_wave_awg_composer_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of system_wave_awg_composer_0_0 : entity is "system_wave_awg_composer_0_0,wave_awg_composer,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of system_wave_awg_composer_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of system_wave_awg_composer_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of system_wave_awg_composer_0_0 : entity is "wave_awg_composer,Vivado 2021.2";
end system_wave_awg_composer_0_0;

architecture STRUCTURE of system_wave_awg_composer_0_0 is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of aclk : signal is "xilinx.com:signal:clock:1.0 aclk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk : signal is "XIL_INTERFACENAME aclk, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of aresetn : signal is "xilinx.com:signal:reset:1.0 aresetn RST";
  attribute X_INTERFACE_PARAMETER of aresetn : signal is "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
inst: entity work.system_wave_awg_composer_0_0_wave_awg_composer
     port map (
      aclk => aclk,
      aresetn => aresetn,
      odd => odd,
      wave_in(31 downto 0) => wave_in(31 downto 0),
      wave_out(15 downto 0) => wave_out(15 downto 0)
    );
end STRUCTURE;
