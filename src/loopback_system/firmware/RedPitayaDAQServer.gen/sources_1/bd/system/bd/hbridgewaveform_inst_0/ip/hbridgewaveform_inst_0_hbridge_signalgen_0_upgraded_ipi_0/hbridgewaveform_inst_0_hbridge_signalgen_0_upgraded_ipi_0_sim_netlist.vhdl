-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:46:02 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/bd/hbridgewaveform_inst_0/ip/hbridgewaveform_inst_0_hbridge_signalgen_0_upgraded_ipi_0/hbridgewaveform_inst_0_hbridge_signalgen_0_upgraded_ipi_0_sim_netlist.vhdl
-- Design      : hbridgewaveform_inst_0_hbridge_signalgen_0_upgraded_ipi_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity hbridgewaveform_inst_0_hbridge_signalgen_0_upgraded_ipi_0_hbridge_signalgen is
  port (
    H1 : out STD_LOGIC;
    H2 : out STD_LOGIC;
    aresetn : in STD_LOGIC;
    cfg_data : in STD_LOGIC_VECTOR ( 12 downto 0 );
    clk : in STD_LOGIC;
    s_axis_tdata_phase : in STD_LOGIC_VECTOR ( 13 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of hbridgewaveform_inst_0_hbridge_signalgen_0_upgraded_ipi_0_hbridge_signalgen : entity is "hbridge_signalgen";
end hbridgewaveform_inst_0_hbridge_signalgen_0_upgraded_ipi_0_hbridge_signalgen;

architecture STRUCTURE of hbridgewaveform_inst_0_hbridge_signalgen_0_upgraded_ipi_0_hbridge_signalgen is
  signal A : STD_LOGIC_VECTOR ( 12 downto 0 );
  signal \_inferred__1/i__carry__0_n_0\ : STD_LOGIC;
  signal \_inferred__1/i__carry__0_n_1\ : STD_LOGIC;
  signal \_inferred__1/i__carry__0_n_2\ : STD_LOGIC;
  signal \_inferred__1/i__carry__0_n_3\ : STD_LOGIC;
  signal \_inferred__1/i__carry__1_n_0\ : STD_LOGIC;
  signal \_inferred__1/i__carry__1_n_1\ : STD_LOGIC;
  signal \_inferred__1/i__carry__1_n_2\ : STD_LOGIC;
  signal \_inferred__1/i__carry__1_n_3\ : STD_LOGIC;
  signal \_inferred__1/i__carry__2_n_2\ : STD_LOGIC;
  signal \_inferred__1/i__carry__2_n_3\ : STD_LOGIC;
  signal \_inferred__1/i__carry_n_0\ : STD_LOGIC;
  signal \_inferred__1/i__carry_n_1\ : STD_LOGIC;
  signal \_inferred__1/i__carry_n_2\ : STD_LOGIC;
  signal \_inferred__1/i__carry_n_3\ : STD_LOGIC;
  signal \_inferred__4/i__carry__0_n_0\ : STD_LOGIC;
  signal \_inferred__4/i__carry__0_n_1\ : STD_LOGIC;
  signal \_inferred__4/i__carry__0_n_2\ : STD_LOGIC;
  signal \_inferred__4/i__carry__0_n_3\ : STD_LOGIC;
  signal \_inferred__4/i__carry__1_n_0\ : STD_LOGIC;
  signal \_inferred__4/i__carry__1_n_1\ : STD_LOGIC;
  signal \_inferred__4/i__carry__1_n_2\ : STD_LOGIC;
  signal \_inferred__4/i__carry__1_n_3\ : STD_LOGIC;
  signal \_inferred__4/i__carry__2_n_1\ : STD_LOGIC;
  signal \_inferred__4/i__carry__2_n_2\ : STD_LOGIC;
  signal \_inferred__4/i__carry__2_n_3\ : STD_LOGIC;
  signal \_inferred__4/i__carry_n_0\ : STD_LOGIC;
  signal \_inferred__4/i__carry_n_1\ : STD_LOGIC;
  signal \_inferred__4/i__carry_n_2\ : STD_LOGIC;
  signal \_inferred__4/i__carry_n_3\ : STD_LOGIC;
  signal \h10_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \h10_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \h10_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \h10_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \h10_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \h10_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \h10_carry__0_n_1\ : STD_LOGIC;
  signal \h10_carry__0_n_2\ : STD_LOGIC;
  signal \h10_carry__0_n_3\ : STD_LOGIC;
  signal h10_carry_i_1_n_0 : STD_LOGIC;
  signal h10_carry_i_2_n_0 : STD_LOGIC;
  signal h10_carry_i_3_n_0 : STD_LOGIC;
  signal h10_carry_i_4_n_0 : STD_LOGIC;
  signal h10_carry_i_5_n_0 : STD_LOGIC;
  signal h10_carry_i_6_n_0 : STD_LOGIC;
  signal h10_carry_i_7_n_0 : STD_LOGIC;
  signal h10_carry_i_8_n_0 : STD_LOGIC;
  signal h10_carry_n_0 : STD_LOGIC;
  signal h10_carry_n_1 : STD_LOGIC;
  signal h10_carry_n_2 : STD_LOGIC;
  signal h10_carry_n_3 : STD_LOGIC;
  signal h11 : STD_LOGIC_VECTOR ( 13 downto 2 );
  signal \h11_inferred__0/i__carry__0_n_0\ : STD_LOGIC;
  signal \h11_inferred__0/i__carry__0_n_1\ : STD_LOGIC;
  signal \h11_inferred__0/i__carry__0_n_2\ : STD_LOGIC;
  signal \h11_inferred__0/i__carry__0_n_3\ : STD_LOGIC;
  signal \h11_inferred__0/i__carry__1_n_0\ : STD_LOGIC;
  signal \h11_inferred__0/i__carry__1_n_1\ : STD_LOGIC;
  signal \h11_inferred__0/i__carry__1_n_2\ : STD_LOGIC;
  signal \h11_inferred__0/i__carry__1_n_3\ : STD_LOGIC;
  signal \h11_inferred__0/i__carry__2_n_0\ : STD_LOGIC;
  signal \h11_inferred__0/i__carry__2_n_1\ : STD_LOGIC;
  signal \h11_inferred__0/i__carry__2_n_2\ : STD_LOGIC;
  signal \h11_inferred__0/i__carry__2_n_3\ : STD_LOGIC;
  signal \h11_inferred__0/i__carry__3_n_0\ : STD_LOGIC;
  signal \h11_inferred__0/i__carry__3_n_1\ : STD_LOGIC;
  signal \h11_inferred__0/i__carry__3_n_2\ : STD_LOGIC;
  signal \h11_inferred__0/i__carry__3_n_3\ : STD_LOGIC;
  signal \h11_inferred__0/i__carry__4_n_0\ : STD_LOGIC;
  signal \h11_inferred__0/i__carry__4_n_1\ : STD_LOGIC;
  signal \h11_inferred__0/i__carry__4_n_2\ : STD_LOGIC;
  signal \h11_inferred__0/i__carry__4_n_3\ : STD_LOGIC;
  signal \h11_inferred__0/i__carry_n_0\ : STD_LOGIC;
  signal \h11_inferred__0/i__carry_n_1\ : STD_LOGIC;
  signal \h11_inferred__0/i__carry_n_2\ : STD_LOGIC;
  signal \h11_inferred__0/i__carry_n_3\ : STD_LOGIC;
  signal h12 : STD_LOGIC_VECTOR ( 13 downto 11 );
  signal \h12_inferred__0/i___0_carry__0_n_0\ : STD_LOGIC;
  signal \h12_inferred__0/i___0_carry__0_n_1\ : STD_LOGIC;
  signal \h12_inferred__0/i___0_carry__0_n_2\ : STD_LOGIC;
  signal \h12_inferred__0/i___0_carry__0_n_3\ : STD_LOGIC;
  signal \h12_inferred__0/i___0_carry__1_n_0\ : STD_LOGIC;
  signal \h12_inferred__0/i___0_carry__1_n_1\ : STD_LOGIC;
  signal \h12_inferred__0/i___0_carry__1_n_2\ : STD_LOGIC;
  signal \h12_inferred__0/i___0_carry__1_n_3\ : STD_LOGIC;
  signal \h12_inferred__0/i___0_carry_n_0\ : STD_LOGIC;
  signal \h12_inferred__0/i___0_carry_n_1\ : STD_LOGIC;
  signal \h12_inferred__0/i___0_carry_n_2\ : STD_LOGIC;
  signal \h12_inferred__0/i___0_carry_n_3\ : STD_LOGIC;
  signal \h12_inferred__0/i___0_carry_n_7\ : STD_LOGIC;
  signal \h12_inferred__0/i__carry__0_n_0\ : STD_LOGIC;
  signal \h12_inferred__0/i__carry__0_n_1\ : STD_LOGIC;
  signal \h12_inferred__0/i__carry__0_n_2\ : STD_LOGIC;
  signal \h12_inferred__0/i__carry__0_n_3\ : STD_LOGIC;
  signal \h12_inferred__0/i__carry__0_n_4\ : STD_LOGIC;
  signal \h12_inferred__0/i__carry__0_n_5\ : STD_LOGIC;
  signal \h12_inferred__0/i__carry__0_n_6\ : STD_LOGIC;
  signal \h12_inferred__0/i__carry__0_n_7\ : STD_LOGIC;
  signal \h12_inferred__0/i__carry__1_n_0\ : STD_LOGIC;
  signal \h12_inferred__0/i__carry__1_n_1\ : STD_LOGIC;
  signal \h12_inferred__0/i__carry__1_n_2\ : STD_LOGIC;
  signal \h12_inferred__0/i__carry__1_n_3\ : STD_LOGIC;
  signal \h12_inferred__0/i__carry__1_n_4\ : STD_LOGIC;
  signal \h12_inferred__0/i__carry__1_n_5\ : STD_LOGIC;
  signal \h12_inferred__0/i__carry__1_n_6\ : STD_LOGIC;
  signal \h12_inferred__0/i__carry__1_n_7\ : STD_LOGIC;
  signal \h12_inferred__0/i__carry_n_0\ : STD_LOGIC;
  signal \h12_inferred__0/i__carry_n_1\ : STD_LOGIC;
  signal \h12_inferred__0/i__carry_n_2\ : STD_LOGIC;
  signal \h12_inferred__0/i__carry_n_3\ : STD_LOGIC;
  signal \h12_inferred__0/i__carry_n_4\ : STD_LOGIC;
  signal \h12_inferred__0/i__carry_n_5\ : STD_LOGIC;
  signal \h12_inferred__0/i__carry_n_6\ : STD_LOGIC;
  signal h1_i_1_n_0 : STD_LOGIC;
  signal h2_i_1_n_0 : STD_LOGIC;
  signal \i___0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \i___0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \i___0_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \i___0_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \i___0_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \i___0_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \i___0_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \i___0_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \i___0_carry_i_1_n_0\ : STD_LOGIC;
  signal \i___0_carry_i_2_n_0\ : STD_LOGIC;
  signal \i___0_carry_i_3_n_0\ : STD_LOGIC;
  signal \i___0_carry_i_4_n_0\ : STD_LOGIC;
  signal \i___0_carry_i_5_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_1__0_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_1__1_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_1__2_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_2__0_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_2__1_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_2__2_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_3__0_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_3__1_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_3__2_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_4__0_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_4__1_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_4__2_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_5_n_3\ : STD_LOGIC;
  signal \i__carry__0_i_6_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_7_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_8_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_1__0_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_1__1_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_1__2_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_2__0_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_2__1_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_2__2_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_3__0_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_3__1_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_3__2_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_4__0_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_4__1_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_4__2_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_5_n_3\ : STD_LOGIC;
  signal \i__carry__1_i_6_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_1__0_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_1__1_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_2__0_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_2__1_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_3__0_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_4__0_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_4_n_1\ : STD_LOGIC;
  signal \i__carry__2_i_4_n_3\ : STD_LOGIC;
  signal \i__carry__2_i_4_n_6\ : STD_LOGIC;
  signal \i__carry__2_i_5_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_3_n_0\ : STD_LOGIC;
  signal \i__carry_i_1__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_1__1_n_0\ : STD_LOGIC;
  signal \i__carry_i_1__2_n_0\ : STD_LOGIC;
  signal \i__carry_i_1_n_0\ : STD_LOGIC;
  signal \i__carry_i_2__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_2__1_n_0\ : STD_LOGIC;
  signal \i__carry_i_2__2_n_0\ : STD_LOGIC;
  signal \i__carry_i_2_n_0\ : STD_LOGIC;
  signal \i__carry_i_3__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_3__1_n_0\ : STD_LOGIC;
  signal \i__carry_i_3__2_n_0\ : STD_LOGIC;
  signal \i__carry_i_3_n_0\ : STD_LOGIC;
  signal \i__carry_i_4__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_4__1_n_0\ : STD_LOGIC;
  signal \i__carry_i_4__2_n_0\ : STD_LOGIC;
  signal \i__carry_i_4_n_0\ : STD_LOGIC;
  signal \i__carry_i_5_n_0\ : STD_LOGIC;
  signal \i__carry_i_6_n_0\ : STD_LOGIC;
  signal \i__carry_i_7_n_0\ : STD_LOGIC;
  signal \i__carry_i_8_n_0\ : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal phase : STD_LOGIC_VECTOR ( 13 downto 0 );
  signal \NLW__inferred__1/i__carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW__inferred__1/i__carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW__inferred__1/i__carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW__inferred__1/i__carry__2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW__inferred__1/i__carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW__inferred__4/i__carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW__inferred__4/i__carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW__inferred__4/i__carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW__inferred__4/i__carry__2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW__inferred__4/i__carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_h10_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_h10_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_h10_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_h10_carry__0_i_7_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_h10_carry__0_i_7_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_h11_inferred__0/i__carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_h11_inferred__0/i__carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_h11_inferred__0/i__carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_h11_inferred__0/i__carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_h11_inferred__0/i__carry__3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_h11_inferred__0/i__carry__4_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_h12_inferred__0/i__carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \NLW_i__carry__0_i_5_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_i__carry__0_i_5_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_i__carry__1_i_5_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_i__carry__1_i_5_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_i__carry__2_i_4_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_i__carry__2_i_4_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of \h11_inferred__0/i__carry\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \h11_inferred__0/i__carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \h11_inferred__0/i__carry__1\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \h11_inferred__0/i__carry__2\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \h11_inferred__0/i__carry__3\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \h11_inferred__0/i__carry__4\ : label is 11;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of h1_i_1 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of h2_i_1 : label is "soft_lutpair0";
begin
\A_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => cfg_data(0),
      Q => A(0),
      R => '0'
    );
\A_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => cfg_data(10),
      Q => A(10),
      R => '0'
    );
