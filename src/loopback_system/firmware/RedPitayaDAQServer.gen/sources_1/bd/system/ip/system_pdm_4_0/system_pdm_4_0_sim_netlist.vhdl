-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:42:05 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_pdm_4_0/system_pdm_4_0_sim_netlist.vhdl
-- Design      : system_pdm_4_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_pdm_4_0_pdm is
  port (
    Q : out STD_LOGIC_VECTOR ( 10 downto 0 );
    dout : out STD_LOGIC;
    aresetn : in STD_LOGIC;
    clk : in STD_LOGIC;
    din : in STD_LOGIC_VECTOR ( 10 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of system_pdm_4_0_pdm : entity is "pdm";
end system_pdm_4_0_pdm;

architecture STRUCTURE of system_pdm_4_0_pdm is
  signal \^q\ : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal aresetn_reg : STD_LOGIC;
  signal din_reg : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal \^dout\ : STD_LOGIC;
  signal \dout0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \dout0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \dout0_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \dout0_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \dout0_carry__0_n_2\ : STD_LOGIC;
  signal \dout0_carry__0_n_3\ : STD_LOGIC;
  signal dout0_carry_i_1_n_0 : STD_LOGIC;
  signal dout0_carry_i_2_n_0 : STD_LOGIC;
  signal dout0_carry_i_3_n_0 : STD_LOGIC;
  signal dout0_carry_i_4_n_0 : STD_LOGIC;
  signal dout0_carry_i_5_n_0 : STD_LOGIC;
  signal dout0_carry_i_6_n_0 : STD_LOGIC;
  signal dout0_carry_i_7_n_0 : STD_LOGIC;
  signal dout0_carry_i_8_n_0 : STD_LOGIC;
  signal dout0_carry_n_0 : STD_LOGIC;
  signal dout0_carry_n_1 : STD_LOGIC;
  signal dout0_carry_n_2 : STD_LOGIC;
  signal dout0_carry_n_3 : STD_LOGIC;
  signal dout_i_1_n_0 : STD_LOGIC;
  signal error_0 : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal error_00 : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal \error_0[10]_i_2_n_0\ : STD_LOGIC;
  signal \error_0[10]_i_3_n_0\ : STD_LOGIC;
  signal \error_0[10]_i_4_n_0\ : STD_LOGIC;
  signal \error_0[3]_i_2_n_0\ : STD_LOGIC;
  signal \error_0[3]_i_3_n_0\ : STD_LOGIC;
  signal \error_0[3]_i_4_n_0\ : STD_LOGIC;
  signal \error_0[3]_i_5_n_0\ : STD_LOGIC;
  signal \error_0[7]_i_2_n_0\ : STD_LOGIC;
  signal \error_0[7]_i_3_n_0\ : STD_LOGIC;
  signal \error_0[7]_i_4_n_0\ : STD_LOGIC;
  signal \error_0[7]_i_5_n_0\ : STD_LOGIC;
  signal \error_0_reg[10]_i_1_n_2\ : STD_LOGIC;
  signal \error_0_reg[10]_i_1_n_3\ : STD_LOGIC;
  signal \error_0_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \error_0_reg[3]_i_1_n_1\ : STD_LOGIC;
  signal \error_0_reg[3]_i_1_n_2\ : STD_LOGIC;
  signal \error_0_reg[3]_i_1_n_3\ : STD_LOGIC;
  signal \error_0_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \error_0_reg[7]_i_1_n_1\ : STD_LOGIC;
  signal \error_0_reg[7]_i_1_n_2\ : STD_LOGIC;
  signal \error_0_reg[7]_i_1_n_3\ : STD_LOGIC;
  signal error_1 : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal error_10 : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal \error_1[10]_i_2_n_0\ : STD_LOGIC;
  signal \error_1[10]_i_3_n_0\ : STD_LOGIC;
  signal \error_1[10]_i_4_n_0\ : STD_LOGIC;
  signal \error_1[3]_i_2_n_0\ : STD_LOGIC;
  signal \error_1[3]_i_3_n_0\ : STD_LOGIC;
  signal \error_1[3]_i_4_n_0\ : STD_LOGIC;
  signal \error_1[3]_i_5_n_0\ : STD_LOGIC;
  signal \error_1[7]_i_2_n_0\ : STD_LOGIC;
  signal \error_1[7]_i_3_n_0\ : STD_LOGIC;
  signal \error_1[7]_i_4_n_0\ : STD_LOGIC;
  signal \error_1[7]_i_5_n_0\ : STD_LOGIC;
  signal \error_1_reg[10]_i_1_n_2\ : STD_LOGIC;
  signal \error_1_reg[10]_i_1_n_3\ : STD_LOGIC;
  signal \error_1_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \error_1_reg[3]_i_1_n_1\ : STD_LOGIC;
  signal \error_1_reg[3]_i_1_n_2\ : STD_LOGIC;
  signal \error_1_reg[3]_i_1_n_3\ : STD_LOGIC;
  signal \error_1_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \error_1_reg[7]_i_1_n_1\ : STD_LOGIC;
  signal \error_1_reg[7]_i_1_n_2\ : STD_LOGIC;
  signal \error_1_reg[7]_i_1_n_3\ : STD_LOGIC;
  signal p_1_in : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal NLW_dout0_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_dout0_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_dout0_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_error_0_reg[10]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_error_0_reg[10]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_error_1_reg[10]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_error_1_reg[10]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of dout0_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \dout0_carry__0\ : label is 11;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \error[0]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \error[1]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \error[2]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \error[3]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \error[4]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \error[5]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \error[6]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \error[7]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \error[8]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \error[9]_i_1\ : label is "soft_lutpair4";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \error_0_reg[10]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \error_0_reg[3]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \error_0_reg[7]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \error_1_reg[10]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \error_1_reg[3]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \error_1_reg[7]_i_1\ : label is 35;
begin
  Q(10 downto 0) <= \^q\(10 downto 0);
  dout <= \^dout\;
aresetn_reg_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => aresetn,
      Q => aresetn_reg,
      R => '0'
    );
\din_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => din(0),
      Q => din_reg(0),
      R => '0'
    );
