-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:33:45 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_signal_composer_0_0/system_signal_composer_0_0_sim_netlist.vhdl
-- Design      : system_signal_composer_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_signal_composer_0_0_signal_composer is
  port (
    signal_valid : out STD_LOGIC;
    signal_out : out STD_LOGIC_VECTOR ( 18 downto 0 );
    seq : in STD_LOGIC_VECTOR ( 15 downto 0 );
    offset : in STD_LOGIC_VECTOR ( 15 downto 0 );
    wave2 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    wave3 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    wave0 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    wave1 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    clk : in STD_LOGIC;
    disable_dac : in STD_LOGIC;
    valid2 : in STD_LOGIC;
    valid3 : in STD_LOGIC;
    valid0 : in STD_LOGIC;
    valid1 : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of system_signal_composer_0_0_signal_composer : entity is "signal_composer";
end system_signal_composer_0_0_signal_composer;

architecture STRUCTURE of system_signal_composer_0_0_signal_composer is
  signal p_0_in : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal signal_temp0 : STD_LOGIC_VECTOR ( 16 downto 0 );
  signal \signal_temp0[11]_i_2_n_0\ : STD_LOGIC;
  signal \signal_temp0[11]_i_3_n_0\ : STD_LOGIC;
  signal \signal_temp0[11]_i_4_n_0\ : STD_LOGIC;
  signal \signal_temp0[11]_i_5_n_0\ : STD_LOGIC;
  signal \signal_temp0[15]_i_2_n_0\ : STD_LOGIC;
  signal \signal_temp0[15]_i_3_n_0\ : STD_LOGIC;
  signal \signal_temp0[15]_i_4_n_0\ : STD_LOGIC;
  signal \signal_temp0[15]_i_5_n_0\ : STD_LOGIC;
  signal \signal_temp0[15]_i_6_n_0\ : STD_LOGIC;
  signal \signal_temp0[3]_i_2_n_0\ : STD_LOGIC;
  signal \signal_temp0[3]_i_3_n_0\ : STD_LOGIC;
  signal \signal_temp0[3]_i_4_n_0\ : STD_LOGIC;
  signal \signal_temp0[3]_i_5_n_0\ : STD_LOGIC;
  signal \signal_temp0[7]_i_2_n_0\ : STD_LOGIC;
  signal \signal_temp0[7]_i_3_n_0\ : STD_LOGIC;
  signal \signal_temp0[7]_i_4_n_0\ : STD_LOGIC;
  signal \signal_temp0[7]_i_5_n_0\ : STD_LOGIC;
  signal \signal_temp0_reg[11]_i_1_n_0\ : STD_LOGIC;
  signal \signal_temp0_reg[11]_i_1_n_1\ : STD_LOGIC;
  signal \signal_temp0_reg[11]_i_1_n_2\ : STD_LOGIC;
  signal \signal_temp0_reg[11]_i_1_n_3\ : STD_LOGIC;
  signal \signal_temp0_reg[11]_i_1_n_4\ : STD_LOGIC;
  signal \signal_temp0_reg[11]_i_1_n_5\ : STD_LOGIC;
  signal \signal_temp0_reg[11]_i_1_n_6\ : STD_LOGIC;
  signal \signal_temp0_reg[11]_i_1_n_7\ : STD_LOGIC;
  signal \signal_temp0_reg[15]_i_1_n_0\ : STD_LOGIC;
  signal \signal_temp0_reg[15]_i_1_n_1\ : STD_LOGIC;
  signal \signal_temp0_reg[15]_i_1_n_2\ : STD_LOGIC;
  signal \signal_temp0_reg[15]_i_1_n_3\ : STD_LOGIC;
  signal \signal_temp0_reg[15]_i_1_n_4\ : STD_LOGIC;
  signal \signal_temp0_reg[15]_i_1_n_5\ : STD_LOGIC;
  signal \signal_temp0_reg[15]_i_1_n_6\ : STD_LOGIC;
  signal \signal_temp0_reg[15]_i_1_n_7\ : STD_LOGIC;
  signal \signal_temp0_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \signal_temp0_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \signal_temp0_reg[3]_i_1_n_1\ : STD_LOGIC;
  signal \signal_temp0_reg[3]_i_1_n_2\ : STD_LOGIC;
  signal \signal_temp0_reg[3]_i_1_n_3\ : STD_LOGIC;
  signal \signal_temp0_reg[3]_i_1_n_4\ : STD_LOGIC;
  signal \signal_temp0_reg[3]_i_1_n_5\ : STD_LOGIC;
  signal \signal_temp0_reg[3]_i_1_n_6\ : STD_LOGIC;
  signal \signal_temp0_reg[3]_i_1_n_7\ : STD_LOGIC;
  signal \signal_temp0_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \signal_temp0_reg[7]_i_1_n_1\ : STD_LOGIC;
  signal \signal_temp0_reg[7]_i_1_n_2\ : STD_LOGIC;
  signal \signal_temp0_reg[7]_i_1_n_3\ : STD_LOGIC;
  signal \signal_temp0_reg[7]_i_1_n_4\ : STD_LOGIC;
  signal \signal_temp0_reg[7]_i_1_n_5\ : STD_LOGIC;
  signal \signal_temp0_reg[7]_i_1_n_6\ : STD_LOGIC;
  signal \signal_temp0_reg[7]_i_1_n_7\ : STD_LOGIC;
  signal signal_temp1 : STD_LOGIC_VECTOR ( 16 downto 0 );
  signal \signal_temp1[11]_i_2_n_0\ : STD_LOGIC;
  signal \signal_temp1[11]_i_3_n_0\ : STD_LOGIC;
  signal \signal_temp1[11]_i_4_n_0\ : STD_LOGIC;
  signal \signal_temp1[11]_i_5_n_0\ : STD_LOGIC;
  signal \signal_temp1[15]_i_2_n_0\ : STD_LOGIC;
  signal \signal_temp1[15]_i_3_n_0\ : STD_LOGIC;
  signal \signal_temp1[15]_i_4_n_0\ : STD_LOGIC;
  signal \signal_temp1[15]_i_5_n_0\ : STD_LOGIC;
  signal \signal_temp1[15]_i_6_n_0\ : STD_LOGIC;
  signal \signal_temp1[3]_i_2_n_0\ : STD_LOGIC;
  signal \signal_temp1[3]_i_3_n_0\ : STD_LOGIC;
  signal \signal_temp1[3]_i_4_n_0\ : STD_LOGIC;
  signal \signal_temp1[3]_i_5_n_0\ : STD_LOGIC;
  signal \signal_temp1[7]_i_2_n_0\ : STD_LOGIC;
  signal \signal_temp1[7]_i_3_n_0\ : STD_LOGIC;
  signal \signal_temp1[7]_i_4_n_0\ : STD_LOGIC;
  signal \signal_temp1[7]_i_5_n_0\ : STD_LOGIC;
  signal \signal_temp1_reg[11]_i_1_n_0\ : STD_LOGIC;
  signal \signal_temp1_reg[11]_i_1_n_1\ : STD_LOGIC;
  signal \signal_temp1_reg[11]_i_1_n_2\ : STD_LOGIC;
  signal \signal_temp1_reg[11]_i_1_n_3\ : STD_LOGIC;
  signal \signal_temp1_reg[11]_i_1_n_4\ : STD_LOGIC;
  signal \signal_temp1_reg[11]_i_1_n_5\ : STD_LOGIC;
  signal \signal_temp1_reg[11]_i_1_n_6\ : STD_LOGIC;
  signal \signal_temp1_reg[11]_i_1_n_7\ : STD_LOGIC;
  signal \signal_temp1_reg[15]_i_1_n_0\ : STD_LOGIC;
  signal \signal_temp1_reg[15]_i_1_n_1\ : STD_LOGIC;
  signal \signal_temp1_reg[15]_i_1_n_2\ : STD_LOGIC;
  signal \signal_temp1_reg[15]_i_1_n_3\ : STD_LOGIC;
  signal \signal_temp1_reg[15]_i_1_n_4\ : STD_LOGIC;
  signal \signal_temp1_reg[15]_i_1_n_5\ : STD_LOGIC;
  signal \signal_temp1_reg[15]_i_1_n_6\ : STD_LOGIC;
  signal \signal_temp1_reg[15]_i_1_n_7\ : STD_LOGIC;
  signal \signal_temp1_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \signal_temp1_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \signal_temp1_reg[3]_i_1_n_1\ : STD_LOGIC;
  signal \signal_temp1_reg[3]_i_1_n_2\ : STD_LOGIC;
  signal \signal_temp1_reg[3]_i_1_n_3\ : STD_LOGIC;
  signal \signal_temp1_reg[3]_i_1_n_4\ : STD_LOGIC;
  signal \signal_temp1_reg[3]_i_1_n_5\ : STD_LOGIC;
  signal \signal_temp1_reg[3]_i_1_n_6\ : STD_LOGIC;
  signal \signal_temp1_reg[3]_i_1_n_7\ : STD_LOGIC;
  signal \signal_temp1_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \signal_temp1_reg[7]_i_1_n_1\ : STD_LOGIC;
  signal \signal_temp1_reg[7]_i_1_n_2\ : STD_LOGIC;
  signal \signal_temp1_reg[7]_i_1_n_3\ : STD_LOGIC;
  signal \signal_temp1_reg[7]_i_1_n_4\ : STD_LOGIC;
  signal \signal_temp1_reg[7]_i_1_n_5\ : STD_LOGIC;
  signal \signal_temp1_reg[7]_i_1_n_6\ : STD_LOGIC;
  signal \signal_temp1_reg[7]_i_1_n_7\ : STD_LOGIC;
  signal signal_temp2 : STD_LOGIC_VECTOR ( 18 downto 0 );
  signal \signal_temp2[11]_i_2_n_0\ : STD_LOGIC;
  signal \signal_temp2[11]_i_3_n_0\ : STD_LOGIC;
  signal \signal_temp2[11]_i_4_n_0\ : STD_LOGIC;
  signal \signal_temp2[11]_i_5_n_0\ : STD_LOGIC;
  signal \signal_temp2[15]_i_2_n_0\ : STD_LOGIC;
  signal \signal_temp2[15]_i_3_n_0\ : STD_LOGIC;
  signal \signal_temp2[15]_i_4_n_0\ : STD_LOGIC;
  signal \signal_temp2[15]_i_5_n_0\ : STD_LOGIC;
  signal \signal_temp2[18]_i_2_n_0\ : STD_LOGIC;
  signal \signal_temp2[18]_i_3_n_0\ : STD_LOGIC;
  signal \signal_temp2[18]_i_4_n_0\ : STD_LOGIC;
  signal \signal_temp2[3]_i_2_n_0\ : STD_LOGIC;
  signal \signal_temp2[3]_i_3_n_0\ : STD_LOGIC;
  signal \signal_temp2[3]_i_4_n_0\ : STD_LOGIC;
  signal \signal_temp2[3]_i_5_n_0\ : STD_LOGIC;
  signal \signal_temp2[7]_i_2_n_0\ : STD_LOGIC;
  signal \signal_temp2[7]_i_3_n_0\ : STD_LOGIC;
  signal \signal_temp2[7]_i_4_n_0\ : STD_LOGIC;
  signal \signal_temp2[7]_i_5_n_0\ : STD_LOGIC;
  signal \signal_temp2_reg[11]_i_1_n_0\ : STD_LOGIC;
  signal \signal_temp2_reg[11]_i_1_n_1\ : STD_LOGIC;
  signal \signal_temp2_reg[11]_i_1_n_2\ : STD_LOGIC;
  signal \signal_temp2_reg[11]_i_1_n_3\ : STD_LOGIC;
  signal \signal_temp2_reg[11]_i_1_n_4\ : STD_LOGIC;
  signal \signal_temp2_reg[11]_i_1_n_5\ : STD_LOGIC;
  signal \signal_temp2_reg[11]_i_1_n_6\ : STD_LOGIC;
  signal \signal_temp2_reg[11]_i_1_n_7\ : STD_LOGIC;
  signal \signal_temp2_reg[15]_i_1_n_0\ : STD_LOGIC;
  signal \signal_temp2_reg[15]_i_1_n_1\ : STD_LOGIC;
  signal \signal_temp2_reg[15]_i_1_n_2\ : STD_LOGIC;
  signal \signal_temp2_reg[15]_i_1_n_3\ : STD_LOGIC;
  signal \signal_temp2_reg[15]_i_1_n_4\ : STD_LOGIC;
  signal \signal_temp2_reg[15]_i_1_n_5\ : STD_LOGIC;
  signal \signal_temp2_reg[15]_i_1_n_6\ : STD_LOGIC;
  signal \signal_temp2_reg[15]_i_1_n_7\ : STD_LOGIC;
  signal \signal_temp2_reg[18]_i_1_n_2\ : STD_LOGIC;
  signal \signal_temp2_reg[18]_i_1_n_3\ : STD_LOGIC;
  signal \signal_temp2_reg[18]_i_1_n_5\ : STD_LOGIC;
  signal \signal_temp2_reg[18]_i_1_n_6\ : STD_LOGIC;
  signal \signal_temp2_reg[18]_i_1_n_7\ : STD_LOGIC;
  signal \signal_temp2_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \signal_temp2_reg[3]_i_1_n_1\ : STD_LOGIC;
  signal \signal_temp2_reg[3]_i_1_n_2\ : STD_LOGIC;
  signal \signal_temp2_reg[3]_i_1_n_3\ : STD_LOGIC;
  signal \signal_temp2_reg[3]_i_1_n_4\ : STD_LOGIC;
  signal \signal_temp2_reg[3]_i_1_n_5\ : STD_LOGIC;
  signal \signal_temp2_reg[3]_i_1_n_6\ : STD_LOGIC;
  signal \signal_temp2_reg[3]_i_1_n_7\ : STD_LOGIC;
  signal \signal_temp2_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \signal_temp2_reg[7]_i_1_n_1\ : STD_LOGIC;
  signal \signal_temp2_reg[7]_i_1_n_2\ : STD_LOGIC;
  signal \signal_temp2_reg[7]_i_1_n_3\ : STD_LOGIC;
  signal \signal_temp2_reg[7]_i_1_n_4\ : STD_LOGIC;
  signal \signal_temp2_reg[7]_i_1_n_5\ : STD_LOGIC;
  signal \signal_temp2_reg[7]_i_1_n_6\ : STD_LOGIC;
  signal \signal_temp2_reg[7]_i_1_n_7\ : STD_LOGIC;
  signal signal_temp3 : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \signal_temp3[11]_i_2_n_0\ : STD_LOGIC;
  signal \signal_temp3[11]_i_3_n_0\ : STD_LOGIC;
  signal \signal_temp3[11]_i_4_n_0\ : STD_LOGIC;
  signal \signal_temp3[11]_i_5_n_0\ : STD_LOGIC;
  signal \signal_temp3[15]_i_2_n_0\ : STD_LOGIC;
  signal \signal_temp3[15]_i_3_n_0\ : STD_LOGIC;
  signal \signal_temp3[15]_i_4_n_0\ : STD_LOGIC;
  signal \signal_temp3[15]_i_5_n_0\ : STD_LOGIC;
  signal \signal_temp3[15]_i_6_n_0\ : STD_LOGIC;
  signal \signal_temp3[3]_i_2_n_0\ : STD_LOGIC;
  signal \signal_temp3[3]_i_3_n_0\ : STD_LOGIC;
  signal \signal_temp3[3]_i_4_n_0\ : STD_LOGIC;
  signal \signal_temp3[3]_i_5_n_0\ : STD_LOGIC;
  signal \signal_temp3[7]_i_2_n_0\ : STD_LOGIC;
  signal \signal_temp3[7]_i_3_n_0\ : STD_LOGIC;
  signal \signal_temp3[7]_i_4_n_0\ : STD_LOGIC;
  signal \signal_temp3[7]_i_5_n_0\ : STD_LOGIC;
  signal \signal_temp3_reg[11]_i_1_n_0\ : STD_LOGIC;
  signal \signal_temp3_reg[11]_i_1_n_1\ : STD_LOGIC;
  signal \signal_temp3_reg[11]_i_1_n_2\ : STD_LOGIC;
  signal \signal_temp3_reg[11]_i_1_n_3\ : STD_LOGIC;
  signal \signal_temp3_reg[15]_i_1_n_0\ : STD_LOGIC;
  signal \signal_temp3_reg[15]_i_1_n_1\ : STD_LOGIC;
  signal \signal_temp3_reg[15]_i_1_n_2\ : STD_LOGIC;
  signal \signal_temp3_reg[15]_i_1_n_3\ : STD_LOGIC;
  signal \signal_temp3_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \signal_temp3_reg[3]_i_1_n_1\ : STD_LOGIC;
  signal \signal_temp3_reg[3]_i_1_n_2\ : STD_LOGIC;
  signal \signal_temp3_reg[3]_i_1_n_3\ : STD_LOGIC;
  signal \signal_temp3_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \signal_temp3_reg[7]_i_1_n_1\ : STD_LOGIC;
  signal \signal_temp3_reg[7]_i_1_n_2\ : STD_LOGIC;
  signal \signal_temp3_reg[7]_i_1_n_3\ : STD_LOGIC;
  signal signal_temp4 : STD_LOGIC_VECTOR ( 18 downto 0 );
  signal \signal_temp4[11]_i_2_n_0\ : STD_LOGIC;
  signal \signal_temp4[11]_i_3_n_0\ : STD_LOGIC;
  signal \signal_temp4[11]_i_4_n_0\ : STD_LOGIC;
  signal \signal_temp4[11]_i_5_n_0\ : STD_LOGIC;
  signal \signal_temp4[15]_i_2_n_0\ : STD_LOGIC;
  signal \signal_temp4[15]_i_3_n_0\ : STD_LOGIC;
  signal \signal_temp4[15]_i_4_n_0\ : STD_LOGIC;
  signal \signal_temp4[15]_i_5_n_0\ : STD_LOGIC;
  signal \signal_temp4[18]_i_2_n_0\ : STD_LOGIC;
  signal \signal_temp4[18]_i_3_n_0\ : STD_LOGIC;
  signal \signal_temp4[18]_i_4_n_0\ : STD_LOGIC;
  signal \signal_temp4[3]_i_2_n_0\ : STD_LOGIC;
  signal \signal_temp4[3]_i_3_n_0\ : STD_LOGIC;
  signal \signal_temp4[3]_i_4_n_0\ : STD_LOGIC;
  signal \signal_temp4[3]_i_5_n_0\ : STD_LOGIC;
  signal \signal_temp4[7]_i_2_n_0\ : STD_LOGIC;
  signal \signal_temp4[7]_i_3_n_0\ : STD_LOGIC;
  signal \signal_temp4[7]_i_4_n_0\ : STD_LOGIC;
  signal \signal_temp4[7]_i_5_n_0\ : STD_LOGIC;
  signal \signal_temp4_reg[11]_i_1_n_0\ : STD_LOGIC;
  signal \signal_temp4_reg[11]_i_1_n_1\ : STD_LOGIC;
  signal \signal_temp4_reg[11]_i_1_n_2\ : STD_LOGIC;
  signal \signal_temp4_reg[11]_i_1_n_3\ : STD_LOGIC;
  signal \signal_temp4_reg[11]_i_1_n_4\ : STD_LOGIC;
  signal \signal_temp4_reg[11]_i_1_n_5\ : STD_LOGIC;
  signal \signal_temp4_reg[11]_i_1_n_6\ : STD_LOGIC;
  signal \signal_temp4_reg[11]_i_1_n_7\ : STD_LOGIC;
  signal \signal_temp4_reg[15]_i_1_n_0\ : STD_LOGIC;
  signal \signal_temp4_reg[15]_i_1_n_1\ : STD_LOGIC;
  signal \signal_temp4_reg[15]_i_1_n_2\ : STD_LOGIC;
  signal \signal_temp4_reg[15]_i_1_n_3\ : STD_LOGIC;
  signal \signal_temp4_reg[15]_i_1_n_4\ : STD_LOGIC;
  signal \signal_temp4_reg[15]_i_1_n_5\ : STD_LOGIC;
  signal \signal_temp4_reg[15]_i_1_n_6\ : STD_LOGIC;
  signal \signal_temp4_reg[15]_i_1_n_7\ : STD_LOGIC;
  signal \signal_temp4_reg[18]_i_1_n_2\ : STD_LOGIC;
  signal \signal_temp4_reg[18]_i_1_n_3\ : STD_LOGIC;
  signal \signal_temp4_reg[18]_i_1_n_5\ : STD_LOGIC;
  signal \signal_temp4_reg[18]_i_1_n_6\ : STD_LOGIC;
  signal \signal_temp4_reg[18]_i_1_n_7\ : STD_LOGIC;
  signal \signal_temp4_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \signal_temp4_reg[3]_i_1_n_1\ : STD_LOGIC;
  signal \signal_temp4_reg[3]_i_1_n_2\ : STD_LOGIC;
  signal \signal_temp4_reg[3]_i_1_n_3\ : STD_LOGIC;
  signal \signal_temp4_reg[3]_i_1_n_4\ : STD_LOGIC;
  signal \signal_temp4_reg[3]_i_1_n_5\ : STD_LOGIC;
  signal \signal_temp4_reg[3]_i_1_n_6\ : STD_LOGIC;
  signal \signal_temp4_reg[3]_i_1_n_7\ : STD_LOGIC;
  signal \signal_temp4_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \signal_temp4_reg[7]_i_1_n_1\ : STD_LOGIC;
  signal \signal_temp4_reg[7]_i_1_n_2\ : STD_LOGIC;
  signal \signal_temp4_reg[7]_i_1_n_3\ : STD_LOGIC;
  signal \signal_temp4_reg[7]_i_1_n_4\ : STD_LOGIC;
  signal \signal_temp4_reg[7]_i_1_n_5\ : STD_LOGIC;
  signal \signal_temp4_reg[7]_i_1_n_6\ : STD_LOGIC;
  signal \signal_temp4_reg[7]_i_1_n_7\ : STD_LOGIC;
  signal valid_int0 : STD_LOGIC;
  signal valid_temp0 : STD_LOGIC;
  signal valid_temp00 : STD_LOGIC;
  signal valid_temp1 : STD_LOGIC;
  signal valid_temp10 : STD_LOGIC;
  signal \NLW_signal_temp0_reg[16]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_signal_temp0_reg[16]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_signal_temp1_reg[16]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_signal_temp1_reg[16]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_signal_temp2_reg[18]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_signal_temp2_reg[18]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_signal_temp3_reg[17]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_signal_temp3_reg[17]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_signal_temp4_reg[18]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_signal_temp4_reg[18]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \signal_temp2_reg[11]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \signal_temp2_reg[15]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \signal_temp2_reg[18]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \signal_temp2_reg[3]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \signal_temp2_reg[7]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \signal_temp4_reg[11]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \signal_temp4_reg[15]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \signal_temp4_reg[18]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \signal_temp4_reg[3]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \signal_temp4_reg[7]_i_1\ : label is 35;
begin
\signal_int_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => signal_temp4(0),
      Q => signal_out(0),
      R => '0'
    );