\A_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => cfg_data(11),
      Q => A(11),
      R => '0'
    );
\A_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => cfg_data(12),
      Q => A(12),
      R => '0'
    );
\A_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => cfg_data(1),
      Q => A(1),
      R => '0'
    );
\A_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => cfg_data(2),
      Q => A(2),
      R => '0'
    );
\A_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => cfg_data(3),
      Q => A(3),
      R => '0'
    );
\A_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => cfg_data(4),
      Q => A(4),
      R => '0'
    );
\A_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => cfg_data(5),
      Q => A(5),
      R => '0'
    );
\A_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => cfg_data(6),
      Q => A(6),
      R => '0'
    );
\A_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => cfg_data(7),
      Q => A(7),
      R => '0'
    );
\A_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => cfg_data(8),
      Q => A(8),
      R => '0'
    );
\A_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => cfg_data(9),
      Q => A(9),
      R => '0'
    );
\_inferred__1/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \_inferred__1/i__carry_n_0\,
      CO(2) => \_inferred__1/i__carry_n_1\,
      CO(1) => \_inferred__1/i__carry_n_2\,
      CO(0) => \_inferred__1/i__carry_n_3\,
      CYINIT => '1',
      DI(3 downto 0) => phase(3 downto 0),
      O(3 downto 0) => \NLW__inferred__1/i__carry_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry_i_1__1_n_0\,
      S(2) => \i__carry_i_2__1_n_0\,
      S(1) => \i__carry_i_3__1_n_0\,
      S(0) => \i__carry_i_4__1_n_0\
    );
