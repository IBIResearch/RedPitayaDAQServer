-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:40:58 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top hbridgewaveform_inst_0_axis_variable_A_channel_1_0 -prefix
--               hbridgewaveform_inst_0_axis_variable_A_channel_1_0_ system_axis_variable_0_1_sim_netlist.vhdl
-- Design      : system_axis_variable_0_1
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity hbridgewaveform_inst_0_axis_variable_A_channel_1_0_axis_variable is
  port (
    m_axis_tdata : out STD_LOGIC_VECTOR ( 95 downto 0 );
    m_axis_tvalid : out STD_LOGIC;
    cfg_data : in STD_LOGIC_VECTOR ( 95 downto 0 );
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    m_axis_tready : in STD_LOGIC
  );
end hbridgewaveform_inst_0_axis_variable_A_channel_1_0_axis_variable;

architecture STRUCTURE of hbridgewaveform_inst_0_axis_variable_A_channel_1_0_axis_variable is
  signal int_tvalid_reg_i_10_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_11_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_12_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_14_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_15_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_16_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_17_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_19_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_1_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_20_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_21_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_22_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_24_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_25_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_26_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_27_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_29_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_30_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_31_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_32_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_34_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_35_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_36_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_37_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_38_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_39_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_40_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_41_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_4_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_5_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_6_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_7_n_0 : STD_LOGIC;
  signal int_tvalid_reg_i_9_n_0 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_13_n_0 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_13_n_1 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_13_n_2 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_13_n_3 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_18_n_0 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_18_n_1 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_18_n_2 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_18_n_3 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_23_n_0 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_23_n_1 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_23_n_2 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_23_n_3 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_28_n_0 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_28_n_1 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_28_n_2 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_28_n_3 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_2_n_0 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_2_n_1 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_2_n_2 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_2_n_3 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_33_n_0 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_33_n_1 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_33_n_2 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_33_n_3 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_3_n_0 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_3_n_1 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_3_n_2 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_3_n_3 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_8_n_0 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_8_n_1 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_8_n_2 : STD_LOGIC;
  signal int_tvalid_reg_reg_i_8_n_3 : STD_LOGIC;
  signal \^m_axis_tdata\ : STD_LOGIC_VECTOR ( 95 downto 0 );
  signal \^m_axis_tvalid\ : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal NLW_int_tvalid_reg_reg_i_13_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_int_tvalid_reg_reg_i_18_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_int_tvalid_reg_reg_i_2_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_int_tvalid_reg_reg_i_23_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_int_tvalid_reg_reg_i_28_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_int_tvalid_reg_reg_i_3_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_int_tvalid_reg_reg_i_33_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_int_tvalid_reg_reg_i_8_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
begin
  m_axis_tdata(95 downto 0) <= \^m_axis_tdata\(95 downto 0);
  m_axis_tvalid <= \^m_axis_tvalid\;
\int_tdata_reg[95]_i_1\: unisim.vcomponents.LUT1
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
\int_tdata_reg_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(16),
      Q => \^m_axis_tdata\(16),
      R => p_0_in
    );
\int_tdata_reg_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(17),
      Q => \^m_axis_tdata\(17),
      R => p_0_in
    );
\int_tdata_reg_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(18),
      Q => \^m_axis_tdata\(18),
      R => p_0_in
    );
\int_tdata_reg_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(19),
      Q => \^m_axis_tdata\(19),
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
\int_tdata_reg_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(20),
      Q => \^m_axis_tdata\(20),
      R => p_0_in
    );
\int_tdata_reg_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(21),
      Q => \^m_axis_tdata\(21),
      R => p_0_in
    );
\int_tdata_reg_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(22),
      Q => \^m_axis_tdata\(22),
      R => p_0_in
    );
\int_tdata_reg_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(23),
      Q => \^m_axis_tdata\(23),
      R => p_0_in
    );
\int_tdata_reg_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(24),
      Q => \^m_axis_tdata\(24),
      R => p_0_in
    );
