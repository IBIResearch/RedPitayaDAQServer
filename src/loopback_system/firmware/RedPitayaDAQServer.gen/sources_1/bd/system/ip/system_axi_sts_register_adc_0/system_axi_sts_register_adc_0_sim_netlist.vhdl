-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:40:37 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_axi_sts_register_adc_0/system_axi_sts_register_adc_0_sim_netlist.vhdl
-- Design      : system_axi_sts_register_adc_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_axi_sts_register_adc_0_axi_sts_register is
  port (
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    sts_data : in STD_LOGIC_VECTOR ( 63 downto 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_arvalid : in STD_LOGIC;
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axi_rready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of system_axi_sts_register_adc_0_axi_sts_register : entity is "axi_sts_register";
end system_axi_sts_register_adc_0_axi_sts_register;

architecture STRUCTURE of system_axi_sts_register_adc_0_axi_sts_register is
  signal int_rvalid_reg_i_1_n_0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal p_1_in : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \^s_axi_rvalid\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \int_rdata_reg[0]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \int_rdata_reg[10]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \int_rdata_reg[11]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \int_rdata_reg[12]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \int_rdata_reg[13]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \int_rdata_reg[14]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \int_rdata_reg[15]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \int_rdata_reg[16]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \int_rdata_reg[17]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \int_rdata_reg[18]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \int_rdata_reg[19]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \int_rdata_reg[1]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \int_rdata_reg[20]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \int_rdata_reg[21]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \int_rdata_reg[22]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \int_rdata_reg[23]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \int_rdata_reg[24]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \int_rdata_reg[25]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \int_rdata_reg[26]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \int_rdata_reg[27]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \int_rdata_reg[28]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \int_rdata_reg[29]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \int_rdata_reg[2]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \int_rdata_reg[30]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \int_rdata_reg[31]_i_2\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \int_rdata_reg[3]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \int_rdata_reg[4]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \int_rdata_reg[5]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \int_rdata_reg[6]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \int_rdata_reg[7]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \int_rdata_reg[8]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \int_rdata_reg[9]_i_1\ : label is "soft_lutpair4";
begin
  s_axi_rvalid <= \^s_axi_rvalid\;
\int_rdata_reg[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(32),
      I1 => s_axi_araddr(0),
      I2 => sts_data(0),
      O => p_1_in(0)
    );
\int_rdata_reg[10]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(42),
      I1 => s_axi_araddr(0),
      I2 => sts_data(10),
      O => p_1_in(10)
    );
\int_rdata_reg[11]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(43),
      I1 => s_axi_araddr(0),
      I2 => sts_data(11),
      O => p_1_in(11)
    );
\int_rdata_reg[12]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(44),
      I1 => s_axi_araddr(0),
      I2 => sts_data(12),
      O => p_1_in(12)
    );
\int_rdata_reg[13]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(45),
      I1 => s_axi_araddr(0),
      I2 => sts_data(13),
      O => p_1_in(13)
    );
\int_rdata_reg[14]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(46),
      I1 => s_axi_araddr(0),
      I2 => sts_data(14),
      O => p_1_in(14)
    );
\int_rdata_reg[15]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(47),
      I1 => s_axi_araddr(0),
      I2 => sts_data(15),
      O => p_1_in(15)
    );
\int_rdata_reg[16]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(48),
      I1 => s_axi_araddr(0),
      I2 => sts_data(16),
      O => p_1_in(16)
    );
\int_rdata_reg[17]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(49),
      I1 => s_axi_araddr(0),
      I2 => sts_data(17),
      O => p_1_in(17)
    );
\int_rdata_reg[18]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(50),
      I1 => s_axi_araddr(0),
      I2 => sts_data(18),
      O => p_1_in(18)
    );
\int_rdata_reg[19]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(51),
      I1 => s_axi_araddr(0),
      I2 => sts_data(19),
      O => p_1_in(19)
    );
\int_rdata_reg[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(33),
      I1 => s_axi_araddr(0),
      I2 => sts_data(1),
      O => p_1_in(1)
    );
\int_rdata_reg[20]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(52),
      I1 => s_axi_araddr(0),
      I2 => sts_data(20),
      O => p_1_in(20)
    );
\int_rdata_reg[21]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(53),
      I1 => s_axi_araddr(0),
      I2 => sts_data(21),
      O => p_1_in(21)
    );
\int_rdata_reg[22]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(54),
      I1 => s_axi_araddr(0),
      I2 => sts_data(22),
      O => p_1_in(22)
    );
\int_rdata_reg[23]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(55),
      I1 => s_axi_araddr(0),
      I2 => sts_data(23),
      O => p_1_in(23)
    );
\int_rdata_reg[24]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(56),
      I1 => s_axi_araddr(0),
      I2 => sts_data(24),
      O => p_1_in(24)
    );
\int_rdata_reg[25]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(57),
      I1 => s_axi_araddr(0),
      I2 => sts_data(25),
      O => p_1_in(25)
    );