\din_reg_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => din(10),
      Q => din_reg(10),
      R => '0'
    );
\din_reg_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => din(1),
      Q => din_reg(1),
      R => '0'
    );
\din_reg_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => din(2),
      Q => din_reg(2),
      R => '0'
    );
\din_reg_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => din(3),
      Q => din_reg(3),
      R => '0'
    );
\din_reg_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => din(4),
      Q => din_reg(4),
      R => '0'
    );
\din_reg_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => din(5),
      Q => din_reg(5),
      R => '0'
    );
\din_reg_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => din(6),
      Q => din_reg(6),
      R => '0'
    );
\din_reg_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => din(7),
      Q => din_reg(7),
      R => '0'
    );
\din_reg_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => din(8),
      Q => din_reg(8),
      R => '0'
    );
\din_reg_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => din(9),
      Q => din_reg(9),
      R => '0'
    );
dout0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => dout0_carry_n_0,
      CO(2) => dout0_carry_n_1,
      CO(1) => dout0_carry_n_2,
      CO(0) => dout0_carry_n_3,
      CYINIT => '1',
      DI(3) => dout0_carry_i_1_n_0,
      DI(2) => dout0_carry_i_2_n_0,
      DI(1) => dout0_carry_i_3_n_0,
      DI(0) => dout0_carry_i_4_n_0,
      O(3 downto 0) => NLW_dout0_carry_O_UNCONNECTED(3 downto 0),
      S(3) => dout0_carry_i_5_n_0,
      S(2) => dout0_carry_i_6_n_0,
      S(1) => dout0_carry_i_7_n_0,
      S(0) => dout0_carry_i_8_n_0
    );
\dout0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => dout0_carry_n_0,
      CO(3 downto 2) => \NLW_dout0_carry__0_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \dout0_carry__0_n_2\,
      CO(0) => \dout0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => \dout0_carry__0_i_1_n_0\,
      DI(0) => \dout0_carry__0_i_2_n_0\,
      O(3 downto 0) => \NLW_dout0_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3 downto 2) => B"00",
      S(1) => \dout0_carry__0_i_3_n_0\,
      S(0) => \dout0_carry__0_i_4_n_0\
    );
\dout0_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => din_reg(10),
      I1 => \^q\(10),
      O => \dout0_carry__0_i_1_n_0\
    );
\dout0_carry__0_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => din_reg(8),
      I1 => \^q\(8),
      I2 => \^q\(9),
      I3 => din_reg(9),
      O => \dout0_carry__0_i_2_n_0\
    );
\dout0_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(10),
      I1 => din_reg(10),
      O => \dout0_carry__0_i_3_n_0\
    );
\dout0_carry__0_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => din_reg(8),
      I1 => \^q\(8),
      I2 => din_reg(9),
      I3 => \^q\(9),
      O => \dout0_carry__0_i_4_n_0\
    );
dout0_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => din_reg(6),
      I1 => \^q\(6),
      I2 => \^q\(7),
      I3 => din_reg(7),
      O => dout0_carry_i_1_n_0
    );
