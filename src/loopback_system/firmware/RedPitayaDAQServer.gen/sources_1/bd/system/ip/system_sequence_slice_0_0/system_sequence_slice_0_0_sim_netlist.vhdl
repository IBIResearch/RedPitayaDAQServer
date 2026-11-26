-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:39:24 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_sequence_slice_0_0/system_sequence_slice_0_0_sim_netlist.vhdl
-- Design      : system_sequence_slice_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_sequence_slice_0_0_sequence_slice is
  port (
    Q : out STD_LOGIC_VECTOR ( 81 downto 0 );
    seq_data : in STD_LOGIC_VECTOR ( 81 downto 0 );
    clk : in STD_LOGIC;
    aresetn : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of system_sequence_slice_0_0_sequence_slice : entity is "sequence_slice";
end system_sequence_slice_0_0_sequence_slice;

architecture STRUCTURE of system_sequence_slice_0_0_sequence_slice is
  signal p_0_in : STD_LOGIC;
begin
\seq_data_int[13]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => aresetn,
      O => p_0_in
    );
\seq_data_int_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(0),
      Q => Q(0),
      R => p_0_in
    );
\seq_data_int_reg[100]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(78),
      Q => Q(78),
      R => p_0_in
    );
\seq_data_int_reg[101]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(79),
      Q => Q(79),
      R => p_0_in
    );
\seq_data_int_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(10),
      Q => Q(10),
      R => p_0_in
    );
\seq_data_int_reg[112]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(80),
      Q => Q(80),
      R => p_0_in
    );
\seq_data_int_reg[113]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(81),
      Q => Q(81),
      R => p_0_in
    );
\seq_data_int_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(11),
      Q => Q(11),
      R => p_0_in
    );
\seq_data_int_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(12),
      Q => Q(12),
      R => p_0_in
    );
\seq_data_int_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(13),
      Q => Q(13),
      R => p_0_in
    );
\seq_data_int_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(14),
      Q => Q(14),
      R => p_0_in
    );
\seq_data_int_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(15),
      Q => Q(15),
      R => p_0_in
    );
\seq_data_int_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(16),
      Q => Q(16),
      R => p_0_in
    );
\seq_data_int_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(17),
      Q => Q(17),
      R => p_0_in
    );
\seq_data_int_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(18),
      Q => Q(18),
      R => p_0_in
    );
\seq_data_int_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(1),
      Q => Q(1),
      R => p_0_in
    );
\seq_data_int_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(19),
      Q => Q(19),
      R => p_0_in
    );
\seq_data_int_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(20),
      Q => Q(20),
      R => p_0_in
    );
\seq_data_int_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(21),
      Q => Q(21),
      R => p_0_in
    );
\seq_data_int_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(22),
      Q => Q(22),
      R => p_0_in
    );
\seq_data_int_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(23),
      Q => Q(23),
      R => p_0_in
    );
\seq_data_int_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(24),
      Q => Q(24),
      R => p_0_in
    );
\seq_data_int_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(25),
      Q => Q(25),
      R => p_0_in
    );
\seq_data_int_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(26),
      Q => Q(26),
      R => p_0_in
    );
\seq_data_int_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(27),
      Q => Q(27),
      R => p_0_in
    );
\seq_data_int_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(28),
      Q => Q(28),
      R => p_0_in
    );
\seq_data_int_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(2),
      Q => Q(2),
      R => p_0_in
    );
\seq_data_int_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(29),
      Q => Q(29),
      R => p_0_in
    );
\seq_data_int_reg[32]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(30),
      Q => Q(30),
      R => p_0_in
    );
\seq_data_int_reg[33]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(31),
      Q => Q(31),
      R => p_0_in
    );
\seq_data_int_reg[34]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(32),
      Q => Q(32),
      R => p_0_in
    );
\seq_data_int_reg[35]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(33),
      Q => Q(33),
      R => p_0_in
    );
\seq_data_int_reg[36]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(34),
      Q => Q(34),
      R => p_0_in
    );
\seq_data_int_reg[37]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(35),
      Q => Q(35),
      R => p_0_in
    );
