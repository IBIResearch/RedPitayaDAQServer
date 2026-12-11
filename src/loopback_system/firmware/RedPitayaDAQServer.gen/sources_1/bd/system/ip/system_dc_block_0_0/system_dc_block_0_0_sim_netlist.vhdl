-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Tue Nov 24 07:28:57 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Vivado/xc7z020/loopback_system/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_dc_block_0_0/system_dc_block_0_0_sim_netlist.vhdl
-- Design      : system_dc_block_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_dc_block_0_0_dc_block is
  port (
    m_axis_tdata : out STD_LOGIC_VECTOR ( 23 downto 0 );
    m_axis_tvalid : out STD_LOGIC;
    s_axis_tdata : in STD_LOGIC_VECTOR ( 23 downto 0 );
    s_axis_tvalid : in STD_LOGIC;
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of system_dc_block_0_0_dc_block : entity is "dc_block";
end system_dc_block_0_0_dc_block;

architecture STRUCTURE of system_dc_block_0_0_dc_block is
  signal acc : STD_LOGIC_VECTOR ( 40 downto 0 );
  signal \acc0__0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__0_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__0_n_1\ : STD_LOGIC;
  signal \acc0__0_carry__0_n_2\ : STD_LOGIC;
  signal \acc0__0_carry__0_n_3\ : STD_LOGIC;
  signal \acc0__0_carry__0_n_4\ : STD_LOGIC;
  signal \acc0__0_carry__0_n_5\ : STD_LOGIC;
  signal \acc0__0_carry__0_n_6\ : STD_LOGIC;
  signal \acc0__0_carry__0_n_7\ : STD_LOGIC;
  signal \acc0__0_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__1_i_7_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__1_i_8_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__1_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__1_n_1\ : STD_LOGIC;
  signal \acc0__0_carry__1_n_2\ : STD_LOGIC;
  signal \acc0__0_carry__1_n_3\ : STD_LOGIC;
  signal \acc0__0_carry__1_n_4\ : STD_LOGIC;
  signal \acc0__0_carry__1_n_5\ : STD_LOGIC;
  signal \acc0__0_carry__1_n_6\ : STD_LOGIC;
  signal \acc0__0_carry__1_n_7\ : STD_LOGIC;
  signal \acc0__0_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__2_i_6_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__2_i_7_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__2_i_8_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__2_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__2_n_1\ : STD_LOGIC;
  signal \acc0__0_carry__2_n_2\ : STD_LOGIC;
  signal \acc0__0_carry__2_n_3\ : STD_LOGIC;
  signal \acc0__0_carry__2_n_4\ : STD_LOGIC;
  signal \acc0__0_carry__2_n_5\ : STD_LOGIC;
  signal \acc0__0_carry__2_n_6\ : STD_LOGIC;
  signal \acc0__0_carry__2_n_7\ : STD_LOGIC;
  signal \acc0__0_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__3_i_5_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__3_i_6_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__3_i_7_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__3_i_8_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__3_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__3_n_1\ : STD_LOGIC;
  signal \acc0__0_carry__3_n_2\ : STD_LOGIC;
  signal \acc0__0_carry__3_n_3\ : STD_LOGIC;
  signal \acc0__0_carry__3_n_4\ : STD_LOGIC;
  signal \acc0__0_carry__3_n_5\ : STD_LOGIC;
  signal \acc0__0_carry__3_n_6\ : STD_LOGIC;
  signal \acc0__0_carry__3_n_7\ : STD_LOGIC;
  signal \acc0__0_carry__4_i_1_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__4_i_2_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__4_i_3_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__4_i_4_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__4_i_5_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__4_i_6_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__4_i_7_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__4_i_8_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__4_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__4_n_1\ : STD_LOGIC;
  signal \acc0__0_carry__4_n_2\ : STD_LOGIC;
  signal \acc0__0_carry__4_n_3\ : STD_LOGIC;
  signal \acc0__0_carry__4_n_4\ : STD_LOGIC;
  signal \acc0__0_carry__4_n_5\ : STD_LOGIC;
  signal \acc0__0_carry__4_n_6\ : STD_LOGIC;
  signal \acc0__0_carry__4_n_7\ : STD_LOGIC;
  signal \acc0__0_carry__5_i_1_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__5_i_2_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__5_i_3_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__5_i_4_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__5_i_5_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__5_i_6_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__5_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__5_n_1\ : STD_LOGIC;
  signal \acc0__0_carry__5_n_2\ : STD_LOGIC;
  signal \acc0__0_carry__5_n_3\ : STD_LOGIC;
  signal \acc0__0_carry__5_n_4\ : STD_LOGIC;
  signal \acc0__0_carry__5_n_5\ : STD_LOGIC;
  signal \acc0__0_carry__5_n_6\ : STD_LOGIC;
  signal \acc0__0_carry__5_n_7\ : STD_LOGIC;
  signal \acc0__0_carry__6_i_1_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__6_i_2_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__6_i_3_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__6_i_4_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__6_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__6_n_1\ : STD_LOGIC;
  signal \acc0__0_carry__6_n_2\ : STD_LOGIC;
  signal \acc0__0_carry__6_n_3\ : STD_LOGIC;
  signal \acc0__0_carry__6_n_4\ : STD_LOGIC;
  signal \acc0__0_carry__6_n_5\ : STD_LOGIC;
  signal \acc0__0_carry__6_n_6\ : STD_LOGIC;
  signal \acc0__0_carry__6_n_7\ : STD_LOGIC;
  signal \acc0__0_carry__7_i_1_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__7_i_2_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__7_i_3_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__7_i_4_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__7_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__7_n_1\ : STD_LOGIC;
  signal \acc0__0_carry__7_n_2\ : STD_LOGIC;
  signal \acc0__0_carry__7_n_3\ : STD_LOGIC;
  signal \acc0__0_carry__7_n_4\ : STD_LOGIC;
  signal \acc0__0_carry__7_n_5\ : STD_LOGIC;
  signal \acc0__0_carry__7_n_6\ : STD_LOGIC;
  signal \acc0__0_carry__7_n_7\ : STD_LOGIC;
  signal \acc0__0_carry__8_i_1_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__8_i_2_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__8_i_3_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__8_i_4_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__8_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__8_n_1\ : STD_LOGIC;
  signal \acc0__0_carry__8_n_2\ : STD_LOGIC;
  signal \acc0__0_carry__8_n_3\ : STD_LOGIC;
  signal \acc0__0_carry__8_n_4\ : STD_LOGIC;
  signal \acc0__0_carry__8_n_5\ : STD_LOGIC;
  signal \acc0__0_carry__8_n_6\ : STD_LOGIC;
  signal \acc0__0_carry__8_n_7\ : STD_LOGIC;
  signal \acc0__0_carry__9_i_1_n_0\ : STD_LOGIC;
  signal \acc0__0_carry__9_n_7\ : STD_LOGIC;
  signal \acc0__0_carry_i_1_n_0\ : STD_LOGIC;
  signal \acc0__0_carry_i_2_n_0\ : STD_LOGIC;
  signal \acc0__0_carry_i_3_n_0\ : STD_LOGIC;
  signal \acc0__0_carry_i_4_n_0\ : STD_LOGIC;
  signal \acc0__0_carry_i_5_n_0\ : STD_LOGIC;
  signal \acc0__0_carry_i_6_n_0\ : STD_LOGIC;
  signal \acc0__0_carry_i_7_n_0\ : STD_LOGIC;
  signal \acc0__0_carry_i_8_n_0\ : STD_LOGIC;
  signal \acc0__0_carry_n_0\ : STD_LOGIC;
  signal \acc0__0_carry_n_1\ : STD_LOGIC;
  signal \acc0__0_carry_n_2\ : STD_LOGIC;
  signal \acc0__0_carry_n_3\ : STD_LOGIC;
  signal \acc0__0_carry_n_4\ : STD_LOGIC;
  signal \acc0__0_carry_n_5\ : STD_LOGIC;
  signal \acc0__0_carry_n_6\ : STD_LOGIC;
  signal \acc0__0_carry_n_7\ : STD_LOGIC;
  signal m_axis_tvalid_i_1_n_0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal y : STD_LOGIC_VECTOR ( 23 downto 0 );
  signal \y_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \y_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \y_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \y_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \y_carry__0_n_0\ : STD_LOGIC;
  signal \y_carry__0_n_1\ : STD_LOGIC;
  signal \y_carry__0_n_2\ : STD_LOGIC;
  signal \y_carry__0_n_3\ : STD_LOGIC;
  signal \y_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \y_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \y_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \y_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \y_carry__1_n_0\ : STD_LOGIC;
  signal \y_carry__1_n_1\ : STD_LOGIC;
  signal \y_carry__1_n_2\ : STD_LOGIC;
  signal \y_carry__1_n_3\ : STD_LOGIC;
  signal \y_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \y_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \y_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \y_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \y_carry__2_n_0\ : STD_LOGIC;
  signal \y_carry__2_n_1\ : STD_LOGIC;
  signal \y_carry__2_n_2\ : STD_LOGIC;
  signal \y_carry__2_n_3\ : STD_LOGIC;
  signal \y_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \y_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \y_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \y_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \y_carry__3_n_0\ : STD_LOGIC;
  signal \y_carry__3_n_1\ : STD_LOGIC;
  signal \y_carry__3_n_2\ : STD_LOGIC;
  signal \y_carry__3_n_3\ : STD_LOGIC;
  signal \y_carry__4_i_1_n_0\ : STD_LOGIC;
  signal \y_carry__4_i_2_n_0\ : STD_LOGIC;
  signal \y_carry__4_i_3_n_0\ : STD_LOGIC;
  signal \y_carry__4_i_4_n_0\ : STD_LOGIC;
  signal \y_carry__4_n_1\ : STD_LOGIC;
  signal \y_carry__4_n_2\ : STD_LOGIC;
  signal \y_carry__4_n_3\ : STD_LOGIC;
  signal y_carry_i_1_n_0 : STD_LOGIC;
  signal y_carry_i_2_n_0 : STD_LOGIC;
  signal y_carry_i_3_n_0 : STD_LOGIC;
  signal y_carry_i_4_n_0 : STD_LOGIC;
  signal y_carry_n_0 : STD_LOGIC;
  signal y_carry_n_1 : STD_LOGIC;
  signal y_carry_n_2 : STD_LOGIC;
  signal y_carry_n_3 : STD_LOGIC;
  signal \NLW_acc0__0_carry__9_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_acc0__0_carry__9_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_y_carry__4_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \acc0__0_carry\ : label is 35;
  attribute ADDER_THRESHOLD of \acc0__0_carry__0\ : label is 35;
  attribute HLUTNM : string;
  attribute HLUTNM of \acc0__0_carry__0_i_1\ : label is "lutpair5";
  attribute HLUTNM of \acc0__0_carry__0_i_2\ : label is "lutpair4";
  attribute HLUTNM of \acc0__0_carry__0_i_3\ : label is "lutpair3";
  attribute HLUTNM of \acc0__0_carry__0_i_4\ : label is "lutpair2";
  attribute HLUTNM of \acc0__0_carry__0_i_5\ : label is "lutpair6";
  attribute HLUTNM of \acc0__0_carry__0_i_6\ : label is "lutpair5";
  attribute HLUTNM of \acc0__0_carry__0_i_7\ : label is "lutpair4";
  attribute HLUTNM of \acc0__0_carry__0_i_8\ : label is "lutpair3";
  attribute ADDER_THRESHOLD of \acc0__0_carry__1\ : label is 35;
  attribute HLUTNM of \acc0__0_carry__1_i_1\ : label is "lutpair9";
  attribute HLUTNM of \acc0__0_carry__1_i_2\ : label is "lutpair8";
  attribute HLUTNM of \acc0__0_carry__1_i_3\ : label is "lutpair7";
  attribute HLUTNM of \acc0__0_carry__1_i_4\ : label is "lutpair6";
  attribute HLUTNM of \acc0__0_carry__1_i_5\ : label is "lutpair10";
  attribute HLUTNM of \acc0__0_carry__1_i_6\ : label is "lutpair9";
  attribute HLUTNM of \acc0__0_carry__1_i_7\ : label is "lutpair8";
  attribute HLUTNM of \acc0__0_carry__1_i_8\ : label is "lutpair7";
  attribute ADDER_THRESHOLD of \acc0__0_carry__2\ : label is 35;
  attribute HLUTNM of \acc0__0_carry__2_i_1\ : label is "lutpair13";
  attribute HLUTNM of \acc0__0_carry__2_i_2\ : label is "lutpair12";
  attribute HLUTNM of \acc0__0_carry__2_i_3\ : label is "lutpair11";
  attribute HLUTNM of \acc0__0_carry__2_i_4\ : label is "lutpair10";
  attribute HLUTNM of \acc0__0_carry__2_i_5\ : label is "lutpair14";
  attribute HLUTNM of \acc0__0_carry__2_i_6\ : label is "lutpair13";
  attribute HLUTNM of \acc0__0_carry__2_i_7\ : label is "lutpair12";
  attribute HLUTNM of \acc0__0_carry__2_i_8\ : label is "lutpair11";
  attribute ADDER_THRESHOLD of \acc0__0_carry__3\ : label is 35;
  attribute HLUTNM of \acc0__0_carry__3_i_1\ : label is "lutpair17";
  attribute HLUTNM of \acc0__0_carry__3_i_2\ : label is "lutpair16";
  attribute HLUTNM of \acc0__0_carry__3_i_3\ : label is "lutpair15";
  attribute HLUTNM of \acc0__0_carry__3_i_4\ : label is "lutpair14";
  attribute HLUTNM of \acc0__0_carry__3_i_5\ : label is "lutpair18";
  attribute HLUTNM of \acc0__0_carry__3_i_6\ : label is "lutpair17";
  attribute HLUTNM of \acc0__0_carry__3_i_7\ : label is "lutpair16";
  attribute HLUTNM of \acc0__0_carry__3_i_8\ : label is "lutpair15";
  attribute ADDER_THRESHOLD of \acc0__0_carry__4\ : label is 35;
  attribute HLUTNM of \acc0__0_carry__4_i_2\ : label is "lutpair20";
  attribute HLUTNM of \acc0__0_carry__4_i_3\ : label is "lutpair19";
  attribute HLUTNM of \acc0__0_carry__4_i_4\ : label is "lutpair18";
  attribute HLUTNM of \acc0__0_carry__4_i_7\ : label is "lutpair20";
  attribute HLUTNM of \acc0__0_carry__4_i_8\ : label is "lutpair19";
  attribute ADDER_THRESHOLD of \acc0__0_carry__5\ : label is 35;
  attribute ADDER_THRESHOLD of \acc0__0_carry__6\ : label is 35;
  attribute ADDER_THRESHOLD of \acc0__0_carry__7\ : label is 35;
  attribute ADDER_THRESHOLD of \acc0__0_carry__8\ : label is 35;
  attribute ADDER_THRESHOLD of \acc0__0_carry__9\ : label is 35;
  attribute HLUTNM of \acc0__0_carry_i_1\ : label is "lutpair1";
  attribute HLUTNM of \acc0__0_carry_i_2\ : label is "lutpair0";
  attribute HLUTNM of \acc0__0_carry_i_3\ : label is "lutpair21";
  attribute HLUTNM of \acc0__0_carry_i_5\ : label is "lutpair2";
  attribute HLUTNM of \acc0__0_carry_i_6\ : label is "lutpair1";
  attribute HLUTNM of \acc0__0_carry_i_7\ : label is "lutpair0";
  attribute HLUTNM of \acc0__0_carry_i_8\ : label is "lutpair21";
  attribute ADDER_THRESHOLD of y_carry : label is 35;
  attribute ADDER_THRESHOLD of \y_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \y_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \y_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \y_carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \y_carry__4\ : label is 35;
begin
\acc0__0_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \acc0__0_carry_n_0\,
      CO(2) => \acc0__0_carry_n_1\,
      CO(1) => \acc0__0_carry_n_2\,
      CO(0) => \acc0__0_carry_n_3\,
      CYINIT => '0',
      DI(3) => \acc0__0_carry_i_1_n_0\,
      DI(2) => \acc0__0_carry_i_2_n_0\,
      DI(1) => \acc0__0_carry_i_3_n_0\,
      DI(0) => \acc0__0_carry_i_4_n_0\,
      O(3) => \acc0__0_carry_n_4\,
      O(2) => \acc0__0_carry_n_5\,
      O(1) => \acc0__0_carry_n_6\,
      O(0) => \acc0__0_carry_n_7\,
      S(3) => \acc0__0_carry_i_5_n_0\,
      S(2) => \acc0__0_carry_i_6_n_0\,
      S(1) => \acc0__0_carry_i_7_n_0\,
      S(0) => \acc0__0_carry_i_8_n_0\
    );