\int_tdata_reg_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(25),
      Q => \^m_axis_tdata\(25),
      R => p_0_in
    );
\int_tdata_reg_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(26),
      Q => \^m_axis_tdata\(26),
      R => p_0_in
    );
\int_tdata_reg_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(27),
      Q => \^m_axis_tdata\(27),
      R => p_0_in
    );
\int_tdata_reg_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(28),
      Q => \^m_axis_tdata\(28),
      R => p_0_in
    );
\int_tdata_reg_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(29),
      Q => \^m_axis_tdata\(29),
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
\int_tdata_reg_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(30),
      Q => \^m_axis_tdata\(30),
      R => p_0_in
    );
\int_tdata_reg_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(31),
      Q => \^m_axis_tdata\(31),
      R => p_0_in
    );
\int_tdata_reg_reg[32]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(32),
      Q => \^m_axis_tdata\(32),
      R => p_0_in
    );
\int_tdata_reg_reg[33]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(33),
      Q => \^m_axis_tdata\(33),
      R => p_0_in
    );
\int_tdata_reg_reg[34]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(34),
      Q => \^m_axis_tdata\(34),
      R => p_0_in
    );
\int_tdata_reg_reg[35]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(35),
      Q => \^m_axis_tdata\(35),
      R => p_0_in
    );
\int_tdata_reg_reg[36]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(36),
      Q => \^m_axis_tdata\(36),
      R => p_0_in
    );
\int_tdata_reg_reg[37]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(37),
      Q => \^m_axis_tdata\(37),
      R => p_0_in
    );
\int_tdata_reg_reg[38]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(38),
      Q => \^m_axis_tdata\(38),
      R => p_0_in
    );
\int_tdata_reg_reg[39]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(39),
      Q => \^m_axis_tdata\(39),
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
\int_tdata_reg_reg[40]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(40),
      Q => \^m_axis_tdata\(40),
      R => p_0_in
    );
\int_tdata_reg_reg[41]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(41),
      Q => \^m_axis_tdata\(41),
      R => p_0_in
    );
\int_tdata_reg_reg[42]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(42),
      Q => \^m_axis_tdata\(42),
      R => p_0_in
    );
\int_tdata_reg_reg[43]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(43),
      Q => \^m_axis_tdata\(43),
      R => p_0_in
    );
\int_tdata_reg_reg[44]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(44),
      Q => \^m_axis_tdata\(44),
      R => p_0_in
    );
\int_tdata_reg_reg[45]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(45),
      Q => \^m_axis_tdata\(45),
      R => p_0_in
    );
\int_tdata_reg_reg[46]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(46),
      Q => \^m_axis_tdata\(46),
      R => p_0_in
    );
\int_tdata_reg_reg[47]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(47),
      Q => \^m_axis_tdata\(47),
      R => p_0_in
    );
\int_tdata_reg_reg[48]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(48),
      Q => \^m_axis_tdata\(48),
      R => p_0_in
    );
\int_tdata_reg_reg[49]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(49),
      Q => \^m_axis_tdata\(49),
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
\int_tdata_reg_reg[50]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(50),
      Q => \^m_axis_tdata\(50),
      R => p_0_in
    );
\int_tdata_reg_reg[51]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(51),
      Q => \^m_axis_tdata\(51),
      R => p_0_in
    );
\int_tdata_reg_reg[52]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(52),
      Q => \^m_axis_tdata\(52),
      R => p_0_in
    );
\int_tdata_reg_reg[53]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(53),
      Q => \^m_axis_tdata\(53),
      R => p_0_in
    );
\int_tdata_reg_reg[54]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(54),
      Q => \^m_axis_tdata\(54),
      R => p_0_in
    );
\int_tdata_reg_reg[55]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(55),
      Q => \^m_axis_tdata\(55),
      R => p_0_in
    );
\int_tdata_reg_reg[56]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(56),
      Q => \^m_axis_tdata\(56),
      R => p_0_in
    );
