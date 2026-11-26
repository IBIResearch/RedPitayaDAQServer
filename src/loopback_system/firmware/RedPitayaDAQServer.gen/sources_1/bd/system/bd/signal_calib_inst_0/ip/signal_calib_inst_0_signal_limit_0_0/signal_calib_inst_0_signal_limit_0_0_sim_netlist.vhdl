-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:48:43 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/bd/signal_calib_inst_0/ip/signal_calib_inst_0_signal_limit_0_0/signal_calib_inst_0_signal_limit_0_0_sim_netlist.vhdl
-- Design      : signal_calib_inst_0_signal_limit_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity signal_calib_inst_0_signal_limit_0_0_signal_limit is
  port (
    limited_signal : out STD_LOGIC_VECTOR ( 13 downto 0 );
    signal_in : in STD_LOGIC_VECTOR ( 18 downto 0 );
    limit_lower : in STD_LOGIC_VECTOR ( 15 downto 0 );
    limit_upper : in STD_LOGIC_VECTOR ( 15 downto 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of signal_calib_inst_0_signal_limit_0_0_signal_limit : entity is "signal_limit";
end signal_calib_inst_0_signal_limit_0_0_signal_limit;

architecture STRUCTURE of signal_calib_inst_0_signal_limit_0_0_signal_limit is
  signal p_0_in : STD_LOGIC_VECTOR ( 15 downto 2 );
  signal signal_result1 : STD_LOGIC;
  signal signal_result10_in : STD_LOGIC;
  signal \signal_result1__10_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \signal_result1__10_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \signal_result1__10_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \signal_result1__10_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \signal_result1__10_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \signal_result1__10_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \signal_result1__10_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \signal_result1__10_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \signal_result1__10_carry__0_n_0\ : STD_LOGIC;
  signal \signal_result1__10_carry__0_n_1\ : STD_LOGIC;
  signal \signal_result1__10_carry__0_n_2\ : STD_LOGIC;
  signal \signal_result1__10_carry__0_n_3\ : STD_LOGIC;
  signal \signal_result1__10_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \signal_result1__10_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \signal_result1__10_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \signal_result1__10_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \signal_result1__10_carry__1_n_3\ : STD_LOGIC;
  signal \signal_result1__10_carry_i_1_n_0\ : STD_LOGIC;
  signal \signal_result1__10_carry_i_2_n_0\ : STD_LOGIC;
  signal \signal_result1__10_carry_i_3_n_0\ : STD_LOGIC;
  signal \signal_result1__10_carry_i_4_n_0\ : STD_LOGIC;
  signal \signal_result1__10_carry_i_5_n_0\ : STD_LOGIC;
  signal \signal_result1__10_carry_i_6_n_0\ : STD_LOGIC;
  signal \signal_result1__10_carry_i_7_n_0\ : STD_LOGIC;
  signal \signal_result1__10_carry_i_8_n_0\ : STD_LOGIC;
  signal \signal_result1__10_carry_n_0\ : STD_LOGIC;
  signal \signal_result1__10_carry_n_1\ : STD_LOGIC;
  signal \signal_result1__10_carry_n_2\ : STD_LOGIC;
  signal \signal_result1__10_carry_n_3\ : STD_LOGIC;
  signal \signal_result1_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \signal_result1_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \signal_result1_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \signal_result1_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \signal_result1_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \signal_result1_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \signal_result1_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \signal_result1_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \signal_result1_carry__0_n_0\ : STD_LOGIC;
  signal \signal_result1_carry__0_n_1\ : STD_LOGIC;
  signal \signal_result1_carry__0_n_2\ : STD_LOGIC;
  signal \signal_result1_carry__0_n_3\ : STD_LOGIC;
  signal \signal_result1_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \signal_result1_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \signal_result1_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \signal_result1_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \signal_result1_carry__1_n_3\ : STD_LOGIC;
  signal signal_result1_carry_i_1_n_0 : STD_LOGIC;
  signal signal_result1_carry_i_2_n_0 : STD_LOGIC;
  signal signal_result1_carry_i_3_n_0 : STD_LOGIC;
  signal signal_result1_carry_i_4_n_0 : STD_LOGIC;
  signal signal_result1_carry_i_5_n_0 : STD_LOGIC;
  signal signal_result1_carry_i_6_n_0 : STD_LOGIC;
  signal signal_result1_carry_i_7_n_0 : STD_LOGIC;
  signal signal_result1_carry_i_8_n_0 : STD_LOGIC;
  signal signal_result1_carry_n_0 : STD_LOGIC;
  signal signal_result1_carry_n_1 : STD_LOGIC;
  signal signal_result1_carry_n_2 : STD_LOGIC;
  signal signal_result1_carry_n_3 : STD_LOGIC;
  signal \NLW_signal_result1__10_carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_signal_result1__10_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_signal_result1__10_carry__1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_signal_result1__10_carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_signal_result1_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_signal_result1_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_signal_result1_carry__1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_signal_result1_carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of \signal_result1__10_carry\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \signal_result1__10_carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \signal_result1__10_carry__1\ : label is 11;
  attribute COMPARATOR_THRESHOLD of signal_result1_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \signal_result1_carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \signal_result1_carry__1\ : label is 11;
begin
\signal_result1__10_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \signal_result1__10_carry_n_0\,
      CO(2) => \signal_result1__10_carry_n_1\,
      CO(1) => \signal_result1__10_carry_n_2\,
      CO(0) => \signal_result1__10_carry_n_3\,
      CYINIT => '0',
      DI(3) => \signal_result1__10_carry_i_1_n_0\,
      DI(2) => \signal_result1__10_carry_i_2_n_0\,
      DI(1) => \signal_result1__10_carry_i_3_n_0\,
      DI(0) => \signal_result1__10_carry_i_4_n_0\,
      O(3 downto 0) => \NLW_signal_result1__10_carry_O_UNCONNECTED\(3 downto 0),
      S(3) => \signal_result1__10_carry_i_5_n_0\,
      S(2) => \signal_result1__10_carry_i_6_n_0\,
      S(1) => \signal_result1__10_carry_i_7_n_0\,
      S(0) => \signal_result1__10_carry_i_8_n_0\
    );
\signal_result1__10_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \signal_result1__10_carry_n_0\,
      CO(3) => \signal_result1__10_carry__0_n_0\,
      CO(2) => \signal_result1__10_carry__0_n_1\,
      CO(1) => \signal_result1__10_carry__0_n_2\,
      CO(0) => \signal_result1__10_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \signal_result1__10_carry__0_i_1_n_0\,
      DI(2) => \signal_result1__10_carry__0_i_2_n_0\,
      DI(1) => \signal_result1__10_carry__0_i_3_n_0\,
      DI(0) => \signal_result1__10_carry__0_i_4_n_0\,
      O(3 downto 0) => \NLW_signal_result1__10_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \signal_result1__10_carry__0_i_5_n_0\,
      S(2) => \signal_result1__10_carry__0_i_6_n_0\,
      S(1) => \signal_result1__10_carry__0_i_7_n_0\,
      S(0) => \signal_result1__10_carry__0_i_8_n_0\
    );
