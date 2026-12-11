-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:47:06 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/bd/waveform_gen_inst_0/ip/waveform_gen_inst_0_signal_generator_0_0/waveform_gen_inst_0_signal_generator_0_0_sim_netlist.vhdl
-- Design      : waveform_gen_inst_0_signal_generator_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity waveform_gen_inst_0_signal_generator_0_0_signal_generator is
  port (
    m_axis_tdata : out STD_LOGIC_VECTOR ( 15 downto 0 );
    cfg_data : in STD_LOGIC_VECTOR ( 3 downto 0 );
    clk : in STD_LOGIC;
    s_axis_tdata_phase : in STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axis_tdata : in STD_LOGIC_VECTOR ( 15 downto 0 );
    aresetn : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of waveform_gen_inst_0_signal_generator_0_0_signal_generator : entity is "signal_generator";
end waveform_gen_inst_0_signal_generator_0_0_signal_generator;

architecture STRUCTURE of waveform_gen_inst_0_signal_generator_0_0_signal_generator is
  signal \_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \_carry__0_n_0\ : STD_LOGIC;
  signal \_carry__0_n_1\ : STD_LOGIC;
  signal \_carry__0_n_2\ : STD_LOGIC;
  signal \_carry__0_n_3\ : STD_LOGIC;
  signal \_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \_carry__1_n_0\ : STD_LOGIC;
  signal \_carry__1_n_1\ : STD_LOGIC;
  signal \_carry__1_n_2\ : STD_LOGIC;
  signal \_carry__1_n_3\ : STD_LOGIC;
  signal \_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \_carry__2_n_2\ : STD_LOGIC;
  signal \_carry__2_n_3\ : STD_LOGIC;
  signal \_carry_i_1_n_0\ : STD_LOGIC;
  signal \_carry_i_2_n_0\ : STD_LOGIC;
  signal \_carry_i_3_n_0\ : STD_LOGIC;
  signal \_carry_i_4_n_0\ : STD_LOGIC;
  signal \_carry_i_5_n_0\ : STD_LOGIC;
  signal \_carry_n_0\ : STD_LOGIC;
  signal \_carry_n_1\ : STD_LOGIC;
  signal \_carry_n_2\ : STD_LOGIC;
  signal \_carry_n_3\ : STD_LOGIC;
  signal dac_out0 : STD_LOGIC_VECTOR ( 15 downto 1 );
  signal dac_out1 : STD_LOGIC;
  signal dac_out10_in : STD_LOGIC;
  signal \dac_out1__7_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \dac_out1__7_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \dac_out1__7_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \dac_out1__7_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \dac_out1__7_carry__0_n_2\ : STD_LOGIC;
  signal \dac_out1__7_carry__0_n_3\ : STD_LOGIC;
  signal \dac_out1__7_carry_i_1_n_0\ : STD_LOGIC;
  signal \dac_out1__7_carry_i_2_n_0\ : STD_LOGIC;
  signal \dac_out1__7_carry_i_3_n_0\ : STD_LOGIC;
  signal \dac_out1__7_carry_i_4_n_0\ : STD_LOGIC;
  signal \dac_out1__7_carry_i_5_n_0\ : STD_LOGIC;
  signal \dac_out1__7_carry_n_0\ : STD_LOGIC;
  signal \dac_out1__7_carry_n_1\ : STD_LOGIC;
  signal \dac_out1__7_carry_n_2\ : STD_LOGIC;
  signal \dac_out1__7_carry_n_3\ : STD_LOGIC;
  signal \dac_out1_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \dac_out1_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \dac_out1_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \dac_out1_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \dac_out1_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \dac_out1_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \dac_out1_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \dac_out1_carry__0_n_1\ : STD_LOGIC;
  signal \dac_out1_carry__0_n_2\ : STD_LOGIC;
  signal \dac_out1_carry__0_n_3\ : STD_LOGIC;
  signal dac_out1_carry_i_1_n_0 : STD_LOGIC;
  signal dac_out1_carry_i_2_n_0 : STD_LOGIC;
  signal dac_out1_carry_i_3_n_0 : STD_LOGIC;
  signal dac_out1_carry_i_4_n_0 : STD_LOGIC;
  signal dac_out1_carry_i_5_n_0 : STD_LOGIC;
  signal dac_out1_carry_i_6_n_0 : STD_LOGIC;
  signal dac_out1_carry_i_7_n_0 : STD_LOGIC;
  signal dac_out1_carry_i_8_n_0 : STD_LOGIC;
  signal dac_out1_carry_n_0 : STD_LOGIC;
  signal dac_out1_carry_n_1 : STD_LOGIC;
  signal dac_out1_carry_n_2 : STD_LOGIC;
  signal dac_out1_carry_n_3 : STD_LOGIC;
  signal \dac_out[10]_i_1_n_0\ : STD_LOGIC;
  signal \dac_out[11]_i_1_n_0\ : STD_LOGIC;
  signal \dac_out[12]_i_1_n_0\ : STD_LOGIC;
  signal \dac_out[12]_i_3_n_0\ : STD_LOGIC;
  signal \dac_out[12]_i_4_n_0\ : STD_LOGIC;
  signal \dac_out[12]_i_5_n_0\ : STD_LOGIC;
  signal \dac_out[12]_i_6_n_0\ : STD_LOGIC;
  signal \dac_out[13]_i_1_n_0\ : STD_LOGIC;
  signal \dac_out[14]_i_1_n_0\ : STD_LOGIC;
  signal \dac_out[15]_i_2_n_0\ : STD_LOGIC;
  signal \dac_out[15]_i_3_n_0\ : STD_LOGIC;
  signal \dac_out[15]_i_5_n_0\ : STD_LOGIC;
  signal \dac_out[15]_i_6_n_0\ : STD_LOGIC;
  signal \dac_out[1]_i_1_n_0\ : STD_LOGIC;
  signal \dac_out[2]_i_1_n_0\ : STD_LOGIC;
  signal \dac_out[3]_i_1_n_0\ : STD_LOGIC;
  signal \dac_out[4]_i_1_n_0\ : STD_LOGIC;
  signal \dac_out[4]_i_3_n_0\ : STD_LOGIC;
  signal \dac_out[4]_i_4_n_0\ : STD_LOGIC;
  signal \dac_out[4]_i_5_n_0\ : STD_LOGIC;
  signal \dac_out[4]_i_6_n_0\ : STD_LOGIC;
  signal \dac_out[4]_i_7_n_0\ : STD_LOGIC;
  signal \dac_out[5]_i_1_n_0\ : STD_LOGIC;
  signal \dac_out[6]_i_1_n_0\ : STD_LOGIC;
  signal \dac_out[7]_i_1_n_0\ : STD_LOGIC;
  signal \dac_out[8]_i_1_n_0\ : STD_LOGIC;
  signal \dac_out[8]_i_3_n_0\ : STD_LOGIC;
  signal \dac_out[8]_i_4_n_0\ : STD_LOGIC;
  signal \dac_out[8]_i_5_n_0\ : STD_LOGIC;
  signal \dac_out[8]_i_6_n_0\ : STD_LOGIC;
  signal \dac_out[9]_i_1_n_0\ : STD_LOGIC;
  signal \dac_out_reg[12]_i_2_n_0\ : STD_LOGIC;
  signal \dac_out_reg[12]_i_2_n_1\ : STD_LOGIC;
  signal \dac_out_reg[12]_i_2_n_2\ : STD_LOGIC;
  signal \dac_out_reg[12]_i_2_n_3\ : STD_LOGIC;
  signal \dac_out_reg[15]_i_4_n_2\ : STD_LOGIC;
  signal \dac_out_reg[15]_i_4_n_3\ : STD_LOGIC;
  signal \dac_out_reg[4]_i_2_n_0\ : STD_LOGIC;
  signal \dac_out_reg[4]_i_2_n_1\ : STD_LOGIC;
  signal \dac_out_reg[4]_i_2_n_2\ : STD_LOGIC;
  signal \dac_out_reg[4]_i_2_n_3\ : STD_LOGIC;
  signal \dac_out_reg[8]_i_2_n_0\ : STD_LOGIC;
  signal \dac_out_reg[8]_i_2_n_1\ : STD_LOGIC;
  signal \dac_out_reg[8]_i_2_n_2\ : STD_LOGIC;
  signal \dac_out_reg[8]_i_2_n_3\ : STD_LOGIC;
  signal dac_out_temp_0 : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal dac_out_temp_000_in : STD_LOGIC_VECTOR ( 14 downto 1 );
  signal \dac_out_temp_000_in__0\ : STD_LOGIC_VECTOR ( 15 to 15 );
  signal p_0_in : STD_LOGIC;
  signal p_0_in0 : STD_LOGIC;
  signal p_2_in : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal phase : STD_LOGIC_VECTOR ( 14 downto 0 );
  signal signal_type : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \signal_type_reg_n_0_[3]\ : STD_LOGIC;
  signal \NLW__carry__2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW__carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_dac_out1__7_carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_dac_out1__7_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_dac_out1__7_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_dac_out1_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_dac_out1_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_dac_out_reg[15]_i_4_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_dac_out_reg[15]_i_4_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of \dac_out1__7_carry\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \dac_out1__7_carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of dac_out1_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \dac_out1_carry__0\ : label is 11;
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \dac_out_reg[12]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \dac_out_reg[15]_i_4\ : label is 35;
  attribute ADDER_THRESHOLD of \dac_out_reg[4]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \dac_out_reg[8]_i_2\ : label is 35;
begin
\_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \_carry_n_0\,
      CO(2) => \_carry_n_1\,
      CO(1) => \_carry_n_2\,
      CO(0) => \_carry_n_3\,
      CYINIT => \_carry_i_1_n_0\,
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => dac_out_temp_000_in(4 downto 1),
      S(3) => \_carry_i_2_n_0\,
      S(2) => \_carry_i_3_n_0\,
      S(1) => \_carry_i_4_n_0\,
      S(0) => \_carry_i_5_n_0\
    );