\signal_int_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => signal_temp4(10),
      Q => signal_out(10),
      R => '0'
    );
\signal_int_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => signal_temp4(11),
      Q => signal_out(11),
      R => '0'
    );
\signal_int_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => signal_temp4(12),
      Q => signal_out(12),
      R => '0'
    );
\signal_int_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => signal_temp4(13),
      Q => signal_out(13),
      R => '0'
    );
\signal_int_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => signal_temp4(14),
      Q => signal_out(14),
      R => '0'
    );
\signal_int_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => signal_temp4(15),
      Q => signal_out(15),
      R => '0'
    );
\signal_int_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => signal_temp4(16),
      Q => signal_out(16),
      R => '0'
    );
\signal_int_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => signal_temp4(17),
      Q => signal_out(17),
      R => '0'
    );
\signal_int_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => signal_temp4(18),
      Q => signal_out(18),
      R => '0'
    );
\signal_int_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => signal_temp4(1),
      Q => signal_out(1),
      R => '0'
    );
\signal_int_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => signal_temp4(2),
      Q => signal_out(2),
      R => '0'
    );
\signal_int_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => signal_temp4(3),
      Q => signal_out(3),
      R => '0'
    );
\signal_int_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => signal_temp4(4),
      Q => signal_out(4),
      R => '0'
    );