\signal_result1__10_carry__0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => signal_in(14),
      I1 => limit_upper(14),
      I2 => limit_upper(15),
      I3 => signal_in(15),
      O => \signal_result1__10_carry__0_i_1_n_0\
    );
\signal_result1__10_carry__0_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => signal_in(12),
      I1 => limit_upper(12),
      I2 => limit_upper(13),
      I3 => signal_in(13),
      O => \signal_result1__10_carry__0_i_2_n_0\
    );
\signal_result1__10_carry__0_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => signal_in(10),
      I1 => limit_upper(10),
      I2 => limit_upper(11),
      I3 => signal_in(11),
      O => \signal_result1__10_carry__0_i_3_n_0\
    );
\signal_result1__10_carry__0_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => signal_in(8),
      I1 => limit_upper(8),
      I2 => limit_upper(9),
      I3 => signal_in(9),
      O => \signal_result1__10_carry__0_i_4_n_0\
    );
\signal_result1__10_carry__0_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => signal_in(14),
      I1 => limit_upper(14),
      I2 => signal_in(15),
      I3 => limit_upper(15),
      O => \signal_result1__10_carry__0_i_5_n_0\
    );
\signal_result1__10_carry__0_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => signal_in(12),
      I1 => limit_upper(12),
      I2 => signal_in(13),
      I3 => limit_upper(13),
      O => \signal_result1__10_carry__0_i_6_n_0\
    );