\_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \_carry_n_0\,
      CO(3) => \_carry__0_n_0\,
      CO(2) => \_carry__0_n_1\,
      CO(1) => \_carry__0_n_2\,
      CO(0) => \_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => dac_out_temp_000_in(8 downto 5),
      S(3) => \_carry__0_i_1_n_0\,
      S(2) => \_carry__0_i_2_n_0\,
      S(1) => \_carry__0_i_3_n_0\,
      S(0) => \_carry__0_i_4_n_0\
    );
\_carry__0_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => phase(8),
      O => \_carry__0_i_1_n_0\
    );
\_carry__0_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => phase(7),
      O => \_carry__0_i_2_n_0\
    );
\_carry__0_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => phase(6),
      O => \_carry__0_i_3_n_0\
    );
\_carry__0_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => phase(5),
      O => \_carry__0_i_4_n_0\
    );
\_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \_carry__0_n_0\,
      CO(3) => \_carry__1_n_0\,
      CO(2) => \_carry__1_n_1\,
      CO(1) => \_carry__1_n_2\,
      CO(0) => \_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => dac_out_temp_000_in(12 downto 9),
      S(3) => \_carry__1_i_1_n_0\,
      S(2) => \_carry__1_i_2_n_0\,
      S(1) => \_carry__1_i_3_n_0\,
      S(0) => \_carry__1_i_4_n_0\
    );
\_carry__1_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => phase(12),
      O => \_carry__1_i_1_n_0\
    );