dout0_carry_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => din_reg(4),
      I1 => \^q\(4),
      I2 => \^q\(5),
      I3 => din_reg(5),
      O => dout0_carry_i_2_n_0
    );
dout0_carry_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => din_reg(2),
      I1 => \^q\(2),
      I2 => \^q\(3),
      I3 => din_reg(3),
      O => dout0_carry_i_3_n_0
    );
dout0_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => din_reg(0),
      I1 => \^q\(0),
      I2 => \^q\(1),
      I3 => din_reg(1),
      O => dout0_carry_i_4_n_0
    );
dout0_carry_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => din_reg(6),
      I1 => \^q\(6),
      I2 => din_reg(7),
      I3 => \^q\(7),
      O => dout0_carry_i_5_n_0
    );
dout0_carry_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => din_reg(4),
      I1 => \^q\(4),
      I2 => din_reg(5),
      I3 => \^q\(5),
      O => dout0_carry_i_6_n_0
    );
dout0_carry_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => din_reg(2),
      I1 => \^q\(2),
      I2 => din_reg(3),
      I3 => \^q\(3),
      O => dout0_carry_i_7_n_0
    );
dout0_carry_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => din_reg(0),
      I1 => \^q\(0),
      I2 => din_reg(1),
      I3 => \^q\(1),
      O => dout0_carry_i_8_n_0
    );
dout_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => aresetn_reg,
      O => dout_i_1_n_0
    );
dout_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \dout0_carry__0_n_2\,
      Q => \^dout\,
      R => dout_i_1_n_0
    );
\error[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => error_1(0),
      I1 => error_0(0),
      I2 => \^dout\,
      O => p_1_in(0)
    );
\error[10]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => error_1(10),
      I1 => error_0(10),
      I2 => \^dout\,
      O => p_1_in(10)
    );
\error[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => error_1(1),
      I1 => error_0(1),
      I2 => \^dout\,
      O => p_1_in(1)
    );
\error[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => error_1(2),
      I1 => error_0(2),
      I2 => \^dout\,
      O => p_1_in(2)
    );
\error[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => error_1(3),
      I1 => error_0(3),
      I2 => \^dout\,
      O => p_1_in(3)
    );
\error[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => error_1(4),
      I1 => error_0(4),
      I2 => \^dout\,
      O => p_1_in(4)
    );
\error[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => error_1(5),
      I1 => error_0(5),
      I2 => \^dout\,
      O => p_1_in(5)
    );
\error[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => error_1(6),
      I1 => error_0(6),
      I2 => \^dout\,
      O => p_1_in(6)
    );
\error[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => error_1(7),
      I1 => error_0(7),
      I2 => \^dout\,
      O => p_1_in(7)
    );
\error[8]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => error_1(8),
      I1 => error_0(8),
      I2 => \^dout\,
      O => p_1_in(8)
    );
\error[9]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => error_1(9),
      I1 => error_0(9),
      I2 => \^dout\,
      O => p_1_in(9)
    );
\error_0[10]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(10),
      I1 => din_reg(10),
      O => \error_0[10]_i_2_n_0\
    );
\error_0[10]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(9),
      I1 => din_reg(9),
      O => \error_0[10]_i_3_n_0\
    );
\error_0[10]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(8),
      I1 => din_reg(8),
      O => \error_0[10]_i_4_n_0\
    );
\error_0[3]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(3),
      I1 => din_reg(3),
      O => \error_0[3]_i_2_n_0\
    );
\error_0[3]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(2),
      I1 => din_reg(2),
      O => \error_0[3]_i_3_n_0\
    );
\error_0[3]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(1),
      I1 => din_reg(1),
      O => \error_0[3]_i_4_n_0\
    );
\error_0[3]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(0),
      I1 => din_reg(0),
      O => \error_0[3]_i_5_n_0\
    );
\error_0[7]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(7),
      I1 => din_reg(7),
      O => \error_0[7]_i_2_n_0\
    );
\error_0[7]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(6),
      I1 => din_reg(6),
      O => \error_0[7]_i_3_n_0\
    );
\error_0[7]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(5),
      I1 => din_reg(5),
      O => \error_0[7]_i_4_n_0\
    );
\error_0[7]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(4),
      I1 => din_reg(4),
      O => \error_0[7]_i_5_n_0\
    );
\error_0_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => error_00(0),
      Q => error_0(0),
      R => '0'
    );
\error_0_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => error_00(10),
      Q => error_0(10),
      R => '0'
    );