\signal_result1__10_carry__0_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => signal_in(10),
      I1 => limit_upper(10),
      I2 => signal_in(11),
      I3 => limit_upper(11),
      O => \signal_result1__10_carry__0_i_7_n_0\
    );
\signal_result1__10_carry__0_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => signal_in(8),
      I1 => limit_upper(8),
      I2 => signal_in(9),
      I3 => limit_upper(9),
      O => \signal_result1__10_carry__0_i_8_n_0\
    );
\signal_result1__10_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \signal_result1__10_carry__0_n_0\,
      CO(3 downto 2) => \NLW_signal_result1__10_carry__1_CO_UNCONNECTED\(3 downto 2),
      CO(1) => signal_result10_in,
      CO(0) => \signal_result1__10_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => \signal_result1__10_carry__1_i_1_n_0\,
      DI(0) => \signal_result1__10_carry__1_i_2_n_0\,
      O(3 downto 0) => \NLW_signal_result1__10_carry__1_O_UNCONNECTED\(3 downto 0),
      S(3 downto 2) => B"00",
      S(1) => \signal_result1__10_carry__1_i_3_n_0\,
      S(0) => \signal_result1__10_carry__1_i_4_n_0\
    );
\signal_result1__10_carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => limit_upper(15),
      I1 => signal_in(18),
      O => \signal_result1__10_carry__1_i_1_n_0\
    );
\signal_result1__10_carry__1_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"32"
    )
        port map (
      I0 => signal_in(16),
      I1 => limit_upper(15),
      I2 => signal_in(17),
      O => \signal_result1__10_carry__1_i_2_n_0\
    );
\signal_result1__10_carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => signal_in(18),
      I1 => limit_upper(15),
      O => \signal_result1__10_carry__1_i_3_n_0\
    );
\signal_result1__10_carry__1_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"81"
    )
        port map (
      I0 => signal_in(16),
      I1 => signal_in(17),
      I2 => limit_upper(15),
      O => \signal_result1__10_carry__1_i_4_n_0\
    );
\signal_result1__10_carry_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => signal_in(6),
      I1 => limit_upper(6),
      I2 => limit_upper(7),
      I3 => signal_in(7),
      O => \signal_result1__10_carry_i_1_n_0\
    );
\signal_result1__10_carry_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => signal_in(4),
      I1 => limit_upper(4),
      I2 => limit_upper(5),
      I3 => signal_in(5),
      O => \signal_result1__10_carry_i_2_n_0\
    );
\signal_result1__10_carry_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => signal_in(2),
      I1 => limit_upper(2),
      I2 => limit_upper(3),
      I3 => signal_in(3),
      O => \signal_result1__10_carry_i_3_n_0\
    );
\signal_result1__10_carry_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => signal_in(0),
      I1 => limit_upper(0),
      I2 => limit_upper(1),
      I3 => signal_in(1),
      O => \signal_result1__10_carry_i_4_n_0\
    );
\signal_result1__10_carry_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => signal_in(6),
      I1 => limit_upper(6),
      I2 => signal_in(7),
      I3 => limit_upper(7),
      O => \signal_result1__10_carry_i_5_n_0\
    );
\signal_result1__10_carry_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => signal_in(4),
      I1 => limit_upper(4),
      I2 => signal_in(5),
      I3 => limit_upper(5),
      O => \signal_result1__10_carry_i_6_n_0\
    );
\signal_result1__10_carry_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => signal_in(2),
      I1 => limit_upper(2),
      I2 => signal_in(3),
      I3 => limit_upper(3),
      O => \signal_result1__10_carry_i_7_n_0\
    );
\signal_result1__10_carry_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => signal_in(0),
      I1 => limit_upper(0),
      I2 => signal_in(1),
      I3 => limit_upper(1),
      O => \signal_result1__10_carry_i_8_n_0\
    );