\_inferred__1/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \_inferred__1/i__carry_n_0\,
      CO(3) => \_inferred__1/i__carry__0_n_0\,
      CO(2) => \_inferred__1/i__carry__0_n_1\,
      CO(1) => \_inferred__1/i__carry__0_n_2\,
      CO(0) => \_inferred__1/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => phase(7 downto 4),
      O(3 downto 0) => \NLW__inferred__1/i__carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__0_i_1__1_n_0\,
      S(2) => \i__carry__0_i_2__1_n_0\,
      S(1) => \i__carry__0_i_3__1_n_0\,
      S(0) => \i__carry__0_i_4__1_n_0\
    );
\_inferred__1/i__carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \_inferred__1/i__carry__0_n_0\,
      CO(3) => \_inferred__1/i__carry__1_n_0\,
      CO(2) => \_inferred__1/i__carry__1_n_1\,
      CO(1) => \_inferred__1/i__carry__1_n_2\,
      CO(0) => \_inferred__1/i__carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => phase(11 downto 8),
      O(3 downto 0) => \NLW__inferred__1/i__carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__1_i_1__1_n_0\,
      S(2) => \i__carry__1_i_2__1_n_0\,
      S(1) => \i__carry__1_i_3__1_n_0\,
      S(0) => \i__carry__1_i_4__1_n_0\
    );
\_inferred__1/i__carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \_inferred__1/i__carry__1_n_0\,
      CO(3 downto 2) => \NLW__inferred__1/i__carry__2_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \_inferred__1/i__carry__2_n_2\,
      CO(0) => \_inferred__1/i__carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1 downto 0) => phase(13 downto 12),
      O(3 downto 0) => \NLW__inferred__1/i__carry__2_O_UNCONNECTED\(3 downto 0),
      S(3 downto 2) => B"00",
      S(1) => \i__carry__2_i_1__1_n_0\,
      S(0) => \i__carry__2_i_2__1_n_0\
    );
\_inferred__4/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \_inferred__4/i__carry_n_0\,
      CO(2) => \_inferred__4/i__carry_n_1\,
      CO(1) => \_inferred__4/i__carry_n_2\,
      CO(0) => \_inferred__4/i__carry_n_3\,
      CYINIT => '1',
      DI(3 downto 0) => phase(3 downto 0),
      O(3 downto 0) => \NLW__inferred__4/i__carry_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry_i_1__0_n_0\,
      S(2) => \i__carry_i_2__0_n_0\,
      S(1) => \i__carry_i_3__0_n_0\,
      S(0) => \i__carry_i_4__0_n_0\
    );
\_inferred__4/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \_inferred__4/i__carry_n_0\,
      CO(3) => \_inferred__4/i__carry__0_n_0\,
      CO(2) => \_inferred__4/i__carry__0_n_1\,
      CO(1) => \_inferred__4/i__carry__0_n_2\,
      CO(0) => \_inferred__4/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => phase(7 downto 4),
      O(3 downto 0) => \NLW__inferred__4/i__carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__0_i_1__0_n_0\,
      S(2) => \i__carry__0_i_2__0_n_0\,
      S(1) => \i__carry__0_i_3__0_n_0\,
      S(0) => \i__carry__0_i_4__0_n_0\
    );
\_inferred__4/i__carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \_inferred__4/i__carry__0_n_0\,
      CO(3) => \_inferred__4/i__carry__1_n_0\,
      CO(2) => \_inferred__4/i__carry__1_n_1\,
      CO(1) => \_inferred__4/i__carry__1_n_2\,
      CO(0) => \_inferred__4/i__carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => phase(11 downto 8),
      O(3 downto 0) => \NLW__inferred__4/i__carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__1_i_1__2_n_0\,
      S(2) => \i__carry__1_i_2__0_n_0\,
      S(1) => \i__carry__1_i_3__0_n_0\,
      S(0) => \i__carry__1_i_4__0_n_0\
    );
