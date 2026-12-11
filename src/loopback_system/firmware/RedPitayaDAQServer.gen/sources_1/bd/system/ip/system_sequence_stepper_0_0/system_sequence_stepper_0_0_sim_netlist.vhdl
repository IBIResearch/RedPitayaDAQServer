-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:33:45 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_sequence_stepper_0_0/system_sequence_stepper_0_0_sim_netlist.vhdl
-- Design      : system_sequence_stepper_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_sequence_stepper_0_0_sequence_stepper is
  port (
    step_counter : out STD_LOGIC_VECTOR ( 31 downto 0 );
    aresetn : in STD_LOGIC;
    stepSize : in STD_LOGIC_VECTOR ( 30 downto 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of system_sequence_stepper_0_0_sequence_stepper : entity is "sequence_stepper";
end system_sequence_stepper_0_0_sequence_stepper;

architecture STRUCTURE of system_sequence_stepper_0_0_sequence_stepper is
  signal p_0_in : STD_LOGIC;
  signal p_1_in : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal \^step_counter\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal step_counter_local : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal step_counter_local_next : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal \step_counter_local_next0_carry__0_n_0\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__0_n_1\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__0_n_2\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__0_n_3\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__10_n_0\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__10_n_1\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__10_n_2\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__10_n_3\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__11_n_0\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__11_n_1\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__11_n_2\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__11_n_3\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__12_n_0\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__12_n_1\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__12_n_2\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__12_n_3\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__13_n_0\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__13_n_1\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__13_n_2\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__13_n_3\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__14_n_2\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__14_n_3\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__1_n_0\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__1_n_1\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__1_n_2\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__1_n_3\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__2_n_0\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__2_n_1\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__2_n_2\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__2_n_3\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__3_n_0\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__3_n_1\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__3_n_2\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__3_n_3\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__4_n_0\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__4_n_1\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__4_n_2\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__4_n_3\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__5_n_0\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__5_n_1\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__5_n_2\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__5_n_3\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__6_n_0\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__6_n_1\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__6_n_2\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__6_n_3\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__7_n_0\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__7_n_1\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__7_n_2\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__7_n_3\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__8_n_0\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__8_n_1\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__8_n_2\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__8_n_3\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__9_n_0\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__9_n_1\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__9_n_2\ : STD_LOGIC;
  signal \step_counter_local_next0_carry__9_n_3\ : STD_LOGIC;
  signal step_counter_local_next0_carry_n_0 : STD_LOGIC;
  signal step_counter_local_next0_carry_n_1 : STD_LOGIC;
  signal step_counter_local_next0_carry_n_2 : STD_LOGIC;
  signal step_counter_local_next0_carry_n_3 : STD_LOGIC;
  signal \step_counter_local_next[63]_i_1_n_0\ : STD_LOGIC;
  signal step_counter_next : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \step_counter_next1_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \step_counter_next1_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \step_counter_next1_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \step_counter_next1_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \step_counter_next1_carry__0_n_0\ : STD_LOGIC;
  signal \step_counter_next1_carry__0_n_1\ : STD_LOGIC;
  signal \step_counter_next1_carry__0_n_2\ : STD_LOGIC;
  signal \step_counter_next1_carry__0_n_3\ : STD_LOGIC;
  signal \step_counter_next1_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \step_counter_next1_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \step_counter_next1_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \step_counter_next1_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \step_counter_next1_carry__1_n_0\ : STD_LOGIC;
  signal \step_counter_next1_carry__1_n_1\ : STD_LOGIC;
  signal \step_counter_next1_carry__1_n_2\ : STD_LOGIC;
  signal \step_counter_next1_carry__1_n_3\ : STD_LOGIC;
  signal \step_counter_next1_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \step_counter_next1_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \step_counter_next1_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \step_counter_next1_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \step_counter_next1_carry__2_n_0\ : STD_LOGIC;
  signal \step_counter_next1_carry__2_n_1\ : STD_LOGIC;
  signal \step_counter_next1_carry__2_n_2\ : STD_LOGIC;
  signal \step_counter_next1_carry__2_n_3\ : STD_LOGIC;
  signal \step_counter_next1_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \step_counter_next1_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \step_counter_next1_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \step_counter_next1_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \step_counter_next1_carry__3_n_0\ : STD_LOGIC;
  signal \step_counter_next1_carry__3_n_1\ : STD_LOGIC;
  signal \step_counter_next1_carry__3_n_2\ : STD_LOGIC;
  signal \step_counter_next1_carry__3_n_3\ : STD_LOGIC;
  signal \step_counter_next1_carry__4_i_1_n_0\ : STD_LOGIC;
  signal \step_counter_next1_carry__4_i_2_n_0\ : STD_LOGIC;
  signal \step_counter_next1_carry__4_n_2\ : STD_LOGIC;
  signal \step_counter_next1_carry__4_n_3\ : STD_LOGIC;
  signal step_counter_next1_carry_i_1_n_0 : STD_LOGIC;
  signal step_counter_next1_carry_i_2_n_0 : STD_LOGIC;
  signal step_counter_next1_carry_i_3_n_0 : STD_LOGIC;
  signal step_counter_next1_carry_i_4_n_0 : STD_LOGIC;
  signal step_counter_next1_carry_n_0 : STD_LOGIC;
  signal step_counter_next1_carry_n_1 : STD_LOGIC;
  signal step_counter_next1_carry_n_2 : STD_LOGIC;
  signal step_counter_next1_carry_n_3 : STD_LOGIC;
  signal \step_counter_next[3]_i_2_n_0\ : STD_LOGIC;
  signal \step_counter_next_reg[11]_i_1_n_0\ : STD_LOGIC;
  signal \step_counter_next_reg[11]_i_1_n_1\ : STD_LOGIC;
  signal \step_counter_next_reg[11]_i_1_n_2\ : STD_LOGIC;
  signal \step_counter_next_reg[11]_i_1_n_3\ : STD_LOGIC;
  signal \step_counter_next_reg[15]_i_1_n_0\ : STD_LOGIC;
  signal \step_counter_next_reg[15]_i_1_n_1\ : STD_LOGIC;
  signal \step_counter_next_reg[15]_i_1_n_2\ : STD_LOGIC;
  signal \step_counter_next_reg[15]_i_1_n_3\ : STD_LOGIC;
  signal \step_counter_next_reg[19]_i_1_n_0\ : STD_LOGIC;
  signal \step_counter_next_reg[19]_i_1_n_1\ : STD_LOGIC;
  signal \step_counter_next_reg[19]_i_1_n_2\ : STD_LOGIC;
  signal \step_counter_next_reg[19]_i_1_n_3\ : STD_LOGIC;
  signal \step_counter_next_reg[23]_i_1_n_0\ : STD_LOGIC;
  signal \step_counter_next_reg[23]_i_1_n_1\ : STD_LOGIC;
  signal \step_counter_next_reg[23]_i_1_n_2\ : STD_LOGIC;
  signal \step_counter_next_reg[23]_i_1_n_3\ : STD_LOGIC;
  signal \step_counter_next_reg[27]_i_1_n_0\ : STD_LOGIC;
  signal \step_counter_next_reg[27]_i_1_n_1\ : STD_LOGIC;
  signal \step_counter_next_reg[27]_i_1_n_2\ : STD_LOGIC;
  signal \step_counter_next_reg[27]_i_1_n_3\ : STD_LOGIC;
  signal \step_counter_next_reg[31]_i_1_n_1\ : STD_LOGIC;
  signal \step_counter_next_reg[31]_i_1_n_2\ : STD_LOGIC;
  signal \step_counter_next_reg[31]_i_1_n_3\ : STD_LOGIC;
  signal \step_counter_next_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \step_counter_next_reg[3]_i_1_n_1\ : STD_LOGIC;
  signal \step_counter_next_reg[3]_i_1_n_2\ : STD_LOGIC;
  signal \step_counter_next_reg[3]_i_1_n_3\ : STD_LOGIC;
  signal \step_counter_next_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \step_counter_next_reg[7]_i_1_n_1\ : STD_LOGIC;
  signal \step_counter_next_reg[7]_i_1_n_2\ : STD_LOGIC;
  signal \step_counter_next_reg[7]_i_1_n_3\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[0]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[10]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[11]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[12]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[13]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[14]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[15]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[16]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[17]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[18]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[19]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[1]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[20]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[21]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[22]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[23]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[24]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[25]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[26]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[27]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[28]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[29]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[2]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[30]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[31]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[3]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[4]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[5]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[6]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[7]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[8]\ : STD_LOGIC;
  signal \step_counter_next_reg_n_0_[9]\ : STD_LOGIC;
  signal step_size_local : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal step_size_local0 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \step_size_local[12]_i_2_n_0\ : STD_LOGIC;
  signal \step_size_local[12]_i_3_n_0\ : STD_LOGIC;
  signal \step_size_local[12]_i_4_n_0\ : STD_LOGIC;
  signal \step_size_local[12]_i_5_n_0\ : STD_LOGIC;
  signal \step_size_local[16]_i_2_n_0\ : STD_LOGIC;
  signal \step_size_local[16]_i_3_n_0\ : STD_LOGIC;
  signal \step_size_local[16]_i_4_n_0\ : STD_LOGIC;
  signal \step_size_local[16]_i_5_n_0\ : STD_LOGIC;
  signal \step_size_local[20]_i_2_n_0\ : STD_LOGIC;
  signal \step_size_local[20]_i_3_n_0\ : STD_LOGIC;
  signal \step_size_local[20]_i_4_n_0\ : STD_LOGIC;
  signal \step_size_local[20]_i_5_n_0\ : STD_LOGIC;
  signal \step_size_local[24]_i_2_n_0\ : STD_LOGIC;
  signal \step_size_local[24]_i_3_n_0\ : STD_LOGIC;
  signal \step_size_local[24]_i_4_n_0\ : STD_LOGIC;
  signal \step_size_local[24]_i_5_n_0\ : STD_LOGIC;
  signal \step_size_local[28]_i_2_n_0\ : STD_LOGIC;
  signal \step_size_local[28]_i_3_n_0\ : STD_LOGIC;
  signal \step_size_local[28]_i_4_n_0\ : STD_LOGIC;
  signal \step_size_local[28]_i_5_n_0\ : STD_LOGIC;
  signal \step_size_local[31]_i_2_n_0\ : STD_LOGIC;
  signal \step_size_local[31]_i_3_n_0\ : STD_LOGIC;
  signal \step_size_local[4]_i_2_n_0\ : STD_LOGIC;
  signal \step_size_local[4]_i_3_n_0\ : STD_LOGIC;
  signal \step_size_local[4]_i_4_n_0\ : STD_LOGIC;
  signal \step_size_local[4]_i_5_n_0\ : STD_LOGIC;
  signal \step_size_local[8]_i_2_n_0\ : STD_LOGIC;
  signal \step_size_local[8]_i_3_n_0\ : STD_LOGIC;
  signal \step_size_local[8]_i_4_n_0\ : STD_LOGIC;
  signal \step_size_local[8]_i_5_n_0\ : STD_LOGIC;
  signal \step_size_local_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \step_size_local_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \step_size_local_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \step_size_local_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \step_size_local_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \step_size_local_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \step_size_local_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \step_size_local_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \step_size_local_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \step_size_local_reg[20]_i_1_n_1\ : STD_LOGIC;
  signal \step_size_local_reg[20]_i_1_n_2\ : STD_LOGIC;
  signal \step_size_local_reg[20]_i_1_n_3\ : STD_LOGIC;
  signal \step_size_local_reg[24]_i_1_n_0\ : STD_LOGIC;
  signal \step_size_local_reg[24]_i_1_n_1\ : STD_LOGIC;
  signal \step_size_local_reg[24]_i_1_n_2\ : STD_LOGIC;
  signal \step_size_local_reg[24]_i_1_n_3\ : STD_LOGIC;
  signal \step_size_local_reg[28]_i_1_n_0\ : STD_LOGIC;
  signal \step_size_local_reg[28]_i_1_n_1\ : STD_LOGIC;
  signal \step_size_local_reg[28]_i_1_n_2\ : STD_LOGIC;
  signal \step_size_local_reg[28]_i_1_n_3\ : STD_LOGIC;
  signal \step_size_local_reg[31]_i_1_n_2\ : STD_LOGIC;
  signal \step_size_local_reg[31]_i_1_n_3\ : STD_LOGIC;
  signal \step_size_local_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \step_size_local_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \step_size_local_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \step_size_local_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \step_size_local_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \step_size_local_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \step_size_local_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \step_size_local_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \NLW_step_counter_local_next0_carry__14_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_step_counter_local_next0_carry__14_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal NLW_step_counter_next1_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_step_counter_next1_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_step_counter_next1_carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_step_counter_next1_carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_step_counter_next1_carry__3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_step_counter_next1_carry__4_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_step_counter_next1_carry__4_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_step_counter_next_reg[31]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_step_size_local_reg[31]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_step_size_local_reg[31]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of step_counter_local_next0_carry : label is 35;
  attribute ADDER_THRESHOLD of \step_counter_local_next0_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \step_counter_local_next0_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \step_counter_local_next0_carry__10\ : label is 35;
  attribute ADDER_THRESHOLD of \step_counter_local_next0_carry__11\ : label is 35;
  attribute ADDER_THRESHOLD of \step_counter_local_next0_carry__12\ : label is 35;
  attribute ADDER_THRESHOLD of \step_counter_local_next0_carry__13\ : label is 35;
  attribute ADDER_THRESHOLD of \step_counter_local_next0_carry__14\ : label is 35;
  attribute ADDER_THRESHOLD of \step_counter_local_next0_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \step_counter_local_next0_carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \step_counter_local_next0_carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \step_counter_local_next0_carry__5\ : label is 35;
  attribute ADDER_THRESHOLD of \step_counter_local_next0_carry__6\ : label is 35;
  attribute ADDER_THRESHOLD of \step_counter_local_next0_carry__7\ : label is 35;
  attribute ADDER_THRESHOLD of \step_counter_local_next0_carry__8\ : label is 35;
  attribute ADDER_THRESHOLD of \step_counter_local_next0_carry__9\ : label is 35;
  attribute ADDER_THRESHOLD of \step_counter_next_reg[11]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \step_counter_next_reg[15]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \step_counter_next_reg[19]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \step_counter_next_reg[23]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \step_counter_next_reg[27]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \step_counter_next_reg[31]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \step_counter_next_reg[3]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \step_counter_next_reg[7]_i_1\ : label is 35;
begin
  step_counter(31 downto 0) <= \^step_counter\(31 downto 0);
step_counter_local_next0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => step_counter_local_next0_carry_n_0,
      CO(2) => step_counter_local_next0_carry_n_1,
      CO(1) => step_counter_local_next0_carry_n_2,
      CO(0) => step_counter_local_next0_carry_n_3,
      CYINIT => step_counter_local(0),
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => p_1_in(4 downto 1),
      S(3 downto 0) => step_counter_local(4 downto 1)
    );
\step_counter_local_next0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => step_counter_local_next0_carry_n_0,
      CO(3) => \step_counter_local_next0_carry__0_n_0\,
      CO(2) => \step_counter_local_next0_carry__0_n_1\,
      CO(1) => \step_counter_local_next0_carry__0_n_2\,
      CO(0) => \step_counter_local_next0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => p_1_in(8 downto 5),
      S(3 downto 0) => step_counter_local(8 downto 5)
    );