signal_result1_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => signal_result1_carry_n_0,
      CO(2) => signal_result1_carry_n_1,
      CO(1) => signal_result1_carry_n_2,
      CO(0) => signal_result1_carry_n_3,
      CYINIT => '0',
      DI(3) => signal_result1_carry_i_1_n_0,
      DI(2) => signal_result1_carry_i_2_n_0,
      DI(1) => signal_result1_carry_i_3_n_0,
      DI(0) => signal_result1_carry_i_4_n_0,
      O(3 downto 0) => NLW_signal_result1_carry_O_UNCONNECTED(3 downto 0),
      S(3) => signal_result1_carry_i_5_n_0,
      S(2) => signal_result1_carry_i_6_n_0,
      S(1) => signal_result1_carry_i_7_n_0,
      S(0) => signal_result1_carry_i_8_n_0
    );
\signal_result1_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => signal_result1_carry_n_0,
      CO(3) => \signal_result1_carry__0_n_0\,
      CO(2) => \signal_result1_carry__0_n_1\,
      CO(1) => \signal_result1_carry__0_n_2\,
      CO(0) => \signal_result1_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \signal_result1_carry__0_i_1_n_0\,
      DI(2) => \signal_result1_carry__0_i_2_n_0\,
      DI(1) => \signal_result1_carry__0_i_3_n_0\,
      DI(0) => \signal_result1_carry__0_i_4_n_0\,
      O(3 downto 0) => \NLW_signal_result1_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \signal_result1_carry__0_i_5_n_0\,
      S(2) => \signal_result1_carry__0_i_6_n_0\,
      S(1) => \signal_result1_carry__0_i_7_n_0\,
      S(0) => \signal_result1_carry__0_i_8_n_0\
    );
\signal_result1_carry__0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => limit_lower(14),
      I1 => signal_in(14),
      I2 => signal_in(15),
      I3 => limit_lower(15),
      O => \signal_result1_carry__0_i_1_n_0\
    );
\signal_result1_carry__0_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => limit_lower(12),
      I1 => signal_in(12),
      I2 => signal_in(13),
      I3 => limit_lower(13),
      O => \signal_result1_carry__0_i_2_n_0\
    );
\signal_result1_carry__0_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => limit_lower(10),
      I1 => signal_in(10),
      I2 => signal_in(11),
      I3 => limit_lower(11),
      O => \signal_result1_carry__0_i_3_n_0\
    );
\signal_result1_carry__0_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => limit_lower(8),
      I1 => signal_in(8),
      I2 => signal_in(9),
      I3 => limit_lower(9),
      O => \signal_result1_carry__0_i_4_n_0\
    );
\signal_result1_carry__0_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => limit_lower(14),
      I1 => signal_in(14),
      I2 => limit_lower(15),
      I3 => signal_in(15),
      O => \signal_result1_carry__0_i_5_n_0\
    );
\signal_result1_carry__0_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => limit_lower(12),
      I1 => signal_in(12),
      I2 => limit_lower(13),
      I3 => signal_in(13),
      O => \signal_result1_carry__0_i_6_n_0\
    );
\signal_result1_carry__0_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => limit_lower(10),
      I1 => signal_in(10),
      I2 => limit_lower(11),
      I3 => signal_in(11),
      O => \signal_result1_carry__0_i_7_n_0\
    );
\signal_result1_carry__0_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => limit_lower(8),
      I1 => signal_in(8),
      I2 => limit_lower(9),
      I3 => signal_in(9),
      O => \signal_result1_carry__0_i_8_n_0\
    );
\signal_result1_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \signal_result1_carry__0_n_0\,
      CO(3 downto 2) => \NLW_signal_result1_carry__1_CO_UNCONNECTED\(3 downto 2),
      CO(1) => signal_result1,
      CO(0) => \signal_result1_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => \signal_result1_carry__1_i_1_n_0\,
      DI(0) => \signal_result1_carry__1_i_2_n_0\,
      O(3 downto 0) => \NLW_signal_result1_carry__1_O_UNCONNECTED\(3 downto 0),
      S(3 downto 2) => B"00",
      S(1) => \signal_result1_carry__1_i_3_n_0\,
      S(0) => \signal_result1_carry__1_i_4_n_0\
    );
\signal_result1_carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => signal_in(18),
      I1 => limit_lower(15),
      O => \signal_result1_carry__1_i_1_n_0\
    );