\_carry__1_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => phase(11),
      O => \_carry__1_i_2_n_0\
    );
\_carry__1_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => phase(10),
      O => \_carry__1_i_3_n_0\
    );
\_carry__1_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => phase(9),
      O => \_carry__1_i_4_n_0\
    );
\_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \_carry__1_n_0\,
      CO(3 downto 2) => \NLW__carry__2_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \_carry__2_n_2\,
      CO(0) => \_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0010",
      O(3) => \NLW__carry__2_O_UNCONNECTED\(3),
      O(2) => \dac_out_temp_000_in__0\(15),
      O(1 downto 0) => dac_out_temp_000_in(14 downto 13),
      S(3 downto 2) => B"01",
      S(1) => \_carry__2_i_1_n_0\,
      S(0) => \_carry__2_i_2_n_0\
    );
\_carry__2_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => phase(14),
      O => \_carry__2_i_1_n_0\
    );
\_carry__2_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => phase(13),
      O => \_carry__2_i_2_n_0\
    );
\_carry_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => phase(0),
      O => \_carry_i_1_n_0\
    );
\_carry_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => phase(4),
      O => \_carry_i_2_n_0\
    );
\_carry_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => phase(3),
      O => \_carry_i_3_n_0\
    );
\_carry_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => phase(2),
      O => \_carry_i_4_n_0\
    );
\_carry_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => phase(1),
      O => \_carry_i_5_n_0\
    );
\dac_out1__7_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \dac_out1__7_carry_n_0\,
      CO(2) => \dac_out1__7_carry_n_1\,
      CO(1) => \dac_out1__7_carry_n_2\,
      CO(0) => \dac_out1__7_carry_n_3\,
      CYINIT => \dac_out1__7_carry_i_1_n_0\,
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_dac_out1__7_carry_O_UNCONNECTED\(3 downto 0),
      S(3) => \dac_out1__7_carry_i_2_n_0\,
      S(2) => \dac_out1__7_carry_i_3_n_0\,
      S(1) => \dac_out1__7_carry_i_4_n_0\,
      S(0) => \dac_out1__7_carry_i_5_n_0\
    );
\dac_out1__7_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \dac_out1__7_carry_n_0\,
      CO(3) => \NLW_dac_out1__7_carry__0_CO_UNCONNECTED\(3),
      CO(2) => dac_out10_in,
      CO(1) => \dac_out1__7_carry__0_n_2\,
      CO(0) => \dac_out1__7_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \dac_out1__7_carry__0_i_1_n_0\,
      DI(1 downto 0) => B"00",
      O(3 downto 0) => \NLW_dac_out1__7_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => '0',
      S(2) => \dac_out1__7_carry__0_i_2_n_0\,
      S(1) => \dac_out1__7_carry__0_i_3_n_0\,
      S(0) => \dac_out1__7_carry__0_i_4_n_0\
    );
\dac_out1__7_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => dac_out_temp_0(15),
      I1 => dac_out_temp_0(14),
      O => \dac_out1__7_carry__0_i_1_n_0\
    );
\dac_out1__7_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => dac_out_temp_0(14),
      I1 => dac_out_temp_0(15),
      O => \dac_out1__7_carry__0_i_2_n_0\
    );
\dac_out1__7_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dac_out_temp_0(12),
      I1 => dac_out_temp_0(13),
      O => \dac_out1__7_carry__0_i_3_n_0\
    );
\dac_out1__7_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dac_out_temp_0(10),
      I1 => dac_out_temp_0(11),
      O => \dac_out1__7_carry__0_i_4_n_0\
    );
\dac_out1__7_carry_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dac_out_temp_0(0),
      I1 => dac_out_temp_0(1),
      O => \dac_out1__7_carry_i_1_n_0\
    );
\dac_out1__7_carry_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dac_out_temp_0(8),
      I1 => dac_out_temp_0(9),
      O => \dac_out1__7_carry_i_2_n_0\
    );
\dac_out1__7_carry_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dac_out_temp_0(6),
      I1 => dac_out_temp_0(7),
      O => \dac_out1__7_carry_i_3_n_0\
    );
\dac_out1__7_carry_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dac_out_temp_0(4),
      I1 => dac_out_temp_0(5),
      O => \dac_out1__7_carry_i_4_n_0\
    );
\dac_out1__7_carry_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dac_out_temp_0(2),
      I1 => dac_out_temp_0(3),
      O => \dac_out1__7_carry_i_5_n_0\
    );
dac_out1_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => dac_out1_carry_n_0,
      CO(2) => dac_out1_carry_n_1,
      CO(1) => dac_out1_carry_n_2,
      CO(0) => dac_out1_carry_n_3,
      CYINIT => '1',
      DI(3) => dac_out1_carry_i_1_n_0,
      DI(2) => dac_out1_carry_i_2_n_0,
      DI(1) => dac_out1_carry_i_3_n_0,
      DI(0) => dac_out1_carry_i_4_n_0,
      O(3 downto 0) => NLW_dac_out1_carry_O_UNCONNECTED(3 downto 0),
      S(3) => dac_out1_carry_i_5_n_0,
      S(2) => dac_out1_carry_i_6_n_0,
      S(1) => dac_out1_carry_i_7_n_0,
      S(0) => dac_out1_carry_i_8_n_0
    );
\dac_out1_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => dac_out1_carry_n_0,
      CO(3) => dac_out1,
      CO(2) => \dac_out1_carry__0_n_1\,
      CO(1) => \dac_out1_carry__0_n_2\,
      CO(0) => \dac_out1_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \dac_out1_carry__0_i_1_n_0\,
      DI(1) => \dac_out1_carry__0_i_2_n_0\,
      DI(0) => \dac_out1_carry__0_i_3_n_0\,
      O(3 downto 0) => \NLW_dac_out1_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \dac_out1_carry__0_i_4_n_0\,
      S(2) => \dac_out1_carry__0_i_5_n_0\,
      S(1) => \dac_out1_carry__0_i_6_n_0\,
      S(0) => \dac_out1_carry__0_i_7_n_0\
    );