\acc0__0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc0__0_carry_n_0\,
      CO(3) => \acc0__0_carry__0_n_0\,
      CO(2) => \acc0__0_carry__0_n_1\,
      CO(1) => \acc0__0_carry__0_n_2\,
      CO(0) => \acc0__0_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \acc0__0_carry__0_i_1_n_0\,
      DI(2) => \acc0__0_carry__0_i_2_n_0\,
      DI(1) => \acc0__0_carry__0_i_3_n_0\,
      DI(0) => \acc0__0_carry__0_i_4_n_0\,
      O(3) => \acc0__0_carry__0_n_4\,
      O(2) => \acc0__0_carry__0_n_5\,
      O(1) => \acc0__0_carry__0_n_6\,
      O(0) => \acc0__0_carry__0_n_7\,
      S(3) => \acc0__0_carry__0_i_5_n_0\,
      S(2) => \acc0__0_carry__0_i_6_n_0\,
      S(1) => \acc0__0_carry__0_i_7_n_0\,
      S(0) => \acc0__0_carry__0_i_8_n_0\
    );
\acc0__0_carry__0_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8E"
    )
        port map (
      I0 => acc(6),
      I1 => s_axis_tdata(6),
      I2 => acc(22),
      O => \acc0__0_carry__0_i_1_n_0\
    );