\signal_int_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => signal_temp4(5),
      Q => signal_out(5),
      R => '0'
    );
\signal_int_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => signal_temp4(6),
      Q => signal_out(6),
      R => '0'
    );
\signal_int_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => signal_temp4(7),
      Q => signal_out(7),
      R => '0'
    );
\signal_int_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => signal_temp4(8),
      Q => signal_out(8),
      R => '0'
    );
\signal_int_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => signal_temp4(9),
      Q => signal_out(9),
      R => '0'
    );
\signal_temp0[11]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave0(11),
      I1 => wave1(11),
      O => \signal_temp0[11]_i_2_n_0\
    );
\signal_temp0[11]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave0(10),
      I1 => wave1(10),
      O => \signal_temp0[11]_i_3_n_0\
    );
\signal_temp0[11]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave0(9),
      I1 => wave1(9),
      O => \signal_temp0[11]_i_4_n_0\
    );
\signal_temp0[11]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave0(8),
      I1 => wave1(8),
      O => \signal_temp0[11]_i_5_n_0\
    );
\signal_temp0[15]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => wave0(15),
      O => \signal_temp0[15]_i_2_n_0\
    );
\signal_temp0[15]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave0(15),
      I1 => wave1(15),
      O => \signal_temp0[15]_i_3_n_0\
    );
\signal_temp0[15]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave0(14),
      I1 => wave1(14),
      O => \signal_temp0[15]_i_4_n_0\
    );
\signal_temp0[15]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave0(13),
      I1 => wave1(13),
      O => \signal_temp0[15]_i_5_n_0\
    );
\signal_temp0[15]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave0(12),
      I1 => wave1(12),
      O => \signal_temp0[15]_i_6_n_0\
    );
\signal_temp0[3]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave0(3),
      I1 => wave1(3),
      O => \signal_temp0[3]_i_2_n_0\
    );
\signal_temp0[3]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave0(2),
      I1 => wave1(2),
      O => \signal_temp0[3]_i_3_n_0\
    );
\signal_temp0[3]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave0(1),
      I1 => wave1(1),
      O => \signal_temp0[3]_i_4_n_0\
    );
\signal_temp0[3]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave0(0),
      I1 => wave1(0),
      O => \signal_temp0[3]_i_5_n_0\
    );
\signal_temp0[7]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave0(7),
      I1 => wave1(7),
      O => \signal_temp0[7]_i_2_n_0\
    );
\signal_temp0[7]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave0(6),
      I1 => wave1(6),
      O => \signal_temp0[7]_i_3_n_0\
    );
