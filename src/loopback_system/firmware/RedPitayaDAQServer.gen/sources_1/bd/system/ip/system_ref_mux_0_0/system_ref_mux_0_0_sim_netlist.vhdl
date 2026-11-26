-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Tue Nov 24 07:28:12 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Vivado/xc7z020/loopback_system/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_ref_mux_0_0/system_ref_mux_0_0_sim_netlist.vhdl
-- Design      : system_ref_mux_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_ref_mux_0_0_ref_mux is
  port (
    m_axis_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axis_tvalid : out STD_LOGIC;
    sel : in STD_LOGIC_VECTOR ( 1 downto 0 );
    aclk : in STD_LOGIC;
    s01_axis_tvalid : in STD_LOGIC;
    s02_axis_tvalid : in STD_LOGIC;
    s00_axis_tvalid : in STD_LOGIC;
    s01_axis_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s02_axis_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axis_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    aresetn : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of system_ref_mux_0_0_ref_mux : entity is "ref_mux";
end system_ref_mux_0_0_ref_mux;

architecture STRUCTURE of system_ref_mux_0_0_ref_mux is
  signal \m_axis_tvalid__0_n_0\ : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal p_1_in : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal sel_r : STD_LOGIC_VECTOR ( 1 downto 0 );
begin
\m_axis_tdata[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(0),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(0),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(0),
      O => p_1_in(0)
    );
\m_axis_tdata[10]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(10),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(10),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(10),
      O => p_1_in(10)
    );
\m_axis_tdata[11]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(11),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(11),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(11),
      O => p_1_in(11)
    );
\m_axis_tdata[12]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(12),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(12),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(12),
      O => p_1_in(12)
    );
\m_axis_tdata[13]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(13),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(13),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(13),
      O => p_1_in(13)
    );
\m_axis_tdata[14]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(14),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(14),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(14),
      O => p_1_in(14)
    );
\m_axis_tdata[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(15),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(15),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(15),
      O => p_1_in(15)
    );
\m_axis_tdata[16]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(16),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(16),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(16),
      O => p_1_in(16)
    );
\m_axis_tdata[17]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(17),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(17),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(17),
      O => p_1_in(17)
    );
\m_axis_tdata[18]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(18),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(18),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(18),
      O => p_1_in(18)
    );
\m_axis_tdata[19]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(19),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(19),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(19),
      O => p_1_in(19)
    );
\m_axis_tdata[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(1),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(1),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(1),
      O => p_1_in(1)
    );
\m_axis_tdata[20]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(20),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(20),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(20),
      O => p_1_in(20)
    );
\m_axis_tdata[21]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(21),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(21),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(21),
      O => p_1_in(21)
    );
\m_axis_tdata[22]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(22),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(22),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(22),
      O => p_1_in(22)
    );
\m_axis_tdata[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(23),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(23),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(23),
      O => p_1_in(23)
    );
\m_axis_tdata[24]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(24),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(24),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(24),
      O => p_1_in(24)
    );
\m_axis_tdata[25]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(25),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(25),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(25),
      O => p_1_in(25)
    );
\m_axis_tdata[26]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(26),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(26),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(26),
      O => p_1_in(26)
    );
\m_axis_tdata[27]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(27),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(27),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(27),
      O => p_1_in(27)
    );
\m_axis_tdata[28]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(28),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(28),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(28),
      O => p_1_in(28)
    );
\m_axis_tdata[29]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(29),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(29),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(29),
      O => p_1_in(29)
    );
\m_axis_tdata[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(2),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(2),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(2),
      O => p_1_in(2)
    );
\m_axis_tdata[30]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(30),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(30),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(30),
      O => p_1_in(30)
    );
\m_axis_tdata[31]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => aresetn,
      O => p_0_in
    );
\m_axis_tdata[31]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(31),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(31),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(31),
      O => p_1_in(31)
    );
\m_axis_tdata[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(3),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(3),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(3),
      O => p_1_in(3)
    );
\m_axis_tdata[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(4),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(4),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(4),
      O => p_1_in(4)
    );