\dac_out1_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => dac_out_temp_0(12),
      I1 => dac_out_temp_0(13),
      O => \dac_out1_carry__0_i_1_n_0\
    );
\dac_out1_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => dac_out_temp_0(10),
      I1 => dac_out_temp_0(11),
      O => \dac_out1_carry__0_i_2_n_0\
    );
\dac_out1_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => dac_out_temp_0(8),
      I1 => dac_out_temp_0(9),
      O => \dac_out1_carry__0_i_3_n_0\
    );
\dac_out1_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => dac_out_temp_0(14),
      I1 => dac_out_temp_0(15),
      O => \dac_out1_carry__0_i_4_n_0\
    );
\dac_out1_carry__0_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dac_out_temp_0(12),
      I1 => dac_out_temp_0(13),
      O => \dac_out1_carry__0_i_5_n_0\
    );
\dac_out1_carry__0_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dac_out_temp_0(10),
      I1 => dac_out_temp_0(11),
      O => \dac_out1_carry__0_i_6_n_0\
    );
\dac_out1_carry__0_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dac_out_temp_0(8),
      I1 => dac_out_temp_0(9),
      O => \dac_out1_carry__0_i_7_n_0\
    );
dac_out1_carry_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => dac_out_temp_0(6),
      I1 => dac_out_temp_0(7),
      O => dac_out1_carry_i_1_n_0
    );
dac_out1_carry_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => dac_out_temp_0(4),
      I1 => dac_out_temp_0(5),
      O => dac_out1_carry_i_2_n_0
    );
dac_out1_carry_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => dac_out_temp_0(2),
      I1 => dac_out_temp_0(3),
      O => dac_out1_carry_i_3_n_0
    );
dac_out1_carry_i_4: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => dac_out_temp_0(0),
      I1 => dac_out_temp_0(1),
      O => dac_out1_carry_i_4_n_0
    );
dac_out1_carry_i_5: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dac_out_temp_0(6),
      I1 => dac_out_temp_0(7),
      O => dac_out1_carry_i_5_n_0
    );
dac_out1_carry_i_6: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dac_out_temp_0(4),
      I1 => dac_out_temp_0(5),
      O => dac_out1_carry_i_6_n_0
    );
dac_out1_carry_i_7: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dac_out_temp_0(2),
      I1 => dac_out_temp_0(3),
      O => dac_out1_carry_i_7_n_0
    );
dac_out1_carry_i_8: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dac_out_temp_0(0),
      I1 => dac_out_temp_0(1),
      O => dac_out1_carry_i_8_n_0
    );
\dac_out[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AEAEA2A2AEAAA2AA"
    )
        port map (
      I0 => dac_out_temp_0(10),
      I1 => signal_type(1),
      I2 => signal_type(0),
      I3 => dac_out1,
      I4 => dac_out0(10),
      I5 => dac_out10_in,
      O => \dac_out[10]_i_1_n_0\
    );
\dac_out[11]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AEAEA2A2AEAAA2AA"
    )
        port map (
      I0 => dac_out_temp_0(11),
      I1 => signal_type(1),
      I2 => signal_type(0),
      I3 => dac_out1,
      I4 => dac_out0(11),
      I5 => dac_out10_in,
      O => \dac_out[11]_i_1_n_0\
    );
\dac_out[12]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AEAEA2A2AEAAA2AA"
    )
        port map (
      I0 => dac_out_temp_0(12),
      I1 => signal_type(1),
      I2 => signal_type(0),
      I3 => dac_out1,
      I4 => dac_out0(12),
      I5 => dac_out10_in,
      O => \dac_out[12]_i_1_n_0\
    );
\dac_out[12]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dac_out_temp_0(12),
      O => \dac_out[12]_i_3_n_0\
    );
\dac_out[12]_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dac_out_temp_0(11),
      O => \dac_out[12]_i_4_n_0\
    );
\dac_out[12]_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dac_out_temp_0(10),
      O => \dac_out[12]_i_5_n_0\
    );
\dac_out[12]_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dac_out_temp_0(9),
      O => \dac_out[12]_i_6_n_0\
    );
\dac_out[13]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AEAEA2A2AEAAA2AA"
    )
        port map (
      I0 => dac_out_temp_0(13),
      I1 => signal_type(1),
      I2 => signal_type(0),
      I3 => dac_out1,
      I4 => dac_out0(13),
      I5 => dac_out10_in,
      O => \dac_out[13]_i_1_n_0\
    );
\dac_out[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AEAEA2A2AEAAA2AA"
    )
        port map (
      I0 => dac_out_temp_0(14),
      I1 => signal_type(1),
      I2 => signal_type(0),
      I3 => dac_out1,
      I4 => dac_out0(14),
      I5 => dac_out10_in,
      O => \dac_out[14]_i_1_n_0\
    );
\dac_out[15]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => aresetn,
      O => p_0_in
    );
\dac_out[15]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \signal_type_reg_n_0_[3]\,
      I1 => p_0_in0,
      O => \dac_out[15]_i_2_n_0\
    );
\dac_out[15]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AEAEA2A2AEAAA2AA"
    )
        port map (
      I0 => dac_out_temp_0(15),
      I1 => signal_type(1),
      I2 => signal_type(0),
      I3 => dac_out1,
      I4 => dac_out0(15),
      I5 => dac_out10_in,
      O => \dac_out[15]_i_3_n_0\
    );