\error_0_reg[10]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \error_0_reg[7]_i_1_n_0\,
      CO(3 downto 2) => \NLW_error_0_reg[10]_i_1_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \error_0_reg[10]_i_1_n_2\,
      CO(0) => \error_0_reg[10]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1 downto 0) => \^q\(9 downto 8),
      O(3) => \NLW_error_0_reg[10]_i_1_O_UNCONNECTED\(3),
      O(2 downto 0) => error_00(10 downto 8),
      S(3) => '0',
      S(2) => \error_0[10]_i_2_n_0\,
      S(1) => \error_0[10]_i_3_n_0\,
      S(0) => \error_0[10]_i_4_n_0\
    );
\error_0_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => error_00(1),
      Q => error_0(1),
      R => '0'
    );
\error_0_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => error_00(2),
      Q => error_0(2),
      R => '0'
    );
\error_0_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => error_00(3),
      Q => error_0(3),
      R => '0'
    );
\error_0_reg[3]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \error_0_reg[3]_i_1_n_0\,
      CO(2) => \error_0_reg[3]_i_1_n_1\,
      CO(1) => \error_0_reg[3]_i_1_n_2\,
      CO(0) => \error_0_reg[3]_i_1_n_3\,
      CYINIT => '1',
      DI(3 downto 0) => \^q\(3 downto 0),
      O(3 downto 0) => error_00(3 downto 0),
      S(3) => \error_0[3]_i_2_n_0\,
      S(2) => \error_0[3]_i_3_n_0\,
      S(1) => \error_0[3]_i_4_n_0\,
      S(0) => \error_0[3]_i_5_n_0\
    );
\error_0_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => error_00(4),
      Q => error_0(4),
      R => '0'
    );
\error_0_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => error_00(5),
      Q => error_0(5),
      R => '0'
    );
\error_0_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => error_00(6),
      Q => error_0(6),
      R => '0'
    );
\error_0_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => error_00(7),
      Q => error_0(7),
      R => '0'
    );
\error_0_reg[7]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \error_0_reg[3]_i_1_n_0\,
      CO(3) => \error_0_reg[7]_i_1_n_0\,
      CO(2) => \error_0_reg[7]_i_1_n_1\,
      CO(1) => \error_0_reg[7]_i_1_n_2\,
      CO(0) => \error_0_reg[7]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^q\(7 downto 4),
      O(3 downto 0) => error_00(7 downto 4),
      S(3) => \error_0[7]_i_2_n_0\,
      S(2) => \error_0[7]_i_3_n_0\,
      S(1) => \error_0[7]_i_4_n_0\,
      S(0) => \error_0[7]_i_5_n_0\
    );
\error_0_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => error_00(8),
      Q => error_0(8),
      R => '0'
    );
\error_0_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => error_00(9),
      Q => error_0(9),
      R => '0'
    );
\error_1[10]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(10),
      I1 => din_reg(10),
      O => \error_1[10]_i_2_n_0\
    );
\error_1[10]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(9),
      I1 => din_reg(9),
      O => \error_1[10]_i_3_n_0\
    );
\error_1[10]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(8),
      I1 => din_reg(8),
      O => \error_1[10]_i_4_n_0\
    );
\error_1[3]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(3),
      I1 => din_reg(3),
      O => \error_1[3]_i_2_n_0\
    );
\error_1[3]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(2),
      I1 => din_reg(2),
      O => \error_1[3]_i_3_n_0\
    );
\error_1[3]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(1),
      I1 => din_reg(1),
      O => \error_1[3]_i_4_n_0\
    );
\error_1[3]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(0),
      I1 => din_reg(0),
      O => \error_1[3]_i_5_n_0\
    );
\error_1[7]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(7),
      I1 => din_reg(7),
      O => \error_1[7]_i_2_n_0\
    );
\error_1[7]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(6),
      I1 => din_reg(6),
      O => \error_1[7]_i_3_n_0\
    );
\error_1[7]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(5),
      I1 => din_reg(5),
      O => \error_1[7]_i_4_n_0\
    );
\error_1[7]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^q\(4),
      I1 => din_reg(4),
      O => \error_1[7]_i_5_n_0\
    );
\error_1_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => error_10(0),
      Q => error_1(0),
      R => '0'
    );
\error_1_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => error_10(10),
      Q => error_1(10),
      R => '0'
    );