\seq_data_int_reg[38]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(36),
      Q => Q(36),
      R => p_0_in
    );
\seq_data_int_reg[39]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(37),
      Q => Q(37),
      R => p_0_in
    );
\seq_data_int_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(3),
      Q => Q(3),
      R => p_0_in
    );
\seq_data_int_reg[40]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(38),
      Q => Q(38),
      R => p_0_in
    );
\seq_data_int_reg[41]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(39),
      Q => Q(39),
      R => p_0_in
    );
\seq_data_int_reg[42]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(40),
      Q => Q(40),
      R => p_0_in
    );
\seq_data_int_reg[48]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(41),
      Q => Q(41),
      R => p_0_in
    );
\seq_data_int_reg[49]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(42),
      Q => Q(42),
      R => p_0_in
    );
\seq_data_int_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(4),
      Q => Q(4),
      R => p_0_in
    );
\seq_data_int_reg[50]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(43),
      Q => Q(43),
      R => p_0_in
    );
\seq_data_int_reg[51]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(44),
      Q => Q(44),
      R => p_0_in
    );
\seq_data_int_reg[52]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(45),
      Q => Q(45),
      R => p_0_in
    );
\seq_data_int_reg[53]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(46),
      Q => Q(46),
      R => p_0_in
    );
\seq_data_int_reg[54]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(47),
      Q => Q(47),
      R => p_0_in
    );
\seq_data_int_reg[55]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(48),
      Q => Q(48),
      R => p_0_in
    );
\seq_data_int_reg[56]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(49),
      Q => Q(49),
      R => p_0_in
    );
\seq_data_int_reg[57]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(50),
      Q => Q(50),
      R => p_0_in
    );
\seq_data_int_reg[58]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(51),
      Q => Q(51),
      R => p_0_in
    );
\seq_data_int_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(5),
      Q => Q(5),
      R => p_0_in
    );
\seq_data_int_reg[64]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(52),
      Q => Q(52),
      R => p_0_in
    );
\seq_data_int_reg[65]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(53),
      Q => Q(53),
      R => p_0_in
    );
\seq_data_int_reg[66]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(54),
      Q => Q(54),
      R => p_0_in
    );
\seq_data_int_reg[67]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(55),
      Q => Q(55),
      R => p_0_in
    );
\seq_data_int_reg[68]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(56),
      Q => Q(56),
      R => p_0_in
    );
\seq_data_int_reg[69]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(57),
      Q => Q(57),
      R => p_0_in
    );
\seq_data_int_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(6),
      Q => Q(6),
      R => p_0_in
    );
\seq_data_int_reg[70]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(58),
      Q => Q(58),
      R => p_0_in
    );
\seq_data_int_reg[71]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(59),
      Q => Q(59),
      R => p_0_in
    );
\seq_data_int_reg[72]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(60),
      Q => Q(60),
      R => p_0_in
    );
\seq_data_int_reg[73]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(61),
      Q => Q(61),
      R => p_0_in
    );
\seq_data_int_reg[74]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(62),
      Q => Q(62),
      R => p_0_in
    );
\seq_data_int_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(7),
      Q => Q(7),
      R => p_0_in
    );
\seq_data_int_reg[80]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(63),
      Q => Q(63),
      R => p_0_in
    );
\seq_data_int_reg[81]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(64),
      Q => Q(64),
      R => p_0_in
    );
\seq_data_int_reg[82]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(65),
      Q => Q(65),
      R => p_0_in
    );
\seq_data_int_reg[83]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(66),
      Q => Q(66),
      R => p_0_in
    );
\seq_data_int_reg[84]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(67),
      Q => Q(67),
      R => p_0_in
    );
\seq_data_int_reg[85]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(68),
      Q => Q(68),
      R => p_0_in
    );
\seq_data_int_reg[86]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(69),
      Q => Q(69),
      R => p_0_in
    );
\seq_data_int_reg[87]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(70),
      Q => Q(70),
      R => p_0_in
    );
\seq_data_int_reg[88]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(71),
      Q => Q(71),
      R => p_0_in
    );
\seq_data_int_reg[89]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(72),
      Q => Q(72),
      R => p_0_in
    );