\dac_out[15]_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dac_out_temp_0(14),
      O => \dac_out[15]_i_5_n_0\
    );
\dac_out[15]_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dac_out_temp_0(13),
      O => \dac_out[15]_i_6_n_0\
    );
\dac_out[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AEAEA2A2AEAAA2AA"
    )
        port map (
      I0 => dac_out_temp_0(1),
      I1 => signal_type(1),
      I2 => signal_type(0),
      I3 => dac_out1,
      I4 => dac_out0(1),
      I5 => dac_out10_in,
      O => \dac_out[1]_i_1_n_0\
    );
\dac_out[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AEAEA2A2AEAAA2AA"
    )
        port map (
      I0 => dac_out_temp_0(2),
      I1 => signal_type(1),
      I2 => signal_type(0),
      I3 => dac_out1,
      I4 => dac_out0(2),
      I5 => dac_out10_in,
      O => \dac_out[2]_i_1_n_0\
    );
\dac_out[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AEAEA2A2AEAAA2AA"
    )
        port map (
      I0 => dac_out_temp_0(3),
      I1 => signal_type(1),
      I2 => signal_type(0),
      I3 => dac_out1,
      I4 => dac_out0(3),
      I5 => dac_out10_in,
      O => \dac_out[3]_i_1_n_0\
    );
\dac_out[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AEAEA2A2AEAAA2AA"
    )
        port map (
      I0 => dac_out_temp_0(4),
      I1 => signal_type(1),
      I2 => signal_type(0),
      I3 => dac_out1,
      I4 => dac_out0(4),
      I5 => dac_out10_in,
      O => \dac_out[4]_i_1_n_0\
    );
\dac_out[4]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dac_out_temp_0(0),
      O => \dac_out[4]_i_3_n_0\
    );
\dac_out[4]_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dac_out_temp_0(4),
      O => \dac_out[4]_i_4_n_0\
    );
\dac_out[4]_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dac_out_temp_0(3),
      O => \dac_out[4]_i_5_n_0\
    );
\dac_out[4]_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dac_out_temp_0(2),
      O => \dac_out[4]_i_6_n_0\
    );
\dac_out[4]_i_7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dac_out_temp_0(1),
      O => \dac_out[4]_i_7_n_0\
    );
\dac_out[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AEAEA2A2AEAAA2AA"
    )
        port map (
      I0 => dac_out_temp_0(5),
      I1 => signal_type(1),
      I2 => signal_type(0),
      I3 => dac_out1,
      I4 => dac_out0(5),
      I5 => dac_out10_in,
      O => \dac_out[5]_i_1_n_0\
    );
\dac_out[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AEAEA2A2AEAAA2AA"
    )
        port map (
      I0 => dac_out_temp_0(6),
      I1 => signal_type(1),
      I2 => signal_type(0),
      I3 => dac_out1,
      I4 => dac_out0(6),
      I5 => dac_out10_in,
      O => \dac_out[6]_i_1_n_0\
    );
\dac_out[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AEAEA2A2AEAAA2AA"
    )
        port map (
      I0 => dac_out_temp_0(7),
      I1 => signal_type(1),
      I2 => signal_type(0),
      I3 => dac_out1,
      I4 => dac_out0(7),
      I5 => dac_out10_in,
      O => \dac_out[7]_i_1_n_0\
    );
\dac_out[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AEAEA2A2AEAAA2AA"
    )
        port map (
      I0 => dac_out_temp_0(8),
      I1 => signal_type(1),
      I2 => signal_type(0),
      I3 => dac_out1,
      I4 => dac_out0(8),
      I5 => dac_out10_in,
      O => \dac_out[8]_i_1_n_0\
    );
\dac_out[8]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dac_out_temp_0(8),
      O => \dac_out[8]_i_3_n_0\
    );
\dac_out[8]_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dac_out_temp_0(7),
      O => \dac_out[8]_i_4_n_0\
    );
\dac_out[8]_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dac_out_temp_0(6),
      O => \dac_out[8]_i_5_n_0\
    );
\dac_out[8]_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => dac_out_temp_0(5),
      O => \dac_out[8]_i_6_n_0\
    );
\dac_out[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AEAEA2A2AEAAA2AA"
    )
        port map (
      I0 => dac_out_temp_0(9),
      I1 => signal_type(1),
      I2 => signal_type(0),
      I3 => dac_out1,
      I4 => dac_out0(9),
      I5 => dac_out10_in,
      O => \dac_out[9]_i_1_n_0\
    );
\dac_out_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => dac_out_temp_0(0),
      Q => m_axis_tdata(0),
      R => p_0_in
    );
\dac_out_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => \dac_out[10]_i_1_n_0\,
      Q => m_axis_tdata(10),
      R => p_0_in
    );
\dac_out_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => \dac_out[11]_i_1_n_0\,
      Q => m_axis_tdata(11),
      R => p_0_in
    );
\dac_out_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => \dac_out[12]_i_1_n_0\,
      Q => m_axis_tdata(12),
      R => p_0_in
    );
\dac_out_reg[12]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \dac_out_reg[8]_i_2_n_0\,
      CO(3) => \dac_out_reg[12]_i_2_n_0\,
      CO(2) => \dac_out_reg[12]_i_2_n_1\,
      CO(1) => \dac_out_reg[12]_i_2_n_2\,
      CO(0) => \dac_out_reg[12]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => dac_out0(12 downto 9),
      S(3) => \dac_out[12]_i_3_n_0\,
      S(2) => \dac_out[12]_i_4_n_0\,
      S(1) => \dac_out[12]_i_5_n_0\,
      S(0) => \dac_out[12]_i_6_n_0\
    );
\dac_out_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => \dac_out[13]_i_1_n_0\,
      Q => m_axis_tdata(13),
      R => p_0_in
    );