\signal_temp0[7]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave0(5),
      I1 => wave1(5),
      O => \signal_temp0[7]_i_4_n_0\
    );
\signal_temp0[7]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave0(4),
      I1 => wave1(4),
      O => \signal_temp0[7]_i_5_n_0\
    );
\signal_temp0_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp0_reg[3]_i_1_n_7\,
      Q => signal_temp0(0),
      R => '0'
    );
\signal_temp0_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp0_reg[11]_i_1_n_5\,
      Q => signal_temp0(10),
      R => '0'
    );
\signal_temp0_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp0_reg[11]_i_1_n_4\,
      Q => signal_temp0(11),
      R => '0'
    );
\signal_temp0_reg[11]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \signal_temp0_reg[7]_i_1_n_0\,
      CO(3) => \signal_temp0_reg[11]_i_1_n_0\,
      CO(2) => \signal_temp0_reg[11]_i_1_n_1\,
      CO(1) => \signal_temp0_reg[11]_i_1_n_2\,
      CO(0) => \signal_temp0_reg[11]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => wave0(11 downto 8),
      O(3) => \signal_temp0_reg[11]_i_1_n_4\,
      O(2) => \signal_temp0_reg[11]_i_1_n_5\,
      O(1) => \signal_temp0_reg[11]_i_1_n_6\,
      O(0) => \signal_temp0_reg[11]_i_1_n_7\,
      S(3) => \signal_temp0[11]_i_2_n_0\,
      S(2) => \signal_temp0[11]_i_3_n_0\,
      S(1) => \signal_temp0[11]_i_4_n_0\,
      S(0) => \signal_temp0[11]_i_5_n_0\
    );
\signal_temp0_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp0_reg[15]_i_1_n_7\,
      Q => signal_temp0(12),
      R => '0'
    );
\signal_temp0_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp0_reg[15]_i_1_n_6\,
      Q => signal_temp0(13),
      R => '0'
    );
\signal_temp0_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp0_reg[15]_i_1_n_5\,
      Q => signal_temp0(14),
      R => '0'
    );
\signal_temp0_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp0_reg[15]_i_1_n_4\,
      Q => signal_temp0(15),
      R => '0'
    );
\signal_temp0_reg[15]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \signal_temp0_reg[11]_i_1_n_0\,
      CO(3) => \signal_temp0_reg[15]_i_1_n_0\,
      CO(2) => \signal_temp0_reg[15]_i_1_n_1\,
      CO(1) => \signal_temp0_reg[15]_i_1_n_2\,
      CO(0) => \signal_temp0_reg[15]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \signal_temp0[15]_i_2_n_0\,
      DI(2 downto 0) => wave0(14 downto 12),
      O(3) => \signal_temp0_reg[15]_i_1_n_4\,
      O(2) => \signal_temp0_reg[15]_i_1_n_5\,
      O(1) => \signal_temp0_reg[15]_i_1_n_6\,
      O(0) => \signal_temp0_reg[15]_i_1_n_7\,
      S(3) => \signal_temp0[15]_i_3_n_0\,
      S(2) => \signal_temp0[15]_i_4_n_0\,
      S(1) => \signal_temp0[15]_i_5_n_0\,
      S(0) => \signal_temp0[15]_i_6_n_0\
    );
\signal_temp0_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp0_reg[16]_i_1_n_7\,
      Q => signal_temp0(16),
      R => '0'
    );
\signal_temp0_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \signal_temp0_reg[15]_i_1_n_0\,
      CO(3 downto 0) => \NLW_signal_temp0_reg[16]_i_1_CO_UNCONNECTED\(3 downto 0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_signal_temp0_reg[16]_i_1_O_UNCONNECTED\(3 downto 1),
      O(0) => \signal_temp0_reg[16]_i_1_n_7\,
      S(3 downto 0) => B"0001"
    );
\signal_temp0_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp0_reg[3]_i_1_n_6\,
      Q => signal_temp0(1),
      R => '0'
    );
\signal_temp0_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp0_reg[3]_i_1_n_5\,
      Q => signal_temp0(2),
      R => '0'
    );
\signal_temp0_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp0_reg[3]_i_1_n_4\,
      Q => signal_temp0(3),
      R => '0'
    );
\signal_temp0_reg[3]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \signal_temp0_reg[3]_i_1_n_0\,
      CO(2) => \signal_temp0_reg[3]_i_1_n_1\,
      CO(1) => \signal_temp0_reg[3]_i_1_n_2\,
      CO(0) => \signal_temp0_reg[3]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => wave0(3 downto 0),
      O(3) => \signal_temp0_reg[3]_i_1_n_4\,
      O(2) => \signal_temp0_reg[3]_i_1_n_5\,
      O(1) => \signal_temp0_reg[3]_i_1_n_6\,
      O(0) => \signal_temp0_reg[3]_i_1_n_7\,
      S(3) => \signal_temp0[3]_i_2_n_0\,
      S(2) => \signal_temp0[3]_i_3_n_0\,
      S(1) => \signal_temp0[3]_i_4_n_0\,
      S(0) => \signal_temp0[3]_i_5_n_0\
    );
\signal_temp0_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp0_reg[7]_i_1_n_7\,
      Q => signal_temp0(4),
      R => '0'
    );
\signal_temp0_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp0_reg[7]_i_1_n_6\,
      Q => signal_temp0(5),
      R => '0'
    );
\signal_temp0_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp0_reg[7]_i_1_n_5\,
      Q => signal_temp0(6),
      R => '0'
    );
\signal_temp0_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp0_reg[7]_i_1_n_4\,
      Q => signal_temp0(7),
      R => '0'
    );
\signal_temp0_reg[7]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \signal_temp0_reg[3]_i_1_n_0\,
      CO(3) => \signal_temp0_reg[7]_i_1_n_0\,
      CO(2) => \signal_temp0_reg[7]_i_1_n_1\,
      CO(1) => \signal_temp0_reg[7]_i_1_n_2\,
      CO(0) => \signal_temp0_reg[7]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => wave0(7 downto 4),
      O(3) => \signal_temp0_reg[7]_i_1_n_4\,
      O(2) => \signal_temp0_reg[7]_i_1_n_5\,
      O(1) => \signal_temp0_reg[7]_i_1_n_6\,
      O(0) => \signal_temp0_reg[7]_i_1_n_7\,
      S(3) => \signal_temp0[7]_i_2_n_0\,
      S(2) => \signal_temp0[7]_i_3_n_0\,
      S(1) => \signal_temp0[7]_i_4_n_0\,
      S(0) => \signal_temp0[7]_i_5_n_0\
    );
\signal_temp0_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp0_reg[11]_i_1_n_7\,
      Q => signal_temp0(8),
      R => '0'
    );
\signal_temp0_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp0_reg[11]_i_1_n_6\,
      Q => signal_temp0(9),
      R => '0'
    );
\signal_temp1[11]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave2(11),
      I1 => wave3(11),
      O => \signal_temp1[11]_i_2_n_0\
    );
\signal_temp1[11]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave2(10),
      I1 => wave3(10),
      O => \signal_temp1[11]_i_3_n_0\
    );
\signal_temp1[11]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave2(9),
      I1 => wave3(9),
      O => \signal_temp1[11]_i_4_n_0\
    );
\signal_temp1[11]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave2(8),
      I1 => wave3(8),
      O => \signal_temp1[11]_i_5_n_0\
    );
\signal_temp1[15]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => wave2(15),
      O => \signal_temp1[15]_i_2_n_0\
    );
\signal_temp1[15]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave2(15),
      I1 => wave3(15),
      O => \signal_temp1[15]_i_3_n_0\
    );
\signal_temp1[15]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave2(14),
      I1 => wave3(14),
      O => \signal_temp1[15]_i_4_n_0\
    );
\signal_temp1[15]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave2(13),
      I1 => wave3(13),
      O => \signal_temp1[15]_i_5_n_0\
    );
\signal_temp1[15]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave2(12),
      I1 => wave3(12),
      O => \signal_temp1[15]_i_6_n_0\
    );
\signal_temp1[3]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave2(3),
      I1 => wave3(3),
      O => \signal_temp1[3]_i_2_n_0\
    );
\signal_temp1[3]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave2(2),
      I1 => wave3(2),
      O => \signal_temp1[3]_i_3_n_0\
    );
\signal_temp1[3]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave2(1),
      I1 => wave3(1),
      O => \signal_temp1[3]_i_4_n_0\
    );
\signal_temp1[3]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave2(0),
      I1 => wave3(0),
      O => \signal_temp1[3]_i_5_n_0\
    );
\signal_temp1[7]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave2(7),
      I1 => wave3(7),
      O => \signal_temp1[7]_i_2_n_0\
    );
\signal_temp1[7]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave2(6),
      I1 => wave3(6),
      O => \signal_temp1[7]_i_3_n_0\
    );
\signal_temp1[7]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave2(5),
      I1 => wave3(5),
      O => \signal_temp1[7]_i_4_n_0\
    );