\step_counter_local_next0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_counter_local_next0_carry__0_n_0\,
      CO(3) => \step_counter_local_next0_carry__1_n_0\,
      CO(2) => \step_counter_local_next0_carry__1_n_1\,
      CO(1) => \step_counter_local_next0_carry__1_n_2\,
      CO(0) => \step_counter_local_next0_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => p_1_in(12 downto 9),
      S(3 downto 0) => step_counter_local(12 downto 9)
    );
\step_counter_local_next0_carry__10\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_counter_local_next0_carry__9_n_0\,
      CO(3) => \step_counter_local_next0_carry__10_n_0\,
      CO(2) => \step_counter_local_next0_carry__10_n_1\,
      CO(1) => \step_counter_local_next0_carry__10_n_2\,
      CO(0) => \step_counter_local_next0_carry__10_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => p_1_in(48 downto 45),
      S(3 downto 0) => step_counter_local(48 downto 45)
    );
\step_counter_local_next0_carry__11\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_counter_local_next0_carry__10_n_0\,
      CO(3) => \step_counter_local_next0_carry__11_n_0\,
      CO(2) => \step_counter_local_next0_carry__11_n_1\,
      CO(1) => \step_counter_local_next0_carry__11_n_2\,
      CO(0) => \step_counter_local_next0_carry__11_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => p_1_in(52 downto 49),
      S(3 downto 0) => step_counter_local(52 downto 49)
    );