\dac_out_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => \dac_out[14]_i_1_n_0\,
      Q => m_axis_tdata(14),
      R => p_0_in
    );
\dac_out_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => \dac_out[15]_i_3_n_0\,
      Q => m_axis_tdata(15),
      R => p_0_in
    );
\dac_out_reg[15]_i_4\: unisim.vcomponents.CARRY4
     port map (
      CI => \dac_out_reg[12]_i_2_n_0\,
      CO(3 downto 2) => \NLW_dac_out_reg[15]_i_4_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \dac_out_reg[15]_i_4_n_2\,
      CO(0) => \dac_out_reg[15]_i_4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_dac_out_reg[15]_i_4_O_UNCONNECTED\(3),
      O(2 downto 0) => dac_out0(15 downto 13),
      S(3) => '0',
      S(2) => dac_out_temp_0(15),
      S(1) => \dac_out[15]_i_5_n_0\,
      S(0) => \dac_out[15]_i_6_n_0\
    );
\dac_out_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => \dac_out[1]_i_1_n_0\,
      Q => m_axis_tdata(1),
      R => p_0_in
    );
\dac_out_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => \dac_out[2]_i_1_n_0\,
      Q => m_axis_tdata(2),
      R => p_0_in
    );
\dac_out_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => \dac_out[3]_i_1_n_0\,
      Q => m_axis_tdata(3),
      R => p_0_in
    );
\dac_out_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => \dac_out[4]_i_1_n_0\,
      Q => m_axis_tdata(4),
      R => p_0_in
    );
\dac_out_reg[4]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \dac_out_reg[4]_i_2_n_0\,
      CO(2) => \dac_out_reg[4]_i_2_n_1\,
      CO(1) => \dac_out_reg[4]_i_2_n_2\,
      CO(0) => \dac_out_reg[4]_i_2_n_3\,
      CYINIT => \dac_out[4]_i_3_n_0\,
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => dac_out0(4 downto 1),
      S(3) => \dac_out[4]_i_4_n_0\,
      S(2) => \dac_out[4]_i_5_n_0\,
      S(1) => \dac_out[4]_i_6_n_0\,
      S(0) => \dac_out[4]_i_7_n_0\
    );
\dac_out_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => \dac_out[5]_i_1_n_0\,
      Q => m_axis_tdata(5),
      R => p_0_in
    );
\dac_out_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => \dac_out[6]_i_1_n_0\,
      Q => m_axis_tdata(6),
      R => p_0_in
    );
\dac_out_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => \dac_out[7]_i_1_n_0\,
      Q => m_axis_tdata(7),
      R => p_0_in
    );
\dac_out_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => \dac_out[8]_i_1_n_0\,
      Q => m_axis_tdata(8),
      R => p_0_in
    );
\dac_out_reg[8]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \dac_out_reg[4]_i_2_n_0\,
      CO(3) => \dac_out_reg[8]_i_2_n_0\,
      CO(2) => \dac_out_reg[8]_i_2_n_1\,
      CO(1) => \dac_out_reg[8]_i_2_n_2\,
      CO(0) => \dac_out_reg[8]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => dac_out0(8 downto 5),
      S(3) => \dac_out[8]_i_3_n_0\,
      S(2) => \dac_out[8]_i_4_n_0\,
      S(1) => \dac_out[8]_i_5_n_0\,
      S(0) => \dac_out[8]_i_6_n_0\
    );
\dac_out_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => \dac_out[9]_i_1_n_0\,
      Q => m_axis_tdata(9),
      R => p_0_in
    );
\dac_out_temp_0[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"88B8"
    )
        port map (
      I0 => phase(0),
      I1 => signal_type(0),
      I2 => s_axis_tdata(0),
      I3 => signal_type(1),
      O => p_2_in(0)
    );
\dac_out_temp_0[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => phase(10),
      I1 => dac_out_temp_000_in(10),
      I2 => signal_type(0),
      I3 => phase(9),
      I4 => signal_type(1),
      I5 => s_axis_tdata(10),
      O => p_2_in(10)
    );
\dac_out_temp_0[11]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => phase(11),
      I1 => dac_out_temp_000_in(11),
      I2 => signal_type(0),
      I3 => phase(10),
      I4 => signal_type(1),
      I5 => s_axis_tdata(11),
      O => p_2_in(11)
    );
\dac_out_temp_0[12]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => phase(12),
      I1 => dac_out_temp_000_in(12),
      I2 => signal_type(0),
      I3 => phase(11),
      I4 => signal_type(1),
      I5 => s_axis_tdata(12),
      O => p_2_in(12)
    );
\dac_out_temp_0[13]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => phase(13),
      I1 => dac_out_temp_000_in(13),
      I2 => signal_type(0),
      I3 => phase(12),
      I4 => signal_type(1),
      I5 => s_axis_tdata(13),
      O => p_2_in(13)
    );
\dac_out_temp_0[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => phase(14),
      I1 => dac_out_temp_000_in(14),
      I2 => signal_type(0),
      I3 => phase(13),
      I4 => signal_type(1),
      I5 => s_axis_tdata(14),
      O => p_2_in(14)
    );
\dac_out_temp_0[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F0BBF088"
    )
        port map (
      I0 => \dac_out_temp_000_in__0\(15),
      I1 => signal_type(0),
      I2 => phase(14),
      I3 => signal_type(1),
      I4 => s_axis_tdata(15),
      O => p_2_in(15)
    );
\dac_out_temp_0[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => phase(1),
      I1 => dac_out_temp_000_in(1),
      I2 => signal_type(0),
      I3 => phase(0),
      I4 => signal_type(1),
      I5 => s_axis_tdata(1),
      O => p_2_in(1)
    );