\acc0__0_carry__0_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8E"
    )
        port map (
      I0 => acc(5),
      I1 => s_axis_tdata(5),
      I2 => acc(21),
      O => \acc0__0_carry__0_i_2_n_0\
    );
\acc0__0_carry__0_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8E"
    )
        port map (
      I0 => acc(4),
      I1 => s_axis_tdata(4),
      I2 => acc(20),
      O => \acc0__0_carry__0_i_3_n_0\
    );
\acc0__0_carry__0_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8E"
    )
        port map (
      I0 => acc(3),
      I1 => s_axis_tdata(3),
      I2 => acc(19),
      O => \acc0__0_carry__0_i_4_n_0\
    );
\acc0__0_carry__0_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => acc(7),
      I1 => s_axis_tdata(7),
      I2 => acc(23),
      I3 => \acc0__0_carry__0_i_1_n_0\,
      O => \acc0__0_carry__0_i_5_n_0\
    );
\acc0__0_carry__0_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => acc(6),
      I1 => s_axis_tdata(6),
      I2 => acc(22),
      I3 => \acc0__0_carry__0_i_2_n_0\,
      O => \acc0__0_carry__0_i_6_n_0\
    );
\acc0__0_carry__0_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => acc(5),
      I1 => s_axis_tdata(5),
      I2 => acc(21),
      I3 => \acc0__0_carry__0_i_3_n_0\,
      O => \acc0__0_carry__0_i_7_n_0\
    );
\acc0__0_carry__0_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => acc(4),
      I1 => s_axis_tdata(4),
      I2 => acc(20),
      I3 => \acc0__0_carry__0_i_4_n_0\,
      O => \acc0__0_carry__0_i_8_n_0\
    );
\acc0__0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc0__0_carry__0_n_0\,
      CO(3) => \acc0__0_carry__1_n_0\,
      CO(2) => \acc0__0_carry__1_n_1\,
      CO(1) => \acc0__0_carry__1_n_2\,
      CO(0) => \acc0__0_carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \acc0__0_carry__1_i_1_n_0\,
      DI(2) => \acc0__0_carry__1_i_2_n_0\,
      DI(1) => \acc0__0_carry__1_i_3_n_0\,
      DI(0) => \acc0__0_carry__1_i_4_n_0\,
      O(3) => \acc0__0_carry__1_n_4\,
      O(2) => \acc0__0_carry__1_n_5\,
      O(1) => \acc0__0_carry__1_n_6\,
      O(0) => \acc0__0_carry__1_n_7\,
      S(3) => \acc0__0_carry__1_i_5_n_0\,
      S(2) => \acc0__0_carry__1_i_6_n_0\,
      S(1) => \acc0__0_carry__1_i_7_n_0\,
      S(0) => \acc0__0_carry__1_i_8_n_0\
    );
\acc0__0_carry__1_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8E"
    )
        port map (
      I0 => acc(10),
      I1 => s_axis_tdata(10),
      I2 => acc(26),
      O => \acc0__0_carry__1_i_1_n_0\
    );