\_inferred__4/i__carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \_inferred__4/i__carry__1_n_0\,
      CO(3) => \NLW__inferred__4/i__carry__2_CO_UNCONNECTED\(3),
      CO(2) => \_inferred__4/i__carry__2_n_1\,
      CO(1) => \_inferred__4/i__carry__2_n_2\,
      CO(0) => \_inferred__4/i__carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1 downto 0) => phase(13 downto 12),
      O(3 downto 0) => \NLW__inferred__4/i__carry__2_O_UNCONNECTED\(3 downto 0),
      S(3) => '0',
      S(2) => \i__carry__2_i_1_n_0\,
      S(1) => \i__carry__2_i_2_n_0\,
      S(0) => \i__carry__2_i_3__0_n_0\
    );
h10_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => h10_carry_n_0,
      CO(2) => h10_carry_n_1,
      CO(1) => h10_carry_n_2,
      CO(0) => h10_carry_n_3,
      CYINIT => '0',
      DI(3) => h10_carry_i_1_n_0,
      DI(2) => h10_carry_i_2_n_0,
      DI(1) => h10_carry_i_3_n_0,
      DI(0) => h10_carry_i_4_n_0,
      O(3 downto 0) => NLW_h10_carry_O_UNCONNECTED(3 downto 0),
      S(3) => h10_carry_i_5_n_0,
      S(2) => h10_carry_i_6_n_0,
      S(1) => h10_carry_i_7_n_0,
      S(0) => h10_carry_i_8_n_0
    );
\h10_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => h10_carry_n_0,
      CO(3) => \NLW_h10_carry__0_CO_UNCONNECTED\(3),
      CO(2) => \h10_carry__0_n_1\,
      CO(1) => \h10_carry__0_n_2\,
      CO(0) => \h10_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \h10_carry__0_i_1_n_0\,
      DI(1) => \h10_carry__0_i_2_n_0\,
      DI(0) => \h10_carry__0_i_3_n_0\,
      O(3 downto 0) => \NLW_h10_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => '0',
      S(2) => \h10_carry__0_i_4_n_0\,
      S(1) => \h10_carry__0_i_5_n_0\,
      S(0) => \h10_carry__0_i_6_n_0\
    );
\h10_carry__0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => h11(12),
      I1 => phase(12),
      I2 => phase(13),
      I3 => h11(13),
      O => \h10_carry__0_i_1_n_0\
    );
\h10_carry__0_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => h11(10),
      I1 => phase(10),
      I2 => phase(11),
      I3 => h11(11),
      O => \h10_carry__0_i_2_n_0\
    );
\h10_carry__0_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => h11(8),
      I1 => phase(8),
      I2 => phase(9),
      I3 => h11(9),
      O => \h10_carry__0_i_3_n_0\
    );
\h10_carry__0_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => h11(12),
      I1 => phase(12),
      I2 => h11(13),
      I3 => phase(13),
      O => \h10_carry__0_i_4_n_0\
    );
\h10_carry__0_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => h11(10),
      I1 => phase(10),
      I2 => h11(11),
      I3 => phase(11),
      O => \h10_carry__0_i_5_n_0\
    );
\h10_carry__0_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => h11(8),
      I1 => phase(8),
      I2 => h11(9),
      I3 => phase(9),
      O => \h10_carry__0_i_6_n_0\
    );
\h10_carry__0_i_7\: unisim.vcomponents.CARRY4
     port map (
      CI => \h12_inferred__0/i___0_carry__1_n_0\,
      CO(3 downto 1) => \NLW_h10_carry__0_i_7_CO_UNCONNECTED\(3 downto 1),
      CO(0) => h11(13),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_h10_carry__0_i_7_O_UNCONNECTED\(3 downto 0),
      S(3 downto 0) => B"0001"
    );
h10_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => h11(6),
      I1 => phase(6),
      I2 => phase(7),
      I3 => h11(7),
      O => h10_carry_i_1_n_0
    );
h10_carry_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => h11(4),
      I1 => phase(4),
      I2 => phase(5),
      I3 => h11(5),
      O => h10_carry_i_2_n_0
    );
h10_carry_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => h11(2),
      I1 => phase(2),
      I2 => phase(3),
      I3 => h11(3),
      O => h10_carry_i_3_n_0
    );
h10_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1370"
    )
        port map (
      I0 => phase(0),
      I1 => phase(1),
      I2 => A(0),
      I3 => A(1),
      O => h10_carry_i_4_n_0
    );
h10_carry_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => h11(6),
      I1 => phase(6),
      I2 => h11(7),
      I3 => phase(7),
      O => h10_carry_i_5_n_0
    );
h10_carry_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => h11(4),
      I1 => phase(4),
      I2 => h11(5),
      I3 => phase(5),
      O => h10_carry_i_6_n_0
    );
h10_carry_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => h11(2),
      I1 => phase(2),
      I2 => h11(3),
      I3 => phase(3),
      O => h10_carry_i_7_n_0
    );
h10_carry_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1881"
    )
        port map (
      I0 => phase(0),
      I1 => A(0),
      I2 => A(1),
      I3 => phase(1),
      O => h10_carry_i_8_n_0
    );
\h11_inferred__0/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \h11_inferred__0/i__carry_n_0\,
      CO(2) => \h11_inferred__0/i__carry_n_1\,
      CO(1) => \h11_inferred__0/i__carry_n_2\,
      CO(0) => \h11_inferred__0/i__carry_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry_i_1__2_n_0\,
      DI(2) => \i__carry_i_2__2_n_0\,
      DI(1) => \i__carry_i_3__2_n_0\,
      DI(0) => \i__carry_i_4__2_n_0\,
      O(3 downto 0) => \NLW_h11_inferred__0/i__carry_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry_i_5_n_0\,
      S(2) => \i__carry_i_6_n_0\,
      S(1) => \i__carry_i_7_n_0\,
      S(0) => \i__carry_i_8_n_0\
    );
\h11_inferred__0/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \h11_inferred__0/i__carry_n_0\,
      CO(3) => \h11_inferred__0/i__carry__0_n_0\,
      CO(2) => \h11_inferred__0/i__carry__0_n_1\,
      CO(1) => \h11_inferred__0/i__carry__0_n_2\,
      CO(0) => \h11_inferred__0/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry__0_i_1__2_n_0\,
      DI(2) => \i__carry__0_i_2__2_n_0\,
      DI(1) => \i__carry__0_i_3__2_n_0\,
      DI(0) => \i__carry__0_i_4__2_n_0\,
      O(3 downto 0) => \NLW_h11_inferred__0/i__carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__0_i_5_n_3\,
      S(2) => \i__carry__0_i_6_n_0\,
      S(1) => \i__carry__0_i_7_n_0\,
      S(0) => \i__carry__0_i_8_n_0\
    );