\int_rdata_reg[26]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(58),
      I1 => s_axi_araddr(0),
      I2 => sts_data(26),
      O => p_1_in(26)
    );
\int_rdata_reg[27]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(59),
      I1 => s_axi_araddr(0),
      I2 => sts_data(27),
      O => p_1_in(27)
    );
\int_rdata_reg[28]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(60),
      I1 => s_axi_araddr(0),
      I2 => sts_data(28),
      O => p_1_in(28)
    );
\int_rdata_reg[29]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(61),
      I1 => s_axi_araddr(0),
      I2 => sts_data(29),
      O => p_1_in(29)
    );
\int_rdata_reg[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(34),
      I1 => s_axi_araddr(0),
      I2 => sts_data(2),
      O => p_1_in(2)
    );
\int_rdata_reg[30]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(62),
      I1 => s_axi_araddr(0),
      I2 => sts_data(30),
      O => p_1_in(30)
    );
\int_rdata_reg[31]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => aresetn,
      O => p_0_in
    );
\int_rdata_reg[31]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(63),
      I1 => s_axi_araddr(0),
      I2 => sts_data(31),
      O => p_1_in(31)
    );
\int_rdata_reg[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(35),
      I1 => s_axi_araddr(0),
      I2 => sts_data(3),
      O => p_1_in(3)
    );
\int_rdata_reg[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(36),
      I1 => s_axi_araddr(0),
      I2 => sts_data(4),
      O => p_1_in(4)
    );
\int_rdata_reg[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(37),
      I1 => s_axi_araddr(0),
      I2 => sts_data(5),
      O => p_1_in(5)
    );
\int_rdata_reg[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(38),
      I1 => s_axi_araddr(0),
      I2 => sts_data(6),
      O => p_1_in(6)
    );
\int_rdata_reg[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(39),
      I1 => s_axi_araddr(0),
      I2 => sts_data(7),
      O => p_1_in(7)
    );
\int_rdata_reg[8]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(40),
      I1 => s_axi_araddr(0),
      I2 => sts_data(8),
      O => p_1_in(8)
    );
\int_rdata_reg[9]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => sts_data(41),
      I1 => s_axi_araddr(0),
      I2 => sts_data(9),
      O => p_1_in(9)
    );
\int_rdata_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(0),
      Q => s_axi_rdata(0),
      R => p_0_in
    );
\int_rdata_reg_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(10),
      Q => s_axi_rdata(10),
      R => p_0_in
    );
\int_rdata_reg_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(11),
      Q => s_axi_rdata(11),
      R => p_0_in
    );
\int_rdata_reg_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(12),
      Q => s_axi_rdata(12),
      R => p_0_in
    );
\int_rdata_reg_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(13),
      Q => s_axi_rdata(13),
      R => p_0_in
    );
\int_rdata_reg_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(14),
      Q => s_axi_rdata(14),
      R => p_0_in
    );
\int_rdata_reg_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(15),
      Q => s_axi_rdata(15),
      R => p_0_in
    );
\int_rdata_reg_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(16),
      Q => s_axi_rdata(16),
      R => p_0_in
    );
\int_rdata_reg_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(17),
      Q => s_axi_rdata(17),
      R => p_0_in
    );
\int_rdata_reg_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(18),
      Q => s_axi_rdata(18),
      R => p_0_in
    );
\int_rdata_reg_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(19),
      Q => s_axi_rdata(19),
      R => p_0_in
    );
\int_rdata_reg_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(1),
      Q => s_axi_rdata(1),
      R => p_0_in
    );
\int_rdata_reg_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(20),
      Q => s_axi_rdata(20),
      R => p_0_in
    );
\int_rdata_reg_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(21),
      Q => s_axi_rdata(21),
      R => p_0_in
    );
\int_rdata_reg_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(22),
      Q => s_axi_rdata(22),
      R => p_0_in
    );
\int_rdata_reg_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(23),
      Q => s_axi_rdata(23),
      R => p_0_in
    );
\int_rdata_reg_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(24),
      Q => s_axi_rdata(24),
      R => p_0_in
    );
\int_rdata_reg_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(25),
      Q => s_axi_rdata(25),
      R => p_0_in
    );
\int_rdata_reg_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(26),
      Q => s_axi_rdata(26),
      R => p_0_in
    );
\int_rdata_reg_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(27),
      Q => s_axi_rdata(27),
      R => p_0_in
    );
\int_rdata_reg_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(28),
      Q => s_axi_rdata(28),
      R => p_0_in
    );
\int_rdata_reg_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(29),
      Q => s_axi_rdata(29),
      R => p_0_in
    );
\int_rdata_reg_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(2),
      Q => s_axi_rdata(2),
      R => p_0_in
    );
\int_rdata_reg_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(30),
      Q => s_axi_rdata(30),
      R => p_0_in
    );
\int_rdata_reg_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(31),
      Q => s_axi_rdata(31),
      R => p_0_in
    );
\int_rdata_reg_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(3),
      Q => s_axi_rdata(3),
      R => p_0_in
    );