\step_counter_local_next0_carry__12\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_counter_local_next0_carry__11_n_0\,
      CO(3) => \step_counter_local_next0_carry__12_n_0\,
      CO(2) => \step_counter_local_next0_carry__12_n_1\,
      CO(1) => \step_counter_local_next0_carry__12_n_2\,
      CO(0) => \step_counter_local_next0_carry__12_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => p_1_in(56 downto 53),
      S(3 downto 0) => step_counter_local(56 downto 53)
    );
\step_counter_local_next0_carry__13\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_counter_local_next0_carry__12_n_0\,
      CO(3) => \step_counter_local_next0_carry__13_n_0\,
      CO(2) => \step_counter_local_next0_carry__13_n_1\,
      CO(1) => \step_counter_local_next0_carry__13_n_2\,
      CO(0) => \step_counter_local_next0_carry__13_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => p_1_in(60 downto 57),
      S(3 downto 0) => step_counter_local(60 downto 57)
    );
\step_counter_local_next0_carry__14\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_counter_local_next0_carry__13_n_0\,
      CO(3 downto 2) => \NLW_step_counter_local_next0_carry__14_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \step_counter_local_next0_carry__14_n_2\,
      CO(0) => \step_counter_local_next0_carry__14_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_step_counter_local_next0_carry__14_O_UNCONNECTED\(3),
      O(2 downto 0) => p_1_in(63 downto 61),
      S(3) => '0',
      S(2 downto 0) => step_counter_local(63 downto 61)
    );
\step_counter_local_next0_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_counter_local_next0_carry__1_n_0\,
      CO(3) => \step_counter_local_next0_carry__2_n_0\,
      CO(2) => \step_counter_local_next0_carry__2_n_1\,
      CO(1) => \step_counter_local_next0_carry__2_n_2\,
      CO(0) => \step_counter_local_next0_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => p_1_in(16 downto 13),
      S(3 downto 0) => step_counter_local(16 downto 13)
    );
\step_counter_local_next0_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_counter_local_next0_carry__2_n_0\,
      CO(3) => \step_counter_local_next0_carry__3_n_0\,
      CO(2) => \step_counter_local_next0_carry__3_n_1\,
      CO(1) => \step_counter_local_next0_carry__3_n_2\,
      CO(0) => \step_counter_local_next0_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => p_1_in(20 downto 17),
      S(3 downto 0) => step_counter_local(20 downto 17)
    );
\step_counter_local_next0_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_counter_local_next0_carry__3_n_0\,
      CO(3) => \step_counter_local_next0_carry__4_n_0\,
      CO(2) => \step_counter_local_next0_carry__4_n_1\,
      CO(1) => \step_counter_local_next0_carry__4_n_2\,
      CO(0) => \step_counter_local_next0_carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => p_1_in(24 downto 21),
      S(3 downto 0) => step_counter_local(24 downto 21)
    );
\step_counter_local_next0_carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_counter_local_next0_carry__4_n_0\,
      CO(3) => \step_counter_local_next0_carry__5_n_0\,
      CO(2) => \step_counter_local_next0_carry__5_n_1\,
      CO(1) => \step_counter_local_next0_carry__5_n_2\,
      CO(0) => \step_counter_local_next0_carry__5_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => p_1_in(28 downto 25),
      S(3 downto 0) => step_counter_local(28 downto 25)
    );
\step_counter_local_next0_carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_counter_local_next0_carry__5_n_0\,
      CO(3) => \step_counter_local_next0_carry__6_n_0\,
      CO(2) => \step_counter_local_next0_carry__6_n_1\,
      CO(1) => \step_counter_local_next0_carry__6_n_2\,
      CO(0) => \step_counter_local_next0_carry__6_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => p_1_in(32 downto 29),
      S(3 downto 0) => step_counter_local(32 downto 29)
    );
\step_counter_local_next0_carry__7\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_counter_local_next0_carry__6_n_0\,
      CO(3) => \step_counter_local_next0_carry__7_n_0\,
      CO(2) => \step_counter_local_next0_carry__7_n_1\,
      CO(1) => \step_counter_local_next0_carry__7_n_2\,
      CO(0) => \step_counter_local_next0_carry__7_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => p_1_in(36 downto 33),
      S(3 downto 0) => step_counter_local(36 downto 33)
    );
\step_counter_local_next0_carry__8\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_counter_local_next0_carry__7_n_0\,
      CO(3) => \step_counter_local_next0_carry__8_n_0\,
      CO(2) => \step_counter_local_next0_carry__8_n_1\,
      CO(1) => \step_counter_local_next0_carry__8_n_2\,
      CO(0) => \step_counter_local_next0_carry__8_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => p_1_in(40 downto 37),
      S(3 downto 0) => step_counter_local(40 downto 37)
    );
\step_counter_local_next0_carry__9\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_counter_local_next0_carry__8_n_0\,
      CO(3) => \step_counter_local_next0_carry__9_n_0\,
      CO(2) => \step_counter_local_next0_carry__9_n_1\,
      CO(1) => \step_counter_local_next0_carry__9_n_2\,
      CO(0) => \step_counter_local_next0_carry__9_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => p_1_in(44 downto 41),
      S(3 downto 0) => step_counter_local(44 downto 41)
    );
\step_counter_local_next[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => step_counter_local(0),
      O => p_1_in(0)
    );
\step_counter_local_next[63]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \step_counter_next1_carry__4_n_2\,
      I1 => aresetn,
      O => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(0),
      Q => step_counter_local_next(0),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(10),
      Q => step_counter_local_next(10),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(11),
      Q => step_counter_local_next(11),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(12),
      Q => step_counter_local_next(12),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(13),
      Q => step_counter_local_next(13),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(14),
      Q => step_counter_local_next(14),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(15),
      Q => step_counter_local_next(15),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(16),
      Q => step_counter_local_next(16),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(17),
      Q => step_counter_local_next(17),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(18),
      Q => step_counter_local_next(18),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(19),
      Q => step_counter_local_next(19),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(1),
      Q => step_counter_local_next(1),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(20),
      Q => step_counter_local_next(20),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(21),
      Q => step_counter_local_next(21),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(22),
      Q => step_counter_local_next(22),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(23),
      Q => step_counter_local_next(23),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(24),
      Q => step_counter_local_next(24),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(25),
      Q => step_counter_local_next(25),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(26),
      Q => step_counter_local_next(26),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(27),
      Q => step_counter_local_next(27),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(28),
      Q => step_counter_local_next(28),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(29),
      Q => step_counter_local_next(29),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(2),
      Q => step_counter_local_next(2),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(30),
      Q => step_counter_local_next(30),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(31),
      Q => step_counter_local_next(31),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[32]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(32),
      Q => step_counter_local_next(32),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[33]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(33),
      Q => step_counter_local_next(33),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[34]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(34),
      Q => step_counter_local_next(34),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[35]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(35),
      Q => step_counter_local_next(35),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[36]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(36),
      Q => step_counter_local_next(36),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[37]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(37),
      Q => step_counter_local_next(37),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[38]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(38),
      Q => step_counter_local_next(38),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[39]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(39),
      Q => step_counter_local_next(39),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(3),
      Q => step_counter_local_next(3),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[40]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(40),
      Q => step_counter_local_next(40),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[41]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(41),
      Q => step_counter_local_next(41),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[42]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(42),
      Q => step_counter_local_next(42),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[43]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(43),
      Q => step_counter_local_next(43),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[44]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(44),
      Q => step_counter_local_next(44),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[45]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(45),
      Q => step_counter_local_next(45),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[46]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(46),
      Q => step_counter_local_next(46),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[47]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(47),
      Q => step_counter_local_next(47),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[48]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(48),
      Q => step_counter_local_next(48),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[49]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(49),
      Q => step_counter_local_next(49),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(4),
      Q => step_counter_local_next(4),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[50]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(50),
      Q => step_counter_local_next(50),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[51]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(51),
      Q => step_counter_local_next(51),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[52]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(52),
      Q => step_counter_local_next(52),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[53]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(53),
      Q => step_counter_local_next(53),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[54]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(54),
      Q => step_counter_local_next(54),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[55]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(55),
      Q => step_counter_local_next(55),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[56]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(56),
      Q => step_counter_local_next(56),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[57]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(57),
      Q => step_counter_local_next(57),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[58]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(58),
      Q => step_counter_local_next(58),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[59]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(59),
      Q => step_counter_local_next(59),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(5),
      Q => step_counter_local_next(5),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[60]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(60),
      Q => step_counter_local_next(60),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[61]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(61),
      Q => step_counter_local_next(61),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[62]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(62),
      Q => step_counter_local_next(62),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[63]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(63),
      Q => step_counter_local_next(63),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(6),
      Q => step_counter_local_next(6),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(7),
      Q => step_counter_local_next(7),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(8),
      Q => step_counter_local_next(8),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_next_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(9),
      Q => step_counter_local_next(9),
      R => \step_counter_local_next[63]_i_1_n_0\
    );