\acc0__0_carry__1_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8E"
    )
        port map (
      I0 => acc(9),
      I1 => s_axis_tdata(9),
      I2 => acc(25),
      O => \acc0__0_carry__1_i_2_n_0\
    );
\acc0__0_carry__1_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8E"
    )
        port map (
      I0 => acc(8),
      I1 => s_axis_tdata(8),
      I2 => acc(24),
      O => \acc0__0_carry__1_i_3_n_0\
    );
\acc0__0_carry__1_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8E"
    )
        port map (
      I0 => acc(7),
      I1 => s_axis_tdata(7),
      I2 => acc(23),
      O => \acc0__0_carry__1_i_4_n_0\
    );
\acc0__0_carry__1_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => acc(11),
      I1 => s_axis_tdata(11),
      I2 => acc(27),
      I3 => \acc0__0_carry__1_i_1_n_0\,
      O => \acc0__0_carry__1_i_5_n_0\
    );
\acc0__0_carry__1_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => acc(10),
      I1 => s_axis_tdata(10),
      I2 => acc(26),
      I3 => \acc0__0_carry__1_i_2_n_0\,
      O => \acc0__0_carry__1_i_6_n_0\
    );
\acc0__0_carry__1_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => acc(9),
      I1 => s_axis_tdata(9),
      I2 => acc(25),
      I3 => \acc0__0_carry__1_i_3_n_0\,
      O => \acc0__0_carry__1_i_7_n_0\
    );
\acc0__0_carry__1_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => acc(8),
      I1 => s_axis_tdata(8),
      I2 => acc(24),
      I3 => \acc0__0_carry__1_i_4_n_0\,
      O => \acc0__0_carry__1_i_8_n_0\
    );
\acc0__0_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc0__0_carry__1_n_0\,
      CO(3) => \acc0__0_carry__2_n_0\,
      CO(2) => \acc0__0_carry__2_n_1\,
      CO(1) => \acc0__0_carry__2_n_2\,
      CO(0) => \acc0__0_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \acc0__0_carry__2_i_1_n_0\,
      DI(2) => \acc0__0_carry__2_i_2_n_0\,
      DI(1) => \acc0__0_carry__2_i_3_n_0\,
      DI(0) => \acc0__0_carry__2_i_4_n_0\,
      O(3) => \acc0__0_carry__2_n_4\,
      O(2) => \acc0__0_carry__2_n_5\,
      O(1) => \acc0__0_carry__2_n_6\,
      O(0) => \acc0__0_carry__2_n_7\,
      S(3) => \acc0__0_carry__2_i_5_n_0\,
      S(2) => \acc0__0_carry__2_i_6_n_0\,
      S(1) => \acc0__0_carry__2_i_7_n_0\,
      S(0) => \acc0__0_carry__2_i_8_n_0\
    );
\acc0__0_carry__2_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8E"
    )
        port map (
      I0 => acc(14),
      I1 => s_axis_tdata(14),
      I2 => acc(30),
      O => \acc0__0_carry__2_i_1_n_0\
    );
\acc0__0_carry__2_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8E"
    )
        port map (
      I0 => acc(13),
      I1 => s_axis_tdata(13),
      I2 => acc(29),
      O => \acc0__0_carry__2_i_2_n_0\
    );
\acc0__0_carry__2_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8E"
    )
        port map (
      I0 => acc(12),
      I1 => s_axis_tdata(12),
      I2 => acc(28),
      O => \acc0__0_carry__2_i_3_n_0\
    );
\acc0__0_carry__2_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8E"
    )
        port map (
      I0 => acc(11),
      I1 => s_axis_tdata(11),
      I2 => acc(27),
      O => \acc0__0_carry__2_i_4_n_0\
    );
\acc0__0_carry__2_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => acc(15),
      I1 => s_axis_tdata(15),
      I2 => acc(31),
      I3 => \acc0__0_carry__2_i_1_n_0\,
      O => \acc0__0_carry__2_i_5_n_0\
    );
\acc0__0_carry__2_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => acc(14),
      I1 => s_axis_tdata(14),
      I2 => acc(30),
      I3 => \acc0__0_carry__2_i_2_n_0\,
      O => \acc0__0_carry__2_i_6_n_0\
    );
\acc0__0_carry__2_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => acc(13),
      I1 => s_axis_tdata(13),
      I2 => acc(29),
      I3 => \acc0__0_carry__2_i_3_n_0\,
      O => \acc0__0_carry__2_i_7_n_0\
    );
\acc0__0_carry__2_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => acc(12),
      I1 => s_axis_tdata(12),
      I2 => acc(28),
      I3 => \acc0__0_carry__2_i_4_n_0\,
      O => \acc0__0_carry__2_i_8_n_0\
    );
\acc0__0_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc0__0_carry__2_n_0\,
      CO(3) => \acc0__0_carry__3_n_0\,
      CO(2) => \acc0__0_carry__3_n_1\,
      CO(1) => \acc0__0_carry__3_n_2\,
      CO(0) => \acc0__0_carry__3_n_3\,
      CYINIT => '0',
      DI(3) => \acc0__0_carry__3_i_1_n_0\,
      DI(2) => \acc0__0_carry__3_i_2_n_0\,
      DI(1) => \acc0__0_carry__3_i_3_n_0\,
      DI(0) => \acc0__0_carry__3_i_4_n_0\,
      O(3) => \acc0__0_carry__3_n_4\,
      O(2) => \acc0__0_carry__3_n_5\,
      O(1) => \acc0__0_carry__3_n_6\,
      O(0) => \acc0__0_carry__3_n_7\,
      S(3) => \acc0__0_carry__3_i_5_n_0\,
      S(2) => \acc0__0_carry__3_i_6_n_0\,
      S(1) => \acc0__0_carry__3_i_7_n_0\,
      S(0) => \acc0__0_carry__3_i_8_n_0\
    );
\acc0__0_carry__3_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8E"
    )
        port map (
      I0 => acc(18),
      I1 => s_axis_tdata(18),
      I2 => acc(34),
      O => \acc0__0_carry__3_i_1_n_0\
    );
\acc0__0_carry__3_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8E"
    )
        port map (
      I0 => acc(17),
      I1 => s_axis_tdata(17),
      I2 => acc(33),
      O => \acc0__0_carry__3_i_2_n_0\
    );
\acc0__0_carry__3_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8E"
    )
        port map (
      I0 => acc(16),
      I1 => s_axis_tdata(16),
      I2 => acc(32),
      O => \acc0__0_carry__3_i_3_n_0\
    );
\acc0__0_carry__3_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8E"
    )
        port map (
      I0 => acc(15),
      I1 => s_axis_tdata(15),
      I2 => acc(31),
      O => \acc0__0_carry__3_i_4_n_0\
    );
\acc0__0_carry__3_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => acc(19),
      I1 => s_axis_tdata(19),
      I2 => acc(35),
      I3 => \acc0__0_carry__3_i_1_n_0\,
      O => \acc0__0_carry__3_i_5_n_0\
    );