\m_axis_tdata[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(5),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(5),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(5),
      O => p_1_in(5)
    );
\m_axis_tdata[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(6),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(6),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(6),
      O => p_1_in(6)
    );
\m_axis_tdata[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(7),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(7),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(7),
      O => p_1_in(7)
    );
\m_axis_tdata[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(8),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(8),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(8),
      O => p_1_in(8)
    );
\m_axis_tdata[9]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tdata(9),
      I1 => sel_r(0),
      I2 => s02_axis_tdata(9),
      I3 => sel_r(1),
      I4 => s00_axis_tdata(9),
      O => p_1_in(9)
    );
\m_axis_tdata_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(0),
      Q => m_axis_tdata(0),
      R => p_0_in
    );
\m_axis_tdata_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(10),
      Q => m_axis_tdata(10),
      R => p_0_in
    );
\m_axis_tdata_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(11),
      Q => m_axis_tdata(11),
      R => p_0_in
    );
\m_axis_tdata_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(12),
      Q => m_axis_tdata(12),
      R => p_0_in
    );
\m_axis_tdata_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(13),
      Q => m_axis_tdata(13),
      R => p_0_in
    );
\m_axis_tdata_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(14),
      Q => m_axis_tdata(14),
      R => p_0_in
    );
\m_axis_tdata_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(15),
      Q => m_axis_tdata(15),
      R => p_0_in
    );
\m_axis_tdata_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(16),
      Q => m_axis_tdata(16),
      R => p_0_in
    );
\m_axis_tdata_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(17),
      Q => m_axis_tdata(17),
      R => p_0_in
    );
\m_axis_tdata_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(18),
      Q => m_axis_tdata(18),
      R => p_0_in
    );
\m_axis_tdata_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(19),
      Q => m_axis_tdata(19),
      R => p_0_in
    );
\m_axis_tdata_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(1),
      Q => m_axis_tdata(1),
      R => p_0_in
    );
\m_axis_tdata_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(20),
      Q => m_axis_tdata(20),
      R => p_0_in
    );
\m_axis_tdata_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(21),
      Q => m_axis_tdata(21),
      R => p_0_in
    );
\m_axis_tdata_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(22),
      Q => m_axis_tdata(22),
      R => p_0_in
    );
\m_axis_tdata_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(23),
      Q => m_axis_tdata(23),
      R => p_0_in
    );
\m_axis_tdata_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(24),
      Q => m_axis_tdata(24),
      R => p_0_in
    );
\m_axis_tdata_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(25),
      Q => m_axis_tdata(25),
      R => p_0_in
    );
\m_axis_tdata_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(26),
      Q => m_axis_tdata(26),
      R => p_0_in
    );
\m_axis_tdata_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(27),
      Q => m_axis_tdata(27),
      R => p_0_in
    );
\m_axis_tdata_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(28),
      Q => m_axis_tdata(28),
      R => p_0_in
    );
\m_axis_tdata_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(29),
      Q => m_axis_tdata(29),
      R => p_0_in
    );
\m_axis_tdata_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(2),
      Q => m_axis_tdata(2),
      R => p_0_in
    );
\m_axis_tdata_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(30),
      Q => m_axis_tdata(30),
      R => p_0_in
    );
\m_axis_tdata_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(31),
      Q => m_axis_tdata(31),
      R => p_0_in
    );
\m_axis_tdata_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(3),
      Q => m_axis_tdata(3),
      R => p_0_in
    );
\m_axis_tdata_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(4),
      Q => m_axis_tdata(4),
      R => p_0_in
    );
\m_axis_tdata_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(5),
      Q => m_axis_tdata(5),
      R => p_0_in
    );
\m_axis_tdata_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(6),
      Q => m_axis_tdata(6),
      R => p_0_in
    );
\m_axis_tdata_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(7),
      Q => m_axis_tdata(7),
      R => p_0_in
    );
\m_axis_tdata_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(8),
      Q => m_axis_tdata(8),
      R => p_0_in
    );