\step_counter_local_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(0),
      Q => step_counter_local(0),
      R => p_0_in
    );
\step_counter_local_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(10),
      Q => step_counter_local(10),
      R => p_0_in
    );
\step_counter_local_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(11),
      Q => step_counter_local(11),
      R => p_0_in
    );
\step_counter_local_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(12),
      Q => step_counter_local(12),
      R => p_0_in
    );
\step_counter_local_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(13),
      Q => step_counter_local(13),
      R => p_0_in
    );
\step_counter_local_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(14),
      Q => step_counter_local(14),
      R => p_0_in
    );
\step_counter_local_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(15),
      Q => step_counter_local(15),
      R => p_0_in
    );
\step_counter_local_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(16),
      Q => step_counter_local(16),
      R => p_0_in
    );
\step_counter_local_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(17),
      Q => step_counter_local(17),
      R => p_0_in
    );
\step_counter_local_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(18),
      Q => step_counter_local(18),
      R => p_0_in
    );
\step_counter_local_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(19),
      Q => step_counter_local(19),
      R => p_0_in
    );
\step_counter_local_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(1),
      Q => step_counter_local(1),
      R => p_0_in
    );
\step_counter_local_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(20),
      Q => step_counter_local(20),
      R => p_0_in
    );
\step_counter_local_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(21),
      Q => step_counter_local(21),
      R => p_0_in
    );
\step_counter_local_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(22),
      Q => step_counter_local(22),
      R => p_0_in
    );
\step_counter_local_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(23),
      Q => step_counter_local(23),
      R => p_0_in
    );
\step_counter_local_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(24),
      Q => step_counter_local(24),
      R => p_0_in
    );
\step_counter_local_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(25),
      Q => step_counter_local(25),
      R => p_0_in
    );
\step_counter_local_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(26),
      Q => step_counter_local(26),
      R => p_0_in
    );
\step_counter_local_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(27),
      Q => step_counter_local(27),
      R => p_0_in
    );
\step_counter_local_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(28),
      Q => step_counter_local(28),
      R => p_0_in
    );
\step_counter_local_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(29),
      Q => step_counter_local(29),
      R => p_0_in
    );
\step_counter_local_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(2),
      Q => step_counter_local(2),
      R => p_0_in
    );
\step_counter_local_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(30),
      Q => step_counter_local(30),
      R => p_0_in
    );
\step_counter_local_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(31),
      Q => step_counter_local(31),
      R => p_0_in
    );
\step_counter_local_reg[32]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(32),
      Q => step_counter_local(32),
      R => p_0_in
    );
\step_counter_local_reg[33]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(33),
      Q => step_counter_local(33),
      R => p_0_in
    );
\step_counter_local_reg[34]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(34),
      Q => step_counter_local(34),
      R => p_0_in
    );
\step_counter_local_reg[35]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(35),
      Q => step_counter_local(35),
      R => p_0_in
    );
\step_counter_local_reg[36]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(36),
      Q => step_counter_local(36),
      R => p_0_in
    );
\step_counter_local_reg[37]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(37),
      Q => step_counter_local(37),
      R => p_0_in
    );
\step_counter_local_reg[38]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(38),
      Q => step_counter_local(38),
      R => p_0_in
    );
\step_counter_local_reg[39]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(39),
      Q => step_counter_local(39),
      R => p_0_in
    );
\step_counter_local_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(3),
      Q => step_counter_local(3),
      R => p_0_in
    );
\step_counter_local_reg[40]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(40),
      Q => step_counter_local(40),
      R => p_0_in
    );
\step_counter_local_reg[41]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(41),
      Q => step_counter_local(41),
      R => p_0_in
    );
\step_counter_local_reg[42]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(42),
      Q => step_counter_local(42),
      R => p_0_in
    );
\step_counter_local_reg[43]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(43),
      Q => step_counter_local(43),
      R => p_0_in
    );
\step_counter_local_reg[44]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(44),
      Q => step_counter_local(44),
      R => p_0_in
    );
\step_counter_local_reg[45]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(45),
      Q => step_counter_local(45),
      R => p_0_in
    );
\step_counter_local_reg[46]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(46),
      Q => step_counter_local(46),
      R => p_0_in
    );
\step_counter_local_reg[47]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(47),
      Q => step_counter_local(47),
      R => p_0_in
    );
\step_counter_local_reg[48]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(48),
      Q => step_counter_local(48),
      R => p_0_in
    );
\step_counter_local_reg[49]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(49),
      Q => step_counter_local(49),
      R => p_0_in
    );
\step_counter_local_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(4),
      Q => step_counter_local(4),
      R => p_0_in
    );
\step_counter_local_reg[50]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(50),
      Q => step_counter_local(50),
      R => p_0_in
    );
\step_counter_local_reg[51]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(51),
      Q => step_counter_local(51),
      R => p_0_in
    );
\step_counter_local_reg[52]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(52),
      Q => step_counter_local(52),
      R => p_0_in
    );
\step_counter_local_reg[53]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(53),
      Q => step_counter_local(53),
      R => p_0_in
    );
\step_counter_local_reg[54]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(54),
      Q => step_counter_local(54),
      R => p_0_in
    );
\step_counter_local_reg[55]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(55),
      Q => step_counter_local(55),
      R => p_0_in
    );
\step_counter_local_reg[56]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(56),
      Q => step_counter_local(56),
      R => p_0_in
    );
\step_counter_local_reg[57]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(57),
      Q => step_counter_local(57),
      R => p_0_in
    );
\step_counter_local_reg[58]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(58),
      Q => step_counter_local(58),
      R => p_0_in
    );
\step_counter_local_reg[59]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(59),
      Q => step_counter_local(59),
      R => p_0_in
    );
\step_counter_local_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(5),
      Q => step_counter_local(5),
      R => p_0_in
    );
\step_counter_local_reg[60]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(60),
      Q => step_counter_local(60),
      R => p_0_in
    );
\step_counter_local_reg[61]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(61),
      Q => step_counter_local(61),
      R => p_0_in
    );
\step_counter_local_reg[62]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(62),
      Q => step_counter_local(62),
      R => p_0_in
    );
\step_counter_local_reg[63]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(63),
      Q => step_counter_local(63),
      R => p_0_in
    );
\step_counter_local_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(6),
      Q => step_counter_local(6),
      R => p_0_in
    );
\step_counter_local_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(7),
      Q => step_counter_local(7),
      R => p_0_in
    );
\step_counter_local_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(8),
      Q => step_counter_local(8),
      R => p_0_in
    );
\step_counter_local_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_local_next(9),
      Q => step_counter_local(9),
      R => p_0_in
    );
step_counter_next1_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => step_counter_next1_carry_n_0,
      CO(2) => step_counter_next1_carry_n_1,
      CO(1) => step_counter_next1_carry_n_2,
      CO(0) => step_counter_next1_carry_n_3,
      CYINIT => '1',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => NLW_step_counter_next1_carry_O_UNCONNECTED(3 downto 0),
      S(3) => step_counter_next1_carry_i_1_n_0,
      S(2) => step_counter_next1_carry_i_2_n_0,
      S(1) => step_counter_next1_carry_i_3_n_0,
      S(0) => step_counter_next1_carry_i_4_n_0
    );