\error_1_reg[10]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \error_1_reg[7]_i_1_n_0\,
      CO(3 downto 2) => \NLW_error_1_reg[10]_i_1_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \error_1_reg[10]_i_1_n_2\,
      CO(0) => \error_1_reg[10]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1 downto 0) => \^q\(9 downto 8),
      O(3) => \NLW_error_1_reg[10]_i_1_O_UNCONNECTED\(3),
      O(2 downto 0) => error_10(10 downto 8),
      S(3) => '0',
      S(2) => \error_1[10]_i_2_n_0\,
      S(1) => \error_1[10]_i_3_n_0\,
      S(0) => \error_1[10]_i_4_n_0\
    );
\error_1_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => error_10(1),
      Q => error_1(1),
      R => '0'
    );
\error_1_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => error_10(2),
      Q => error_1(2),
      R => '0'
    );
\error_1_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => error_10(3),
      Q => error_1(3),
      R => '0'
    );
\error_1_reg[3]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \error_1_reg[3]_i_1_n_0\,
      CO(2) => \error_1_reg[3]_i_1_n_1\,
      CO(1) => \error_1_reg[3]_i_1_n_2\,
      CO(0) => \error_1_reg[3]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^q\(3 downto 0),
      O(3 downto 0) => error_10(3 downto 0),
      S(3) => \error_1[3]_i_2_n_0\,
      S(2) => \error_1[3]_i_3_n_0\,
      S(1) => \error_1[3]_i_4_n_0\,
      S(0) => \error_1[3]_i_5_n_0\
    );
\error_1_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => error_10(4),
      Q => error_1(4),
      R => '0'
    );
\error_1_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => error_10(5),
      Q => error_1(5),
      R => '0'
    );
\error_1_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => error_10(6),
      Q => error_1(6),
      R => '0'
    );
\error_1_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => error_10(7),
      Q => error_1(7),
      R => '0'
    );
\error_1_reg[7]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \error_1_reg[3]_i_1_n_0\,
      CO(3) => \error_1_reg[7]_i_1_n_0\,
      CO(2) => \error_1_reg[7]_i_1_n_1\,
      CO(1) => \error_1_reg[7]_i_1_n_2\,
      CO(0) => \error_1_reg[7]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^q\(7 downto 4),
      O(3 downto 0) => error_10(7 downto 4),
      S(3) => \error_1[7]_i_2_n_0\,
      S(2) => \error_1[7]_i_3_n_0\,
      S(1) => \error_1[7]_i_4_n_0\,
      S(0) => \error_1[7]_i_5_n_0\
    );
\error_1_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => error_10(8),
      Q => error_1(8),
      R => '0'
    );
\error_1_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => error_10(9),
      Q => error_1(9),
      R => '0'
    );
\error_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(0),
      Q => \^q\(0),
      R => dout_i_1_n_0
    );
\error_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(10),
      Q => \^q\(10),
      R => dout_i_1_n_0
    );
\error_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(1),
      Q => \^q\(1),
      R => dout_i_1_n_0
    );
\error_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(2),
      Q => \^q\(2),
      R => dout_i_1_n_0
    );
\error_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(3),
      Q => \^q\(3),
      R => dout_i_1_n_0
    );
\error_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(4),
      Q => \^q\(4),
      R => dout_i_1_n_0
    );
\error_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(5),
      Q => \^q\(5),
      R => dout_i_1_n_0
    );
\error_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(6),
      Q => \^q\(6),
      R => dout_i_1_n_0
    );
\error_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(7),
      Q => \^q\(7),
      R => dout_i_1_n_0
    );
\error_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(8),
      Q => \^q\(8),
      R => dout_i_1_n_0
    );
\error_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(9),
      Q => \^q\(9),
      R => dout_i_1_n_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_pdm_4_0 is
  port (
    clk : in STD_LOGIC;
    din : in STD_LOGIC_VECTOR ( 10 downto 0 );
    aresetn : in STD_LOGIC;
    dout : out STD_LOGIC;
    error : out STD_LOGIC_VECTOR ( 10 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of system_pdm_4_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of system_pdm_4_0 : entity is "system_pdm_4_0,pdm,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of system_pdm_4_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of system_pdm_4_0 : entity is "package_project";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of system_pdm_4_0 : entity is "pdm,Vivado 2021.2";
end system_pdm_4_0;

architecture STRUCTURE of system_pdm_4_0 is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of aresetn : signal is "xilinx.com:signal:reset:1.0 aresetn RST";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aresetn : signal is "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_RESET aresetn, FREQ_HZ 250000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
begin
inst: entity work.system_pdm_4_0_pdm
     port map (
      Q(10 downto 0) => error(10 downto 0),
      aresetn => aresetn,
      clk => clk,
      din(10 downto 0) => din(10 downto 0),
      dout => dout
    );
end STRUCTURE;