\signal_temp1[7]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wave2(4),
      I1 => wave3(4),
      O => \signal_temp1[7]_i_5_n_0\
    );
\signal_temp1_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp1_reg[3]_i_1_n_7\,
      Q => signal_temp1(0),
      R => '0'
    );
\signal_temp1_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp1_reg[11]_i_1_n_5\,
      Q => signal_temp1(10),
      R => '0'
    );
\signal_temp1_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp1_reg[11]_i_1_n_4\,
      Q => signal_temp1(11),
      R => '0'
    );
\signal_temp1_reg[11]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \signal_temp1_reg[7]_i_1_n_0\,
      CO(3) => \signal_temp1_reg[11]_i_1_n_0\,
      CO(2) => \signal_temp1_reg[11]_i_1_n_1\,
      CO(1) => \signal_temp1_reg[11]_i_1_n_2\,
      CO(0) => \signal_temp1_reg[11]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => wave2(11 downto 8),
      O(3) => \signal_temp1_reg[11]_i_1_n_4\,
      O(2) => \signal_temp1_reg[11]_i_1_n_5\,
      O(1) => \signal_temp1_reg[11]_i_1_n_6\,
      O(0) => \signal_temp1_reg[11]_i_1_n_7\,
      S(3) => \signal_temp1[11]_i_2_n_0\,
      S(2) => \signal_temp1[11]_i_3_n_0\,
      S(1) => \signal_temp1[11]_i_4_n_0\,
      S(0) => \signal_temp1[11]_i_5_n_0\
    );
\signal_temp1_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp1_reg[15]_i_1_n_7\,
      Q => signal_temp1(12),
      R => '0'
    );
\signal_temp1_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp1_reg[15]_i_1_n_6\,
      Q => signal_temp1(13),
      R => '0'
    );
\signal_temp1_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp1_reg[15]_i_1_n_5\,
      Q => signal_temp1(14),
      R => '0'
    );
\signal_temp1_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp1_reg[15]_i_1_n_4\,
      Q => signal_temp1(15),
      R => '0'
    );
\signal_temp1_reg[15]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \signal_temp1_reg[11]_i_1_n_0\,
      CO(3) => \signal_temp1_reg[15]_i_1_n_0\,
      CO(2) => \signal_temp1_reg[15]_i_1_n_1\,
      CO(1) => \signal_temp1_reg[15]_i_1_n_2\,
      CO(0) => \signal_temp1_reg[15]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \signal_temp1[15]_i_2_n_0\,
      DI(2 downto 0) => wave2(14 downto 12),
      O(3) => \signal_temp1_reg[15]_i_1_n_4\,
      O(2) => \signal_temp1_reg[15]_i_1_n_5\,
      O(1) => \signal_temp1_reg[15]_i_1_n_6\,
      O(0) => \signal_temp1_reg[15]_i_1_n_7\,
      S(3) => \signal_temp1[15]_i_3_n_0\,
      S(2) => \signal_temp1[15]_i_4_n_0\,
      S(1) => \signal_temp1[15]_i_5_n_0\,
      S(0) => \signal_temp1[15]_i_6_n_0\
    );
\signal_temp1_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp1_reg[16]_i_1_n_7\,
      Q => signal_temp1(16),
      R => '0'
    );
\signal_temp1_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \signal_temp1_reg[15]_i_1_n_0\,
      CO(3 downto 0) => \NLW_signal_temp1_reg[16]_i_1_CO_UNCONNECTED\(3 downto 0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_signal_temp1_reg[16]_i_1_O_UNCONNECTED\(3 downto 1),
      O(0) => \signal_temp1_reg[16]_i_1_n_7\,
      S(3 downto 0) => B"0001"
    );
\signal_temp1_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp1_reg[3]_i_1_n_6\,
      Q => signal_temp1(1),
      R => '0'
    );
\signal_temp1_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp1_reg[3]_i_1_n_5\,
      Q => signal_temp1(2),
      R => '0'
    );
\signal_temp1_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp1_reg[3]_i_1_n_4\,
      Q => signal_temp1(3),
      R => '0'
    );
\signal_temp1_reg[3]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \signal_temp1_reg[3]_i_1_n_0\,
      CO(2) => \signal_temp1_reg[3]_i_1_n_1\,
      CO(1) => \signal_temp1_reg[3]_i_1_n_2\,
      CO(0) => \signal_temp1_reg[3]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => wave2(3 downto 0),
      O(3) => \signal_temp1_reg[3]_i_1_n_4\,
      O(2) => \signal_temp1_reg[3]_i_1_n_5\,
      O(1) => \signal_temp1_reg[3]_i_1_n_6\,
      O(0) => \signal_temp1_reg[3]_i_1_n_7\,
      S(3) => \signal_temp1[3]_i_2_n_0\,
      S(2) => \signal_temp1[3]_i_3_n_0\,
      S(1) => \signal_temp1[3]_i_4_n_0\,
      S(0) => \signal_temp1[3]_i_5_n_0\
    );
\signal_temp1_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp1_reg[7]_i_1_n_7\,
      Q => signal_temp1(4),
      R => '0'
    );
\signal_temp1_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp1_reg[7]_i_1_n_6\,
      Q => signal_temp1(5),
      R => '0'
    );
\signal_temp1_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp1_reg[7]_i_1_n_5\,
      Q => signal_temp1(6),
      R => '0'
    );
\signal_temp1_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp1_reg[7]_i_1_n_4\,
      Q => signal_temp1(7),
      R => '0'
    );
\signal_temp1_reg[7]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \signal_temp1_reg[3]_i_1_n_0\,
      CO(3) => \signal_temp1_reg[7]_i_1_n_0\,
      CO(2) => \signal_temp1_reg[7]_i_1_n_1\,
      CO(1) => \signal_temp1_reg[7]_i_1_n_2\,
      CO(0) => \signal_temp1_reg[7]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => wave2(7 downto 4),
      O(3) => \signal_temp1_reg[7]_i_1_n_4\,
      O(2) => \signal_temp1_reg[7]_i_1_n_5\,
      O(1) => \signal_temp1_reg[7]_i_1_n_6\,
      O(0) => \signal_temp1_reg[7]_i_1_n_7\,
      S(3) => \signal_temp1[7]_i_2_n_0\,
      S(2) => \signal_temp1[7]_i_3_n_0\,
      S(1) => \signal_temp1[7]_i_4_n_0\,
      S(0) => \signal_temp1[7]_i_5_n_0\
    );
\signal_temp1_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp1_reg[11]_i_1_n_7\,
      Q => signal_temp1(8),
      R => '0'
    );
\signal_temp1_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp1_reg[11]_i_1_n_6\,
      Q => signal_temp1(9),
      R => '0'
    );
\signal_temp2[11]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp0(11),
      I1 => signal_temp1(11),
      O => \signal_temp2[11]_i_2_n_0\
    );
\signal_temp2[11]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp0(10),
      I1 => signal_temp1(10),
      O => \signal_temp2[11]_i_3_n_0\
    );
\signal_temp2[11]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp0(9),
      I1 => signal_temp1(9),
      O => \signal_temp2[11]_i_4_n_0\
    );
\signal_temp2[11]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp0(8),
      I1 => signal_temp1(8),
      O => \signal_temp2[11]_i_5_n_0\
    );
\signal_temp2[15]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp0(15),
      I1 => signal_temp1(15),
      O => \signal_temp2[15]_i_2_n_0\
    );
\signal_temp2[15]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp0(14),
      I1 => signal_temp1(14),
      O => \signal_temp2[15]_i_3_n_0\
    );
\signal_temp2[15]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp0(13),
      I1 => signal_temp1(13),
      O => \signal_temp2[15]_i_4_n_0\
    );
\signal_temp2[15]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp0(12),
      I1 => signal_temp1(12),
      O => \signal_temp2[15]_i_5_n_0\
    );
\signal_temp2[18]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp0(16),
      I1 => signal_temp1(16),
      O => \signal_temp2[18]_i_2_n_0\
    );
\signal_temp2[18]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp0(16),
      I1 => signal_temp1(16),
      O => \signal_temp2[18]_i_3_n_0\
    );
\signal_temp2[18]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp0(16),
      I1 => signal_temp1(16),
      O => \signal_temp2[18]_i_4_n_0\
    );
\signal_temp2[3]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp0(3),
      I1 => signal_temp1(3),
      O => \signal_temp2[3]_i_2_n_0\
    );
\signal_temp2[3]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp0(2),
      I1 => signal_temp1(2),
      O => \signal_temp2[3]_i_3_n_0\
    );
\signal_temp2[3]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp0(1),
      I1 => signal_temp1(1),
      O => \signal_temp2[3]_i_4_n_0\
    );
\signal_temp2[3]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp0(0),
      I1 => signal_temp1(0),
      O => \signal_temp2[3]_i_5_n_0\
    );
\signal_temp2[7]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp0(7),
      I1 => signal_temp1(7),
      O => \signal_temp2[7]_i_2_n_0\
    );
\signal_temp2[7]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp0(6),
      I1 => signal_temp1(6),
      O => \signal_temp2[7]_i_3_n_0\
    );