\int_tdata_reg_reg[57]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(57),
      Q => \^m_axis_tdata\(57),
      R => p_0_in
    );
\int_tdata_reg_reg[58]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(58),
      Q => \^m_axis_tdata\(58),
      R => p_0_in
    );
\int_tdata_reg_reg[59]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(59),
      Q => \^m_axis_tdata\(59),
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
\int_tdata_reg_reg[60]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(60),
      Q => \^m_axis_tdata\(60),
      R => p_0_in
    );
\int_tdata_reg_reg[61]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(61),
      Q => \^m_axis_tdata\(61),
      R => p_0_in
    );
\int_tdata_reg_reg[62]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(62),
      Q => \^m_axis_tdata\(62),
      R => p_0_in
    );
\int_tdata_reg_reg[63]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(63),
      Q => \^m_axis_tdata\(63),
      R => p_0_in
    );
\int_tdata_reg_reg[64]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(64),
      Q => \^m_axis_tdata\(64),
      R => p_0_in
    );
\int_tdata_reg_reg[65]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(65),
      Q => \^m_axis_tdata\(65),
      R => p_0_in
    );
\int_tdata_reg_reg[66]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(66),
      Q => \^m_axis_tdata\(66),
      R => p_0_in
    );
\int_tdata_reg_reg[67]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(67),
      Q => \^m_axis_tdata\(67),
      R => p_0_in
    );
\int_tdata_reg_reg[68]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(68),
      Q => \^m_axis_tdata\(68),
      R => p_0_in
    );
\int_tdata_reg_reg[69]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(69),
      Q => \^m_axis_tdata\(69),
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
\int_tdata_reg_reg[70]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(70),
      Q => \^m_axis_tdata\(70),
      R => p_0_in
    );
\int_tdata_reg_reg[71]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(71),
      Q => \^m_axis_tdata\(71),
      R => p_0_in
    );
\int_tdata_reg_reg[72]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(72),
      Q => \^m_axis_tdata\(72),
      R => p_0_in
    );
\int_tdata_reg_reg[73]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(73),
      Q => \^m_axis_tdata\(73),
      R => p_0_in
    );
\int_tdata_reg_reg[74]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(74),
      Q => \^m_axis_tdata\(74),
      R => p_0_in
    );
\int_tdata_reg_reg[75]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(75),
      Q => \^m_axis_tdata\(75),
      R => p_0_in
    );
\int_tdata_reg_reg[76]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(76),
      Q => \^m_axis_tdata\(76),
      R => p_0_in
    );
\int_tdata_reg_reg[77]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(77),
      Q => \^m_axis_tdata\(77),
      R => p_0_in
    );
\int_tdata_reg_reg[78]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(78),
      Q => \^m_axis_tdata\(78),
      R => p_0_in
    );
\int_tdata_reg_reg[79]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(79),
      Q => \^m_axis_tdata\(79),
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
\int_tdata_reg_reg[80]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(80),
      Q => \^m_axis_tdata\(80),
      R => p_0_in
    );
\int_tdata_reg_reg[81]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(81),
      Q => \^m_axis_tdata\(81),
      R => p_0_in
    );
\int_tdata_reg_reg[82]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(82),
      Q => \^m_axis_tdata\(82),
      R => p_0_in
    );
\int_tdata_reg_reg[83]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(83),
      Q => \^m_axis_tdata\(83),
      R => p_0_in
    );
\int_tdata_reg_reg[84]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(84),
      Q => \^m_axis_tdata\(84),
      R => p_0_in
    );
\int_tdata_reg_reg[85]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(85),
      Q => \^m_axis_tdata\(85),
      R => p_0_in
    );
\int_tdata_reg_reg[86]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(86),
      Q => \^m_axis_tdata\(86),
      R => p_0_in
    );
\int_tdata_reg_reg[87]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(87),
      Q => \^m_axis_tdata\(87),
      R => p_0_in
    );