\signal_result1_carry__1_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"70"
    )
        port map (
      I0 => signal_in(16),
      I1 => signal_in(17),
      I2 => limit_lower(15),
      O => \signal_result1_carry__1_i_2_n_0\
    );
\signal_result1_carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => limit_lower(15),
      I1 => signal_in(18),
      O => \signal_result1_carry__1_i_3_n_0\
    );
\signal_result1_carry__1_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"81"
    )
        port map (
      I0 => signal_in(16),
      I1 => limit_lower(15),
      I2 => signal_in(17),
      O => \signal_result1_carry__1_i_4_n_0\
    );
signal_result1_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => limit_lower(6),
      I1 => signal_in(6),
      I2 => signal_in(7),
      I3 => limit_lower(7),
      O => signal_result1_carry_i_1_n_0
    );
signal_result1_carry_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => limit_lower(4),
      I1 => signal_in(4),
      I2 => signal_in(5),
      I3 => limit_lower(5),
      O => signal_result1_carry_i_2_n_0
    );
signal_result1_carry_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => limit_lower(2),
      I1 => signal_in(2),
      I2 => signal_in(3),
      I3 => limit_lower(3),
      O => signal_result1_carry_i_3_n_0
    );
signal_result1_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => limit_lower(0),
      I1 => signal_in(0),
      I2 => signal_in(1),
      I3 => limit_lower(1),
      O => signal_result1_carry_i_4_n_0
    );
signal_result1_carry_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => limit_lower(6),
      I1 => signal_in(6),
      I2 => limit_lower(7),
      I3 => signal_in(7),
      O => signal_result1_carry_i_5_n_0
    );
signal_result1_carry_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => limit_lower(4),
      I1 => signal_in(4),
      I2 => limit_lower(5),
      I3 => signal_in(5),
      O => signal_result1_carry_i_6_n_0
    );
signal_result1_carry_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => limit_lower(2),
      I1 => signal_in(2),
      I2 => limit_lower(3),
      I3 => signal_in(3),
      O => signal_result1_carry_i_7_n_0
    );
signal_result1_carry_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => limit_lower(0),
      I1 => signal_in(0),
      I2 => limit_lower(1),
      I3 => signal_in(1),
      O => signal_result1_carry_i_8_n_0
    );
\signal_result[10]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => limit_upper(10),
      I1 => signal_result10_in,
      I2 => limit_lower(10),
      I3 => signal_result1,
      I4 => signal_in(10),
      O => p_0_in(10)
    );
\signal_result[11]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => limit_upper(11),
      I1 => signal_result10_in,
      I2 => limit_lower(11),
      I3 => signal_result1,
      I4 => signal_in(11),
      O => p_0_in(11)
    );
\signal_result[12]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => limit_upper(12),
      I1 => signal_result10_in,
      I2 => limit_lower(12),
      I3 => signal_result1,
      I4 => signal_in(12),
      O => p_0_in(12)
    );
\signal_result[13]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => limit_upper(13),
      I1 => signal_result10_in,
      I2 => limit_lower(13),
      I3 => signal_result1,
      I4 => signal_in(13),
      O => p_0_in(13)
    );
\signal_result[14]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => limit_upper(14),
      I1 => signal_result10_in,
      I2 => limit_lower(14),
      I3 => signal_result1,
      I4 => signal_in(14),
      O => p_0_in(14)
    );
\signal_result[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => limit_upper(15),
      I1 => signal_result10_in,
      I2 => limit_lower(15),
      I3 => signal_result1,
      I4 => signal_in(15),
      O => p_0_in(15)
    );
\signal_result[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => limit_upper(2),
      I1 => signal_result10_in,
      I2 => limit_lower(2),
      I3 => signal_result1,
      I4 => signal_in(2),
      O => p_0_in(2)
    );
\signal_result[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => limit_upper(3),
      I1 => signal_result10_in,
      I2 => limit_lower(3),
      I3 => signal_result1,
      I4 => signal_in(3),
      O => p_0_in(3)
    );
\signal_result[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => limit_upper(4),
      I1 => signal_result10_in,
      I2 => limit_lower(4),
      I3 => signal_result1,
      I4 => signal_in(4),
      O => p_0_in(4)
    );