\step_counter_next1_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => step_counter_next1_carry_n_0,
      CO(3) => \step_counter_next1_carry__0_n_0\,
      CO(2) => \step_counter_next1_carry__0_n_1\,
      CO(1) => \step_counter_next1_carry__0_n_2\,
      CO(0) => \step_counter_next1_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_step_counter_next1_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \step_counter_next1_carry__0_i_1_n_0\,
      S(2) => \step_counter_next1_carry__0_i_2_n_0\,
      S(1) => \step_counter_next1_carry__0_i_3_n_0\,
      S(0) => \step_counter_next1_carry__0_i_4_n_0\
    );
\step_counter_next1_carry__0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => step_counter_local(21),
      I1 => step_size_local(21),
      I2 => step_size_local(23),
      I3 => step_counter_local(23),
      I4 => step_size_local(22),
      I5 => step_counter_local(22),
      O => \step_counter_next1_carry__0_i_1_n_0\
    );
\step_counter_next1_carry__0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => step_counter_local(18),
      I1 => step_size_local(18),
      I2 => step_size_local(20),
      I3 => step_counter_local(20),
      I4 => step_size_local(19),
      I5 => step_counter_local(19),
      O => \step_counter_next1_carry__0_i_2_n_0\
    );
\step_counter_next1_carry__0_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => step_counter_local(15),
      I1 => step_size_local(15),
      I2 => step_size_local(17),
      I3 => step_counter_local(17),
      I4 => step_size_local(16),
      I5 => step_counter_local(16),
      O => \step_counter_next1_carry__0_i_3_n_0\
    );
\step_counter_next1_carry__0_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => step_counter_local(12),
      I1 => step_size_local(12),
      I2 => step_size_local(14),
      I3 => step_counter_local(14),
      I4 => step_size_local(13),
      I5 => step_counter_local(13),
      O => \step_counter_next1_carry__0_i_4_n_0\
    );
\step_counter_next1_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_counter_next1_carry__0_n_0\,
      CO(3) => \step_counter_next1_carry__1_n_0\,
      CO(2) => \step_counter_next1_carry__1_n_1\,
      CO(1) => \step_counter_next1_carry__1_n_2\,
      CO(0) => \step_counter_next1_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_step_counter_next1_carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => \step_counter_next1_carry__1_i_1_n_0\,
      S(2) => \step_counter_next1_carry__1_i_2_n_0\,
      S(1) => \step_counter_next1_carry__1_i_3_n_0\,
      S(0) => \step_counter_next1_carry__1_i_4_n_0\
    );
\step_counter_next1_carry__1_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => step_counter_local(35),
      I1 => step_counter_local(34),
      I2 => step_counter_local(33),
      O => \step_counter_next1_carry__1_i_1_n_0\
    );
\step_counter_next1_carry__1_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"09000009"
    )
        port map (
      I0 => step_counter_local(30),
      I1 => step_size_local(30),
      I2 => step_counter_local(32),
      I3 => step_size_local(31),
      I4 => step_counter_local(31),
      O => \step_counter_next1_carry__1_i_2_n_0\
    );
\step_counter_next1_carry__1_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => step_counter_local(27),
      I1 => step_size_local(27),
      I2 => step_size_local(29),
      I3 => step_counter_local(29),
      I4 => step_size_local(28),
      I5 => step_counter_local(28),
      O => \step_counter_next1_carry__1_i_3_n_0\
    );
\step_counter_next1_carry__1_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => step_counter_local(24),
      I1 => step_size_local(24),
      I2 => step_size_local(26),
      I3 => step_counter_local(26),
      I4 => step_size_local(25),
      I5 => step_counter_local(25),
      O => \step_counter_next1_carry__1_i_4_n_0\
    );
\step_counter_next1_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_counter_next1_carry__1_n_0\,
      CO(3) => \step_counter_next1_carry__2_n_0\,
      CO(2) => \step_counter_next1_carry__2_n_1\,
      CO(1) => \step_counter_next1_carry__2_n_2\,
      CO(0) => \step_counter_next1_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_step_counter_next1_carry__2_O_UNCONNECTED\(3 downto 0),
      S(3) => \step_counter_next1_carry__2_i_1_n_0\,
      S(2) => \step_counter_next1_carry__2_i_2_n_0\,
      S(1) => \step_counter_next1_carry__2_i_3_n_0\,
      S(0) => \step_counter_next1_carry__2_i_4_n_0\
    );
\step_counter_next1_carry__2_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => step_counter_local(47),
      I1 => step_counter_local(46),
      I2 => step_counter_local(45),
      O => \step_counter_next1_carry__2_i_1_n_0\
    );
\step_counter_next1_carry__2_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => step_counter_local(44),
      I1 => step_counter_local(43),
      I2 => step_counter_local(42),
      O => \step_counter_next1_carry__2_i_2_n_0\
    );
\step_counter_next1_carry__2_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => step_counter_local(41),
      I1 => step_counter_local(40),
      I2 => step_counter_local(39),
      O => \step_counter_next1_carry__2_i_3_n_0\
    );
\step_counter_next1_carry__2_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => step_counter_local(38),
      I1 => step_counter_local(37),
      I2 => step_counter_local(36),
      O => \step_counter_next1_carry__2_i_4_n_0\
    );
\step_counter_next1_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_counter_next1_carry__2_n_0\,
      CO(3) => \step_counter_next1_carry__3_n_0\,
      CO(2) => \step_counter_next1_carry__3_n_1\,
      CO(1) => \step_counter_next1_carry__3_n_2\,
      CO(0) => \step_counter_next1_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_step_counter_next1_carry__3_O_UNCONNECTED\(3 downto 0),
      S(3) => \step_counter_next1_carry__3_i_1_n_0\,
      S(2) => \step_counter_next1_carry__3_i_2_n_0\,
      S(1) => \step_counter_next1_carry__3_i_3_n_0\,
      S(0) => \step_counter_next1_carry__3_i_4_n_0\
    );
\step_counter_next1_carry__3_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => step_counter_local(59),
      I1 => step_counter_local(58),
      I2 => step_counter_local(57),
      O => \step_counter_next1_carry__3_i_1_n_0\
    );
\step_counter_next1_carry__3_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => step_counter_local(56),
      I1 => step_counter_local(55),
      I2 => step_counter_local(54),
      O => \step_counter_next1_carry__3_i_2_n_0\
    );
\step_counter_next1_carry__3_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => step_counter_local(53),
      I1 => step_counter_local(52),
      I2 => step_counter_local(51),
      O => \step_counter_next1_carry__3_i_3_n_0\
    );
\step_counter_next1_carry__3_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => step_counter_local(50),
      I1 => step_counter_local(49),
      I2 => step_counter_local(48),
      O => \step_counter_next1_carry__3_i_4_n_0\
    );
\step_counter_next1_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_counter_next1_carry__3_n_0\,
      CO(3 downto 2) => \NLW_step_counter_next1_carry__4_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \step_counter_next1_carry__4_n_2\,
      CO(0) => \step_counter_next1_carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_step_counter_next1_carry__4_O_UNCONNECTED\(3 downto 0),
      S(3 downto 2) => B"00",
      S(1) => \step_counter_next1_carry__4_i_1_n_0\,
      S(0) => \step_counter_next1_carry__4_i_2_n_0\
    );
\step_counter_next1_carry__4_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => step_counter_local(63),
      O => \step_counter_next1_carry__4_i_1_n_0\
    );
\step_counter_next1_carry__4_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => step_counter_local(62),
      I1 => step_counter_local(61),
      I2 => step_counter_local(60),
      O => \step_counter_next1_carry__4_i_2_n_0\
    );
step_counter_next1_carry_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => step_counter_local(9),
      I1 => step_size_local(9),
      I2 => step_size_local(11),
      I3 => step_counter_local(11),
      I4 => step_size_local(10),
      I5 => step_counter_local(10),
      O => step_counter_next1_carry_i_1_n_0
    );
step_counter_next1_carry_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => step_counter_local(6),
      I1 => step_size_local(6),
      I2 => step_size_local(8),
      I3 => step_counter_local(8),
      I4 => step_size_local(7),
      I5 => step_counter_local(7),
      O => step_counter_next1_carry_i_2_n_0
    );