\dac_out_temp_0[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => phase(2),
      I1 => dac_out_temp_000_in(2),
      I2 => signal_type(0),
      I3 => phase(1),
      I4 => signal_type(1),
      I5 => s_axis_tdata(2),
      O => p_2_in(2)
    );
\dac_out_temp_0[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => phase(3),
      I1 => dac_out_temp_000_in(3),
      I2 => signal_type(0),
      I3 => phase(2),
      I4 => signal_type(1),
      I5 => s_axis_tdata(3),
      O => p_2_in(3)
    );
\dac_out_temp_0[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => phase(4),
      I1 => dac_out_temp_000_in(4),
      I2 => signal_type(0),
      I3 => phase(3),
      I4 => signal_type(1),
      I5 => s_axis_tdata(4),
      O => p_2_in(4)
    );
\dac_out_temp_0[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => phase(5),
      I1 => dac_out_temp_000_in(5),
      I2 => signal_type(0),
      I3 => phase(4),
      I4 => signal_type(1),
      I5 => s_axis_tdata(5),
      O => p_2_in(5)
    );
\dac_out_temp_0[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => phase(6),
      I1 => dac_out_temp_000_in(6),
      I2 => signal_type(0),
      I3 => phase(5),
      I4 => signal_type(1),
      I5 => s_axis_tdata(6),
      O => p_2_in(6)
    );
\dac_out_temp_0[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => phase(7),
      I1 => dac_out_temp_000_in(7),
      I2 => signal_type(0),
      I3 => phase(6),
      I4 => signal_type(1),
      I5 => s_axis_tdata(7),
      O => p_2_in(7)
    );
\dac_out_temp_0[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => phase(8),
      I1 => dac_out_temp_000_in(8),
      I2 => signal_type(0),
      I3 => phase(7),
      I4 => signal_type(1),
      I5 => s_axis_tdata(8),
      O => p_2_in(8)
    );
\dac_out_temp_0[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => phase(9),
      I1 => dac_out_temp_000_in(9),
      I2 => signal_type(0),
      I3 => phase(8),
      I4 => signal_type(1),
      I5 => s_axis_tdata(9),
      O => p_2_in(9)
    );
\dac_out_temp_0_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => p_2_in(0),
      Q => dac_out_temp_0(0),
      R => p_0_in
    );
\dac_out_temp_0_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => p_2_in(10),
      Q => dac_out_temp_0(10),
      R => p_0_in
    );
\dac_out_temp_0_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => p_2_in(11),
      Q => dac_out_temp_0(11),
      R => p_0_in
    );
\dac_out_temp_0_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => p_2_in(12),
      Q => dac_out_temp_0(12),
      R => p_0_in
    );
\dac_out_temp_0_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => p_2_in(13),
      Q => dac_out_temp_0(13),
      R => p_0_in
    );
\dac_out_temp_0_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => p_2_in(14),
      Q => dac_out_temp_0(14),
      R => p_0_in
    );
\dac_out_temp_0_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => p_2_in(15),
      Q => dac_out_temp_0(15),
      R => p_0_in
    );
\dac_out_temp_0_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => p_2_in(1),
      Q => dac_out_temp_0(1),
      R => p_0_in
    );
\dac_out_temp_0_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => p_2_in(2),
      Q => dac_out_temp_0(2),
      R => p_0_in
    );
\dac_out_temp_0_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => p_2_in(3),
      Q => dac_out_temp_0(3),
      R => p_0_in
    );
\dac_out_temp_0_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => p_2_in(4),
      Q => dac_out_temp_0(4),
      R => p_0_in
    );
\dac_out_temp_0_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => p_2_in(5),
      Q => dac_out_temp_0(5),
      R => p_0_in
    );
\dac_out_temp_0_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => p_2_in(6),
      Q => dac_out_temp_0(6),
      R => p_0_in
    );
\dac_out_temp_0_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => p_2_in(7),
      Q => dac_out_temp_0(7),
      R => p_0_in
    );
\dac_out_temp_0_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => p_2_in(8),
      Q => dac_out_temp_0(8),
      R => p_0_in
    );
\dac_out_temp_0_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dac_out[15]_i_2_n_0\,
      D => p_2_in(9),
      Q => dac_out_temp_0(9),
      R => p_0_in
    );
\phase_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => s_axis_tdata_phase(0),
      Q => phase(0),
      R => p_0_in
    );
\phase_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => s_axis_tdata_phase(10),
      Q => phase(10),
      R => p_0_in
    );
\phase_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => s_axis_tdata_phase(11),
      Q => phase(11),
      R => p_0_in
    );
\phase_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => s_axis_tdata_phase(12),
      Q => phase(12),
      R => p_0_in
    );
\phase_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => s_axis_tdata_phase(13),
      Q => phase(13),
      R => p_0_in
    );
\phase_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => s_axis_tdata_phase(14),
      Q => phase(14),
      R => p_0_in
    );
\phase_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => s_axis_tdata_phase(1),
      Q => phase(1),
      R => p_0_in
    );
\phase_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => s_axis_tdata_phase(2),
      Q => phase(2),
      R => p_0_in
    );
\phase_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => s_axis_tdata_phase(3),
      Q => phase(3),
      R => p_0_in
    );
\phase_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => s_axis_tdata_phase(4),
      Q => phase(4),
      R => p_0_in
    );
\phase_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => s_axis_tdata_phase(5),
      Q => phase(5),
      R => p_0_in
    );
\phase_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => s_axis_tdata_phase(6),
      Q => phase(6),
      R => p_0_in
    );
\phase_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => s_axis_tdata_phase(7),
      Q => phase(7),
      R => p_0_in
    );
\phase_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => s_axis_tdata_phase(8),
      Q => phase(8),
      R => p_0_in
    );