\int_tdata_reg_reg[88]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(88),
      Q => \^m_axis_tdata\(88),
      R => p_0_in
    );
\int_tdata_reg_reg[89]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(89),
      Q => \^m_axis_tdata\(89),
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
\int_tdata_reg_reg[90]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(90),
      Q => \^m_axis_tdata\(90),
      R => p_0_in
    );
\int_tdata_reg_reg[91]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(91),
      Q => \^m_axis_tdata\(91),
      R => p_0_in
    );
\int_tdata_reg_reg[92]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(92),
      Q => \^m_axis_tdata\(92),
      R => p_0_in
    );
\int_tdata_reg_reg[93]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(93),
      Q => \^m_axis_tdata\(93),
      R => p_0_in
    );
\int_tdata_reg_reg[94]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(94),
      Q => \^m_axis_tdata\(94),
      R => p_0_in
    );
\int_tdata_reg_reg[95]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => cfg_data(95),
      Q => \^m_axis_tdata\(95),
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
      I0 => int_tvalid_reg_reg_i_2_n_0,
      I1 => aresetn,
      I2 => m_axis_tready,
      I3 => \^m_axis_tvalid\,
      O => int_tvalid_reg_i_1_n_0
    );
int_tvalid_reg_i_10: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(78),
      I1 => cfg_data(78),
      I2 => cfg_data(80),
      I3 => \^m_axis_tdata\(80),
      I4 => cfg_data(79),
      I5 => \^m_axis_tdata\(79),
      O => int_tvalid_reg_i_10_n_0
    );
int_tvalid_reg_i_11: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(75),
      I1 => cfg_data(75),
      I2 => cfg_data(77),
      I3 => \^m_axis_tdata\(77),
      I4 => cfg_data(76),
      I5 => \^m_axis_tdata\(76),
      O => int_tvalid_reg_i_11_n_0
    );
int_tvalid_reg_i_12: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(72),
      I1 => cfg_data(72),
      I2 => cfg_data(74),
      I3 => \^m_axis_tdata\(74),
      I4 => cfg_data(73),
      I5 => \^m_axis_tdata\(73),
      O => int_tvalid_reg_i_12_n_0
    );
int_tvalid_reg_i_14: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(69),
      I1 => cfg_data(69),
      I2 => cfg_data(71),
      I3 => \^m_axis_tdata\(71),
      I4 => cfg_data(70),
      I5 => \^m_axis_tdata\(70),
      O => int_tvalid_reg_i_14_n_0
    );
int_tvalid_reg_i_15: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(66),
      I1 => cfg_data(66),
      I2 => cfg_data(68),
      I3 => \^m_axis_tdata\(68),
      I4 => cfg_data(67),
      I5 => \^m_axis_tdata\(67),
      O => int_tvalid_reg_i_15_n_0
    );
int_tvalid_reg_i_16: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(63),
      I1 => cfg_data(63),
      I2 => cfg_data(65),
      I3 => \^m_axis_tdata\(65),
      I4 => cfg_data(64),
      I5 => \^m_axis_tdata\(64),
      O => int_tvalid_reg_i_16_n_0
    );
int_tvalid_reg_i_17: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(60),
      I1 => cfg_data(60),
      I2 => cfg_data(62),
      I3 => \^m_axis_tdata\(62),
      I4 => cfg_data(61),
      I5 => \^m_axis_tdata\(61),
      O => int_tvalid_reg_i_17_n_0
    );
int_tvalid_reg_i_19: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(57),
      I1 => cfg_data(57),
      I2 => cfg_data(59),
      I3 => \^m_axis_tdata\(59),
      I4 => cfg_data(58),
      I5 => \^m_axis_tdata\(58),
      O => int_tvalid_reg_i_19_n_0
    );
int_tvalid_reg_i_20: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(54),
      I1 => cfg_data(54),
      I2 => cfg_data(56),
      I3 => \^m_axis_tdata\(56),
      I4 => cfg_data(55),
      I5 => \^m_axis_tdata\(55),
      O => int_tvalid_reg_i_20_n_0
    );