step_counter_next1_carry_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => step_counter_local(3),
      I1 => step_size_local(3),
      I2 => step_size_local(5),
      I3 => step_counter_local(5),
      I4 => step_size_local(4),
      I5 => step_counter_local(4),
      O => step_counter_next1_carry_i_3_n_0
    );
step_counter_next1_carry_i_4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => step_counter_local(0),
      I1 => step_size_local(0),
      I2 => step_size_local(2),
      I3 => step_counter_local(2),
      I4 => step_size_local(1),
      I5 => step_counter_local(1),
      O => step_counter_next1_carry_i_4_n_0
    );
\step_counter_next[3]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^step_counter\(0),
      I1 => \step_counter_next1_carry__4_n_2\,
      O => \step_counter_next[3]_i_2_n_0\
    );
\step_counter_next_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(0),
      Q => \step_counter_next_reg_n_0_[0]\,
      R => p_0_in
    );
\step_counter_next_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(10),
      Q => \step_counter_next_reg_n_0_[10]\,
      R => p_0_in
    );
\step_counter_next_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(11),
      Q => \step_counter_next_reg_n_0_[11]\,
      R => p_0_in
    );
\step_counter_next_reg[11]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_counter_next_reg[7]_i_1_n_0\,
      CO(3) => \step_counter_next_reg[11]_i_1_n_0\,
      CO(2) => \step_counter_next_reg[11]_i_1_n_1\,
      CO(1) => \step_counter_next_reg[11]_i_1_n_2\,
      CO(0) => \step_counter_next_reg[11]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => step_counter_next(11 downto 8),
      S(3 downto 0) => \^step_counter\(11 downto 8)
    );
\step_counter_next_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(12),
      Q => \step_counter_next_reg_n_0_[12]\,
      R => p_0_in
    );
\step_counter_next_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(13),
      Q => \step_counter_next_reg_n_0_[13]\,
      R => p_0_in
    );
\step_counter_next_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(14),
      Q => \step_counter_next_reg_n_0_[14]\,
      R => p_0_in
    );
\step_counter_next_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(15),
      Q => \step_counter_next_reg_n_0_[15]\,
      R => p_0_in
    );
\step_counter_next_reg[15]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_counter_next_reg[11]_i_1_n_0\,
      CO(3) => \step_counter_next_reg[15]_i_1_n_0\,
      CO(2) => \step_counter_next_reg[15]_i_1_n_1\,
      CO(1) => \step_counter_next_reg[15]_i_1_n_2\,
      CO(0) => \step_counter_next_reg[15]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => step_counter_next(15 downto 12),
      S(3 downto 0) => \^step_counter\(15 downto 12)
    );
\step_counter_next_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(16),
      Q => \step_counter_next_reg_n_0_[16]\,
      R => p_0_in
    );
\step_counter_next_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(17),
      Q => \step_counter_next_reg_n_0_[17]\,
      R => p_0_in
    );
\step_counter_next_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(18),
      Q => \step_counter_next_reg_n_0_[18]\,
      R => p_0_in
    );
\step_counter_next_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(19),
      Q => \step_counter_next_reg_n_0_[19]\,
      R => p_0_in
    );
\step_counter_next_reg[19]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_counter_next_reg[15]_i_1_n_0\,
      CO(3) => \step_counter_next_reg[19]_i_1_n_0\,
      CO(2) => \step_counter_next_reg[19]_i_1_n_1\,
      CO(1) => \step_counter_next_reg[19]_i_1_n_2\,
      CO(0) => \step_counter_next_reg[19]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => step_counter_next(19 downto 16),
      S(3 downto 0) => \^step_counter\(19 downto 16)
    );
\step_counter_next_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(1),
      Q => \step_counter_next_reg_n_0_[1]\,
      R => p_0_in
    );
\step_counter_next_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(20),
      Q => \step_counter_next_reg_n_0_[20]\,
      R => p_0_in
    );
\step_counter_next_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(21),
      Q => \step_counter_next_reg_n_0_[21]\,
      R => p_0_in
    );
\step_counter_next_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(22),
      Q => \step_counter_next_reg_n_0_[22]\,
      R => p_0_in
    );
\step_counter_next_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(23),
      Q => \step_counter_next_reg_n_0_[23]\,
      R => p_0_in
    );
\step_counter_next_reg[23]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_counter_next_reg[19]_i_1_n_0\,
      CO(3) => \step_counter_next_reg[23]_i_1_n_0\,
      CO(2) => \step_counter_next_reg[23]_i_1_n_1\,
      CO(1) => \step_counter_next_reg[23]_i_1_n_2\,
      CO(0) => \step_counter_next_reg[23]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => step_counter_next(23 downto 20),
      S(3 downto 0) => \^step_counter\(23 downto 20)
    );
\step_counter_next_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(24),
      Q => \step_counter_next_reg_n_0_[24]\,
      R => p_0_in
    );
\step_counter_next_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(25),
      Q => \step_counter_next_reg_n_0_[25]\,
      R => p_0_in
    );
\step_counter_next_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(26),
      Q => \step_counter_next_reg_n_0_[26]\,
      R => p_0_in
    );
\step_counter_next_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(27),
      Q => \step_counter_next_reg_n_0_[27]\,
      R => p_0_in
    );
\step_counter_next_reg[27]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_counter_next_reg[23]_i_1_n_0\,
      CO(3) => \step_counter_next_reg[27]_i_1_n_0\,
      CO(2) => \step_counter_next_reg[27]_i_1_n_1\,
      CO(1) => \step_counter_next_reg[27]_i_1_n_2\,
      CO(0) => \step_counter_next_reg[27]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => step_counter_next(27 downto 24),
      S(3 downto 0) => \^step_counter\(27 downto 24)
    );
\step_counter_next_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(28),
      Q => \step_counter_next_reg_n_0_[28]\,
      R => p_0_in
    );
\step_counter_next_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(29),
      Q => \step_counter_next_reg_n_0_[29]\,
      R => p_0_in
    );
\step_counter_next_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(2),
      Q => \step_counter_next_reg_n_0_[2]\,
      R => p_0_in
    );
\step_counter_next_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(30),
      Q => \step_counter_next_reg_n_0_[30]\,
      R => p_0_in
    );
\step_counter_next_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(31),
      Q => \step_counter_next_reg_n_0_[31]\,
      R => p_0_in
    );
\step_counter_next_reg[31]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_counter_next_reg[27]_i_1_n_0\,
      CO(3) => \NLW_step_counter_next_reg[31]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \step_counter_next_reg[31]_i_1_n_1\,
      CO(1) => \step_counter_next_reg[31]_i_1_n_2\,
      CO(0) => \step_counter_next_reg[31]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => step_counter_next(31 downto 28),
      S(3 downto 0) => \^step_counter\(31 downto 28)
    );
\step_counter_next_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(3),
      Q => \step_counter_next_reg_n_0_[3]\,
      R => p_0_in
    );
\step_counter_next_reg[3]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \step_counter_next_reg[3]_i_1_n_0\,
      CO(2) => \step_counter_next_reg[3]_i_1_n_1\,
      CO(1) => \step_counter_next_reg[3]_i_1_n_2\,
      CO(0) => \step_counter_next_reg[3]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \^step_counter\(0),
      O(3 downto 0) => step_counter_next(3 downto 0),
      S(3 downto 1) => \^step_counter\(3 downto 1),
      S(0) => \step_counter_next[3]_i_2_n_0\
    );
\step_counter_next_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(4),
      Q => \step_counter_next_reg_n_0_[4]\,
      R => p_0_in
    );
\step_counter_next_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(5),
      Q => \step_counter_next_reg_n_0_[5]\,
      R => p_0_in
    );
\step_counter_next_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(6),
      Q => \step_counter_next_reg_n_0_[6]\,
      R => p_0_in
    );
\step_counter_next_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(7),
      Q => \step_counter_next_reg_n_0_[7]\,
      R => p_0_in
    );