\signal_result[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => limit_upper(5),
      I1 => signal_result10_in,
      I2 => limit_lower(5),
      I3 => signal_result1,
      I4 => signal_in(5),
      O => p_0_in(5)
    );
\signal_result[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => limit_upper(6),
      I1 => signal_result10_in,
      I2 => limit_lower(6),
      I3 => signal_result1,
      I4 => signal_in(6),
      O => p_0_in(6)
    );
\signal_result[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => limit_upper(7),
      I1 => signal_result10_in,
      I2 => limit_lower(7),
      I3 => signal_result1,
      I4 => signal_in(7),
      O => p_0_in(7)
    );
\signal_result[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => limit_upper(8),
      I1 => signal_result10_in,
      I2 => limit_lower(8),
      I3 => signal_result1,
      I4 => signal_in(8),
      O => p_0_in(8)
    );
\signal_result[9]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => limit_upper(9),
      I1 => signal_result10_in,
      I2 => limit_lower(9),
      I3 => signal_result1,
      I4 => signal_in(9),
      O => p_0_in(9)
    );
\signal_result_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_0_in(10),
      Q => limited_signal(8),
      R => '0'
    );
\signal_result_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_0_in(11),
      Q => limited_signal(9),
      R => '0'
    );
\signal_result_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_0_in(12),
      Q => limited_signal(10),
      R => '0'
    );
\signal_result_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_0_in(13),
      Q => limited_signal(11),
      R => '0'
    );
\signal_result_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_0_in(14),
      Q => limited_signal(12),
      R => '0'
    );
\signal_result_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_0_in(15),
      Q => limited_signal(13),
      R => '0'
    );
\signal_result_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_0_in(2),
      Q => limited_signal(0),
      R => '0'
    );
\signal_result_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_0_in(3),
      Q => limited_signal(1),
      R => '0'
    );
\signal_result_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_0_in(4),
      Q => limited_signal(2),
      R => '0'
    );
\signal_result_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_0_in(5),
      Q => limited_signal(3),
      R => '0'
    );
\signal_result_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_0_in(6),
      Q => limited_signal(4),
      R => '0'
    );
\signal_result_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_0_in(7),
      Q => limited_signal(5),
      R => '0'
    );
\signal_result_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_0_in(8),
      Q => limited_signal(6),
      R => '0'
    );
\signal_result_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_0_in(9),
      Q => limited_signal(7),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity signal_calib_inst_0_signal_limit_0_0 is
  port (
    clk : in STD_LOGIC;
    signal_in : in STD_LOGIC_VECTOR ( 18 downto 0 );
    limit_upper : in STD_LOGIC_VECTOR ( 15 downto 0 );
    limit_lower : in STD_LOGIC_VECTOR ( 15 downto 0 );
    limited_signal : out STD_LOGIC_VECTOR ( 15 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of signal_calib_inst_0_signal_limit_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of signal_calib_inst_0_signal_limit_0_0 : entity is "signal_calib_inst_0_signal_limit_0_0,signal_limit,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of signal_calib_inst_0_signal_limit_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of signal_calib_inst_0_signal_limit_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of signal_calib_inst_0_signal_limit_0_0 : entity is "signal_limit,Vivado 2021.2";
end signal_calib_inst_0_signal_limit_0_0;

architecture STRUCTURE of signal_calib_inst_0_signal_limit_0_0 is
  signal \^limited_signal\ : STD_LOGIC_VECTOR ( 13 downto 0 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
begin
  limited_signal(15) <= \^limited_signal\(13);
  limited_signal(14) <= \^limited_signal\(13);
  limited_signal(13 downto 0) <= \^limited_signal\(13 downto 0);
inst: entity work.signal_calib_inst_0_signal_limit_0_0_signal_limit
     port map (
      clk => clk,
      limit_lower(15 downto 0) => limit_lower(15 downto 0),
      limit_upper(15 downto 0) => limit_upper(15 downto 0),
      limited_signal(13 downto 0) => \^limited_signal\(13 downto 0),
      signal_in(18 downto 0) => signal_in(18 downto 0)
    );
end STRUCTURE;