\signal_temp2[7]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp0(5),
      I1 => signal_temp1(5),
      O => \signal_temp2[7]_i_4_n_0\
    );
\signal_temp2[7]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp0(4),
      I1 => signal_temp1(4),
      O => \signal_temp2[7]_i_5_n_0\
    );
\signal_temp2_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp2_reg[3]_i_1_n_7\,
      Q => signal_temp2(0),
      R => '0'
    );
\signal_temp2_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp2_reg[11]_i_1_n_5\,
      Q => signal_temp2(10),
      R => '0'
    );
\signal_temp2_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp2_reg[11]_i_1_n_4\,
      Q => signal_temp2(11),
      R => '0'
    );
\signal_temp2_reg[11]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \signal_temp2_reg[7]_i_1_n_0\,
      CO(3) => \signal_temp2_reg[11]_i_1_n_0\,
      CO(2) => \signal_temp2_reg[11]_i_1_n_1\,
      CO(1) => \signal_temp2_reg[11]_i_1_n_2\,
      CO(0) => \signal_temp2_reg[11]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => signal_temp0(11 downto 8),
      O(3) => \signal_temp2_reg[11]_i_1_n_4\,
      O(2) => \signal_temp2_reg[11]_i_1_n_5\,
      O(1) => \signal_temp2_reg[11]_i_1_n_6\,
      O(0) => \signal_temp2_reg[11]_i_1_n_7\,
      S(3) => \signal_temp2[11]_i_2_n_0\,
      S(2) => \signal_temp2[11]_i_3_n_0\,
      S(1) => \signal_temp2[11]_i_4_n_0\,
      S(0) => \signal_temp2[11]_i_5_n_0\
    );
\signal_temp2_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp2_reg[15]_i_1_n_7\,
      Q => signal_temp2(12),
      R => '0'
    );
\signal_temp2_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp2_reg[15]_i_1_n_6\,
      Q => signal_temp2(13),
      R => '0'
    );
\signal_temp2_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp2_reg[15]_i_1_n_5\,
      Q => signal_temp2(14),
      R => '0'
    );
\signal_temp2_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp2_reg[15]_i_1_n_4\,
      Q => signal_temp2(15),
      R => '0'
    );
\signal_temp2_reg[15]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \signal_temp2_reg[11]_i_1_n_0\,
      CO(3) => \signal_temp2_reg[15]_i_1_n_0\,
      CO(2) => \signal_temp2_reg[15]_i_1_n_1\,
      CO(1) => \signal_temp2_reg[15]_i_1_n_2\,
      CO(0) => \signal_temp2_reg[15]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => signal_temp0(15 downto 12),
      O(3) => \signal_temp2_reg[15]_i_1_n_4\,
      O(2) => \signal_temp2_reg[15]_i_1_n_5\,
      O(1) => \signal_temp2_reg[15]_i_1_n_6\,
      O(0) => \signal_temp2_reg[15]_i_1_n_7\,
      S(3) => \signal_temp2[15]_i_2_n_0\,
      S(2) => \signal_temp2[15]_i_3_n_0\,
      S(1) => \signal_temp2[15]_i_4_n_0\,
      S(0) => \signal_temp2[15]_i_5_n_0\
    );
\signal_temp2_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp2_reg[18]_i_1_n_7\,
      Q => signal_temp2(16),
      R => '0'
    );
\signal_temp2_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp2_reg[18]_i_1_n_6\,
      Q => signal_temp2(17),
      R => '0'
    );
\signal_temp2_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp2_reg[18]_i_1_n_5\,
      Q => signal_temp2(18),
      R => '0'
    );
\signal_temp2_reg[18]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \signal_temp2_reg[15]_i_1_n_0\,
      CO(3 downto 2) => \NLW_signal_temp2_reg[18]_i_1_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \signal_temp2_reg[18]_i_1_n_2\,
      CO(0) => \signal_temp2_reg[18]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => signal_temp0(16),
      DI(0) => signal_temp0(16),
      O(3) => \NLW_signal_temp2_reg[18]_i_1_O_UNCONNECTED\(3),
      O(2) => \signal_temp2_reg[18]_i_1_n_5\,
      O(1) => \signal_temp2_reg[18]_i_1_n_6\,
      O(0) => \signal_temp2_reg[18]_i_1_n_7\,
      S(3) => '0',
      S(2) => \signal_temp2[18]_i_2_n_0\,
      S(1) => \signal_temp2[18]_i_3_n_0\,
      S(0) => \signal_temp2[18]_i_4_n_0\
    );
\signal_temp2_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp2_reg[3]_i_1_n_6\,
      Q => signal_temp2(1),
      R => '0'
    );
\signal_temp2_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp2_reg[3]_i_1_n_5\,
      Q => signal_temp2(2),
      R => '0'
    );
\signal_temp2_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp2_reg[3]_i_1_n_4\,
      Q => signal_temp2(3),
      R => '0'
    );
\signal_temp2_reg[3]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \signal_temp2_reg[3]_i_1_n_0\,
      CO(2) => \signal_temp2_reg[3]_i_1_n_1\,
      CO(1) => \signal_temp2_reg[3]_i_1_n_2\,
      CO(0) => \signal_temp2_reg[3]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => signal_temp0(3 downto 0),
      O(3) => \signal_temp2_reg[3]_i_1_n_4\,
      O(2) => \signal_temp2_reg[3]_i_1_n_5\,
      O(1) => \signal_temp2_reg[3]_i_1_n_6\,
      O(0) => \signal_temp2_reg[3]_i_1_n_7\,
      S(3) => \signal_temp2[3]_i_2_n_0\,
      S(2) => \signal_temp2[3]_i_3_n_0\,
      S(1) => \signal_temp2[3]_i_4_n_0\,
      S(0) => \signal_temp2[3]_i_5_n_0\
    );
\signal_temp2_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp2_reg[7]_i_1_n_7\,
      Q => signal_temp2(4),
      R => '0'
    );
\signal_temp2_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp2_reg[7]_i_1_n_6\,
      Q => signal_temp2(5),
      R => '0'
    );
\signal_temp2_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp2_reg[7]_i_1_n_5\,
      Q => signal_temp2(6),
      R => '0'
    );
\signal_temp2_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp2_reg[7]_i_1_n_4\,
      Q => signal_temp2(7),
      R => '0'
    );
\signal_temp2_reg[7]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \signal_temp2_reg[3]_i_1_n_0\,
      CO(3) => \signal_temp2_reg[7]_i_1_n_0\,
      CO(2) => \signal_temp2_reg[7]_i_1_n_1\,
      CO(1) => \signal_temp2_reg[7]_i_1_n_2\,
      CO(0) => \signal_temp2_reg[7]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => signal_temp0(7 downto 4),
      O(3) => \signal_temp2_reg[7]_i_1_n_4\,
      O(2) => \signal_temp2_reg[7]_i_1_n_5\,
      O(1) => \signal_temp2_reg[7]_i_1_n_6\,
      O(0) => \signal_temp2_reg[7]_i_1_n_7\,
      S(3) => \signal_temp2[7]_i_2_n_0\,
      S(2) => \signal_temp2[7]_i_3_n_0\,
      S(1) => \signal_temp2[7]_i_4_n_0\,
      S(0) => \signal_temp2[7]_i_5_n_0\
    );
\signal_temp2_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp2_reg[11]_i_1_n_7\,
      Q => signal_temp2(8),
      R => '0'
    );
\signal_temp2_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp2_reg[11]_i_1_n_6\,
      Q => signal_temp2(9),
      R => '0'
    );
\signal_temp3[11]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => seq(11),
      I1 => offset(11),
      O => \signal_temp3[11]_i_2_n_0\
    );
\signal_temp3[11]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => seq(10),
      I1 => offset(10),
      O => \signal_temp3[11]_i_3_n_0\
    );
\signal_temp3[11]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => seq(9),
      I1 => offset(9),
      O => \signal_temp3[11]_i_4_n_0\
    );
\signal_temp3[11]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => seq(8),
      I1 => offset(8),
      O => \signal_temp3[11]_i_5_n_0\
    );
\signal_temp3[15]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => seq(15),
      O => \signal_temp3[15]_i_2_n_0\
    );
\signal_temp3[15]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => seq(15),
      I1 => offset(15),
      O => \signal_temp3[15]_i_3_n_0\
    );
\signal_temp3[15]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => seq(14),
      I1 => offset(14),
      O => \signal_temp3[15]_i_4_n_0\
    );
\signal_temp3[15]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => seq(13),
      I1 => offset(13),
      O => \signal_temp3[15]_i_5_n_0\
    );
\signal_temp3[15]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => seq(12),
      I1 => offset(12),
      O => \signal_temp3[15]_i_6_n_0\
    );
\signal_temp3[3]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => seq(3),
      I1 => offset(3),
      O => \signal_temp3[3]_i_2_n_0\
    );
\signal_temp3[3]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => seq(2),
      I1 => offset(2),
      O => \signal_temp3[3]_i_3_n_0\
    );
\signal_temp3[3]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => seq(1),
      I1 => offset(1),
      O => \signal_temp3[3]_i_4_n_0\
    );