\acc0__0_carry__3_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => acc(18),
      I1 => s_axis_tdata(18),
      I2 => acc(34),
      I3 => \acc0__0_carry__3_i_2_n_0\,
      O => \acc0__0_carry__3_i_6_n_0\
    );
\acc0__0_carry__3_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => acc(17),
      I1 => s_axis_tdata(17),
      I2 => acc(33),
      I3 => \acc0__0_carry__3_i_3_n_0\,
      O => \acc0__0_carry__3_i_7_n_0\
    );
\acc0__0_carry__3_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => acc(16),
      I1 => s_axis_tdata(16),
      I2 => acc(32),
      I3 => \acc0__0_carry__3_i_4_n_0\,
      O => \acc0__0_carry__3_i_8_n_0\
    );
\acc0__0_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc0__0_carry__3_n_0\,
      CO(3) => \acc0__0_carry__4_n_0\,
      CO(2) => \acc0__0_carry__4_n_1\,
      CO(1) => \acc0__0_carry__4_n_2\,
      CO(0) => \acc0__0_carry__4_n_3\,
      CYINIT => '0',
      DI(3) => \acc0__0_carry__4_i_1_n_0\,
      DI(2) => \acc0__0_carry__4_i_2_n_0\,
      DI(1) => \acc0__0_carry__4_i_3_n_0\,
      DI(0) => \acc0__0_carry__4_i_4_n_0\,
      O(3) => \acc0__0_carry__4_n_4\,
      O(2) => \acc0__0_carry__4_n_5\,
      O(1) => \acc0__0_carry__4_n_6\,
      O(0) => \acc0__0_carry__4_n_7\,
      S(3) => \acc0__0_carry__4_i_5_n_0\,
      S(2) => \acc0__0_carry__4_i_6_n_0\,
      S(1) => \acc0__0_carry__4_i_7_n_0\,
      S(0) => \acc0__0_carry__4_i_8_n_0\
    );
\acc0__0_carry__4_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"69"
    )
        port map (
      I0 => acc(23),
      I1 => s_axis_tdata(23),
      I2 => acc(39),
      O => \acc0__0_carry__4_i_1_n_0\
    );
\acc0__0_carry__4_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8E"
    )
        port map (
      I0 => acc(21),
      I1 => s_axis_tdata(21),
      I2 => acc(37),
      O => \acc0__0_carry__4_i_2_n_0\
    );
\acc0__0_carry__4_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8E"
    )
        port map (
      I0 => acc(20),
      I1 => s_axis_tdata(20),
      I2 => acc(36),
      O => \acc0__0_carry__4_i_3_n_0\
    );
\acc0__0_carry__4_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8E"
    )
        port map (
      I0 => acc(19),
      I1 => s_axis_tdata(19),
      I2 => acc(35),
      O => \acc0__0_carry__4_i_4_n_0\
    );
\acc0__0_carry__4_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9696699669966969"
    )
        port map (
      I0 => acc(39),
      I1 => s_axis_tdata(23),
      I2 => acc(23),
      I3 => acc(38),
      I4 => s_axis_tdata(22),
      I5 => acc(22),
      O => \acc0__0_carry__4_i_5_n_0\
    );
\acc0__0_carry__4_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => \acc0__0_carry__4_i_2_n_0\,
      I1 => s_axis_tdata(22),
      I2 => acc(22),
      I3 => acc(38),
      O => \acc0__0_carry__4_i_6_n_0\
    );
\acc0__0_carry__4_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => acc(21),
      I1 => s_axis_tdata(21),
      I2 => acc(37),
      I3 => \acc0__0_carry__4_i_3_n_0\,
      O => \acc0__0_carry__4_i_7_n_0\
    );
\acc0__0_carry__4_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => acc(20),
      I1 => s_axis_tdata(20),
      I2 => acc(36),
      I3 => \acc0__0_carry__4_i_4_n_0\,
      O => \acc0__0_carry__4_i_8_n_0\
    );
\acc0__0_carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc0__0_carry__4_n_0\,
      CO(3) => \acc0__0_carry__5_n_0\,
      CO(2) => \acc0__0_carry__5_n_1\,
      CO(1) => \acc0__0_carry__5_n_2\,
      CO(0) => \acc0__0_carry__5_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => acc(26 downto 25),
      DI(1) => \acc0__0_carry__5_i_1_n_0\,
      DI(0) => \acc0__0_carry__5_i_2_n_0\,
      O(3) => \acc0__0_carry__5_n_4\,
      O(2) => \acc0__0_carry__5_n_5\,
      O(1) => \acc0__0_carry__5_n_6\,
      O(0) => \acc0__0_carry__5_n_7\,
      S(3) => \acc0__0_carry__5_i_3_n_0\,
      S(2) => \acc0__0_carry__5_i_4_n_0\,
      S(1) => \acc0__0_carry__5_i_5_n_0\,
      S(0) => \acc0__0_carry__5_i_6_n_0\
    );
\acc0__0_carry__5_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EE8E"
    )
        port map (
      I0 => acc(40),
      I1 => acc(24),
      I2 => s_axis_tdata(23),
      I3 => acc(23),
      O => \acc0__0_carry__5_i_1_n_0\
    );
\acc0__0_carry__5_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"06"
    )
        port map (
      I0 => acc(23),
      I1 => s_axis_tdata(23),
      I2 => acc(39),
      O => \acc0__0_carry__5_i_2_n_0\
    );
\acc0__0_carry__5_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => acc(26),
      I1 => acc(27),
      O => \acc0__0_carry__5_i_3_n_0\
    );
\acc0__0_carry__5_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => acc(25),
      I1 => acc(26),
      O => \acc0__0_carry__5_i_4_n_0\
    );
\acc0__0_carry__5_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FBB0044F"
    )
        port map (
      I0 => acc(23),
      I1 => s_axis_tdata(23),
      I2 => acc(24),
      I3 => acc(40),
      I4 => acc(25),
      O => \acc0__0_carry__5_i_5_n_0\
    );
\acc0__0_carry__5_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"C36996C3"
    )
        port map (
      I0 => acc(39),
      I1 => acc(40),
      I2 => acc(24),
      I3 => acc(23),
      I4 => s_axis_tdata(23),
      O => \acc0__0_carry__5_i_6_n_0\
    );
\acc0__0_carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc0__0_carry__5_n_0\,
      CO(3) => \acc0__0_carry__6_n_0\,
      CO(2) => \acc0__0_carry__6_n_1\,
      CO(1) => \acc0__0_carry__6_n_2\,
      CO(0) => \acc0__0_carry__6_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => acc(30 downto 27),
      O(3) => \acc0__0_carry__6_n_4\,
      O(2) => \acc0__0_carry__6_n_5\,
      O(1) => \acc0__0_carry__6_n_6\,
      O(0) => \acc0__0_carry__6_n_7\,
      S(3) => \acc0__0_carry__6_i_1_n_0\,
      S(2) => \acc0__0_carry__6_i_2_n_0\,
      S(1) => \acc0__0_carry__6_i_3_n_0\,
      S(0) => \acc0__0_carry__6_i_4_n_0\
    );
\acc0__0_carry__6_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => acc(30),
      I1 => acc(31),
      O => \acc0__0_carry__6_i_1_n_0\
    );