\seq_data_int_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(8),
      Q => Q(8),
      R => p_0_in
    );
\seq_data_int_reg[90]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(73),
      Q => Q(73),
      R => p_0_in
    );
\seq_data_int_reg[96]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(74),
      Q => Q(74),
      R => p_0_in
    );
\seq_data_int_reg[97]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(75),
      Q => Q(75),
      R => p_0_in
    );
\seq_data_int_reg[98]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(76),
      Q => Q(76),
      R => p_0_in
    );
\seq_data_int_reg[99]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(77),
      Q => Q(77),
      R => p_0_in
    );
\seq_data_int_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => seq_data(9),
      Q => Q(9),
      R => p_0_in
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_sequence_slice_0_0 is
  port (
    clk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    seq_data : in STD_LOGIC_VECTOR ( 127 downto 0 );
    dac_value_0 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    dac_value_1 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    pdm_value_0 : out STD_LOGIC_VECTOR ( 10 downto 0 );
    pdm_value_1 : out STD_LOGIC_VECTOR ( 10 downto 0 );
    pdm_value_2 : out STD_LOGIC_VECTOR ( 10 downto 0 );
    pdm_value_3 : out STD_LOGIC_VECTOR ( 10 downto 0 );
    enable_dac : out STD_LOGIC_VECTOR ( 1 downto 0 );
    resync_dac : out STD_LOGIC_VECTOR ( 1 downto 0 );
    enable_pdm : out STD_LOGIC_VECTOR ( 3 downto 0 );
    enable_dac_ramp_down : out STD_LOGIC_VECTOR ( 1 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of system_sequence_slice_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of system_sequence_slice_0_0 : entity is "system_sequence_slice_0_0,sequence_slice,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of system_sequence_slice_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of system_sequence_slice_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of system_sequence_slice_0_0 : entity is "sequence_slice,Vivado 2021.2";
end system_sequence_slice_0_0;

architecture STRUCTURE of system_sequence_slice_0_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \^dac_value_0\ : STD_LOGIC_VECTOR ( 15 downto 2 );
  signal \^dac_value_1\ : STD_LOGIC_VECTOR ( 15 downto 2 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of aresetn : signal is "xilinx.com:signal:reset:1.0 aresetn RST";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aresetn : signal is "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
begin
  dac_value_0(15 downto 2) <= \^dac_value_0\(15 downto 2);
  dac_value_0(1) <= \<const0>\;
  dac_value_0(0) <= \<const0>\;
  dac_value_1(15 downto 2) <= \^dac_value_1\(15 downto 2);
  dac_value_1(1) <= \<const0>\;
  dac_value_1(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
inst: entity work.system_sequence_slice_0_0_sequence_slice
     port map (
      Q(81 downto 80) => enable_dac_ramp_down(1 downto 0),
      Q(79 downto 76) => enable_pdm(3 downto 0),
      Q(75 downto 74) => enable_dac(1 downto 0),
      Q(73 downto 63) => pdm_value_3(10 downto 0),
      Q(62 downto 52) => pdm_value_2(10 downto 0),
      Q(51 downto 41) => pdm_value_1(10 downto 0),
      Q(40 downto 30) => pdm_value_0(10 downto 0),
      Q(29) => resync_dac(1),
      Q(28 downto 15) => \^dac_value_1\(15 downto 2),
      Q(14) => resync_dac(0),
      Q(13 downto 0) => \^dac_value_0\(15 downto 2),
      aresetn => aresetn,
      clk => clk,
      seq_data(81 downto 80) => seq_data(113 downto 112),
      seq_data(79 downto 74) => seq_data(101 downto 96),
      seq_data(73 downto 63) => seq_data(90 downto 80),
      seq_data(62 downto 52) => seq_data(74 downto 64),
      seq_data(51 downto 41) => seq_data(58 downto 48),
      seq_data(40 downto 30) => seq_data(42 downto 32),
      seq_data(29 downto 15) => seq_data(30 downto 16),
      seq_data(14 downto 0) => seq_data(14 downto 0)
    );
end STRUCTURE;