\signal_temp3[3]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => seq(0),
      I1 => offset(0),
      O => \signal_temp3[3]_i_5_n_0\
    );
\signal_temp3[7]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => seq(7),
      I1 => offset(7),
      O => \signal_temp3[7]_i_2_n_0\
    );
\signal_temp3[7]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => seq(6),
      I1 => offset(6),
      O => \signal_temp3[7]_i_3_n_0\
    );
\signal_temp3[7]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => seq(5),
      I1 => offset(5),
      O => \signal_temp3[7]_i_4_n_0\
    );
\signal_temp3[7]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => seq(4),
      I1 => offset(4),
      O => \signal_temp3[7]_i_5_n_0\
    );
\signal_temp3_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_0_in(0),
      Q => signal_temp3(0),
      R => '0'
    );
\signal_temp3_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_0_in(10),
      Q => signal_temp3(10),
      R => '0'
    );
\signal_temp3_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_0_in(11),
      Q => signal_temp3(11),
      R => '0'
    );
\signal_temp3_reg[11]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \signal_temp3_reg[7]_i_1_n_0\,
      CO(3) => \signal_temp3_reg[11]_i_1_n_0\,
      CO(2) => \signal_temp3_reg[11]_i_1_n_1\,
      CO(1) => \signal_temp3_reg[11]_i_1_n_2\,
      CO(0) => \signal_temp3_reg[11]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => seq(11 downto 8),
      O(3 downto 0) => p_0_in(11 downto 8),
      S(3) => \signal_temp3[11]_i_2_n_0\,
      S(2) => \signal_temp3[11]_i_3_n_0\,
      S(1) => \signal_temp3[11]_i_4_n_0\,
      S(0) => \signal_temp3[11]_i_5_n_0\
    );
\signal_temp3_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_0_in(12),
      Q => signal_temp3(12),
      R => '0'
    );
\signal_temp3_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_0_in(13),
      Q => signal_temp3(13),
      R => '0'
    );
\signal_temp3_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_0_in(14),
      Q => signal_temp3(14),
      R => '0'
    );
\signal_temp3_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_0_in(15),
      Q => signal_temp3(15),
      R => '0'
    );
\signal_temp3_reg[15]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \signal_temp3_reg[11]_i_1_n_0\,
      CO(3) => \signal_temp3_reg[15]_i_1_n_0\,
      CO(2) => \signal_temp3_reg[15]_i_1_n_1\,
      CO(1) => \signal_temp3_reg[15]_i_1_n_2\,
      CO(0) => \signal_temp3_reg[15]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \signal_temp3[15]_i_2_n_0\,
      DI(2 downto 0) => seq(14 downto 12),
      O(3 downto 0) => p_0_in(15 downto 12),
      S(3) => \signal_temp3[15]_i_3_n_0\,
      S(2) => \signal_temp3[15]_i_4_n_0\,
      S(1) => \signal_temp3[15]_i_5_n_0\,
      S(0) => \signal_temp3[15]_i_6_n_0\
    );
\signal_temp3_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_0_in(17),
      Q => signal_temp3(17),
      R => '0'
    );
\signal_temp3_reg[17]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \signal_temp3_reg[15]_i_1_n_0\,
      CO(3 downto 0) => \NLW_signal_temp3_reg[17]_i_1_CO_UNCONNECTED\(3 downto 0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_signal_temp3_reg[17]_i_1_O_UNCONNECTED\(3 downto 1),
      O(0) => p_0_in(17),
      S(3 downto 0) => B"0001"
    );
\signal_temp3_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_0_in(1),
      Q => signal_temp3(1),
      R => '0'
    );
\signal_temp3_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_0_in(2),
      Q => signal_temp3(2),
      R => '0'
    );
\signal_temp3_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_0_in(3),
      Q => signal_temp3(3),
      R => '0'
    );
\signal_temp3_reg[3]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \signal_temp3_reg[3]_i_1_n_0\,
      CO(2) => \signal_temp3_reg[3]_i_1_n_1\,
      CO(1) => \signal_temp3_reg[3]_i_1_n_2\,
      CO(0) => \signal_temp3_reg[3]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => seq(3 downto 0),
      O(3 downto 0) => p_0_in(3 downto 0),
      S(3) => \signal_temp3[3]_i_2_n_0\,
      S(2) => \signal_temp3[3]_i_3_n_0\,
      S(1) => \signal_temp3[3]_i_4_n_0\,
      S(0) => \signal_temp3[3]_i_5_n_0\
    );
\signal_temp3_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_0_in(4),
      Q => signal_temp3(4),
      R => '0'
    );
\signal_temp3_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_0_in(5),
      Q => signal_temp3(5),
      R => '0'
    );
\signal_temp3_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_0_in(6),
      Q => signal_temp3(6),
      R => '0'
    );
\signal_temp3_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_0_in(7),
      Q => signal_temp3(7),
      R => '0'
    );
\signal_temp3_reg[7]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \signal_temp3_reg[3]_i_1_n_0\,
      CO(3) => \signal_temp3_reg[7]_i_1_n_0\,
      CO(2) => \signal_temp3_reg[7]_i_1_n_1\,
      CO(1) => \signal_temp3_reg[7]_i_1_n_2\,
      CO(0) => \signal_temp3_reg[7]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => seq(7 downto 4),
      O(3 downto 0) => p_0_in(7 downto 4),
      S(3) => \signal_temp3[7]_i_2_n_0\,
      S(2) => \signal_temp3[7]_i_3_n_0\,
      S(1) => \signal_temp3[7]_i_4_n_0\,
      S(0) => \signal_temp3[7]_i_5_n_0\
    );
\signal_temp3_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_0_in(8),
      Q => signal_temp3(8),
      R => '0'
    );
\signal_temp3_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_0_in(9),
      Q => signal_temp3(9),
      R => '0'
    );
\signal_temp4[11]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp2(11),
      I1 => signal_temp3(11),
      O => \signal_temp4[11]_i_2_n_0\
    );
\signal_temp4[11]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp2(10),
      I1 => signal_temp3(10),
      O => \signal_temp4[11]_i_3_n_0\
    );
\signal_temp4[11]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp2(9),
      I1 => signal_temp3(9),
      O => \signal_temp4[11]_i_4_n_0\
    );
\signal_temp4[11]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp2(8),
      I1 => signal_temp3(8),
      O => \signal_temp4[11]_i_5_n_0\
    );
\signal_temp4[15]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp2(15),
      I1 => signal_temp3(15),
      O => \signal_temp4[15]_i_2_n_0\
    );
\signal_temp4[15]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp2(14),
      I1 => signal_temp3(14),
      O => \signal_temp4[15]_i_3_n_0\
    );
\signal_temp4[15]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp2(13),
      I1 => signal_temp3(13),
      O => \signal_temp4[15]_i_4_n_0\
    );
\signal_temp4[15]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp2(12),
      I1 => signal_temp3(12),
      O => \signal_temp4[15]_i_5_n_0\
    );
\signal_temp4[18]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp2(18),
      I1 => signal_temp3(17),
      O => \signal_temp4[18]_i_2_n_0\
    );
\signal_temp4[18]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp2(17),
      I1 => signal_temp3(17),
      O => \signal_temp4[18]_i_3_n_0\
    );
\signal_temp4[18]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp2(16),
      I1 => signal_temp3(17),
      O => \signal_temp4[18]_i_4_n_0\
    );
\signal_temp4[3]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp2(3),
      I1 => signal_temp3(3),
      O => \signal_temp4[3]_i_2_n_0\
    );
\signal_temp4[3]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp2(2),
      I1 => signal_temp3(2),
      O => \signal_temp4[3]_i_3_n_0\
    );
\signal_temp4[3]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp2(1),
      I1 => signal_temp3(1),
      O => \signal_temp4[3]_i_4_n_0\
    );
\signal_temp4[3]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp2(0),
      I1 => signal_temp3(0),
      O => \signal_temp4[3]_i_5_n_0\
    );
\signal_temp4[7]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp2(7),
      I1 => signal_temp3(7),
      O => \signal_temp4[7]_i_2_n_0\
    );
\signal_temp4[7]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp2(6),
      I1 => signal_temp3(6),
      O => \signal_temp4[7]_i_3_n_0\
    );
\signal_temp4[7]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp2(5),
      I1 => signal_temp3(5),
      O => \signal_temp4[7]_i_4_n_0\
    );
\signal_temp4[7]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => signal_temp2(4),
      I1 => signal_temp3(4),
      O => \signal_temp4[7]_i_5_n_0\
    );
\signal_temp4_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp4_reg[3]_i_1_n_7\,
      Q => signal_temp4(0),
      R => disable_dac
    );
\signal_temp4_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp4_reg[11]_i_1_n_5\,
      Q => signal_temp4(10),
      R => disable_dac
    );
\signal_temp4_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp4_reg[11]_i_1_n_4\,
      Q => signal_temp4(11),
      R => disable_dac
    );