\acc0__0_carry__6_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => acc(29),
      I1 => acc(30),
      O => \acc0__0_carry__6_i_2_n_0\
    );
\acc0__0_carry__6_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => acc(28),
      I1 => acc(29),
      O => \acc0__0_carry__6_i_3_n_0\
    );
\acc0__0_carry__6_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => acc(27),
      I1 => acc(28),
      O => \acc0__0_carry__6_i_4_n_0\
    );
\acc0__0_carry__7\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc0__0_carry__6_n_0\,
      CO(3) => \acc0__0_carry__7_n_0\,
      CO(2) => \acc0__0_carry__7_n_1\,
      CO(1) => \acc0__0_carry__7_n_2\,
      CO(0) => \acc0__0_carry__7_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => acc(34 downto 31),
      O(3) => \acc0__0_carry__7_n_4\,
      O(2) => \acc0__0_carry__7_n_5\,
      O(1) => \acc0__0_carry__7_n_6\,
      O(0) => \acc0__0_carry__7_n_7\,
      S(3) => \acc0__0_carry__7_i_1_n_0\,
      S(2) => \acc0__0_carry__7_i_2_n_0\,
      S(1) => \acc0__0_carry__7_i_3_n_0\,
      S(0) => \acc0__0_carry__7_i_4_n_0\
    );
\acc0__0_carry__7_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => acc(34),
      I1 => acc(35),
      O => \acc0__0_carry__7_i_1_n_0\
    );
\acc0__0_carry__7_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => acc(33),
      I1 => acc(34),
      O => \acc0__0_carry__7_i_2_n_0\
    );
\acc0__0_carry__7_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => acc(32),
      I1 => acc(33),
      O => \acc0__0_carry__7_i_3_n_0\
    );
\acc0__0_carry__7_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => acc(31),
      I1 => acc(32),
      O => \acc0__0_carry__7_i_4_n_0\
    );
\acc0__0_carry__8\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc0__0_carry__7_n_0\,
      CO(3) => \acc0__0_carry__8_n_0\,
      CO(2) => \acc0__0_carry__8_n_1\,
      CO(1) => \acc0__0_carry__8_n_2\,
      CO(0) => \acc0__0_carry__8_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => acc(38 downto 35),
      O(3) => \acc0__0_carry__8_n_4\,
      O(2) => \acc0__0_carry__8_n_5\,
      O(1) => \acc0__0_carry__8_n_6\,
      O(0) => \acc0__0_carry__8_n_7\,
      S(3) => \acc0__0_carry__8_i_1_n_0\,
      S(2) => \acc0__0_carry__8_i_2_n_0\,
      S(1) => \acc0__0_carry__8_i_3_n_0\,
      S(0) => \acc0__0_carry__8_i_4_n_0\
    );
\acc0__0_carry__8_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => acc(38),
      I1 => acc(39),
      O => \acc0__0_carry__8_i_1_n_0\
    );
\acc0__0_carry__8_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => acc(37),
      I1 => acc(38),
      O => \acc0__0_carry__8_i_2_n_0\
    );
\acc0__0_carry__8_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => acc(36),
      I1 => acc(37),
      O => \acc0__0_carry__8_i_3_n_0\
    );
\acc0__0_carry__8_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => acc(35),
      I1 => acc(36),
      O => \acc0__0_carry__8_i_4_n_0\
    );
\acc0__0_carry__9\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc0__0_carry__8_n_0\,
      CO(3 downto 0) => \NLW_acc0__0_carry__9_CO_UNCONNECTED\(3 downto 0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_acc0__0_carry__9_O_UNCONNECTED\(3 downto 1),
      O(0) => \acc0__0_carry__9_n_7\,
      S(3 downto 1) => B"000",
      S(0) => \acc0__0_carry__9_i_1_n_0\
    );
\acc0__0_carry__9_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => acc(39),
      I1 => acc(40),
      O => \acc0__0_carry__9_i_1_n_0\
    );
\acc0__0_carry_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8E"
    )
        port map (
      I0 => acc(2),
      I1 => s_axis_tdata(2),
      I2 => acc(18),
      O => \acc0__0_carry_i_1_n_0\
    );
\acc0__0_carry_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8E"
    )
        port map (
      I0 => acc(1),
      I1 => s_axis_tdata(1),
      I2 => acc(17),
      O => \acc0__0_carry_i_2_n_0\
    );
\acc0__0_carry_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => s_axis_tdata(0),
      I1 => acc(0),
      O => \acc0__0_carry_i_3_n_0\
    );
\acc0__0_carry_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => acc(0),
      I1 => s_axis_tdata(0),
      O => \acc0__0_carry_i_4_n_0\
    );
\acc0__0_carry_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => acc(3),
      I1 => s_axis_tdata(3),
      I2 => acc(19),
      I3 => \acc0__0_carry_i_1_n_0\,
      O => \acc0__0_carry_i_5_n_0\
    );
\acc0__0_carry_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => acc(2),
      I1 => s_axis_tdata(2),
      I2 => acc(18),
      I3 => \acc0__0_carry_i_2_n_0\,
      O => \acc0__0_carry_i_6_n_0\
    );
\acc0__0_carry_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => acc(1),
      I1 => s_axis_tdata(1),
      I2 => acc(17),
      I3 => \acc0__0_carry_i_3_n_0\,
      O => \acc0__0_carry_i_7_n_0\
    );
\acc0__0_carry_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => s_axis_tdata(0),
      I1 => acc(0),
      I2 => acc(16),
      O => \acc0__0_carry_i_8_n_0\
    );
\acc_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry_n_7\,
      Q => acc(0),
      R => p_0_in
    );
\acc_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__1_n_5\,
      Q => acc(10),
      R => p_0_in
    );
\acc_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__1_n_4\,
      Q => acc(11),
      R => p_0_in
    );
\acc_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__2_n_7\,
      Q => acc(12),
      R => p_0_in
    );
\acc_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__2_n_6\,
      Q => acc(13),
      R => p_0_in
    );
\acc_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__2_n_5\,
      Q => acc(14),
      R => p_0_in
    );
\acc_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__2_n_4\,
      Q => acc(15),
      R => p_0_in
    );
\acc_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__3_n_7\,
      Q => acc(16),
      R => p_0_in
    );
\acc_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__3_n_6\,
      Q => acc(17),
      R => p_0_in
    );
\acc_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__3_n_5\,
      Q => acc(18),
      R => p_0_in
    );
\acc_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__3_n_4\,
      Q => acc(19),
      R => p_0_in
    );
\acc_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry_n_6\,
      Q => acc(1),
      R => p_0_in
    );
\acc_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__4_n_7\,
      Q => acc(20),
      R => p_0_in
    );
\acc_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__4_n_6\,
      Q => acc(21),
      R => p_0_in
    );
\acc_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__4_n_5\,
      Q => acc(22),
      R => p_0_in
    );
\acc_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__4_n_4\,
      Q => acc(23),
      R => p_0_in
    );