\h11_inferred__0/i__carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \h11_inferred__0/i__carry__0_n_0\,
      CO(3) => \h11_inferred__0/i__carry__1_n_0\,
      CO(2) => \h11_inferred__0/i__carry__1_n_1\,
      CO(1) => \h11_inferred__0/i__carry__1_n_2\,
      CO(0) => \h11_inferred__0/i__carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry__1_i_1__0_n_0\,
      DI(2) => \i__carry__1_i_2__2_n_0\,
      DI(1) => \i__carry__1_i_3__2_n_0\,
      DI(0) => \i__carry__1_i_4__2_n_0\,
      O(3 downto 0) => \NLW_h11_inferred__0/i__carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__0_i_5_n_3\,
      S(2) => \i__carry__0_i_5_n_3\,
      S(1) => \i__carry__0_i_5_n_3\,
      S(0) => \i__carry__0_i_5_n_3\
    );
\h11_inferred__0/i__carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \h11_inferred__0/i__carry__1_n_0\,
      CO(3) => \h11_inferred__0/i__carry__2_n_0\,
      CO(2) => \h11_inferred__0/i__carry__2_n_1\,
      CO(1) => \h11_inferred__0/i__carry__2_n_2\,
      CO(0) => \h11_inferred__0/i__carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry__2_i_1__0_n_0\,
      DI(2) => \i__carry__2_i_2__0_n_0\,
      DI(1) => \i__carry__2_i_3_n_0\,
      DI(0) => \i__carry__2_i_4__0_n_0\,
      O(3 downto 0) => \NLW_h11_inferred__0/i__carry__2_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__0_i_5_n_3\,
      S(2) => \i__carry__0_i_5_n_3\,
      S(1) => \i__carry__0_i_5_n_3\,
      S(0) => \i__carry__0_i_5_n_3\
    );
\h11_inferred__0/i__carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \h11_inferred__0/i__carry__2_n_0\,
      CO(3) => \h11_inferred__0/i__carry__3_n_0\,
      CO(2) => \h11_inferred__0/i__carry__3_n_1\,
      CO(1) => \h11_inferred__0/i__carry__3_n_2\,
      CO(0) => \h11_inferred__0/i__carry__3_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry__3_i_1_n_0\,
      DI(2) => \i__carry__3_i_2_n_0\,
      DI(1) => \i__carry__3_i_3_n_0\,
      DI(0) => \i__carry__3_i_4_n_0\,
      O(3 downto 0) => \NLW_h11_inferred__0/i__carry__3_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__0_i_5_n_3\,
      S(2) => \i__carry__0_i_5_n_3\,
      S(1) => \i__carry__0_i_5_n_3\,
      S(0) => \i__carry__0_i_5_n_3\
    );
\h11_inferred__0/i__carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \h11_inferred__0/i__carry__3_n_0\,
      CO(3) => \h11_inferred__0/i__carry__4_n_0\,
      CO(2) => \h11_inferred__0/i__carry__4_n_1\,
      CO(1) => \h11_inferred__0/i__carry__4_n_2\,
      CO(0) => \h11_inferred__0/i__carry__4_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \i__carry__4_i_1_n_0\,
      DI(1) => \i__carry__4_i_2_n_0\,
      DI(0) => \i__carry__4_i_3_n_0\,
      O(3 downto 0) => \NLW_h11_inferred__0/i__carry__4_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__0_i_5_n_3\,
      S(2) => \i__carry__0_i_5_n_3\,
      S(1) => \i__carry__0_i_5_n_3\,
      S(0) => \i__carry__0_i_5_n_3\
    );
\h12_inferred__0/i___0_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \h12_inferred__0/i___0_carry_n_0\,
      CO(2) => \h12_inferred__0/i___0_carry_n_1\,
      CO(1) => \h12_inferred__0/i___0_carry_n_2\,
      CO(0) => \h12_inferred__0/i___0_carry_n_3\,
      CYINIT => \i___0_carry_i_1_n_0\,
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => h11(4 downto 2),
      O(0) => \h12_inferred__0/i___0_carry_n_7\,
      S(3) => \i___0_carry_i_2_n_0\,
      S(2) => \i___0_carry_i_3_n_0\,
      S(1) => \i___0_carry_i_4_n_0\,
      S(0) => \i___0_carry_i_5_n_0\
    );
\h12_inferred__0/i___0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \h12_inferred__0/i___0_carry_n_0\,
      CO(3) => \h12_inferred__0/i___0_carry__0_n_0\,
      CO(2) => \h12_inferred__0/i___0_carry__0_n_1\,
      CO(1) => \h12_inferred__0/i___0_carry__0_n_2\,
      CO(0) => \h12_inferred__0/i___0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => h11(8 downto 5),
      S(3) => \i___0_carry__0_i_1_n_0\,
      S(2) => \i___0_carry__0_i_2_n_0\,
      S(1) => \i___0_carry__0_i_3_n_0\,
      S(0) => \i___0_carry__0_i_4_n_0\
    );
\h12_inferred__0/i___0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \h12_inferred__0/i___0_carry__0_n_0\,
      CO(3) => \h12_inferred__0/i___0_carry__1_n_0\,
      CO(2) => \h12_inferred__0/i___0_carry__1_n_1\,
      CO(1) => \h12_inferred__0/i___0_carry__1_n_2\,
      CO(0) => \h12_inferred__0/i___0_carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \i___0_carry__1_i_1_n_0\,
      DI(2 downto 0) => B"000",
      O(3 downto 0) => h11(12 downto 9),
      S(3) => A(12),
      S(2) => \i___0_carry__1_i_2_n_0\,
      S(1) => \i___0_carry__1_i_3_n_0\,
      S(0) => \i___0_carry__1_i_4_n_0\
    );
\h12_inferred__0/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \h12_inferred__0/i__carry_n_0\,
      CO(2) => \h12_inferred__0/i__carry_n_1\,
      CO(1) => \h12_inferred__0/i__carry_n_2\,
      CO(0) => \h12_inferred__0/i__carry_n_3\,
      CYINIT => \i___0_carry_i_1_n_0\,
      DI(3 downto 0) => B"0000",
      O(3) => \h12_inferred__0/i__carry_n_4\,
      O(2) => \h12_inferred__0/i__carry_n_5\,
      O(1) => \h12_inferred__0/i__carry_n_6\,
      O(0) => \NLW_h12_inferred__0/i__carry_O_UNCONNECTED\(0),
      S(3) => \i__carry_i_1_n_0\,
      S(2) => \i__carry_i_2_n_0\,
      S(1) => \i__carry_i_3_n_0\,
      S(0) => \i__carry_i_4_n_0\
    );