int_tvalid_reg_i_21: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(51),
      I1 => cfg_data(51),
      I2 => cfg_data(53),
      I3 => \^m_axis_tdata\(53),
      I4 => cfg_data(52),
      I5 => \^m_axis_tdata\(52),
      O => int_tvalid_reg_i_21_n_0
    );
int_tvalid_reg_i_22: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(48),
      I1 => cfg_data(48),
      I2 => cfg_data(50),
      I3 => \^m_axis_tdata\(50),
      I4 => cfg_data(49),
      I5 => \^m_axis_tdata\(49),
      O => int_tvalid_reg_i_22_n_0
    );
int_tvalid_reg_i_24: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(45),
      I1 => cfg_data(45),
      I2 => cfg_data(47),
      I3 => \^m_axis_tdata\(47),
      I4 => cfg_data(46),
      I5 => \^m_axis_tdata\(46),
      O => int_tvalid_reg_i_24_n_0
    );
int_tvalid_reg_i_25: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(42),
      I1 => cfg_data(42),
      I2 => cfg_data(44),
      I3 => \^m_axis_tdata\(44),
      I4 => cfg_data(43),
      I5 => \^m_axis_tdata\(43),
      O => int_tvalid_reg_i_25_n_0
    );
int_tvalid_reg_i_26: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(39),
      I1 => cfg_data(39),
      I2 => cfg_data(41),
      I3 => \^m_axis_tdata\(41),
      I4 => cfg_data(40),
      I5 => \^m_axis_tdata\(40),
      O => int_tvalid_reg_i_26_n_0
    );
int_tvalid_reg_i_27: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(36),
      I1 => cfg_data(36),
      I2 => cfg_data(38),
      I3 => \^m_axis_tdata\(38),
      I4 => cfg_data(37),
      I5 => \^m_axis_tdata\(37),
      O => int_tvalid_reg_i_27_n_0
    );
int_tvalid_reg_i_29: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(33),
      I1 => cfg_data(33),
      I2 => cfg_data(35),
      I3 => \^m_axis_tdata\(35),
      I4 => cfg_data(34),
      I5 => \^m_axis_tdata\(34),
      O => int_tvalid_reg_i_29_n_0
    );
int_tvalid_reg_i_30: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(30),
      I1 => cfg_data(30),
      I2 => cfg_data(32),
      I3 => \^m_axis_tdata\(32),
      I4 => cfg_data(31),
      I5 => \^m_axis_tdata\(31),
      O => int_tvalid_reg_i_30_n_0
    );
int_tvalid_reg_i_31: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(27),
      I1 => cfg_data(27),
      I2 => cfg_data(29),
      I3 => \^m_axis_tdata\(29),
      I4 => cfg_data(28),
      I5 => \^m_axis_tdata\(28),
      O => int_tvalid_reg_i_31_n_0
    );
int_tvalid_reg_i_32: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(24),
      I1 => cfg_data(24),
      I2 => cfg_data(26),
      I3 => \^m_axis_tdata\(26),
      I4 => cfg_data(25),
      I5 => \^m_axis_tdata\(25),
      O => int_tvalid_reg_i_32_n_0
    );
int_tvalid_reg_i_34: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(21),
      I1 => cfg_data(21),
      I2 => cfg_data(23),
      I3 => \^m_axis_tdata\(23),
      I4 => cfg_data(22),
      I5 => \^m_axis_tdata\(22),
      O => int_tvalid_reg_i_34_n_0
    );
int_tvalid_reg_i_35: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(18),
      I1 => cfg_data(18),
      I2 => cfg_data(20),
      I3 => \^m_axis_tdata\(20),
      I4 => cfg_data(19),
      I5 => \^m_axis_tdata\(19),
      O => int_tvalid_reg_i_35_n_0
    );