\acc_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__5_n_7\,
      Q => acc(24),
      R => p_0_in
    );
\acc_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__5_n_6\,
      Q => acc(25),
      R => p_0_in
    );
\acc_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__5_n_5\,
      Q => acc(26),
      R => p_0_in
    );
\acc_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__5_n_4\,
      Q => acc(27),
      R => p_0_in
    );
\acc_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__6_n_7\,
      Q => acc(28),
      R => p_0_in
    );
\acc_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__6_n_6\,
      Q => acc(29),
      R => p_0_in
    );
\acc_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry_n_5\,
      Q => acc(2),
      R => p_0_in
    );
\acc_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__6_n_5\,
      Q => acc(30),
      R => p_0_in
    );
\acc_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__6_n_4\,
      Q => acc(31),
      R => p_0_in
    );
\acc_reg[32]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__7_n_7\,
      Q => acc(32),
      R => p_0_in
    );
\acc_reg[33]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__7_n_6\,
      Q => acc(33),
      R => p_0_in
    );
\acc_reg[34]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__7_n_5\,
      Q => acc(34),
      R => p_0_in
    );
\acc_reg[35]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__7_n_4\,
      Q => acc(35),
      R => p_0_in
    );
\acc_reg[36]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__8_n_7\,
      Q => acc(36),
      R => p_0_in
    );
\acc_reg[37]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__8_n_6\,
      Q => acc(37),
      R => p_0_in
    );
\acc_reg[38]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__8_n_5\,
      Q => acc(38),
      R => p_0_in
    );
\acc_reg[39]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__8_n_4\,
      Q => acc(39),
      R => p_0_in
    );
\acc_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry_n_4\,
      Q => acc(3),
      R => p_0_in
    );
\acc_reg[40]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__9_n_7\,
      Q => acc(40),
      R => p_0_in
    );
\acc_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__0_n_7\,
      Q => acc(4),
      R => p_0_in
    );
\acc_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__0_n_6\,
      Q => acc(5),
      R => p_0_in
    );
\acc_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__0_n_5\,
      Q => acc(6),
      R => p_0_in
    );
\acc_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__0_n_4\,
      Q => acc(7),
      R => p_0_in
    );
\acc_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__1_n_7\,
      Q => acc(8),
      R => p_0_in
    );
\acc_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => \acc0__0_carry__1_n_6\,
      Q => acc(9),
      R => p_0_in
    );
\m_axis_tdata[23]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => aresetn,
      O => p_0_in
    );
\m_axis_tdata_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => y(0),
      Q => m_axis_tdata(0),
      R => p_0_in
    );
\m_axis_tdata_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => y(10),
      Q => m_axis_tdata(10),
      R => p_0_in
    );
\m_axis_tdata_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => y(11),
      Q => m_axis_tdata(11),
      R => p_0_in
    );
\m_axis_tdata_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => y(12),
      Q => m_axis_tdata(12),
      R => p_0_in
    );
\m_axis_tdata_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => y(13),
      Q => m_axis_tdata(13),
      R => p_0_in
    );
\m_axis_tdata_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => y(14),
      Q => m_axis_tdata(14),
      R => p_0_in
    );
\m_axis_tdata_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => y(15),
      Q => m_axis_tdata(15),
      R => p_0_in
    );
\m_axis_tdata_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => y(16),
      Q => m_axis_tdata(16),
      R => p_0_in
    );
\m_axis_tdata_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => y(17),
      Q => m_axis_tdata(17),
      R => p_0_in
    );
\m_axis_tdata_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => y(18),
      Q => m_axis_tdata(18),
      R => p_0_in
    );
\m_axis_tdata_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => y(19),
      Q => m_axis_tdata(19),
      R => p_0_in
    );
\m_axis_tdata_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => y(1),
      Q => m_axis_tdata(1),
      R => p_0_in
    );
\m_axis_tdata_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => y(20),
      Q => m_axis_tdata(20),
      R => p_0_in
    );
\m_axis_tdata_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => y(21),
      Q => m_axis_tdata(21),
      R => p_0_in
    );
\m_axis_tdata_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => y(22),
      Q => m_axis_tdata(22),
      R => p_0_in
    );
\m_axis_tdata_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => y(23),
      Q => m_axis_tdata(23),
      R => p_0_in
    );
\m_axis_tdata_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => y(2),
      Q => m_axis_tdata(2),
      R => p_0_in
    );
\m_axis_tdata_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => y(3),
      Q => m_axis_tdata(3),
      R => p_0_in
    );
\m_axis_tdata_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => y(4),
      Q => m_axis_tdata(4),
      R => p_0_in
    );
\m_axis_tdata_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => y(5),
      Q => m_axis_tdata(5),
      R => p_0_in
    );
\m_axis_tdata_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => y(6),
      Q => m_axis_tdata(6),
      R => p_0_in
    );
\m_axis_tdata_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => y(7),
      Q => m_axis_tdata(7),
      R => p_0_in
    );
\m_axis_tdata_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => y(8),
      Q => m_axis_tdata(8),
      R => p_0_in
    );
\m_axis_tdata_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axis_tvalid,
      D => y(9),
      Q => m_axis_tdata(9),
      R => p_0_in
    );
m_axis_tvalid_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => s_axis_tvalid,
      I1 => aresetn,
      O => m_axis_tvalid_i_1_n_0
    );
m_axis_tvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => m_axis_tvalid_i_1_n_0,
      Q => m_axis_tvalid,
      R => '0'
    );
y_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => y_carry_n_0,
      CO(2) => y_carry_n_1,
      CO(1) => y_carry_n_2,
      CO(0) => y_carry_n_3,
      CYINIT => '1',
      DI(3 downto 0) => s_axis_tdata(3 downto 0),
      O(3 downto 0) => y(3 downto 0),
      S(3) => y_carry_i_1_n_0,
      S(2) => y_carry_i_2_n_0,
      S(1) => y_carry_i_3_n_0,
      S(0) => y_carry_i_4_n_0
    );
\y_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => y_carry_n_0,
      CO(3) => \y_carry__0_n_0\,
      CO(2) => \y_carry__0_n_1\,
      CO(1) => \y_carry__0_n_2\,
      CO(0) => \y_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => s_axis_tdata(7 downto 4),
      O(3 downto 0) => y(7 downto 4),
      S(3) => \y_carry__0_i_1_n_0\,
      S(2) => \y_carry__0_i_2_n_0\,
      S(1) => \y_carry__0_i_3_n_0\,
      S(0) => \y_carry__0_i_4_n_0\
    );
\y_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => s_axis_tdata(7),
      I1 => acc(23),
      O => \y_carry__0_i_1_n_0\
    );
\y_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => s_axis_tdata(6),
      I1 => acc(22),
      O => \y_carry__0_i_2_n_0\
    );
\y_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => s_axis_tdata(5),
      I1 => acc(21),
      O => \y_carry__0_i_3_n_0\
    );
\y_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => s_axis_tdata(4),
      I1 => acc(20),
      O => \y_carry__0_i_4_n_0\
    );