\h12_inferred__0/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \h12_inferred__0/i__carry_n_0\,
      CO(3) => \h12_inferred__0/i__carry__0_n_0\,
      CO(2) => \h12_inferred__0/i__carry__0_n_1\,
      CO(1) => \h12_inferred__0/i__carry__0_n_2\,
      CO(0) => \h12_inferred__0/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \h12_inferred__0/i__carry__0_n_4\,
      O(2) => \h12_inferred__0/i__carry__0_n_5\,
      O(1) => \h12_inferred__0/i__carry__0_n_6\,
      O(0) => \h12_inferred__0/i__carry__0_n_7\,
      S(3) => \i__carry__0_i_1_n_0\,
      S(2) => \i__carry__0_i_2_n_0\,
      S(1) => \i__carry__0_i_3_n_0\,
      S(0) => \i__carry__0_i_4_n_0\
    );
\h12_inferred__0/i__carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \h12_inferred__0/i__carry__0_n_0\,
      CO(3) => \h12_inferred__0/i__carry__1_n_0\,
      CO(2) => \h12_inferred__0/i__carry__1_n_1\,
      CO(1) => \h12_inferred__0/i__carry__1_n_2\,
      CO(0) => \h12_inferred__0/i__carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry__1_i_1_n_0\,
      DI(2 downto 0) => B"000",
      O(3) => \h12_inferred__0/i__carry__1_n_4\,
      O(2) => \h12_inferred__0/i__carry__1_n_5\,
      O(1) => \h12_inferred__0/i__carry__1_n_6\,
      O(0) => \h12_inferred__0/i__carry__1_n_7\,
      S(3) => A(12),
      S(2) => \i__carry__1_i_2_n_0\,
      S(1) => \i__carry__1_i_3_n_0\,
      S(0) => \i__carry__1_i_4_n_0\
    );
h1_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000020"
    )
        port map (
      I0 => aresetn,
      I1 => \h11_inferred__0/i__carry__4_n_0\,
      I2 => \_inferred__1/i__carry__2_n_2\,
      I3 => \h10_carry__0_n_1\,
      I4 => \_inferred__4/i__carry__2_n_1\,
      O => h1_i_1_n_0
    );
h1_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => h1_i_1_n_0,
      Q => H1,
      R => '0'
    );
h2_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"02"
    )
        port map (
      I0 => aresetn,
      I1 => \h11_inferred__0/i__carry__4_n_0\,
      I2 => \_inferred__1/i__carry__2_n_2\,
      O => h2_i_1_n_0
    );
h2_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => h2_i_1_n_0,
      Q => H2,
      R => '0'
    );
\i___0_carry__0_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => A(8),
      O => \i___0_carry__0_i_1_n_0\
    );
\i___0_carry__0_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => A(7),
      O => \i___0_carry__0_i_2_n_0\
    );
\i___0_carry__0_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => A(6),
      O => \i___0_carry__0_i_3_n_0\
    );
\i___0_carry__0_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => A(5),
      O => \i___0_carry__0_i_4_n_0\
    );
\i___0_carry__1_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => A(12),
      O => \i___0_carry__1_i_1_n_0\
    );
\i___0_carry__1_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => A(11),
      O => \i___0_carry__1_i_2_n_0\
    );
\i___0_carry__1_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => A(10),
      O => \i___0_carry__1_i_3_n_0\
    );
\i___0_carry__1_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => A(9),
      O => \i___0_carry__1_i_4_n_0\
    );
\i___0_carry_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => A(0),
      O => \i___0_carry_i_1_n_0\
    );
\i___0_carry_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => A(4),
      O => \i___0_carry_i_2_n_0\
    );
\i___0_carry_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => A(3),
      O => \i___0_carry_i_3_n_0\
    );
\i___0_carry_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => A(2),
      O => \i___0_carry_i_4_n_0\
    );
\i___0_carry_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => A(1),
      O => \i___0_carry_i_5_n_0\
    );
\i__carry__0_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => A(8),
      O => \i__carry__0_i_1_n_0\
    );
\i__carry__0_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => phase(7),
      I1 => A(7),
      O => \i__carry__0_i_1__0_n_0\
    );
\i__carry__0_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => phase(7),
      I1 => A(7),
      O => \i__carry__0_i_1__1_n_0\
    );
\i__carry__0_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \i__carry__0_i_5_n_3\,
      O => \i__carry__0_i_1__2_n_0\
    );
\i__carry__0_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => A(7),
      O => \i__carry__0_i_2_n_0\
    );
\i__carry__0_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => phase(6),
      I1 => A(6),
      O => \i__carry__0_i_2__0_n_0\
    );
\i__carry__0_i_2__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => phase(6),
      I1 => A(6),
      O => \i__carry__0_i_2__1_n_0\
    );
\i__carry__0_i_2__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"022F"
    )
        port map (
      I0 => \h12_inferred__0/i__carry__1_n_4\,
      I1 => phase(12),
      I2 => \i__carry__0_i_5_n_3\,
      I3 => phase(13),
      O => \i__carry__0_i_2__2_n_0\
    );
\i__carry__0_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => A(6),
      O => \i__carry__0_i_3_n_0\
    );
\i__carry__0_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => phase(5),
      I1 => A(5),
      O => \i__carry__0_i_3__0_n_0\
    );
\i__carry__0_i_3__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => phase(5),
      I1 => A(5),
      O => \i__carry__0_i_3__1_n_0\
    );
\i__carry__0_i_3__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \h12_inferred__0/i__carry__1_n_6\,
      I1 => phase(10),
      I2 => phase(11),
      I3 => \h12_inferred__0/i__carry__1_n_5\,
      O => \i__carry__0_i_3__2_n_0\
    );
\i__carry__0_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => A(5),
      O => \i__carry__0_i_4_n_0\
    );
\i__carry__0_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => phase(4),
      I1 => A(4),
      O => \i__carry__0_i_4__0_n_0\
    );
\i__carry__0_i_4__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => phase(4),
      I1 => A(4),
      O => \i__carry__0_i_4__1_n_0\
    );
\i__carry__0_i_4__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \h12_inferred__0/i__carry__0_n_4\,
      I1 => phase(8),
      I2 => phase(9),
      I3 => \h12_inferred__0/i__carry__1_n_7\,
      O => \i__carry__0_i_4__2_n_0\
    );