\step_counter_next_reg[7]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_counter_next_reg[3]_i_1_n_0\,
      CO(3) => \step_counter_next_reg[7]_i_1_n_0\,
      CO(2) => \step_counter_next_reg[7]_i_1_n_1\,
      CO(1) => \step_counter_next_reg[7]_i_1_n_2\,
      CO(0) => \step_counter_next_reg[7]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => step_counter_next(7 downto 4),
      S(3 downto 0) => \^step_counter\(7 downto 4)
    );
\step_counter_next_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(8),
      Q => \step_counter_next_reg_n_0_[8]\,
      R => p_0_in
    );
\step_counter_next_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => step_counter_next(9),
      Q => \step_counter_next_reg_n_0_[9]\,
      R => p_0_in
    );
\step_counter_reg[31]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => aresetn,
      O => p_0_in
    );
\step_counter_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[0]\,
      Q => \^step_counter\(0),
      R => p_0_in
    );
\step_counter_reg_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[10]\,
      Q => \^step_counter\(10),
      R => p_0_in
    );
\step_counter_reg_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[11]\,
      Q => \^step_counter\(11),
      R => p_0_in
    );
\step_counter_reg_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[12]\,
      Q => \^step_counter\(12),
      R => p_0_in
    );
\step_counter_reg_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[13]\,
      Q => \^step_counter\(13),
      R => p_0_in
    );
\step_counter_reg_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[14]\,
      Q => \^step_counter\(14),
      R => p_0_in
    );
\step_counter_reg_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[15]\,
      Q => \^step_counter\(15),
      R => p_0_in
    );
\step_counter_reg_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[16]\,
      Q => \^step_counter\(16),
      R => p_0_in
    );
\step_counter_reg_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[17]\,
      Q => \^step_counter\(17),
      R => p_0_in
    );
\step_counter_reg_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[18]\,
      Q => \^step_counter\(18),
      R => p_0_in
    );
\step_counter_reg_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[19]\,
      Q => \^step_counter\(19),
      R => p_0_in
    );
\step_counter_reg_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[1]\,
      Q => \^step_counter\(1),
      R => p_0_in
    );
\step_counter_reg_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[20]\,
      Q => \^step_counter\(20),
      R => p_0_in
    );
\step_counter_reg_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[21]\,
      Q => \^step_counter\(21),
      R => p_0_in
    );
\step_counter_reg_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[22]\,
      Q => \^step_counter\(22),
      R => p_0_in
    );
\step_counter_reg_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[23]\,
      Q => \^step_counter\(23),
      R => p_0_in
    );
\step_counter_reg_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[24]\,
      Q => \^step_counter\(24),
      R => p_0_in
    );
\step_counter_reg_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[25]\,
      Q => \^step_counter\(25),
      R => p_0_in
    );
\step_counter_reg_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[26]\,
      Q => \^step_counter\(26),
      R => p_0_in
    );
\step_counter_reg_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[27]\,
      Q => \^step_counter\(27),
      R => p_0_in
    );
\step_counter_reg_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[28]\,
      Q => \^step_counter\(28),
      R => p_0_in
    );
\step_counter_reg_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[29]\,
      Q => \^step_counter\(29),
      R => p_0_in
    );
\step_counter_reg_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[2]\,
      Q => \^step_counter\(2),
      R => p_0_in
    );
\step_counter_reg_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[30]\,
      Q => \^step_counter\(30),
      R => p_0_in
    );
\step_counter_reg_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[31]\,
      Q => \^step_counter\(31),
      R => p_0_in
    );
\step_counter_reg_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[3]\,
      Q => \^step_counter\(3),
      R => p_0_in
    );
\step_counter_reg_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[4]\,
      Q => \^step_counter\(4),
      R => p_0_in
    );
\step_counter_reg_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[5]\,
      Q => \^step_counter\(5),
      R => p_0_in
    );
\step_counter_reg_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[6]\,
      Q => \^step_counter\(6),
      R => p_0_in
    );
\step_counter_reg_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[7]\,
      Q => \^step_counter\(7),
      R => p_0_in
    );
\step_counter_reg_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[8]\,
      Q => \^step_counter\(8),
      R => p_0_in
    );
\step_counter_reg_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \step_counter_next_reg_n_0_[9]\,
      Q => \^step_counter\(9),
      R => p_0_in
    );
\step_size_local[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(0),
      O => step_size_local0(0)
    );
\step_size_local[12]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(12),
      O => \step_size_local[12]_i_2_n_0\
    );
\step_size_local[12]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(11),
      O => \step_size_local[12]_i_3_n_0\
    );
\step_size_local[12]_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(10),
      O => \step_size_local[12]_i_4_n_0\
    );
\step_size_local[12]_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(9),
      O => \step_size_local[12]_i_5_n_0\
    );
\step_size_local[16]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(16),
      O => \step_size_local[16]_i_2_n_0\
    );
\step_size_local[16]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(15),
      O => \step_size_local[16]_i_3_n_0\
    );
\step_size_local[16]_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(14),
      O => \step_size_local[16]_i_4_n_0\
    );
\step_size_local[16]_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(13),
      O => \step_size_local[16]_i_5_n_0\
    );
\step_size_local[20]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(20),
      O => \step_size_local[20]_i_2_n_0\
    );
\step_size_local[20]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(19),
      O => \step_size_local[20]_i_3_n_0\
    );
\step_size_local[20]_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(18),
      O => \step_size_local[20]_i_4_n_0\
    );
\step_size_local[20]_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(17),
      O => \step_size_local[20]_i_5_n_0\
    );
\step_size_local[24]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(24),
      O => \step_size_local[24]_i_2_n_0\
    );
\step_size_local[24]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(23),
      O => \step_size_local[24]_i_3_n_0\
    );
\step_size_local[24]_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(22),
      O => \step_size_local[24]_i_4_n_0\
    );
\step_size_local[24]_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(21),
      O => \step_size_local[24]_i_5_n_0\
    );
\step_size_local[28]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(28),
      O => \step_size_local[28]_i_2_n_0\
    );
\step_size_local[28]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(27),
      O => \step_size_local[28]_i_3_n_0\
    );
\step_size_local[28]_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(26),
      O => \step_size_local[28]_i_4_n_0\
    );
\step_size_local[28]_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(25),
      O => \step_size_local[28]_i_5_n_0\
    );
\step_size_local[31]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(30),
      O => \step_size_local[31]_i_2_n_0\
    );
\step_size_local[31]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(29),
      O => \step_size_local[31]_i_3_n_0\
    );
\step_size_local[4]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(4),
      O => \step_size_local[4]_i_2_n_0\
    );
\step_size_local[4]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(3),
      O => \step_size_local[4]_i_3_n_0\
    );
\step_size_local[4]_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(2),
      O => \step_size_local[4]_i_4_n_0\
    );
\step_size_local[4]_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(1),
      O => \step_size_local[4]_i_5_n_0\
    );
\step_size_local[8]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(8),
      O => \step_size_local[8]_i_2_n_0\
    );
\step_size_local[8]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(7),
      O => \step_size_local[8]_i_3_n_0\
    );
\step_size_local[8]_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(6),
      O => \step_size_local[8]_i_4_n_0\
    );
\step_size_local[8]_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => stepSize(5),
      O => \step_size_local[8]_i_5_n_0\
    );
\step_size_local_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(0),
      Q => step_size_local(0),
      R => '0'
    );
\step_size_local_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(10),
      Q => step_size_local(10),
      R => '0'
    );
\step_size_local_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(11),
      Q => step_size_local(11),
      R => '0'
    );
\step_size_local_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(12),
      Q => step_size_local(12),
      R => '0'
    );
\step_size_local_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_size_local_reg[8]_i_1_n_0\,
      CO(3) => \step_size_local_reg[12]_i_1_n_0\,
      CO(2) => \step_size_local_reg[12]_i_1_n_1\,
      CO(1) => \step_size_local_reg[12]_i_1_n_2\,
      CO(0) => \step_size_local_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => stepSize(12 downto 9),
      O(3 downto 0) => step_size_local0(12 downto 9),
      S(3) => \step_size_local[12]_i_2_n_0\,
      S(2) => \step_size_local[12]_i_3_n_0\,
      S(1) => \step_size_local[12]_i_4_n_0\,
      S(0) => \step_size_local[12]_i_5_n_0\
    );
\step_size_local_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(13),
      Q => step_size_local(13),
      R => '0'
    );
\step_size_local_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(14),
      Q => step_size_local(14),
      R => '0'
    );