\y_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \y_carry__0_n_0\,
      CO(3) => \y_carry__1_n_0\,
      CO(2) => \y_carry__1_n_1\,
      CO(1) => \y_carry__1_n_2\,
      CO(0) => \y_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => s_axis_tdata(11 downto 8),
      O(3 downto 0) => y(11 downto 8),
      S(3) => \y_carry__1_i_1_n_0\,
      S(2) => \y_carry__1_i_2_n_0\,
      S(1) => \y_carry__1_i_3_n_0\,
      S(0) => \y_carry__1_i_4_n_0\
    );
\y_carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => s_axis_tdata(11),
      I1 => acc(27),
      O => \y_carry__1_i_1_n_0\
    );
\y_carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => s_axis_tdata(10),
      I1 => acc(26),
      O => \y_carry__1_i_2_n_0\
    );
\y_carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => s_axis_tdata(9),
      I1 => acc(25),
      O => \y_carry__1_i_3_n_0\
    );
\y_carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => s_axis_tdata(8),
      I1 => acc(24),
      O => \y_carry__1_i_4_n_0\
    );
\y_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \y_carry__1_n_0\,
      CO(3) => \y_carry__2_n_0\,
      CO(2) => \y_carry__2_n_1\,
      CO(1) => \y_carry__2_n_2\,
      CO(0) => \y_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => s_axis_tdata(15 downto 12),
      O(3 downto 0) => y(15 downto 12),
      S(3) => \y_carry__2_i_1_n_0\,
      S(2) => \y_carry__2_i_2_n_0\,
      S(1) => \y_carry__2_i_3_n_0\,
      S(0) => \y_carry__2_i_4_n_0\
    );
\y_carry__2_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => s_axis_tdata(15),
      I1 => acc(31),
      O => \y_carry__2_i_1_n_0\
    );
\y_carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => s_axis_tdata(14),
      I1 => acc(30),
      O => \y_carry__2_i_2_n_0\
    );
\y_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => s_axis_tdata(13),
      I1 => acc(29),
      O => \y_carry__2_i_3_n_0\
    );
\y_carry__2_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => s_axis_tdata(12),
      I1 => acc(28),
      O => \y_carry__2_i_4_n_0\
    );
\y_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \y_carry__2_n_0\,
      CO(3) => \y_carry__3_n_0\,
      CO(2) => \y_carry__3_n_1\,
      CO(1) => \y_carry__3_n_2\,
      CO(0) => \y_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => s_axis_tdata(19 downto 16),
      O(3 downto 0) => y(19 downto 16),
      S(3) => \y_carry__3_i_1_n_0\,
      S(2) => \y_carry__3_i_2_n_0\,
      S(1) => \y_carry__3_i_3_n_0\,
      S(0) => \y_carry__3_i_4_n_0\
    );
\y_carry__3_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => s_axis_tdata(19),
      I1 => acc(35),
      O => \y_carry__3_i_1_n_0\
    );
\y_carry__3_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => s_axis_tdata(18),
      I1 => acc(34),
      O => \y_carry__3_i_2_n_0\
    );
\y_carry__3_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => s_axis_tdata(17),
      I1 => acc(33),
      O => \y_carry__3_i_3_n_0\
    );
\y_carry__3_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => s_axis_tdata(16),
      I1 => acc(32),
      O => \y_carry__3_i_4_n_0\
    );
\y_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \y_carry__3_n_0\,
      CO(3) => \NLW_y_carry__4_CO_UNCONNECTED\(3),
      CO(2) => \y_carry__4_n_1\,
      CO(1) => \y_carry__4_n_2\,
      CO(0) => \y_carry__4_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2 downto 0) => s_axis_tdata(22 downto 20),
      O(3 downto 0) => y(23 downto 20),
      S(3) => \y_carry__4_i_1_n_0\,
      S(2) => \y_carry__4_i_2_n_0\,
      S(1) => \y_carry__4_i_3_n_0\,
      S(0) => \y_carry__4_i_4_n_0\
    );
\y_carry__4_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => s_axis_tdata(23),
      I1 => acc(39),
      O => \y_carry__4_i_1_n_0\
    );
\y_carry__4_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => s_axis_tdata(22),
      I1 => acc(38),
      O => \y_carry__4_i_2_n_0\
    );
\y_carry__4_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => s_axis_tdata(21),
      I1 => acc(37),
      O => \y_carry__4_i_3_n_0\
    );
\y_carry__4_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => s_axis_tdata(20),
      I1 => acc(36),
      O => \y_carry__4_i_4_n_0\
    );
y_carry_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => s_axis_tdata(3),
      I1 => acc(19),
      O => y_carry_i_1_n_0
    );
y_carry_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => s_axis_tdata(2),
      I1 => acc(18),
      O => y_carry_i_2_n_0
    );
y_carry_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => s_axis_tdata(1),
      I1 => acc(17),
      O => y_carry_i_3_n_0
    );
y_carry_i_4: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => s_axis_tdata(0),
      I1 => acc(16),
      O => y_carry_i_4_n_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_dc_block_0_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axis_tdata : in STD_LOGIC_VECTOR ( 23 downto 0 );
    s_axis_tvalid : in STD_LOGIC;
    m_axis_tdata : out STD_LOGIC_VECTOR ( 23 downto 0 );
    m_axis_tvalid : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of system_dc_block_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of system_dc_block_0_0 : entity is "system_dc_block_0_0,dc_block,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of system_dc_block_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of system_dc_block_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of system_dc_block_0_0 : entity is "dc_block,Vivado 2021.2";
end system_dc_block_0_0;

architecture STRUCTURE of system_dc_block_0_0 is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of aclk : signal is "xilinx.com:signal:clock:1.0 aclk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk : signal is "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF m_axis:s_axis, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of aresetn : signal is "xilinx.com:signal:reset:1.0 aresetn RST";
  attribute X_INTERFACE_PARAMETER of aresetn : signal is "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_tvalid : signal is "xilinx.com:interface:axis:1.0 m_axis TVALID";
  attribute X_INTERFACE_PARAMETER of m_axis_tvalid : signal is "XIL_INTERFACENAME m_axis, TDATA_NUM_BYTES 3, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axis_tvalid : signal is "xilinx.com:interface:axis:1.0 s_axis TVALID";
  attribute X_INTERFACE_PARAMETER of s_axis_tvalid : signal is "XIL_INTERFACENAME s_axis, TDATA_NUM_BYTES 3, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_tdata : signal is "xilinx.com:interface:axis:1.0 m_axis TDATA";
  attribute X_INTERFACE_INFO of s_axis_tdata : signal is "xilinx.com:interface:axis:1.0 s_axis TDATA";
begin
inst: entity work.system_dc_block_0_0_dc_block
     port map (
      aclk => aclk,
      aresetn => aresetn,
      m_axis_tdata(23 downto 0) => m_axis_tdata(23 downto 0),
      m_axis_tvalid => m_axis_tvalid,
      s_axis_tdata(23 downto 0) => s_axis_tdata(23 downto 0),
      s_axis_tvalid => s_axis_tvalid
    );
end STRUCTURE;