\i__carry__0_i_5\: unisim.vcomponents.CARRY4
     port map (
      CI => \h12_inferred__0/i__carry__1_n_0\,
      CO(3 downto 1) => \NLW_i__carry__0_i_5_CO_UNCONNECTED\(3 downto 1),
      CO(0) => \i__carry__0_i_5_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_i__carry__0_i_5_O_UNCONNECTED\(3 downto 0),
      S(3 downto 0) => B"0001"
    );
\i__carry__0_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0990"
    )
        port map (
      I0 => \h12_inferred__0/i__carry__1_n_4\,
      I1 => phase(12),
      I2 => \i__carry__0_i_5_n_3\,
      I3 => phase(13),
      O => \i__carry__0_i_6_n_0\
    );
\i__carry__0_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \h12_inferred__0/i__carry__1_n_6\,
      I1 => phase(10),
      I2 => \h12_inferred__0/i__carry__1_n_5\,
      I3 => phase(11),
      O => \i__carry__0_i_7_n_0\
    );
\i__carry__0_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \h12_inferred__0/i__carry__0_n_4\,
      I1 => phase(8),
      I2 => \h12_inferred__0/i__carry__1_n_7\,
      I3 => phase(9),
      O => \i__carry__0_i_8_n_0\
    );
\i__carry__1_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => A(12),
      O => \i__carry__1_i_1_n_0\
    );
\i__carry__1_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \i__carry__0_i_5_n_3\,
      O => \i__carry__1_i_1__0_n_0\
    );
\i__carry__1_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => phase(11),
      I1 => h12(11),
      O => \i__carry__1_i_1__1_n_0\
    );
\i__carry__1_i_1__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => phase(11),
      I1 => A(11),
      O => \i__carry__1_i_1__2_n_0\
    );
\i__carry__1_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => A(11),
      O => \i__carry__1_i_2_n_0\
    );
\i__carry__1_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => phase(10),
      I1 => A(10),
      O => \i__carry__1_i_2__0_n_0\
    );
\i__carry__1_i_2__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => phase(10),
      I1 => A(10),
      O => \i__carry__1_i_2__1_n_0\
    );
\i__carry__1_i_2__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \i__carry__0_i_5_n_3\,
      O => \i__carry__1_i_2__2_n_0\
    );
\i__carry__1_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => A(10),
      O => \i__carry__1_i_3_n_0\
    );
\i__carry__1_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => phase(9),
      I1 => A(9),
      O => \i__carry__1_i_3__0_n_0\
    );
\i__carry__1_i_3__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => phase(9),
      I1 => A(9),
      O => \i__carry__1_i_3__1_n_0\
    );
\i__carry__1_i_3__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \i__carry__0_i_5_n_3\,
      O => \i__carry__1_i_3__2_n_0\
    );
\i__carry__1_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => A(9),
      O => \i__carry__1_i_4_n_0\
    );
\i__carry__1_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => phase(8),
      I1 => A(8),
      O => \i__carry__1_i_4__0_n_0\
    );
\i__carry__1_i_4__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => phase(8),
      I1 => A(8),
      O => \i__carry__1_i_4__1_n_0\
    );
\i__carry__1_i_4__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \i__carry__0_i_5_n_3\,
      O => \i__carry__1_i_4__2_n_0\
    );
\i__carry__1_i_5\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \NLW_i__carry__1_i_5_CO_UNCONNECTED\(3),
      CO(2) => h12(13),
      CO(1) => \NLW_i__carry__1_i_5_CO_UNCONNECTED\(1),
      CO(0) => \i__carry__1_i_5_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => A(12),
      DI(0) => '0',
      O(3 downto 2) => \NLW_i__carry__1_i_5_O_UNCONNECTED\(3 downto 2),
      O(1 downto 0) => h12(12 downto 11),
      S(3 downto 2) => B"01",
      S(1) => \i__carry__1_i_6_n_0\,
      S(0) => A(11)
    );
\i__carry__1_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => A(12),
      O => \i__carry__1_i_6_n_0\
    );
\i__carry__2_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \i__carry__2_i_4_n_1\,
      O => \i__carry__2_i_1_n_0\
    );
\i__carry__2_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \i__carry__0_i_5_n_3\,
      O => \i__carry__2_i_1__0_n_0\
    );
\i__carry__2_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => phase(13),
      I1 => h12(13),
      O => \i__carry__2_i_1__1_n_0\
    );
\i__carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => phase(13),
      I1 => \i__carry__2_i_4_n_1\,
      O => \i__carry__2_i_2_n_0\
    );
\i__carry__2_i_2__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \i__carry__0_i_5_n_3\,
      O => \i__carry__2_i_2__0_n_0\
    );
\i__carry__2_i_2__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => phase(12),
      I1 => h12(12),
      O => \i__carry__2_i_2__1_n_0\
    );
\i__carry__2_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \i__carry__0_i_5_n_3\,
      O => \i__carry__2_i_3_n_0\
    );
\i__carry__2_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => phase(12),
      I1 => \i__carry__2_i_4_n_6\,
      O => \i__carry__2_i_3__0_n_0\
    );
\i__carry__2_i_4\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \NLW_i__carry__2_i_4_CO_UNCONNECTED\(3),
      CO(2) => \i__carry__2_i_4_n_1\,
      CO(1) => \NLW_i__carry__2_i_4_CO_UNCONNECTED\(1),
      CO(0) => \i__carry__2_i_4_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => A(12),
      DI(0) => '0',
      O(3 downto 2) => \NLW_i__carry__2_i_4_O_UNCONNECTED\(3 downto 2),
      O(1) => \i__carry__2_i_4_n_6\,
      O(0) => \NLW_i__carry__2_i_4_O_UNCONNECTED\(0),
      S(3 downto 2) => B"01",
      S(1) => \i__carry__2_i_5_n_0\,
      S(0) => A(11)
    );
\i__carry__2_i_4__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \i__carry__0_i_5_n_3\,
      O => \i__carry__2_i_4__0_n_0\
    );
\i__carry__2_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => A(12),
      O => \i__carry__2_i_5_n_0\
    );
\i__carry__3_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \i__carry__0_i_5_n_3\,
      O => \i__carry__3_i_1_n_0\
    );
\i__carry__3_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \i__carry__0_i_5_n_3\,
      O => \i__carry__3_i_2_n_0\
    );
\i__carry__3_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \i__carry__0_i_5_n_3\,
      O => \i__carry__3_i_3_n_0\
    );
\i__carry__3_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \i__carry__0_i_5_n_3\,
      O => \i__carry__3_i_4_n_0\
    );
\i__carry__4_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \i__carry__0_i_5_n_3\,
      O => \i__carry__4_i_1_n_0\
    );
\i__carry__4_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \i__carry__0_i_5_n_3\,
      O => \i__carry__4_i_2_n_0\
    );
\i__carry__4_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \i__carry__0_i_5_n_3\,
      O => \i__carry__4_i_3_n_0\
    );