int_tvalid_reg_i_36: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(15),
      I1 => cfg_data(15),
      I2 => cfg_data(17),
      I3 => \^m_axis_tdata\(17),
      I4 => cfg_data(16),
      I5 => \^m_axis_tdata\(16),
      O => int_tvalid_reg_i_36_n_0
    );
int_tvalid_reg_i_37: unisim.vcomponents.LUT6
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
      O => int_tvalid_reg_i_37_n_0
    );
int_tvalid_reg_i_38: unisim.vcomponents.LUT6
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
      O => int_tvalid_reg_i_38_n_0
    );
int_tvalid_reg_i_39: unisim.vcomponents.LUT6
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
      O => int_tvalid_reg_i_39_n_0
    );
int_tvalid_reg_i_4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(93),
      I1 => cfg_data(93),
      I2 => cfg_data(95),
      I3 => \^m_axis_tdata\(95),
      I4 => cfg_data(94),
      I5 => \^m_axis_tdata\(94),
      O => int_tvalid_reg_i_4_n_0
    );
int_tvalid_reg_i_40: unisim.vcomponents.LUT6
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
      O => int_tvalid_reg_i_40_n_0
    );
int_tvalid_reg_i_41: unisim.vcomponents.LUT6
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
      O => int_tvalid_reg_i_41_n_0
    );
int_tvalid_reg_i_5: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(90),
      I1 => cfg_data(90),
      I2 => cfg_data(92),
      I3 => \^m_axis_tdata\(92),
      I4 => cfg_data(91),
      I5 => \^m_axis_tdata\(91),
      O => int_tvalid_reg_i_5_n_0
    );
int_tvalid_reg_i_6: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(87),
      I1 => cfg_data(87),
      I2 => cfg_data(89),
      I3 => \^m_axis_tdata\(89),
      I4 => cfg_data(88),
      I5 => \^m_axis_tdata\(88),
      O => int_tvalid_reg_i_6_n_0
    );
int_tvalid_reg_i_7: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(84),
      I1 => cfg_data(84),
      I2 => cfg_data(86),
      I3 => \^m_axis_tdata\(86),
      I4 => cfg_data(85),
      I5 => \^m_axis_tdata\(85),
      O => int_tvalid_reg_i_7_n_0
    );
int_tvalid_reg_i_9: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \^m_axis_tdata\(81),
      I1 => cfg_data(81),
      I2 => cfg_data(83),
      I3 => \^m_axis_tdata\(83),
      I4 => cfg_data(82),
      I5 => \^m_axis_tdata\(82),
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
int_tvalid_reg_reg_i_13: unisim.vcomponents.CARRY4
     port map (
      CI => int_tvalid_reg_reg_i_18_n_0,
      CO(3) => int_tvalid_reg_reg_i_13_n_0,
      CO(2) => int_tvalid_reg_reg_i_13_n_1,
      CO(1) => int_tvalid_reg_reg_i_13_n_2,
      CO(0) => int_tvalid_reg_reg_i_13_n_3,
      CYINIT => '0',
      DI(3 downto 0) => B"1111",
      O(3 downto 0) => NLW_int_tvalid_reg_reg_i_13_O_UNCONNECTED(3 downto 0),
      S(3) => int_tvalid_reg_i_19_n_0,
      S(2) => int_tvalid_reg_i_20_n_0,
      S(1) => int_tvalid_reg_i_21_n_0,
      S(0) => int_tvalid_reg_i_22_n_0
    );
int_tvalid_reg_reg_i_18: unisim.vcomponents.CARRY4
     port map (
      CI => int_tvalid_reg_reg_i_23_n_0,
      CO(3) => int_tvalid_reg_reg_i_18_n_0,
      CO(2) => int_tvalid_reg_reg_i_18_n_1,
      CO(1) => int_tvalid_reg_reg_i_18_n_2,
      CO(0) => int_tvalid_reg_reg_i_18_n_3,
      CYINIT => '0',
      DI(3 downto 0) => B"1111",
      O(3 downto 0) => NLW_int_tvalid_reg_reg_i_18_O_UNCONNECTED(3 downto 0),
      S(3) => int_tvalid_reg_i_24_n_0,
      S(2) => int_tvalid_reg_i_25_n_0,
      S(1) => int_tvalid_reg_i_26_n_0,
      S(0) => int_tvalid_reg_i_27_n_0
    );