\signal_temp4_reg[11]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \signal_temp4_reg[7]_i_1_n_0\,
      CO(3) => \signal_temp4_reg[11]_i_1_n_0\,
      CO(2) => \signal_temp4_reg[11]_i_1_n_1\,
      CO(1) => \signal_temp4_reg[11]_i_1_n_2\,
      CO(0) => \signal_temp4_reg[11]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => signal_temp2(11 downto 8),
      O(3) => \signal_temp4_reg[11]_i_1_n_4\,
      O(2) => \signal_temp4_reg[11]_i_1_n_5\,
      O(1) => \signal_temp4_reg[11]_i_1_n_6\,
      O(0) => \signal_temp4_reg[11]_i_1_n_7\,
      S(3) => \signal_temp4[11]_i_2_n_0\,
      S(2) => \signal_temp4[11]_i_3_n_0\,
      S(1) => \signal_temp4[11]_i_4_n_0\,
      S(0) => \signal_temp4[11]_i_5_n_0\
    );
\signal_temp4_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp4_reg[15]_i_1_n_7\,
      Q => signal_temp4(12),
      R => disable_dac
    );
\signal_temp4_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp4_reg[15]_i_1_n_6\,
      Q => signal_temp4(13),
      R => disable_dac
    );
\signal_temp4_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp4_reg[15]_i_1_n_5\,
      Q => signal_temp4(14),
      R => disable_dac
    );
\signal_temp4_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp4_reg[15]_i_1_n_4\,
      Q => signal_temp4(15),
      R => disable_dac
    );
\signal_temp4_reg[15]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \signal_temp4_reg[11]_i_1_n_0\,
      CO(3) => \signal_temp4_reg[15]_i_1_n_0\,
      CO(2) => \signal_temp4_reg[15]_i_1_n_1\,
      CO(1) => \signal_temp4_reg[15]_i_1_n_2\,
      CO(0) => \signal_temp4_reg[15]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => signal_temp2(15 downto 12),
      O(3) => \signal_temp4_reg[15]_i_1_n_4\,
      O(2) => \signal_temp4_reg[15]_i_1_n_5\,
      O(1) => \signal_temp4_reg[15]_i_1_n_6\,
      O(0) => \signal_temp4_reg[15]_i_1_n_7\,
      S(3) => \signal_temp4[15]_i_2_n_0\,
      S(2) => \signal_temp4[15]_i_3_n_0\,
      S(1) => \signal_temp4[15]_i_4_n_0\,
      S(0) => \signal_temp4[15]_i_5_n_0\
    );
\signal_temp4_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp4_reg[18]_i_1_n_7\,
      Q => signal_temp4(16),
      R => disable_dac
    );
\signal_temp4_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp4_reg[18]_i_1_n_6\,
      Q => signal_temp4(17),
      R => disable_dac
    );
\signal_temp4_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp4_reg[18]_i_1_n_5\,
      Q => signal_temp4(18),
      R => disable_dac
    );
\signal_temp4_reg[18]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \signal_temp4_reg[15]_i_1_n_0\,
      CO(3 downto 2) => \NLW_signal_temp4_reg[18]_i_1_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \signal_temp4_reg[18]_i_1_n_2\,
      CO(0) => \signal_temp4_reg[18]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1 downto 0) => signal_temp2(17 downto 16),
      O(3) => \NLW_signal_temp4_reg[18]_i_1_O_UNCONNECTED\(3),
      O(2) => \signal_temp4_reg[18]_i_1_n_5\,
      O(1) => \signal_temp4_reg[18]_i_1_n_6\,
      O(0) => \signal_temp4_reg[18]_i_1_n_7\,
      S(3) => '0',
      S(2) => \signal_temp4[18]_i_2_n_0\,
      S(1) => \signal_temp4[18]_i_3_n_0\,
      S(0) => \signal_temp4[18]_i_4_n_0\
    );
\signal_temp4_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp4_reg[3]_i_1_n_6\,
      Q => signal_temp4(1),
      R => disable_dac
    );
\signal_temp4_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp4_reg[3]_i_1_n_5\,
      Q => signal_temp4(2),
      R => disable_dac
    );
\signal_temp4_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp4_reg[3]_i_1_n_4\,
      Q => signal_temp4(3),
      R => disable_dac
    );
\signal_temp4_reg[3]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \signal_temp4_reg[3]_i_1_n_0\,
      CO(2) => \signal_temp4_reg[3]_i_1_n_1\,
      CO(1) => \signal_temp4_reg[3]_i_1_n_2\,
      CO(0) => \signal_temp4_reg[3]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => signal_temp2(3 downto 0),
      O(3) => \signal_temp4_reg[3]_i_1_n_4\,
      O(2) => \signal_temp4_reg[3]_i_1_n_5\,
      O(1) => \signal_temp4_reg[3]_i_1_n_6\,
      O(0) => \signal_temp4_reg[3]_i_1_n_7\,
      S(3) => \signal_temp4[3]_i_2_n_0\,
      S(2) => \signal_temp4[3]_i_3_n_0\,
      S(1) => \signal_temp4[3]_i_4_n_0\,
      S(0) => \signal_temp4[3]_i_5_n_0\
    );
\signal_temp4_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp4_reg[7]_i_1_n_7\,
      Q => signal_temp4(4),
      R => disable_dac
    );
\signal_temp4_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp4_reg[7]_i_1_n_6\,
      Q => signal_temp4(5),
      R => disable_dac
    );
\signal_temp4_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp4_reg[7]_i_1_n_5\,
      Q => signal_temp4(6),
      R => disable_dac
    );
\signal_temp4_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp4_reg[7]_i_1_n_4\,
      Q => signal_temp4(7),
      R => disable_dac
    );
\signal_temp4_reg[7]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \signal_temp4_reg[3]_i_1_n_0\,
      CO(3) => \signal_temp4_reg[7]_i_1_n_0\,
      CO(2) => \signal_temp4_reg[7]_i_1_n_1\,
      CO(1) => \signal_temp4_reg[7]_i_1_n_2\,
      CO(0) => \signal_temp4_reg[7]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => signal_temp2(7 downto 4),
      O(3) => \signal_temp4_reg[7]_i_1_n_4\,
      O(2) => \signal_temp4_reg[7]_i_1_n_5\,
      O(1) => \signal_temp4_reg[7]_i_1_n_6\,
      O(0) => \signal_temp4_reg[7]_i_1_n_7\,
      S(3) => \signal_temp4[7]_i_2_n_0\,
      S(2) => \signal_temp4[7]_i_3_n_0\,
      S(1) => \signal_temp4[7]_i_4_n_0\,
      S(0) => \signal_temp4[7]_i_5_n_0\
    );
\signal_temp4_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp4_reg[11]_i_1_n_7\,
      Q => signal_temp4(8),
      R => disable_dac
    );
\signal_temp4_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \signal_temp4_reg[11]_i_1_n_6\,
      Q => signal_temp4(9),
      R => disable_dac
    );
valid_int_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => valid_temp0,
      I1 => valid_temp1,
      O => valid_int0
    );
valid_int_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => valid_int0,
      Q => signal_valid,
      R => '0'
    );
valid_temp0_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => valid0,
      I1 => valid1,
      O => valid_temp00
    );
valid_temp0_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => valid_temp00,
      Q => valid_temp0,
      R => '0'
    );
valid_temp1_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => valid2,
      I1 => valid3,
      O => valid_temp10
    );
valid_temp1_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => valid_temp10,
      Q => valid_temp1,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_signal_composer_0_0 is
  port (
    clk : in STD_LOGIC;
    wave0 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    wave1 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    wave2 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    wave3 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    valid0 : in STD_LOGIC;
    valid1 : in STD_LOGIC;
    valid2 : in STD_LOGIC;
    valid3 : in STD_LOGIC;
    offset : in STD_LOGIC_VECTOR ( 15 downto 0 );
    seq : in STD_LOGIC_VECTOR ( 15 downto 0 );
    disable_dac : in STD_LOGIC;
    signal_valid : out STD_LOGIC;
    signal_out : out STD_LOGIC_VECTOR ( 18 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of system_signal_composer_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of system_signal_composer_0_0 : entity is "system_signal_composer_0_0,signal_composer,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of system_signal_composer_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of system_signal_composer_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of system_signal_composer_0_0 : entity is "signal_composer,Vivado 2021.2";
end system_signal_composer_0_0;

architecture STRUCTURE of system_signal_composer_0_0 is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
begin
inst: entity work.system_signal_composer_0_0_signal_composer
     port map (
      clk => clk,
      disable_dac => disable_dac,
      offset(15 downto 0) => offset(15 downto 0),
      seq(15 downto 0) => seq(15 downto 0),
      signal_out(18 downto 0) => signal_out(18 downto 0),
      signal_valid => signal_valid,
      valid0 => valid0,
      valid1 => valid1,
      valid2 => valid2,
      valid3 => valid3,
      wave0(15 downto 0) => wave0(15 downto 0),
      wave1(15 downto 0) => wave1(15 downto 0),
      wave2(15 downto 0) => wave2(15 downto 0),
      wave3(15 downto 0) => wave3(15 downto 0)
    );
end STRUCTURE;