\i__carry_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => A(4),
      O => \i__carry_i_1_n_0\
    );
\i__carry_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => phase(3),
      I1 => A(3),
      O => \i__carry_i_1__0_n_0\
    );
\i__carry_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => phase(3),
      I1 => A(3),
      O => \i__carry_i_1__1_n_0\
    );
\i__carry_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \h12_inferred__0/i__carry__0_n_6\,
      I1 => phase(6),
      I2 => phase(7),
      I3 => \h12_inferred__0/i__carry__0_n_5\,
      O => \i__carry_i_1__2_n_0\
    );
\i__carry_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => A(3),
      O => \i__carry_i_2_n_0\
    );
\i__carry_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => phase(2),
      I1 => A(2),
      O => \i__carry_i_2__0_n_0\
    );
\i__carry_i_2__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => phase(2),
      I1 => A(2),
      O => \i__carry_i_2__1_n_0\
    );
\i__carry_i_2__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \h12_inferred__0/i__carry_n_4\,
      I1 => phase(4),
      I2 => phase(5),
      I3 => \h12_inferred__0/i__carry__0_n_7\,
      O => \i__carry_i_2__2_n_0\
    );
\i__carry_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => A(2),
      O => \i__carry_i_3_n_0\
    );
\i__carry_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => phase(1),
      I1 => A(1),
      O => \i__carry_i_3__0_n_0\
    );
\i__carry_i_3__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => phase(1),
      I1 => A(1),
      O => \i__carry_i_3__1_n_0\
    );
\i__carry_i_3__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \h12_inferred__0/i__carry_n_6\,
      I1 => phase(2),
      I2 => phase(3),
      I3 => \h12_inferred__0/i__carry_n_5\,
      O => \i__carry_i_3__2_n_0\
    );
\i__carry_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => A(1),
      O => \i__carry_i_4_n_0\
    );
\i__carry_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => phase(0),
      I1 => A(0),
      O => \i__carry_i_4__0_n_0\
    );
\i__carry_i_4__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => phase(0),
      I1 => A(0),
      O => \i__carry_i_4__1_n_0\
    );
\i__carry_i_4__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => A(0),
      I1 => phase(0),
      I2 => phase(1),
      I3 => \h12_inferred__0/i___0_carry_n_7\,
      O => \i__carry_i_4__2_n_0\
    );
\i__carry_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \h12_inferred__0/i__carry__0_n_6\,
      I1 => phase(6),
      I2 => \h12_inferred__0/i__carry__0_n_5\,
      I3 => phase(7),
      O => \i__carry_i_5_n_0\
    );
\i__carry_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \h12_inferred__0/i__carry_n_4\,
      I1 => phase(4),
      I2 => \h12_inferred__0/i__carry__0_n_7\,
      I3 => phase(5),
      O => \i__carry_i_6_n_0\
    );
\i__carry_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \h12_inferred__0/i__carry_n_6\,
      I1 => phase(2),
      I2 => \h12_inferred__0/i__carry_n_5\,
      I3 => phase(3),
      O => \i__carry_i_7_n_0\
    );
\i__carry_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => A(0),
      I1 => phase(0),
      I2 => \h12_inferred__0/i___0_carry_n_7\,
      I3 => phase(1),
      O => \i__carry_i_8_n_0\
    );
\phase[13]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => aresetn,
      O => p_0_in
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
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity hbridgewaveform_inst_0_hbridge_signalgen_0_upgraded_ipi_0 is
  port (
    s_axis_tdata_phase : in STD_LOGIC_VECTOR ( 47 downto 0 );
    s_axis_tvalid_phase : in STD_LOGIC;
    cfg_data : in STD_LOGIC_VECTOR ( 13 downto 0 );
    clk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    H1 : out STD_LOGIC;
    H2 : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of hbridgewaveform_inst_0_hbridge_signalgen_0_upgraded_ipi_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of hbridgewaveform_inst_0_hbridge_signalgen_0_upgraded_ipi_0 : entity is "hbridgewaveform_inst_0_hbridge_signalgen_0_upgraded_ipi_0,hbridge_signalgen,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of hbridgewaveform_inst_0_hbridge_signalgen_0_upgraded_ipi_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of hbridgewaveform_inst_0_hbridge_signalgen_0_upgraded_ipi_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of hbridgewaveform_inst_0_hbridge_signalgen_0_upgraded_ipi_0 : entity is "hbridge_signalgen,Vivado 2021.2";
end hbridgewaveform_inst_0_hbridge_signalgen_0_upgraded_ipi_0;

architecture STRUCTURE of hbridgewaveform_inst_0_hbridge_signalgen_0_upgraded_ipi_0 is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of aresetn : signal is "xilinx.com:signal:reset:1.0 aresetn RST";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aresetn : signal is "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF s_axis_phase, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axis_tvalid_phase : signal is "xilinx.com:interface:axis:1.0 s_axis_phase TVALID";
  attribute X_INTERFACE_PARAMETER of s_axis_tvalid_phase : signal is "XIL_INTERFACENAME s_axis_phase, TDATA_NUM_BYTES 6, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 0, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 125000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {TDATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 48} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} array_type {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value chan} size {attribs {resolve_type generated dependency chan_size format long minimum {} maximum {}} value 1} stride {attribs {resolve_type generated dependency chan_stride format long minimum {} maximum {}} value 48} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 48} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} struct {field_phase_out {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value phase_out} enabled {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency phase_width format long minimum {} maximum {}} value 48} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type generated dependency phase_fractwidth format long minimum {} maximum {}} value 48} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}}}}}}}} TDATA_WIDTH 48 TUSER {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type automatic dependency {} format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} struct {field_chanid {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value chanid} enabled {attribs {resolve_type generated dependency chanid_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency chanid_width format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} integer {signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}} field_user {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value user} enabled {attribs {resolve_type generated dependency user_enabled format bool minimum {} maximum {}} value false} datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type generated dependency user_width format long minimum {} maximum {}} value 0} bitoffset {attribs {resolve_type generated dependency user_offset format long minimum {} maximum {}} value 0}}}}}} TUSER_WIDTH 0}, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axis_tdata_phase : signal is "xilinx.com:interface:axis:1.0 s_axis_phase TDATA";
begin
inst: entity work.hbridgewaveform_inst_0_hbridge_signalgen_0_upgraded_ipi_0_hbridge_signalgen
     port map (
      H1 => H1,
      H2 => H2,
      aresetn => aresetn,
      cfg_data(12 downto 0) => cfg_data(13 downto 1),
      clk => clk,
      s_axis_tdata_phase(13 downto 0) => s_axis_tdata_phase(47 downto 34)
    );
end STRUCTURE;