int_tvalid_reg_reg_i_2: unisim.vcomponents.CARRY4
     port map (
      CI => int_tvalid_reg_reg_i_3_n_0,
      CO(3) => int_tvalid_reg_reg_i_2_n_0,
      CO(2) => int_tvalid_reg_reg_i_2_n_1,
      CO(1) => int_tvalid_reg_reg_i_2_n_2,
      CO(0) => int_tvalid_reg_reg_i_2_n_3,
      CYINIT => '0',
      DI(3 downto 0) => B"1111",
      O(3 downto 0) => NLW_int_tvalid_reg_reg_i_2_O_UNCONNECTED(3 downto 0),
      S(3) => int_tvalid_reg_i_4_n_0,
      S(2) => int_tvalid_reg_i_5_n_0,
      S(1) => int_tvalid_reg_i_6_n_0,
      S(0) => int_tvalid_reg_i_7_n_0
    );
int_tvalid_reg_reg_i_23: unisim.vcomponents.CARRY4
     port map (
      CI => int_tvalid_reg_reg_i_28_n_0,
      CO(3) => int_tvalid_reg_reg_i_23_n_0,
      CO(2) => int_tvalid_reg_reg_i_23_n_1,
      CO(1) => int_tvalid_reg_reg_i_23_n_2,
      CO(0) => int_tvalid_reg_reg_i_23_n_3,
      CYINIT => '0',
      DI(3 downto 0) => B"1111",
      O(3 downto 0) => NLW_int_tvalid_reg_reg_i_23_O_UNCONNECTED(3 downto 0),
      S(3) => int_tvalid_reg_i_29_n_0,
      S(2) => int_tvalid_reg_i_30_n_0,
      S(1) => int_tvalid_reg_i_31_n_0,
      S(0) => int_tvalid_reg_i_32_n_0
    );
int_tvalid_reg_reg_i_28: unisim.vcomponents.CARRY4
     port map (
      CI => int_tvalid_reg_reg_i_33_n_0,
      CO(3) => int_tvalid_reg_reg_i_28_n_0,
      CO(2) => int_tvalid_reg_reg_i_28_n_1,
      CO(1) => int_tvalid_reg_reg_i_28_n_2,
      CO(0) => int_tvalid_reg_reg_i_28_n_3,
      CYINIT => '0',
      DI(3 downto 0) => B"1111",
      O(3 downto 0) => NLW_int_tvalid_reg_reg_i_28_O_UNCONNECTED(3 downto 0),
      S(3) => int_tvalid_reg_i_34_n_0,
      S(2) => int_tvalid_reg_i_35_n_0,
      S(1) => int_tvalid_reg_i_36_n_0,
      S(0) => int_tvalid_reg_i_37_n_0
    );
int_tvalid_reg_reg_i_3: unisim.vcomponents.CARRY4
     port map (
      CI => int_tvalid_reg_reg_i_8_n_0,
      CO(3) => int_tvalid_reg_reg_i_3_n_0,
      CO(2) => int_tvalid_reg_reg_i_3_n_1,
      CO(1) => int_tvalid_reg_reg_i_3_n_2,
      CO(0) => int_tvalid_reg_reg_i_3_n_3,
      CYINIT => '0',
      DI(3 downto 0) => B"1111",
      O(3 downto 0) => NLW_int_tvalid_reg_reg_i_3_O_UNCONNECTED(3 downto 0),
      S(3) => int_tvalid_reg_i_9_n_0,
      S(2) => int_tvalid_reg_i_10_n_0,
      S(1) => int_tvalid_reg_i_11_n_0,
      S(0) => int_tvalid_reg_i_12_n_0
    );