\step_size_local_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(15),
      Q => step_size_local(15),
      R => '0'
    );
\step_size_local_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(16),
      Q => step_size_local(16),
      R => '0'
    );
\step_size_local_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_size_local_reg[12]_i_1_n_0\,
      CO(3) => \step_size_local_reg[16]_i_1_n_0\,
      CO(2) => \step_size_local_reg[16]_i_1_n_1\,
      CO(1) => \step_size_local_reg[16]_i_1_n_2\,
      CO(0) => \step_size_local_reg[16]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => stepSize(16 downto 13),
      O(3 downto 0) => step_size_local0(16 downto 13),
      S(3) => \step_size_local[16]_i_2_n_0\,
      S(2) => \step_size_local[16]_i_3_n_0\,
      S(1) => \step_size_local[16]_i_4_n_0\,
      S(0) => \step_size_local[16]_i_5_n_0\
    );
\step_size_local_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(17),
      Q => step_size_local(17),
      R => '0'
    );
\step_size_local_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(18),
      Q => step_size_local(18),
      R => '0'
    );
\step_size_local_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(19),
      Q => step_size_local(19),
      R => '0'
    );
\step_size_local_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(1),
      Q => step_size_local(1),
      R => '0'
    );
\step_size_local_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(20),
      Q => step_size_local(20),
      R => '0'
    );
\step_size_local_reg[20]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_size_local_reg[16]_i_1_n_0\,
      CO(3) => \step_size_local_reg[20]_i_1_n_0\,
      CO(2) => \step_size_local_reg[20]_i_1_n_1\,
      CO(1) => \step_size_local_reg[20]_i_1_n_2\,
      CO(0) => \step_size_local_reg[20]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => stepSize(20 downto 17),
      O(3 downto 0) => step_size_local0(20 downto 17),
      S(3) => \step_size_local[20]_i_2_n_0\,
      S(2) => \step_size_local[20]_i_3_n_0\,
      S(1) => \step_size_local[20]_i_4_n_0\,
      S(0) => \step_size_local[20]_i_5_n_0\
    );
\step_size_local_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(21),
      Q => step_size_local(21),
      R => '0'
    );
\step_size_local_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(22),
      Q => step_size_local(22),
      R => '0'
    );
\step_size_local_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(23),
      Q => step_size_local(23),
      R => '0'
    );
\step_size_local_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(24),
      Q => step_size_local(24),
      R => '0'
    );
\step_size_local_reg[24]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_size_local_reg[20]_i_1_n_0\,
      CO(3) => \step_size_local_reg[24]_i_1_n_0\,
      CO(2) => \step_size_local_reg[24]_i_1_n_1\,
      CO(1) => \step_size_local_reg[24]_i_1_n_2\,
      CO(0) => \step_size_local_reg[24]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => stepSize(24 downto 21),
      O(3 downto 0) => step_size_local0(24 downto 21),
      S(3) => \step_size_local[24]_i_2_n_0\,
      S(2) => \step_size_local[24]_i_3_n_0\,
      S(1) => \step_size_local[24]_i_4_n_0\,
      S(0) => \step_size_local[24]_i_5_n_0\
    );
\step_size_local_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(25),
      Q => step_size_local(25),
      R => '0'
    );
\step_size_local_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(26),
      Q => step_size_local(26),
      R => '0'
    );
\step_size_local_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(27),
      Q => step_size_local(27),
      R => '0'
    );
\step_size_local_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(28),
      Q => step_size_local(28),
      R => '0'
    );
\step_size_local_reg[28]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_size_local_reg[24]_i_1_n_0\,
      CO(3) => \step_size_local_reg[28]_i_1_n_0\,
      CO(2) => \step_size_local_reg[28]_i_1_n_1\,
      CO(1) => \step_size_local_reg[28]_i_1_n_2\,
      CO(0) => \step_size_local_reg[28]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => stepSize(28 downto 25),
      O(3 downto 0) => step_size_local0(28 downto 25),
      S(3) => \step_size_local[28]_i_2_n_0\,
      S(2) => \step_size_local[28]_i_3_n_0\,
      S(1) => \step_size_local[28]_i_4_n_0\,
      S(0) => \step_size_local[28]_i_5_n_0\
    );
\step_size_local_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(29),
      Q => step_size_local(29),
      R => '0'
    );
\step_size_local_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(2),
      Q => step_size_local(2),
      R => '0'
    );
\step_size_local_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(30),
      Q => step_size_local(30),
      R => '0'
    );
\step_size_local_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(31),
      Q => step_size_local(31),
      R => '0'
    );
\step_size_local_reg[31]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_size_local_reg[28]_i_1_n_0\,
      CO(3 downto 2) => \NLW_step_size_local_reg[31]_i_1_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \step_size_local_reg[31]_i_1_n_2\,
      CO(0) => \step_size_local_reg[31]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1 downto 0) => stepSize(30 downto 29),
      O(3) => \NLW_step_size_local_reg[31]_i_1_O_UNCONNECTED\(3),
      O(2 downto 0) => step_size_local0(31 downto 29),
      S(3 downto 2) => B"01",
      S(1) => \step_size_local[31]_i_2_n_0\,
      S(0) => \step_size_local[31]_i_3_n_0\
    );
\step_size_local_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(3),
      Q => step_size_local(3),
      R => '0'
    );
\step_size_local_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(4),
      Q => step_size_local(4),
      R => '0'
    );
\step_size_local_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \step_size_local_reg[4]_i_1_n_0\,
      CO(2) => \step_size_local_reg[4]_i_1_n_1\,
      CO(1) => \step_size_local_reg[4]_i_1_n_2\,
      CO(0) => \step_size_local_reg[4]_i_1_n_3\,
      CYINIT => stepSize(0),
      DI(3 downto 0) => stepSize(4 downto 1),
      O(3 downto 0) => step_size_local0(4 downto 1),
      S(3) => \step_size_local[4]_i_2_n_0\,
      S(2) => \step_size_local[4]_i_3_n_0\,
      S(1) => \step_size_local[4]_i_4_n_0\,
      S(0) => \step_size_local[4]_i_5_n_0\
    );
\step_size_local_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(5),
      Q => step_size_local(5),
      R => '0'
    );
\step_size_local_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(6),
      Q => step_size_local(6),
      R => '0'
    );
\step_size_local_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(7),
      Q => step_size_local(7),
      R => '0'
    );
\step_size_local_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(8),
      Q => step_size_local(8),
      R => '0'
    );
\step_size_local_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \step_size_local_reg[4]_i_1_n_0\,
      CO(3) => \step_size_local_reg[8]_i_1_n_0\,
      CO(2) => \step_size_local_reg[8]_i_1_n_1\,
      CO(1) => \step_size_local_reg[8]_i_1_n_2\,
      CO(0) => \step_size_local_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => stepSize(8 downto 5),
      O(3 downto 0) => step_size_local0(8 downto 5),
      S(3) => \step_size_local[8]_i_2_n_0\,
      S(2) => \step_size_local[8]_i_3_n_0\,
      S(1) => \step_size_local[8]_i_4_n_0\,
      S(0) => \step_size_local[8]_i_5_n_0\
    );
\step_size_local_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => p_0_in,
      D => step_size_local0(9),
      Q => step_size_local(9),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_sequence_stepper_0_0 is
  port (
    stepSize : in STD_LOGIC_VECTOR ( 31 downto 0 );
    clk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    step_counter : out STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of system_sequence_stepper_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of system_sequence_stepper_0_0 : entity is "system_sequence_stepper_0_0,sequence_stepper,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of system_sequence_stepper_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of system_sequence_stepper_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of system_sequence_stepper_0_0 : entity is "sequence_stepper,Vivado 2021.2";
end system_sequence_stepper_0_0;

architecture STRUCTURE of system_sequence_stepper_0_0 is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of aresetn : signal is "xilinx.com:signal:reset:1.0 aresetn RST";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aresetn : signal is "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
begin
inst: entity work.system_sequence_stepper_0_0_sequence_stepper
     port map (
      aresetn => aresetn,
      clk => clk,
      stepSize(30 downto 0) => stepSize(31 downto 1),
      step_counter(31 downto 0) => step_counter(31 downto 0)
    );
end STRUCTURE;