\int_rdata_reg_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(4),
      Q => s_axi_rdata(4),
      R => p_0_in
    );
\int_rdata_reg_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(5),
      Q => s_axi_rdata(5),
      R => p_0_in
    );
\int_rdata_reg_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(6),
      Q => s_axi_rdata(6),
      R => p_0_in
    );
\int_rdata_reg_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(7),
      Q => s_axi_rdata(7),
      R => p_0_in
    );
\int_rdata_reg_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(8),
      Q => s_axi_rdata(8),
      R => p_0_in
    );
\int_rdata_reg_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_1_in(9),
      Q => s_axi_rdata(9),
      R => p_0_in
    );
int_rvalid_reg_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0C88"
    )
        port map (
      I0 => s_axi_arvalid,
      I1 => aresetn,
      I2 => s_axi_rready,
      I3 => \^s_axi_rvalid\,
      O => int_rvalid_reg_i_1_n_0
    );
int_rvalid_reg_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => int_rvalid_reg_i_1_n_0,
      Q => \^s_axi_rvalid\,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_axi_sts_register_adc_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    sts_data : in STD_LOGIC_VECTOR ( 63 downto 0 );
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of system_axi_sts_register_adc_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of system_axi_sts_register_adc_0 : entity is "system_axi_sts_register_adc_0,axi_sts_register,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of system_axi_sts_register_adc_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of system_axi_sts_register_adc_0 : entity is "package_project";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of system_axi_sts_register_adc_0 : entity is "axi_sts_register,Vivado 2021.2";
end system_axi_sts_register_adc_0;

architecture STRUCTURE of system_axi_sts_register_adc_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \<const1>\ : STD_LOGIC;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of aclk : signal is "xilinx.com:signal:clock:1.0 aclk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk : signal is "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF S_AXI, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of aresetn : signal is "xilinx.com:signal:reset:1.0 aresetn RST";
  attribute X_INTERFACE_PARAMETER of aresetn : signal is "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_arready : signal is "xilinx.com:interface:aximm:1.0 S_AXI ARREADY";
  attribute X_INTERFACE_INFO of s_axi_arvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI ARVALID";
  attribute X_INTERFACE_INFO of s_axi_awready : signal is "xilinx.com:interface:aximm:1.0 S_AXI AWREADY";
  attribute X_INTERFACE_INFO of s_axi_awvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI AWVALID";
  attribute X_INTERFACE_INFO of s_axi_bready : signal is "xilinx.com:interface:aximm:1.0 S_AXI BREADY";
  attribute X_INTERFACE_INFO of s_axi_bvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI BVALID";
  attribute X_INTERFACE_INFO of s_axi_rready : signal is "xilinx.com:interface:aximm:1.0 S_AXI RREADY";
  attribute X_INTERFACE_PARAMETER of s_axi_rready : signal is "XIL_INTERFACENAME S_AXI, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 125000000, ID_WIDTH 0, ADDR_WIDTH 32, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 0, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_rvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI RVALID";
  attribute X_INTERFACE_INFO of s_axi_wready : signal is "xilinx.com:interface:aximm:1.0 S_AXI WREADY";
  attribute X_INTERFACE_INFO of s_axi_wvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI WVALID";
  attribute X_INTERFACE_INFO of s_axi_araddr : signal is "xilinx.com:interface:aximm:1.0 S_AXI ARADDR";
  attribute X_INTERFACE_INFO of s_axi_awaddr : signal is "xilinx.com:interface:aximm:1.0 S_AXI AWADDR";
  attribute X_INTERFACE_INFO of s_axi_bresp : signal is "xilinx.com:interface:aximm:1.0 S_AXI BRESP";
  attribute X_INTERFACE_INFO of s_axi_rdata : signal is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of s_axi_rresp : signal is "xilinx.com:interface:aximm:1.0 S_AXI RRESP";
  attribute X_INTERFACE_INFO of s_axi_wdata : signal is "xilinx.com:interface:aximm:1.0 S_AXI WDATA";
begin
  s_axi_arready <= \<const1>\;
  s_axi_awready <= \<const0>\;
  s_axi_bresp(1) <= \<const0>\;
  s_axi_bresp(0) <= \<const0>\;
  s_axi_bvalid <= \<const0>\;
  s_axi_rresp(1) <= \<const0>\;
  s_axi_rresp(0) <= \<const0>\;
  s_axi_wready <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
VCC: unisim.vcomponents.VCC
     port map (
      P => \<const1>\
    );
inst: entity work.system_axi_sts_register_adc_0_axi_sts_register
     port map (
      aclk => aclk,
      aresetn => aresetn,
      s_axi_araddr(0) => s_axi_araddr(2),
      s_axi_arvalid => s_axi_arvalid,
      s_axi_rdata(31 downto 0) => s_axi_rdata(31 downto 0),
      s_axi_rready => s_axi_rready,
      s_axi_rvalid => s_axi_rvalid,
      sts_data(63 downto 0) => sts_data(63 downto 0)
    );
end STRUCTURE;