int_tvalid_reg_reg_i_33: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => int_tvalid_reg_reg_i_33_n_0,
      CO(2) => int_tvalid_reg_reg_i_33_n_1,
      CO(1) => int_tvalid_reg_reg_i_33_n_2,
      CO(0) => int_tvalid_reg_reg_i_33_n_3,
      CYINIT => '0',
      DI(3 downto 0) => B"1111",
      O(3 downto 0) => NLW_int_tvalid_reg_reg_i_33_O_UNCONNECTED(3 downto 0),
      S(3) => int_tvalid_reg_i_38_n_0,
      S(2) => int_tvalid_reg_i_39_n_0,
      S(1) => int_tvalid_reg_i_40_n_0,
      S(0) => int_tvalid_reg_i_41_n_0
    );
int_tvalid_reg_reg_i_8: unisim.vcomponents.CARRY4
     port map (
      CI => int_tvalid_reg_reg_i_13_n_0,
      CO(3) => int_tvalid_reg_reg_i_8_n_0,
      CO(2) => int_tvalid_reg_reg_i_8_n_1,
      CO(1) => int_tvalid_reg_reg_i_8_n_2,
      CO(0) => int_tvalid_reg_reg_i_8_n_3,
      CYINIT => '0',
      DI(3 downto 0) => B"1111",
      O(3 downto 0) => NLW_int_tvalid_reg_reg_i_8_O_UNCONNECTED(3 downto 0),
      S(3) => int_tvalid_reg_i_14_n_0,
      S(2) => int_tvalid_reg_i_15_n_0,
      S(1) => int_tvalid_reg_i_16_n_0,
      S(0) => int_tvalid_reg_i_17_n_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity hbridgewaveform_inst_0_axis_variable_A_channel_1_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    cfg_data : in STD_LOGIC_VECTOR ( 95 downto 0 );
    m_axis_tready : in STD_LOGIC;
    m_axis_tdata : out STD_LOGIC_VECTOR ( 95 downto 0 );
    m_axis_tvalid : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of hbridgewaveform_inst_0_axis_variable_A_channel_1_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of hbridgewaveform_inst_0_axis_variable_A_channel_1_0 : entity is "system_axis_variable_0_1,axis_variable,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of hbridgewaveform_inst_0_axis_variable_A_channel_1_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of hbridgewaveform_inst_0_axis_variable_A_channel_1_0 : entity is "package_project";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of hbridgewaveform_inst_0_axis_variable_A_channel_1_0 : entity is "axis_variable,Vivado 2021.2";
end hbridgewaveform_inst_0_axis_variable_A_channel_1_0;

architecture STRUCTURE of hbridgewaveform_inst_0_axis_variable_A_channel_1_0 is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of aclk : signal is "xilinx.com:signal:clock:1.0 aclk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk : signal is "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF M_AXIS, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of aresetn : signal is "xilinx.com:signal:reset:1.0 aresetn RST";
  attribute X_INTERFACE_PARAMETER of aresetn : signal is "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_tready : signal is "xilinx.com:interface:axis:1.0 M_AXIS TREADY";
  attribute X_INTERFACE_INFO of m_axis_tvalid : signal is "xilinx.com:interface:axis:1.0 M_AXIS TVALID";
  attribute X_INTERFACE_PARAMETER of m_axis_tvalid : signal is "XIL_INTERFACENAME M_AXIS, TDATA_NUM_BYTES 12, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_tdata : signal is "xilinx.com:interface:axis:1.0 M_AXIS TDATA";
begin
inst: entity work.hbridgewaveform_inst_0_axis_variable_A_channel_1_0_axis_variable
     port map (
      aclk => aclk,
      aresetn => aresetn,
      cfg_data(95 downto 0) => cfg_data(95 downto 0),
      m_axis_tdata(95 downto 0) => m_axis_tdata(95 downto 0),
      m_axis_tready => m_axis_tready,
      m_axis_tvalid => m_axis_tvalid
    );
end STRUCTURE;