\phase_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => s_axis_tdata_phase(9),
      Q => phase(9),
      R => p_0_in
    );
\signal_type_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => cfg_data(0),
      Q => signal_type(0),
      R => '0'
    );
\signal_type_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => cfg_data(1),
      Q => signal_type(1),
      R => '0'
    );
\signal_type_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => cfg_data(2),
      Q => p_0_in0,
      R => '0'
    );
\signal_type_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => cfg_data(3),
      Q => \signal_type_reg_n_0_[3]\,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity waveform_gen_inst_0_signal_generator_0_0 is
  port (
    s_axis_tdata : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axis_tvalid : in STD_LOGIC;
    s_axis_tdata_phase : in STD_LOGIC_VECTOR ( 47 downto 0 );
    s_axis_tvalid_phase : in STD_LOGIC;
    cfg_data : in STD_LOGIC_VECTOR ( 47 downto 0 );
    m_axis_tvalid : out STD_LOGIC;
    m_axis_tdata : out STD_LOGIC_VECTOR ( 15 downto 0 );
    clk : in STD_LOGIC;
    aresetn : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of waveform_gen_inst_0_signal_generator_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of waveform_gen_inst_0_signal_generator_0_0 : entity is "waveform_gen_inst_0_signal_generator_0_0,signal_generator,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of waveform_gen_inst_0_signal_generator_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of waveform_gen_inst_0_signal_generator_0_0 : entity is "package_project";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of waveform_gen_inst_0_signal_generator_0_0 : entity is "signal_generator,Vivado 2021.2";
end waveform_gen_inst_0_signal_generator_0_0;

architecture STRUCTURE of waveform_gen_inst_0_signal_generator_0_0 is
  signal \<const1>\ : STD_LOGIC;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of aresetn : signal is "xilinx.com:signal:reset:1.0 aresetn RST";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aresetn : signal is "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF m_axis:s_axis:s_axis_phase, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_tvalid : signal is "xilinx.com:interface:axis:1.0 m_axis TVALID";
  attribute X_INTERFACE_INFO of s_axis_tvalid : signal is "xilinx.com:interface:axis:1.0 s_axis TVALID";
  attribute X_INTERFACE_PARAMETER of s_axis_tvalid : signal is "XIL_INTERFACENAME s_axis, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {TDATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 16} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} array_type {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value chan} size {attribs {resolve_type generated dependency chan_size format long minimum {} maximum {}} value 1} stride {attribs {resolve_type generated dependency chan_stride format long minimum {} maximum {}} value 16} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 16} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} struct {field_cosine {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value cosine} enabled {attribs {resolve_type generated dependency cosine_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency cosine_width format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type generated dependency cosine_fractwidth format long minimum {} maximum {}} value 14} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}} field_sine {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value sine} enabled {attribs {resolve_type generated dependency sine_enabled format bool minimum {} maximum {}} value true} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency sine_width format long minimum {} maximum {}} value 16} bitoffset {attribs {resolve_type generated dependency sine_offset format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type generated dependency sine_fractwidth format long minimum {} maximum {}} value 14} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}}}}} TDATA_WIDTH 16 TUSER {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} struct {field_chanid {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value chanid} enabled {attribs {resolve_type generated dependency chanid_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency chanid_width format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} integer {signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}} field_user {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value user} enabled {attribs {resolve_type generated dependency user_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency user_width format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency user_offset format long minimum {} maximum {}} value 0}}}}}} TUSER_WIDTH 0}, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axis_tvalid_phase : signal is "xilinx.com:interface:axis:1.0 s_axis_phase TVALID";
  attribute X_INTERFACE_PARAMETER of s_axis_tvalid_phase : signal is "XIL_INTERFACENAME s_axis_phase, TDATA_NUM_BYTES 6, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {TDATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 48} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} array_type {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value chan} size {attribs {resolve_type generated dependency chan_size format long minimum {} maximum {}} value 1} stride {attribs {resolve_type generated dependency chan_stride format long minimum {} maximum {}} value 48} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 48} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} struct {field_phase_out {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value phase_out} enabled {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency phase_width format long minimum {} maximum {}} value 48} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type generated dependency phase_fractwidth format long minimum {} maximum {}} value 48} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}}}}}}}} TDATA_WIDTH 48 TUSER {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} struct {field_chanid {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value chanid} enabled {attribs {resolve_type generated dependency chanid_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency chanid_width format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} integer {signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}} field_user {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value user} enabled {attribs {resolve_type generated dependency user_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency user_width format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency user_offset format long minimum {} maximum {}} value 0}}}}}} TUSER_WIDTH 0}, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_tdata : signal is "xilinx.com:interface:axis:1.0 m_axis TDATA";
  attribute X_INTERFACE_PARAMETER of m_axis_tdata : signal is "XIL_INTERFACENAME m_axis, FREQ_HZ 125000000, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axis_tdata : signal is "xilinx.com:interface:axis:1.0 s_axis TDATA";
  attribute X_INTERFACE_INFO of s_axis_tdata_phase : signal is "xilinx.com:interface:axis:1.0 s_axis_phase TDATA";
begin
  m_axis_tvalid <= \<const1>\;
VCC: unisim.vcomponents.VCC
     port map (
      P => \<const1>\
    );
inst: entity work.waveform_gen_inst_0_signal_generator_0_0_signal_generator
     port map (
      aresetn => aresetn,
      cfg_data(3 downto 0) => cfg_data(3 downto 0),
      clk => clk,
      m_axis_tdata(15 downto 0) => m_axis_tdata(15 downto 0),
      s_axis_tdata(15 downto 0) => s_axis_tdata(15 downto 0),
      s_axis_tdata_phase(14 downto 0) => s_axis_tdata_phase(47 downto 33)
    );
end STRUCTURE;