\m_axis_tdata_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => p_1_in(9),
      Q => m_axis_tdata(9),
      R => p_0_in
    );
\m_axis_tvalid__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => s01_axis_tvalid,
      I1 => sel_r(0),
      I2 => s02_axis_tvalid,
      I3 => sel_r(1),
      I4 => s00_axis_tvalid,
      O => \m_axis_tvalid__0_n_0\
    );
m_axis_tvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \m_axis_tvalid__0_n_0\,
      Q => m_axis_tvalid,
      R => p_0_in
    );
\sel_r_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => sel(0),
      Q => sel_r(0),
      R => p_0_in
    );
\sel_r_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => sel(1),
      Q => sel_r(1),
      R => p_0_in
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_ref_mux_0_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    sel : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axis_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axis_tvalid : in STD_LOGIC;
    s01_axis_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s01_axis_tvalid : in STD_LOGIC;
    s02_axis_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s02_axis_tvalid : in STD_LOGIC;
    m_axis_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axis_tvalid : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of system_ref_mux_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of system_ref_mux_0_0 : entity is "system_ref_mux_0_0,ref_mux,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of system_ref_mux_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of system_ref_mux_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of system_ref_mux_0_0 : entity is "ref_mux,Vivado 2021.2";
end system_ref_mux_0_0;

architecture STRUCTURE of system_ref_mux_0_0 is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of aclk : signal is "xilinx.com:signal:clock:1.0 aclk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk : signal is "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF s00_axis:s01_axis:s02_axis:m_axis, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of aresetn : signal is "xilinx.com:signal:reset:1.0 aresetn RST";
  attribute X_INTERFACE_PARAMETER of aresetn : signal is "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_tvalid : signal is "xilinx.com:interface:axis:1.0 m_axis TVALID";
  attribute X_INTERFACE_PARAMETER of m_axis_tvalid : signal is "XIL_INTERFACENAME m_axis, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axis_tvalid : signal is "xilinx.com:interface:axis:1.0 s00_axis TVALID";
  attribute X_INTERFACE_PARAMETER of s00_axis_tvalid : signal is "XIL_INTERFACENAME s00_axis, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s01_axis_tvalid : signal is "xilinx.com:interface:axis:1.0 s01_axis TVALID";
  attribute X_INTERFACE_PARAMETER of s01_axis_tvalid : signal is "XIL_INTERFACENAME s01_axis, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s02_axis_tvalid : signal is "xilinx.com:interface:axis:1.0 s02_axis TVALID";
  attribute X_INTERFACE_PARAMETER of s02_axis_tvalid : signal is "XIL_INTERFACENAME s02_axis, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_tdata : signal is "xilinx.com:interface:axis:1.0 m_axis TDATA";
  attribute X_INTERFACE_INFO of s00_axis_tdata : signal is "xilinx.com:interface:axis:1.0 s00_axis TDATA";
  attribute X_INTERFACE_INFO of s01_axis_tdata : signal is "xilinx.com:interface:axis:1.0 s01_axis TDATA";
  attribute X_INTERFACE_INFO of s02_axis_tdata : signal is "xilinx.com:interface:axis:1.0 s02_axis TDATA";
begin
inst: entity work.system_ref_mux_0_0_ref_mux
     port map (
      aclk => aclk,
      aresetn => aresetn,
      m_axis_tdata(31 downto 0) => m_axis_tdata(31 downto 0),
      m_axis_tvalid => m_axis_tvalid,
      s00_axis_tdata(31 downto 0) => s00_axis_tdata(31 downto 0),
      s00_axis_tvalid => s00_axis_tvalid,
      s01_axis_tdata(31 downto 0) => s01_axis_tdata(31 downto 0),
      s01_axis_tvalid => s01_axis_tvalid,
      s02_axis_tdata(31 downto 0) => s02_axis_tdata(31 downto 0),
      s02_axis_tvalid => s02_axis_tvalid,
      sel(1 downto 0) => sel(1 downto 0)
    );
end STRUCTURE;
