-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:44:57 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_counter_delayed_trig_0_0/system_counter_delayed_trig_0_0_sim_netlist.vhdl
-- Design      : system_counter_delayed_trig_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_counter_delayed_trig_0_0_counter_delayed_trigger is
  port (
    last_counter : out STD_LOGIC_VECTOR ( 31 downto 0 );
    trigger_armed_int_reg_0 : out STD_LOGIC;
    trigger : out STD_LOGIC;
    reference_counter : in STD_LOGIC_VECTOR ( 31 downto 0 );
    trigger_presamples : in STD_LOGIC_VECTOR ( 31 downto 0 );
    clk : in STD_LOGIC;
    source_select : in STD_LOGIC_VECTOR ( 4 downto 0 );
    enable : in STD_LOGIC;
    dios : in STD_LOGIC_VECTOR ( 7 downto 0 );
    trigger_reset : in STD_LOGIC;
    adc0 : in STD_LOGIC_VECTOR ( 0 to 0 );
    adc1 : in STD_LOGIC_VECTOR ( 0 to 0 );
    trigger_arm : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of system_counter_delayed_trig_0_0_counter_delayed_trigger : entity is "counter_delayed_trigger";
end system_counter_delayed_trig_0_0_counter_delayed_trigger;

architecture STRUCTURE of system_counter_delayed_trig_0_0_counter_delayed_trigger is
  signal counter_reset10_out : STD_LOGIC;
  signal counter_reset_first_i_1_n_0 : STD_LOGIC;
  signal counter_reset_first_reg_n_0 : STD_LOGIC;
  signal counter_reset_i_2_n_0 : STD_LOGIC;
  signal counter_reset_i_3_n_0 : STD_LOGIC;
  signal counter_reset_i_4_n_0 : STD_LOGIC;
  signal counter_reset_reg_n_0 : STD_LOGIC;
  signal \curr_adc_val[15]_i_1_n_0\ : STD_LOGIC;
  signal \curr_adc_val[15]_i_2_n_0\ : STD_LOGIC;
  signal \delayed_trigger_counter[0]_i_1_n_0\ : STD_LOGIC;
  signal \delayed_trigger_counter[0]_i_3_n_0\ : STD_LOGIC;
  signal delayed_trigger_counter_reg : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \delayed_trigger_counter_reg[0]_i_2_n_0\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[0]_i_2_n_1\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[0]_i_2_n_2\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[0]_i_2_n_3\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[0]_i_2_n_4\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[0]_i_2_n_5\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[0]_i_2_n_6\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[0]_i_2_n_7\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[12]_i_1_n_4\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[12]_i_1_n_5\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[12]_i_1_n_6\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[12]_i_1_n_7\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[16]_i_1_n_4\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[16]_i_1_n_5\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[16]_i_1_n_6\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[20]_i_1_n_1\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[20]_i_1_n_2\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[20]_i_1_n_3\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[20]_i_1_n_4\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[20]_i_1_n_5\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[20]_i_1_n_6\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[20]_i_1_n_7\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[24]_i_1_n_0\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[24]_i_1_n_1\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[24]_i_1_n_2\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[24]_i_1_n_3\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[24]_i_1_n_4\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[24]_i_1_n_5\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[24]_i_1_n_6\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[24]_i_1_n_7\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[28]_i_1_n_1\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[28]_i_1_n_2\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[28]_i_1_n_3\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[28]_i_1_n_4\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[28]_i_1_n_5\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[28]_i_1_n_6\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[28]_i_1_n_7\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[4]_i_1_n_4\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[4]_i_1_n_5\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[4]_i_1_n_6\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[4]_i_1_n_7\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \delayed_trigger_counter_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal \^last_counter\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \last_counter_out[31]_i_1_n_0\ : STD_LOGIC;
  signal \last_counter_out[31]_i_2_n_0\ : STD_LOGIC;
  signal \last_counter_out_reg[12]_i_2_n_0\ : STD_LOGIC;
  signal \last_counter_out_reg[12]_i_2_n_1\ : STD_LOGIC;
  signal \last_counter_out_reg[12]_i_2_n_2\ : STD_LOGIC;
  signal \last_counter_out_reg[12]_i_2_n_3\ : STD_LOGIC;
  signal \last_counter_out_reg[12]_i_2_n_4\ : STD_LOGIC;
  signal \last_counter_out_reg[12]_i_2_n_5\ : STD_LOGIC;
  signal \last_counter_out_reg[12]_i_2_n_6\ : STD_LOGIC;
  signal \last_counter_out_reg[12]_i_2_n_7\ : STD_LOGIC;
  signal \last_counter_out_reg[16]_i_2_n_0\ : STD_LOGIC;
  signal \last_counter_out_reg[16]_i_2_n_1\ : STD_LOGIC;
  signal \last_counter_out_reg[16]_i_2_n_2\ : STD_LOGIC;
  signal \last_counter_out_reg[16]_i_2_n_3\ : STD_LOGIC;
  signal \last_counter_out_reg[16]_i_2_n_4\ : STD_LOGIC;
  signal \last_counter_out_reg[16]_i_2_n_5\ : STD_LOGIC;
  signal \last_counter_out_reg[16]_i_2_n_6\ : STD_LOGIC;
  signal \last_counter_out_reg[16]_i_2_n_7\ : STD_LOGIC;
  signal \last_counter_out_reg[20]_i_2_n_0\ : STD_LOGIC;
  signal \last_counter_out_reg[20]_i_2_n_1\ : STD_LOGIC;
  signal \last_counter_out_reg[20]_i_2_n_2\ : STD_LOGIC;
  signal \last_counter_out_reg[20]_i_2_n_3\ : STD_LOGIC;
  signal \last_counter_out_reg[20]_i_2_n_4\ : STD_LOGIC;
  signal \last_counter_out_reg[20]_i_2_n_5\ : STD_LOGIC;
  signal \last_counter_out_reg[20]_i_2_n_6\ : STD_LOGIC;
  signal \last_counter_out_reg[20]_i_2_n_7\ : STD_LOGIC;
  signal \last_counter_out_reg[24]_i_2_n_0\ : STD_LOGIC;
  signal \last_counter_out_reg[24]_i_2_n_1\ : STD_LOGIC;
  signal \last_counter_out_reg[24]_i_2_n_2\ : STD_LOGIC;
  signal \last_counter_out_reg[24]_i_2_n_3\ : STD_LOGIC;
  signal \last_counter_out_reg[24]_i_2_n_4\ : STD_LOGIC;
  signal \last_counter_out_reg[24]_i_2_n_5\ : STD_LOGIC;
  signal \last_counter_out_reg[24]_i_2_n_6\ : STD_LOGIC;
  signal \last_counter_out_reg[24]_i_2_n_7\ : STD_LOGIC;
  signal \last_counter_out_reg[28]_i_2_n_0\ : STD_LOGIC;
  signal \last_counter_out_reg[28]_i_2_n_1\ : STD_LOGIC;
  signal \last_counter_out_reg[28]_i_2_n_2\ : STD_LOGIC;
  signal \last_counter_out_reg[28]_i_2_n_3\ : STD_LOGIC;
  signal \last_counter_out_reg[28]_i_2_n_4\ : STD_LOGIC;
  signal \last_counter_out_reg[28]_i_2_n_5\ : STD_LOGIC;
  signal \last_counter_out_reg[28]_i_2_n_6\ : STD_LOGIC;
  signal \last_counter_out_reg[28]_i_2_n_7\ : STD_LOGIC;
  signal \last_counter_out_reg[31]_i_4_n_2\ : STD_LOGIC;
  signal \last_counter_out_reg[31]_i_4_n_3\ : STD_LOGIC;
  signal \last_counter_out_reg[31]_i_4_n_5\ : STD_LOGIC;
  signal \last_counter_out_reg[31]_i_4_n_6\ : STD_LOGIC;
  signal \last_counter_out_reg[31]_i_4_n_7\ : STD_LOGIC;
  signal \last_counter_out_reg[4]_i_2_n_0\ : STD_LOGIC;
  signal \last_counter_out_reg[4]_i_2_n_1\ : STD_LOGIC;
  signal \last_counter_out_reg[4]_i_2_n_2\ : STD_LOGIC;
  signal \last_counter_out_reg[4]_i_2_n_3\ : STD_LOGIC;
  signal \last_counter_out_reg[4]_i_2_n_4\ : STD_LOGIC;
  signal \last_counter_out_reg[4]_i_2_n_5\ : STD_LOGIC;
  signal \last_counter_out_reg[4]_i_2_n_6\ : STD_LOGIC;
  signal \last_counter_out_reg[4]_i_2_n_7\ : STD_LOGIC;
  signal \last_counter_out_reg[8]_i_2_n_0\ : STD_LOGIC;
  signal \last_counter_out_reg[8]_i_2_n_1\ : STD_LOGIC;
  signal \last_counter_out_reg[8]_i_2_n_2\ : STD_LOGIC;
  signal \last_counter_out_reg[8]_i_2_n_3\ : STD_LOGIC;
  signal \last_counter_out_reg[8]_i_2_n_4\ : STD_LOGIC;
  signal \last_counter_out_reg[8]_i_2_n_5\ : STD_LOGIC;
  signal \last_counter_out_reg[8]_i_2_n_6\ : STD_LOGIC;
  signal \last_counter_out_reg[8]_i_2_n_7\ : STD_LOGIC;
  signal last_sign : STD_LOGIC;
  signal last_sign_i_1_n_0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal p_2_in : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \^trigger\ : STD_LOGIC;
  signal trigger_armed_int1 : STD_LOGIC;
  signal trigger_armed_int_i_1_n_0 : STD_LOGIC;
  signal trigger_armed_int_i_3_n_0 : STD_LOGIC;
  signal trigger_armed_int_i_4_n_0 : STD_LOGIC;
  signal trigger_armed_int_i_5_n_0 : STD_LOGIC;
  signal trigger_armed_int_i_6_n_0 : STD_LOGIC;
  signal trigger_armed_int_i_7_n_0 : STD_LOGIC;
  signal trigger_armed_int_i_8_n_0 : STD_LOGIC;
  signal trigger_armed_int_i_9_n_0 : STD_LOGIC;
  signal trigger_armed_int_pre_i_1_n_0 : STD_LOGIC;
  signal trigger_armed_int_pre_reg_n_0 : STD_LOGIC;
  signal \^trigger_armed_int_reg_0\ : STD_LOGIC;
  signal trigger_out2 : STD_LOGIC;
  signal \trigger_out2_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \trigger_out2_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \trigger_out2_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \trigger_out2_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \trigger_out2_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \trigger_out2_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \trigger_out2_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \trigger_out2_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \trigger_out2_carry__0_n_0\ : STD_LOGIC;
  signal \trigger_out2_carry__0_n_1\ : STD_LOGIC;
  signal \trigger_out2_carry__0_n_2\ : STD_LOGIC;
  signal \trigger_out2_carry__0_n_3\ : STD_LOGIC;
  signal \trigger_out2_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \trigger_out2_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \trigger_out2_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \trigger_out2_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \trigger_out2_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \trigger_out2_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \trigger_out2_carry__1_i_7_n_0\ : STD_LOGIC;
  signal \trigger_out2_carry__1_i_8_n_0\ : STD_LOGIC;
  signal \trigger_out2_carry__1_n_0\ : STD_LOGIC;
  signal \trigger_out2_carry__1_n_1\ : STD_LOGIC;
  signal \trigger_out2_carry__1_n_2\ : STD_LOGIC;
  signal \trigger_out2_carry__1_n_3\ : STD_LOGIC;
  signal \trigger_out2_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \trigger_out2_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \trigger_out2_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \trigger_out2_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \trigger_out2_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \trigger_out2_carry__2_i_6_n_0\ : STD_LOGIC;
  signal \trigger_out2_carry__2_i_7_n_0\ : STD_LOGIC;
  signal \trigger_out2_carry__2_i_8_n_0\ : STD_LOGIC;
  signal \trigger_out2_carry__2_n_1\ : STD_LOGIC;
  signal \trigger_out2_carry__2_n_2\ : STD_LOGIC;
  signal \trigger_out2_carry__2_n_3\ : STD_LOGIC;
  signal trigger_out2_carry_i_1_n_0 : STD_LOGIC;
  signal trigger_out2_carry_i_2_n_0 : STD_LOGIC;
  signal trigger_out2_carry_i_3_n_0 : STD_LOGIC;
  signal trigger_out2_carry_i_4_n_0 : STD_LOGIC;
  signal trigger_out2_carry_i_5_n_0 : STD_LOGIC;
  signal trigger_out2_carry_i_6_n_0 : STD_LOGIC;
  signal trigger_out2_carry_i_7_n_0 : STD_LOGIC;
  signal trigger_out2_carry_i_8_n_0 : STD_LOGIC;
  signal trigger_out2_carry_n_0 : STD_LOGIC;
  signal trigger_out2_carry_n_1 : STD_LOGIC;
  signal trigger_out2_carry_n_2 : STD_LOGIC;
  signal trigger_out2_carry_n_3 : STD_LOGIC;
  signal trigger_out3 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \trigger_out3_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__0_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__0_n_1\ : STD_LOGIC;
  signal \trigger_out3_carry__0_n_2\ : STD_LOGIC;
  signal \trigger_out3_carry__0_n_3\ : STD_LOGIC;
  signal \trigger_out3_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__1_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__1_n_1\ : STD_LOGIC;
  signal \trigger_out3_carry__1_n_2\ : STD_LOGIC;
  signal \trigger_out3_carry__1_n_3\ : STD_LOGIC;
  signal \trigger_out3_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__2_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__2_n_1\ : STD_LOGIC;
  signal \trigger_out3_carry__2_n_2\ : STD_LOGIC;
  signal \trigger_out3_carry__2_n_3\ : STD_LOGIC;
  signal \trigger_out3_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__3_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__3_n_1\ : STD_LOGIC;
  signal \trigger_out3_carry__3_n_2\ : STD_LOGIC;
  signal \trigger_out3_carry__3_n_3\ : STD_LOGIC;
  signal \trigger_out3_carry__4_i_1_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__4_i_2_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__4_i_3_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__4_i_4_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__4_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__4_n_1\ : STD_LOGIC;
  signal \trigger_out3_carry__4_n_2\ : STD_LOGIC;
  signal \trigger_out3_carry__4_n_3\ : STD_LOGIC;
  signal \trigger_out3_carry__5_i_1_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__5_i_2_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__5_i_3_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__5_i_4_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__5_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__5_n_1\ : STD_LOGIC;
  signal \trigger_out3_carry__5_n_2\ : STD_LOGIC;
  signal \trigger_out3_carry__5_n_3\ : STD_LOGIC;
  signal \trigger_out3_carry__6_i_1_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__6_i_2_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__6_i_3_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__6_i_4_n_0\ : STD_LOGIC;
  signal \trigger_out3_carry__6_n_1\ : STD_LOGIC;
  signal \trigger_out3_carry__6_n_2\ : STD_LOGIC;
  signal \trigger_out3_carry__6_n_3\ : STD_LOGIC;
  signal trigger_out3_carry_i_1_n_0 : STD_LOGIC;
  signal trigger_out3_carry_i_2_n_0 : STD_LOGIC;
  signal trigger_out3_carry_i_3_n_0 : STD_LOGIC;
  signal trigger_out3_carry_i_4_n_0 : STD_LOGIC;
  signal trigger_out3_carry_n_0 : STD_LOGIC;
  signal trigger_out3_carry_n_1 : STD_LOGIC;
  signal trigger_out3_carry_n_2 : STD_LOGIC;
  signal trigger_out3_carry_n_3 : STD_LOGIC;
  signal trigger_out_i_1_n_0 : STD_LOGIC;
  signal \NLW_delayed_trigger_counter_reg[28]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_last_counter_out_reg[31]_i_4_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_last_counter_out_reg[31]_i_4_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal NLW_trigger_out2_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_trigger_out2_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_trigger_out2_carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_trigger_out2_carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_trigger_out3_carry__6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of counter_reset_i_4 : label is "soft_lutpair0";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \delayed_trigger_counter_reg[0]_i_2\ : label is 11;
  attribute ADDER_THRESHOLD of \delayed_trigger_counter_reg[12]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \delayed_trigger_counter_reg[16]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \delayed_trigger_counter_reg[20]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \delayed_trigger_counter_reg[24]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \delayed_trigger_counter_reg[28]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \delayed_trigger_counter_reg[4]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \delayed_trigger_counter_reg[8]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \last_counter_out_reg[12]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \last_counter_out_reg[16]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \last_counter_out_reg[20]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \last_counter_out_reg[24]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \last_counter_out_reg[28]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \last_counter_out_reg[31]_i_4\ : label is 35;
  attribute ADDER_THRESHOLD of \last_counter_out_reg[4]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \last_counter_out_reg[8]_i_2\ : label is 35;
  attribute SOFT_HLUTNM of last_sign_i_1 : label is "soft_lutpair0";
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of trigger_out2_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \trigger_out2_carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \trigger_out2_carry__1\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \trigger_out2_carry__2\ : label is 11;
  attribute ADDER_THRESHOLD of trigger_out3_carry : label is 35;
  attribute ADDER_THRESHOLD of \trigger_out3_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \trigger_out3_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \trigger_out3_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \trigger_out3_carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \trigger_out3_carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \trigger_out3_carry__5\ : label is 35;
  attribute ADDER_THRESHOLD of \trigger_out3_carry__6\ : label is 35;
begin
  last_counter(31 downto 0) <= \^last_counter\(31 downto 0);
  trigger <= \^trigger\;
  trigger_armed_int_reg_0 <= \^trigger_armed_int_reg_0\;
counter_reset_first_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => enable,
      I1 => counter_reset_reg_n_0,
      O => counter_reset_first_i_1_n_0
    );
counter_reset_first_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => '1',
      D => counter_reset_first_i_1_n_0,
      Q => counter_reset_first_reg_n_0,
      R => '0'
    );
counter_reset_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF30201000"
    )
        port map (
      I0 => source_select(2),
      I1 => source_select(4),
      I2 => enable,
      I3 => counter_reset_i_2_n_0,
      I4 => counter_reset_i_3_n_0,
      I5 => counter_reset_i_4_n_0,
      O => counter_reset10_out
    );
counter_reset_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CACAFFF0CACA0F00"
    )
        port map (
      I0 => dios(1),
      I1 => dios(3),
      I2 => source_select(1),
      I3 => dios(0),
      I4 => source_select(0),
      I5 => dios(2),
      O => counter_reset_i_2_n_0
    );
counter_reset_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CACAFFF0CACA0F00"
    )
        port map (
      I0 => dios(5),
      I1 => dios(7),
      I2 => source_select(1),
      I3 => dios(4),
      I4 => source_select(0),
      I5 => dios(6),
      O => counter_reset_i_3_n_0
    );
counter_reset_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0880"
    )
        port map (
      I0 => source_select(4),
      I1 => enable,
      I2 => last_sign,
      I3 => p_0_in,
      O => counter_reset_i_4_n_0
    );
counter_reset_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => counter_reset10_out,
      Q => counter_reset_reg_n_0,
      R => '0'
    );
\curr_adc_val[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B8FF0000B8000000"
    )
        port map (
      I0 => adc0(0),
      I1 => \curr_adc_val[15]_i_2_n_0\,
      I2 => adc1(0),
      I3 => source_select(4),
      I4 => enable,
      I5 => p_0_in,
      O => \curr_adc_val[15]_i_1_n_0\
    );
\curr_adc_val[15]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0001"
    )
        port map (
      I0 => source_select(1),
      I1 => source_select(0),
      I2 => source_select(3),
      I3 => source_select(2),
      O => \curr_adc_val[15]_i_2_n_0\
    );
\curr_adc_val_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \curr_adc_val[15]_i_1_n_0\,
      Q => p_0_in,
      R => '0'
    );
\delayed_trigger_counter[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF7555"
    )
        port map (
      I0 => enable,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_first_reg_n_0,
      I3 => counter_reset_reg_n_0,
      I4 => trigger_reset,
      O => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter[0]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => delayed_trigger_counter_reg(0),
      O => \delayed_trigger_counter[0]_i_3_n_0\
    );
\delayed_trigger_counter_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[0]_i_2_n_7\,
      Q => delayed_trigger_counter_reg(0),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[0]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \delayed_trigger_counter_reg[0]_i_2_n_0\,
      CO(2) => \delayed_trigger_counter_reg[0]_i_2_n_1\,
      CO(1) => \delayed_trigger_counter_reg[0]_i_2_n_2\,
      CO(0) => \delayed_trigger_counter_reg[0]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \delayed_trigger_counter_reg[0]_i_2_n_4\,
      O(2) => \delayed_trigger_counter_reg[0]_i_2_n_5\,
      O(1) => \delayed_trigger_counter_reg[0]_i_2_n_6\,
      O(0) => \delayed_trigger_counter_reg[0]_i_2_n_7\,
      S(3 downto 1) => delayed_trigger_counter_reg(3 downto 1),
      S(0) => \delayed_trigger_counter[0]_i_3_n_0\
    );
\delayed_trigger_counter_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[8]_i_1_n_5\,
      Q => delayed_trigger_counter_reg(10),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[8]_i_1_n_4\,
      Q => delayed_trigger_counter_reg(11),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[12]_i_1_n_7\,
      Q => delayed_trigger_counter_reg(12),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \delayed_trigger_counter_reg[8]_i_1_n_0\,
      CO(3) => \delayed_trigger_counter_reg[12]_i_1_n_0\,
      CO(2) => \delayed_trigger_counter_reg[12]_i_1_n_1\,
      CO(1) => \delayed_trigger_counter_reg[12]_i_1_n_2\,
      CO(0) => \delayed_trigger_counter_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \delayed_trigger_counter_reg[12]_i_1_n_4\,
      O(2) => \delayed_trigger_counter_reg[12]_i_1_n_5\,
      O(1) => \delayed_trigger_counter_reg[12]_i_1_n_6\,
      O(0) => \delayed_trigger_counter_reg[12]_i_1_n_7\,
      S(3 downto 0) => delayed_trigger_counter_reg(15 downto 12)
    );
\delayed_trigger_counter_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[12]_i_1_n_6\,
      Q => delayed_trigger_counter_reg(13),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[12]_i_1_n_5\,
      Q => delayed_trigger_counter_reg(14),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[12]_i_1_n_4\,
      Q => delayed_trigger_counter_reg(15),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[16]_i_1_n_7\,
      Q => delayed_trigger_counter_reg(16),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \delayed_trigger_counter_reg[12]_i_1_n_0\,
      CO(3) => \delayed_trigger_counter_reg[16]_i_1_n_0\,
      CO(2) => \delayed_trigger_counter_reg[16]_i_1_n_1\,
      CO(1) => \delayed_trigger_counter_reg[16]_i_1_n_2\,
      CO(0) => \delayed_trigger_counter_reg[16]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \delayed_trigger_counter_reg[16]_i_1_n_4\,
      O(2) => \delayed_trigger_counter_reg[16]_i_1_n_5\,
      O(1) => \delayed_trigger_counter_reg[16]_i_1_n_6\,
      O(0) => \delayed_trigger_counter_reg[16]_i_1_n_7\,
      S(3 downto 0) => delayed_trigger_counter_reg(19 downto 16)
    );
\delayed_trigger_counter_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[16]_i_1_n_6\,
      Q => delayed_trigger_counter_reg(17),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[16]_i_1_n_5\,
      Q => delayed_trigger_counter_reg(18),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[16]_i_1_n_4\,
      Q => delayed_trigger_counter_reg(19),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[0]_i_2_n_6\,
      Q => delayed_trigger_counter_reg(1),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[20]_i_1_n_7\,
      Q => delayed_trigger_counter_reg(20),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[20]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \delayed_trigger_counter_reg[16]_i_1_n_0\,
      CO(3) => \delayed_trigger_counter_reg[20]_i_1_n_0\,
      CO(2) => \delayed_trigger_counter_reg[20]_i_1_n_1\,
      CO(1) => \delayed_trigger_counter_reg[20]_i_1_n_2\,
      CO(0) => \delayed_trigger_counter_reg[20]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \delayed_trigger_counter_reg[20]_i_1_n_4\,
      O(2) => \delayed_trigger_counter_reg[20]_i_1_n_5\,
      O(1) => \delayed_trigger_counter_reg[20]_i_1_n_6\,
      O(0) => \delayed_trigger_counter_reg[20]_i_1_n_7\,
      S(3 downto 0) => delayed_trigger_counter_reg(23 downto 20)
    );
\delayed_trigger_counter_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[20]_i_1_n_6\,
      Q => delayed_trigger_counter_reg(21),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[20]_i_1_n_5\,
      Q => delayed_trigger_counter_reg(22),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[20]_i_1_n_4\,
      Q => delayed_trigger_counter_reg(23),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[24]_i_1_n_7\,
      Q => delayed_trigger_counter_reg(24),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[24]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \delayed_trigger_counter_reg[20]_i_1_n_0\,
      CO(3) => \delayed_trigger_counter_reg[24]_i_1_n_0\,
      CO(2) => \delayed_trigger_counter_reg[24]_i_1_n_1\,
      CO(1) => \delayed_trigger_counter_reg[24]_i_1_n_2\,
      CO(0) => \delayed_trigger_counter_reg[24]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \delayed_trigger_counter_reg[24]_i_1_n_4\,
      O(2) => \delayed_trigger_counter_reg[24]_i_1_n_5\,
      O(1) => \delayed_trigger_counter_reg[24]_i_1_n_6\,
      O(0) => \delayed_trigger_counter_reg[24]_i_1_n_7\,
      S(3 downto 0) => delayed_trigger_counter_reg(27 downto 24)
    );
\delayed_trigger_counter_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[24]_i_1_n_6\,
      Q => delayed_trigger_counter_reg(25),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[24]_i_1_n_5\,
      Q => delayed_trigger_counter_reg(26),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[24]_i_1_n_4\,
      Q => delayed_trigger_counter_reg(27),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[28]_i_1_n_7\,
      Q => delayed_trigger_counter_reg(28),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[28]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \delayed_trigger_counter_reg[24]_i_1_n_0\,
      CO(3) => \NLW_delayed_trigger_counter_reg[28]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \delayed_trigger_counter_reg[28]_i_1_n_1\,
      CO(1) => \delayed_trigger_counter_reg[28]_i_1_n_2\,
      CO(0) => \delayed_trigger_counter_reg[28]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \delayed_trigger_counter_reg[28]_i_1_n_4\,
      O(2) => \delayed_trigger_counter_reg[28]_i_1_n_5\,
      O(1) => \delayed_trigger_counter_reg[28]_i_1_n_6\,
      O(0) => \delayed_trigger_counter_reg[28]_i_1_n_7\,
      S(3 downto 0) => delayed_trigger_counter_reg(31 downto 28)
    );
\delayed_trigger_counter_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[28]_i_1_n_6\,
      Q => delayed_trigger_counter_reg(29),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[0]_i_2_n_5\,
      Q => delayed_trigger_counter_reg(2),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[28]_i_1_n_5\,
      Q => delayed_trigger_counter_reg(30),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[28]_i_1_n_4\,
      Q => delayed_trigger_counter_reg(31),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[0]_i_2_n_4\,
      Q => delayed_trigger_counter_reg(3),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[4]_i_1_n_7\,
      Q => delayed_trigger_counter_reg(4),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \delayed_trigger_counter_reg[0]_i_2_n_0\,
      CO(3) => \delayed_trigger_counter_reg[4]_i_1_n_0\,
      CO(2) => \delayed_trigger_counter_reg[4]_i_1_n_1\,
      CO(1) => \delayed_trigger_counter_reg[4]_i_1_n_2\,
      CO(0) => \delayed_trigger_counter_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \delayed_trigger_counter_reg[4]_i_1_n_4\,
      O(2) => \delayed_trigger_counter_reg[4]_i_1_n_5\,
      O(1) => \delayed_trigger_counter_reg[4]_i_1_n_6\,
      O(0) => \delayed_trigger_counter_reg[4]_i_1_n_7\,
      S(3 downto 0) => delayed_trigger_counter_reg(7 downto 4)
    );
\delayed_trigger_counter_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[4]_i_1_n_6\,
      Q => delayed_trigger_counter_reg(5),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[4]_i_1_n_5\,
      Q => delayed_trigger_counter_reg(6),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[4]_i_1_n_4\,
      Q => delayed_trigger_counter_reg(7),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[8]_i_1_n_7\,
      Q => delayed_trigger_counter_reg(8),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\delayed_trigger_counter_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \delayed_trigger_counter_reg[4]_i_1_n_0\,
      CO(3) => \delayed_trigger_counter_reg[8]_i_1_n_0\,
      CO(2) => \delayed_trigger_counter_reg[8]_i_1_n_1\,
      CO(1) => \delayed_trigger_counter_reg[8]_i_1_n_2\,
      CO(0) => \delayed_trigger_counter_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \delayed_trigger_counter_reg[8]_i_1_n_4\,
      O(2) => \delayed_trigger_counter_reg[8]_i_1_n_5\,
      O(1) => \delayed_trigger_counter_reg[8]_i_1_n_6\,
      O(0) => \delayed_trigger_counter_reg[8]_i_1_n_7\,
      S(3 downto 0) => delayed_trigger_counter_reg(11 downto 8)
    );
\delayed_trigger_counter_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \delayed_trigger_counter_reg[8]_i_1_n_6\,
      Q => delayed_trigger_counter_reg(9),
      R => \delayed_trigger_counter[0]_i_1_n_0\
    );
\last_counter_out[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"08F7"
    )
        port map (
      I0 => counter_reset_first_reg_n_0,
      I1 => counter_reset_reg_n_0,
      I2 => \^trigger_armed_int_reg_0\,
      I3 => delayed_trigger_counter_reg(0),
      O => p_2_in(0)
    );
\last_counter_out[10]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[12]_i_2_n_6\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(10),
      O => p_2_in(10)
    );
\last_counter_out[11]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[12]_i_2_n_5\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(11),
      O => p_2_in(11)
    );
\last_counter_out[12]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[12]_i_2_n_4\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(12),
      O => p_2_in(12)
    );
\last_counter_out[13]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[16]_i_2_n_7\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(13),
      O => p_2_in(13)
    );
\last_counter_out[14]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[16]_i_2_n_6\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(14),
      O => p_2_in(14)
    );
\last_counter_out[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[16]_i_2_n_5\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(15),
      O => p_2_in(15)
    );
\last_counter_out[16]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[16]_i_2_n_4\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(16),
      O => p_2_in(16)
    );
\last_counter_out[17]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[20]_i_2_n_7\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(17),
      O => p_2_in(17)
    );
\last_counter_out[18]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[20]_i_2_n_6\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(18),
      O => p_2_in(18)
    );
\last_counter_out[19]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[20]_i_2_n_5\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(19),
      O => p_2_in(19)
    );
\last_counter_out[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[4]_i_2_n_7\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(1),
      O => p_2_in(1)
    );
\last_counter_out[20]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[20]_i_2_n_4\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(20),
      O => p_2_in(20)
    );
\last_counter_out[21]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[24]_i_2_n_7\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(21),
      O => p_2_in(21)
    );
\last_counter_out[22]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[24]_i_2_n_6\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(22),
      O => p_2_in(22)
    );
\last_counter_out[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[24]_i_2_n_5\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(23),
      O => p_2_in(23)
    );
\last_counter_out[24]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[24]_i_2_n_4\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(24),
      O => p_2_in(24)
    );
\last_counter_out[25]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[28]_i_2_n_7\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(25),
      O => p_2_in(25)
    );
\last_counter_out[26]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[28]_i_2_n_6\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(26),
      O => p_2_in(26)
    );
\last_counter_out[27]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[28]_i_2_n_5\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(27),
      O => p_2_in(27)
    );
\last_counter_out[28]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[28]_i_2_n_4\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(28),
      O => p_2_in(28)
    );
\last_counter_out[29]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[31]_i_4_n_7\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(29),
      O => p_2_in(29)
    );
\last_counter_out[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[4]_i_2_n_6\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(2),
      O => p_2_in(2)
    );
\last_counter_out[30]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[31]_i_4_n_6\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(30),
      O => p_2_in(30)
    );
\last_counter_out[31]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => enable,
      O => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out[31]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F444"
    )
        port map (
      I0 => trigger_reset,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      O => \last_counter_out[31]_i_2_n_0\
    );
\last_counter_out[31]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[31]_i_4_n_5\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(31),
      O => p_2_in(31)
    );
\last_counter_out[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[4]_i_2_n_5\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(3),
      O => p_2_in(3)
    );
\last_counter_out[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[4]_i_2_n_4\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(4),
      O => p_2_in(4)
    );
\last_counter_out[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[8]_i_2_n_7\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(5),
      O => p_2_in(5)
    );
\last_counter_out[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[8]_i_2_n_6\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(6),
      O => p_2_in(6)
    );
\last_counter_out[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[8]_i_2_n_5\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(7),
      O => p_2_in(7)
    );
\last_counter_out[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[8]_i_2_n_4\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(8),
      O => p_2_in(8)
    );
\last_counter_out[9]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAA8AAA"
    )
        port map (
      I0 => \last_counter_out_reg[12]_i_2_n_7\,
      I1 => \^trigger_armed_int_reg_0\,
      I2 => counter_reset_reg_n_0,
      I3 => counter_reset_first_reg_n_0,
      I4 => delayed_trigger_counter_reg(9),
      O => p_2_in(9)
    );
\last_counter_out_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(0),
      Q => \^last_counter\(0),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(10),
      Q => \^last_counter\(10),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(11),
      Q => \^last_counter\(11),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(12),
      Q => \^last_counter\(12),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[12]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \last_counter_out_reg[8]_i_2_n_0\,
      CO(3) => \last_counter_out_reg[12]_i_2_n_0\,
      CO(2) => \last_counter_out_reg[12]_i_2_n_1\,
      CO(1) => \last_counter_out_reg[12]_i_2_n_2\,
      CO(0) => \last_counter_out_reg[12]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \last_counter_out_reg[12]_i_2_n_4\,
      O(2) => \last_counter_out_reg[12]_i_2_n_5\,
      O(1) => \last_counter_out_reg[12]_i_2_n_6\,
      O(0) => \last_counter_out_reg[12]_i_2_n_7\,
      S(3 downto 0) => delayed_trigger_counter_reg(12 downto 9)
    );
\last_counter_out_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(13),
      Q => \^last_counter\(13),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(14),
      Q => \^last_counter\(14),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(15),
      Q => \^last_counter\(15),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(16),
      Q => \^last_counter\(16),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[16]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \last_counter_out_reg[12]_i_2_n_0\,
      CO(3) => \last_counter_out_reg[16]_i_2_n_0\,
      CO(2) => \last_counter_out_reg[16]_i_2_n_1\,
      CO(1) => \last_counter_out_reg[16]_i_2_n_2\,
      CO(0) => \last_counter_out_reg[16]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \last_counter_out_reg[16]_i_2_n_4\,
      O(2) => \last_counter_out_reg[16]_i_2_n_5\,
      O(1) => \last_counter_out_reg[16]_i_2_n_6\,
      O(0) => \last_counter_out_reg[16]_i_2_n_7\,
      S(3 downto 0) => delayed_trigger_counter_reg(16 downto 13)
    );
\last_counter_out_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(17),
      Q => \^last_counter\(17),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(18),
      Q => \^last_counter\(18),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(19),
      Q => \^last_counter\(19),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(1),
      Q => \^last_counter\(1),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(20),
      Q => \^last_counter\(20),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[20]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \last_counter_out_reg[16]_i_2_n_0\,
      CO(3) => \last_counter_out_reg[20]_i_2_n_0\,
      CO(2) => \last_counter_out_reg[20]_i_2_n_1\,
      CO(1) => \last_counter_out_reg[20]_i_2_n_2\,
      CO(0) => \last_counter_out_reg[20]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \last_counter_out_reg[20]_i_2_n_4\,
      O(2) => \last_counter_out_reg[20]_i_2_n_5\,
      O(1) => \last_counter_out_reg[20]_i_2_n_6\,
      O(0) => \last_counter_out_reg[20]_i_2_n_7\,
      S(3 downto 0) => delayed_trigger_counter_reg(20 downto 17)
    );
\last_counter_out_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(21),
      Q => \^last_counter\(21),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(22),
      Q => \^last_counter\(22),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(23),
      Q => \^last_counter\(23),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(24),
      Q => \^last_counter\(24),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[24]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \last_counter_out_reg[20]_i_2_n_0\,
      CO(3) => \last_counter_out_reg[24]_i_2_n_0\,
      CO(2) => \last_counter_out_reg[24]_i_2_n_1\,
      CO(1) => \last_counter_out_reg[24]_i_2_n_2\,
      CO(0) => \last_counter_out_reg[24]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \last_counter_out_reg[24]_i_2_n_4\,
      O(2) => \last_counter_out_reg[24]_i_2_n_5\,
      O(1) => \last_counter_out_reg[24]_i_2_n_6\,
      O(0) => \last_counter_out_reg[24]_i_2_n_7\,
      S(3 downto 0) => delayed_trigger_counter_reg(24 downto 21)
    );
\last_counter_out_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(25),
      Q => \^last_counter\(25),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(26),
      Q => \^last_counter\(26),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(27),
      Q => \^last_counter\(27),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(28),
      Q => \^last_counter\(28),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[28]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \last_counter_out_reg[24]_i_2_n_0\,
      CO(3) => \last_counter_out_reg[28]_i_2_n_0\,
      CO(2) => \last_counter_out_reg[28]_i_2_n_1\,
      CO(1) => \last_counter_out_reg[28]_i_2_n_2\,
      CO(0) => \last_counter_out_reg[28]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \last_counter_out_reg[28]_i_2_n_4\,
      O(2) => \last_counter_out_reg[28]_i_2_n_5\,
      O(1) => \last_counter_out_reg[28]_i_2_n_6\,
      O(0) => \last_counter_out_reg[28]_i_2_n_7\,
      S(3 downto 0) => delayed_trigger_counter_reg(28 downto 25)
    );
\last_counter_out_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(29),
      Q => \^last_counter\(29),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(2),
      Q => \^last_counter\(2),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(30),
      Q => \^last_counter\(30),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(31),
      Q => \^last_counter\(31),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[31]_i_4\: unisim.vcomponents.CARRY4
     port map (
      CI => \last_counter_out_reg[28]_i_2_n_0\,
      CO(3 downto 2) => \NLW_last_counter_out_reg[31]_i_4_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \last_counter_out_reg[31]_i_4_n_2\,
      CO(0) => \last_counter_out_reg[31]_i_4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_last_counter_out_reg[31]_i_4_O_UNCONNECTED\(3),
      O(2) => \last_counter_out_reg[31]_i_4_n_5\,
      O(1) => \last_counter_out_reg[31]_i_4_n_6\,
      O(0) => \last_counter_out_reg[31]_i_4_n_7\,
      S(3) => '0',
      S(2 downto 0) => delayed_trigger_counter_reg(31 downto 29)
    );
\last_counter_out_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(3),
      Q => \^last_counter\(3),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(4),
      Q => \^last_counter\(4),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[4]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \last_counter_out_reg[4]_i_2_n_0\,
      CO(2) => \last_counter_out_reg[4]_i_2_n_1\,
      CO(1) => \last_counter_out_reg[4]_i_2_n_2\,
      CO(0) => \last_counter_out_reg[4]_i_2_n_3\,
      CYINIT => delayed_trigger_counter_reg(0),
      DI(3 downto 0) => B"0000",
      O(3) => \last_counter_out_reg[4]_i_2_n_4\,
      O(2) => \last_counter_out_reg[4]_i_2_n_5\,
      O(1) => \last_counter_out_reg[4]_i_2_n_6\,
      O(0) => \last_counter_out_reg[4]_i_2_n_7\,
      S(3 downto 0) => delayed_trigger_counter_reg(4 downto 1)
    );
\last_counter_out_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(5),
      Q => \^last_counter\(5),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(6),
      Q => \^last_counter\(6),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(7),
      Q => \^last_counter\(7),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(8),
      Q => \^last_counter\(8),
      R => \last_counter_out[31]_i_1_n_0\
    );
\last_counter_out_reg[8]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \last_counter_out_reg[4]_i_2_n_0\,
      CO(3) => \last_counter_out_reg[8]_i_2_n_0\,
      CO(2) => \last_counter_out_reg[8]_i_2_n_1\,
      CO(1) => \last_counter_out_reg[8]_i_2_n_2\,
      CO(0) => \last_counter_out_reg[8]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \last_counter_out_reg[8]_i_2_n_4\,
      O(2) => \last_counter_out_reg[8]_i_2_n_5\,
      O(1) => \last_counter_out_reg[8]_i_2_n_6\,
      O(0) => \last_counter_out_reg[8]_i_2_n_7\,
      S(3 downto 0) => delayed_trigger_counter_reg(8 downto 5)
    );
\last_counter_out_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \last_counter_out[31]_i_2_n_0\,
      D => p_2_in(9),
      Q => \^last_counter\(9),
      R => \last_counter_out[31]_i_1_n_0\
    );
last_sign_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E200"
    )
        port map (
      I0 => last_sign,
      I1 => source_select(4),
      I2 => p_0_in,
      I3 => enable,
      O => last_sign_i_1_n_0
    );
last_sign_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => last_sign_i_1_n_0,
      Q => last_sign,
      R => '0'
    );
trigger_armed_int_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000BAAA0000"
    )
        port map (
      I0 => \^trigger_armed_int_reg_0\,
      I1 => trigger_out2,
      I2 => trigger_armed_int_pre_reg_n_0,
      I3 => trigger_armed_int1,
      I4 => enable,
      I5 => trigger_reset,
      O => trigger_armed_int_i_1_n_0
    );
trigger_armed_int_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => trigger_armed_int_i_3_n_0,
      I1 => \^last_counter\(17),
      I2 => \^last_counter\(16),
      I3 => trigger_armed_int_i_4_n_0,
      I4 => trigger_armed_int_i_5_n_0,
      O => trigger_armed_int1
    );
trigger_armed_int_i_3: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => trigger_armed_int_i_6_n_0,
      I1 => \^last_counter\(26),
      I2 => \^last_counter\(27),
      I3 => \^last_counter\(28),
      I4 => \^last_counter\(29),
      O => trigger_armed_int_i_3_n_0
    );
trigger_armed_int_i_4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => trigger_armed_int_i_7_n_0,
      I1 => trigger_armed_int_i_8_n_0,
      I2 => \^last_counter\(3),
      I3 => \^last_counter\(2),
      I4 => \^last_counter\(14),
      I5 => trigger_armed_int_i_9_n_0,
      O => trigger_armed_int_i_4_n_0
    );
trigger_armed_int_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \^last_counter\(25),
      I1 => \^last_counter\(24),
      I2 => \^last_counter\(23),
      I3 => \^last_counter\(22),
      O => trigger_armed_int_i_5_n_0
    );
trigger_armed_int_i_6: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => \^last_counter\(18),
      I1 => \^last_counter\(19),
      I2 => \^last_counter\(20),
      I3 => \^last_counter\(21),
      I4 => \^last_counter\(31),
      I5 => \^last_counter\(30),
      O => trigger_armed_int_i_6_n_0
    );
trigger_armed_int_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \^last_counter\(8),
      I1 => \^last_counter\(11),
      I2 => \^last_counter\(6),
      I3 => \^last_counter\(9),
      O => trigger_armed_int_i_7_n_0
    );
trigger_armed_int_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \^last_counter\(12),
      I1 => \^last_counter\(15),
      I2 => \^last_counter\(10),
      I3 => \^last_counter\(13),
      O => trigger_armed_int_i_8_n_0
    );
trigger_armed_int_i_9: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \^last_counter\(4),
      I1 => \^last_counter\(7),
      I2 => \^last_counter\(1),
      I3 => \^last_counter\(5),
      O => trigger_armed_int_i_9_n_0
    );
trigger_armed_int_pre_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000BF800000"
    )
        port map (
      I0 => trigger_armed_int_pre_reg_n_0,
      I1 => trigger_out2,
      I2 => \^trigger_armed_int_reg_0\,
      I3 => trigger_arm,
      I4 => enable,
      I5 => trigger_reset,
      O => trigger_armed_int_pre_i_1_n_0
    );
trigger_armed_int_pre_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => trigger_armed_int_pre_i_1_n_0,
      Q => trigger_armed_int_pre_reg_n_0,
      R => '0'
    );
trigger_armed_int_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => trigger_armed_int_i_1_n_0,
      Q => \^trigger_armed_int_reg_0\,
      R => '0'
    );
trigger_out2_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => trigger_out2_carry_n_0,
      CO(2) => trigger_out2_carry_n_1,
      CO(1) => trigger_out2_carry_n_2,
      CO(0) => trigger_out2_carry_n_3,
      CYINIT => '1',
      DI(3) => trigger_out2_carry_i_1_n_0,
      DI(2) => trigger_out2_carry_i_2_n_0,
      DI(1) => trigger_out2_carry_i_3_n_0,
      DI(0) => trigger_out2_carry_i_4_n_0,
      O(3 downto 0) => NLW_trigger_out2_carry_O_UNCONNECTED(3 downto 0),
      S(3) => trigger_out2_carry_i_5_n_0,
      S(2) => trigger_out2_carry_i_6_n_0,
      S(1) => trigger_out2_carry_i_7_n_0,
      S(0) => trigger_out2_carry_i_8_n_0
    );
\trigger_out2_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => trigger_out2_carry_n_0,
      CO(3) => \trigger_out2_carry__0_n_0\,
      CO(2) => \trigger_out2_carry__0_n_1\,
      CO(1) => \trigger_out2_carry__0_n_2\,
      CO(0) => \trigger_out2_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \trigger_out2_carry__0_i_1_n_0\,
      DI(2) => \trigger_out2_carry__0_i_2_n_0\,
      DI(1) => \trigger_out2_carry__0_i_3_n_0\,
      DI(0) => \trigger_out2_carry__0_i_4_n_0\,
      O(3 downto 0) => \NLW_trigger_out2_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \trigger_out2_carry__0_i_5_n_0\,
      S(2) => \trigger_out2_carry__0_i_6_n_0\,
      S(1) => \trigger_out2_carry__0_i_7_n_0\,
      S(0) => \trigger_out2_carry__0_i_8_n_0\
    );
\trigger_out2_carry__0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => delayed_trigger_counter_reg(14),
      I1 => trigger_out3(14),
      I2 => trigger_out3(15),
      I3 => delayed_trigger_counter_reg(15),
      O => \trigger_out2_carry__0_i_1_n_0\
    );
\trigger_out2_carry__0_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => delayed_trigger_counter_reg(12),
      I1 => trigger_out3(12),
      I2 => trigger_out3(13),
      I3 => delayed_trigger_counter_reg(13),
      O => \trigger_out2_carry__0_i_2_n_0\
    );
\trigger_out2_carry__0_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => delayed_trigger_counter_reg(10),
      I1 => trigger_out3(10),
      I2 => trigger_out3(11),
      I3 => delayed_trigger_counter_reg(11),
      O => \trigger_out2_carry__0_i_3_n_0\
    );
\trigger_out2_carry__0_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => delayed_trigger_counter_reg(8),
      I1 => trigger_out3(8),
      I2 => trigger_out3(9),
      I3 => delayed_trigger_counter_reg(9),
      O => \trigger_out2_carry__0_i_4_n_0\
    );
\trigger_out2_carry__0_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => trigger_out3(15),
      I1 => delayed_trigger_counter_reg(15),
      I2 => trigger_out3(14),
      I3 => delayed_trigger_counter_reg(14),
      O => \trigger_out2_carry__0_i_5_n_0\
    );
\trigger_out2_carry__0_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => trigger_out3(13),
      I1 => delayed_trigger_counter_reg(13),
      I2 => trigger_out3(12),
      I3 => delayed_trigger_counter_reg(12),
      O => \trigger_out2_carry__0_i_6_n_0\
    );
\trigger_out2_carry__0_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => trigger_out3(11),
      I1 => delayed_trigger_counter_reg(11),
      I2 => trigger_out3(10),
      I3 => delayed_trigger_counter_reg(10),
      O => \trigger_out2_carry__0_i_7_n_0\
    );
\trigger_out2_carry__0_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => trigger_out3(9),
      I1 => delayed_trigger_counter_reg(9),
      I2 => trigger_out3(8),
      I3 => delayed_trigger_counter_reg(8),
      O => \trigger_out2_carry__0_i_8_n_0\
    );
\trigger_out2_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \trigger_out2_carry__0_n_0\,
      CO(3) => \trigger_out2_carry__1_n_0\,
      CO(2) => \trigger_out2_carry__1_n_1\,
      CO(1) => \trigger_out2_carry__1_n_2\,
      CO(0) => \trigger_out2_carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \trigger_out2_carry__1_i_1_n_0\,
      DI(2) => \trigger_out2_carry__1_i_2_n_0\,
      DI(1) => \trigger_out2_carry__1_i_3_n_0\,
      DI(0) => \trigger_out2_carry__1_i_4_n_0\,
      O(3 downto 0) => \NLW_trigger_out2_carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => \trigger_out2_carry__1_i_5_n_0\,
      S(2) => \trigger_out2_carry__1_i_6_n_0\,
      S(1) => \trigger_out2_carry__1_i_7_n_0\,
      S(0) => \trigger_out2_carry__1_i_8_n_0\
    );
\trigger_out2_carry__1_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => delayed_trigger_counter_reg(22),
      I1 => trigger_out3(22),
      I2 => trigger_out3(23),
      I3 => delayed_trigger_counter_reg(23),
      O => \trigger_out2_carry__1_i_1_n_0\
    );
\trigger_out2_carry__1_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => delayed_trigger_counter_reg(20),
      I1 => trigger_out3(20),
      I2 => trigger_out3(21),
      I3 => delayed_trigger_counter_reg(21),
      O => \trigger_out2_carry__1_i_2_n_0\
    );
\trigger_out2_carry__1_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => delayed_trigger_counter_reg(18),
      I1 => trigger_out3(18),
      I2 => trigger_out3(19),
      I3 => delayed_trigger_counter_reg(19),
      O => \trigger_out2_carry__1_i_3_n_0\
    );
\trigger_out2_carry__1_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => delayed_trigger_counter_reg(16),
      I1 => trigger_out3(16),
      I2 => trigger_out3(17),
      I3 => delayed_trigger_counter_reg(17),
      O => \trigger_out2_carry__1_i_4_n_0\
    );
\trigger_out2_carry__1_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => trigger_out3(23),
      I1 => delayed_trigger_counter_reg(23),
      I2 => trigger_out3(22),
      I3 => delayed_trigger_counter_reg(22),
      O => \trigger_out2_carry__1_i_5_n_0\
    );
\trigger_out2_carry__1_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => trigger_out3(21),
      I1 => delayed_trigger_counter_reg(21),
      I2 => trigger_out3(20),
      I3 => delayed_trigger_counter_reg(20),
      O => \trigger_out2_carry__1_i_6_n_0\
    );
\trigger_out2_carry__1_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => trigger_out3(19),
      I1 => delayed_trigger_counter_reg(19),
      I2 => trigger_out3(18),
      I3 => delayed_trigger_counter_reg(18),
      O => \trigger_out2_carry__1_i_7_n_0\
    );
\trigger_out2_carry__1_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => trigger_out3(17),
      I1 => delayed_trigger_counter_reg(17),
      I2 => trigger_out3(16),
      I3 => delayed_trigger_counter_reg(16),
      O => \trigger_out2_carry__1_i_8_n_0\
    );
\trigger_out2_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \trigger_out2_carry__1_n_0\,
      CO(3) => trigger_out2,
      CO(2) => \trigger_out2_carry__2_n_1\,
      CO(1) => \trigger_out2_carry__2_n_2\,
      CO(0) => \trigger_out2_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \trigger_out2_carry__2_i_1_n_0\,
      DI(2) => \trigger_out2_carry__2_i_2_n_0\,
      DI(1) => \trigger_out2_carry__2_i_3_n_0\,
      DI(0) => \trigger_out2_carry__2_i_4_n_0\,
      O(3 downto 0) => \NLW_trigger_out2_carry__2_O_UNCONNECTED\(3 downto 0),
      S(3) => \trigger_out2_carry__2_i_5_n_0\,
      S(2) => \trigger_out2_carry__2_i_6_n_0\,
      S(1) => \trigger_out2_carry__2_i_7_n_0\,
      S(0) => \trigger_out2_carry__2_i_8_n_0\
    );
\trigger_out2_carry__2_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => delayed_trigger_counter_reg(30),
      I1 => trigger_out3(30),
      I2 => trigger_out3(31),
      I3 => delayed_trigger_counter_reg(31),
      O => \trigger_out2_carry__2_i_1_n_0\
    );
\trigger_out2_carry__2_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => delayed_trigger_counter_reg(28),
      I1 => trigger_out3(28),
      I2 => trigger_out3(29),
      I3 => delayed_trigger_counter_reg(29),
      O => \trigger_out2_carry__2_i_2_n_0\
    );
\trigger_out2_carry__2_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => delayed_trigger_counter_reg(26),
      I1 => trigger_out3(26),
      I2 => trigger_out3(27),
      I3 => delayed_trigger_counter_reg(27),
      O => \trigger_out2_carry__2_i_3_n_0\
    );
\trigger_out2_carry__2_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => delayed_trigger_counter_reg(24),
      I1 => trigger_out3(24),
      I2 => trigger_out3(25),
      I3 => delayed_trigger_counter_reg(25),
      O => \trigger_out2_carry__2_i_4_n_0\
    );
\trigger_out2_carry__2_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => trigger_out3(31),
      I1 => delayed_trigger_counter_reg(31),
      I2 => trigger_out3(30),
      I3 => delayed_trigger_counter_reg(30),
      O => \trigger_out2_carry__2_i_5_n_0\
    );
\trigger_out2_carry__2_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => trigger_out3(29),
      I1 => delayed_trigger_counter_reg(29),
      I2 => trigger_out3(28),
      I3 => delayed_trigger_counter_reg(28),
      O => \trigger_out2_carry__2_i_6_n_0\
    );
\trigger_out2_carry__2_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => trigger_out3(27),
      I1 => delayed_trigger_counter_reg(27),
      I2 => trigger_out3(26),
      I3 => delayed_trigger_counter_reg(26),
      O => \trigger_out2_carry__2_i_7_n_0\
    );
\trigger_out2_carry__2_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => trigger_out3(25),
      I1 => delayed_trigger_counter_reg(25),
      I2 => trigger_out3(24),
      I3 => delayed_trigger_counter_reg(24),
      O => \trigger_out2_carry__2_i_8_n_0\
    );
trigger_out2_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => delayed_trigger_counter_reg(6),
      I1 => trigger_out3(6),
      I2 => trigger_out3(7),
      I3 => delayed_trigger_counter_reg(7),
      O => trigger_out2_carry_i_1_n_0
    );
trigger_out2_carry_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => delayed_trigger_counter_reg(4),
      I1 => trigger_out3(4),
      I2 => trigger_out3(5),
      I3 => delayed_trigger_counter_reg(5),
      O => trigger_out2_carry_i_2_n_0
    );
trigger_out2_carry_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => delayed_trigger_counter_reg(2),
      I1 => trigger_out3(2),
      I2 => trigger_out3(3),
      I3 => delayed_trigger_counter_reg(3),
      O => trigger_out2_carry_i_3_n_0
    );
trigger_out2_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => delayed_trigger_counter_reg(0),
      I1 => trigger_out3(0),
      I2 => trigger_out3(1),
      I3 => delayed_trigger_counter_reg(1),
      O => trigger_out2_carry_i_4_n_0
    );
trigger_out2_carry_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => trigger_out3(7),
      I1 => delayed_trigger_counter_reg(7),
      I2 => trigger_out3(6),
      I3 => delayed_trigger_counter_reg(6),
      O => trigger_out2_carry_i_5_n_0
    );
trigger_out2_carry_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => trigger_out3(5),
      I1 => delayed_trigger_counter_reg(5),
      I2 => trigger_out3(4),
      I3 => delayed_trigger_counter_reg(4),
      O => trigger_out2_carry_i_6_n_0
    );
trigger_out2_carry_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => trigger_out3(3),
      I1 => delayed_trigger_counter_reg(3),
      I2 => trigger_out3(2),
      I3 => delayed_trigger_counter_reg(2),
      O => trigger_out2_carry_i_7_n_0
    );
trigger_out2_carry_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => trigger_out3(1),
      I1 => delayed_trigger_counter_reg(1),
      I2 => trigger_out3(0),
      I3 => delayed_trigger_counter_reg(0),
      O => trigger_out2_carry_i_8_n_0
    );
trigger_out3_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => trigger_out3_carry_n_0,
      CO(2) => trigger_out3_carry_n_1,
      CO(1) => trigger_out3_carry_n_2,
      CO(0) => trigger_out3_carry_n_3,
      CYINIT => '0',
      DI(3 downto 0) => reference_counter(3 downto 0),
      O(3 downto 0) => trigger_out3(3 downto 0),
      S(3) => trigger_out3_carry_i_1_n_0,
      S(2) => trigger_out3_carry_i_2_n_0,
      S(1) => trigger_out3_carry_i_3_n_0,
      S(0) => trigger_out3_carry_i_4_n_0
    );
\trigger_out3_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => trigger_out3_carry_n_0,
      CO(3) => \trigger_out3_carry__0_n_0\,
      CO(2) => \trigger_out3_carry__0_n_1\,
      CO(1) => \trigger_out3_carry__0_n_2\,
      CO(0) => \trigger_out3_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => reference_counter(7 downto 4),
      O(3 downto 0) => trigger_out3(7 downto 4),
      S(3) => \trigger_out3_carry__0_i_1_n_0\,
      S(2) => \trigger_out3_carry__0_i_2_n_0\,
      S(1) => \trigger_out3_carry__0_i_3_n_0\,
      S(0) => \trigger_out3_carry__0_i_4_n_0\
    );
\trigger_out3_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(7),
      I1 => trigger_presamples(7),
      O => \trigger_out3_carry__0_i_1_n_0\
    );
\trigger_out3_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(6),
      I1 => trigger_presamples(6),
      O => \trigger_out3_carry__0_i_2_n_0\
    );
\trigger_out3_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(5),
      I1 => trigger_presamples(5),
      O => \trigger_out3_carry__0_i_3_n_0\
    );
\trigger_out3_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(4),
      I1 => trigger_presamples(4),
      O => \trigger_out3_carry__0_i_4_n_0\
    );
\trigger_out3_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \trigger_out3_carry__0_n_0\,
      CO(3) => \trigger_out3_carry__1_n_0\,
      CO(2) => \trigger_out3_carry__1_n_1\,
      CO(1) => \trigger_out3_carry__1_n_2\,
      CO(0) => \trigger_out3_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => reference_counter(11 downto 8),
      O(3 downto 0) => trigger_out3(11 downto 8),
      S(3) => \trigger_out3_carry__1_i_1_n_0\,
      S(2) => \trigger_out3_carry__1_i_2_n_0\,
      S(1) => \trigger_out3_carry__1_i_3_n_0\,
      S(0) => \trigger_out3_carry__1_i_4_n_0\
    );
\trigger_out3_carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(11),
      I1 => trigger_presamples(11),
      O => \trigger_out3_carry__1_i_1_n_0\
    );
\trigger_out3_carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(10),
      I1 => trigger_presamples(10),
      O => \trigger_out3_carry__1_i_2_n_0\
    );
\trigger_out3_carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(9),
      I1 => trigger_presamples(9),
      O => \trigger_out3_carry__1_i_3_n_0\
    );
\trigger_out3_carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(8),
      I1 => trigger_presamples(8),
      O => \trigger_out3_carry__1_i_4_n_0\
    );
\trigger_out3_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \trigger_out3_carry__1_n_0\,
      CO(3) => \trigger_out3_carry__2_n_0\,
      CO(2) => \trigger_out3_carry__2_n_1\,
      CO(1) => \trigger_out3_carry__2_n_2\,
      CO(0) => \trigger_out3_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => reference_counter(15 downto 12),
      O(3 downto 0) => trigger_out3(15 downto 12),
      S(3) => \trigger_out3_carry__2_i_1_n_0\,
      S(2) => \trigger_out3_carry__2_i_2_n_0\,
      S(1) => \trigger_out3_carry__2_i_3_n_0\,
      S(0) => \trigger_out3_carry__2_i_4_n_0\
    );
\trigger_out3_carry__2_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(15),
      I1 => trigger_presamples(15),
      O => \trigger_out3_carry__2_i_1_n_0\
    );
\trigger_out3_carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(14),
      I1 => trigger_presamples(14),
      O => \trigger_out3_carry__2_i_2_n_0\
    );
\trigger_out3_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(13),
      I1 => trigger_presamples(13),
      O => \trigger_out3_carry__2_i_3_n_0\
    );
\trigger_out3_carry__2_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(12),
      I1 => trigger_presamples(12),
      O => \trigger_out3_carry__2_i_4_n_0\
    );
\trigger_out3_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \trigger_out3_carry__2_n_0\,
      CO(3) => \trigger_out3_carry__3_n_0\,
      CO(2) => \trigger_out3_carry__3_n_1\,
      CO(1) => \trigger_out3_carry__3_n_2\,
      CO(0) => \trigger_out3_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => reference_counter(19 downto 16),
      O(3 downto 0) => trigger_out3(19 downto 16),
      S(3) => \trigger_out3_carry__3_i_1_n_0\,
      S(2) => \trigger_out3_carry__3_i_2_n_0\,
      S(1) => \trigger_out3_carry__3_i_3_n_0\,
      S(0) => \trigger_out3_carry__3_i_4_n_0\
    );
\trigger_out3_carry__3_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(19),
      I1 => trigger_presamples(19),
      O => \trigger_out3_carry__3_i_1_n_0\
    );
\trigger_out3_carry__3_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(18),
      I1 => trigger_presamples(18),
      O => \trigger_out3_carry__3_i_2_n_0\
    );
\trigger_out3_carry__3_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(17),
      I1 => trigger_presamples(17),
      O => \trigger_out3_carry__3_i_3_n_0\
    );
\trigger_out3_carry__3_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(16),
      I1 => trigger_presamples(16),
      O => \trigger_out3_carry__3_i_4_n_0\
    );
\trigger_out3_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \trigger_out3_carry__3_n_0\,
      CO(3) => \trigger_out3_carry__4_n_0\,
      CO(2) => \trigger_out3_carry__4_n_1\,
      CO(1) => \trigger_out3_carry__4_n_2\,
      CO(0) => \trigger_out3_carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => reference_counter(23 downto 20),
      O(3 downto 0) => trigger_out3(23 downto 20),
      S(3) => \trigger_out3_carry__4_i_1_n_0\,
      S(2) => \trigger_out3_carry__4_i_2_n_0\,
      S(1) => \trigger_out3_carry__4_i_3_n_0\,
      S(0) => \trigger_out3_carry__4_i_4_n_0\
    );
\trigger_out3_carry__4_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(23),
      I1 => trigger_presamples(23),
      O => \trigger_out3_carry__4_i_1_n_0\
    );
\trigger_out3_carry__4_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(22),
      I1 => trigger_presamples(22),
      O => \trigger_out3_carry__4_i_2_n_0\
    );
\trigger_out3_carry__4_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(21),
      I1 => trigger_presamples(21),
      O => \trigger_out3_carry__4_i_3_n_0\
    );
\trigger_out3_carry__4_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(20),
      I1 => trigger_presamples(20),
      O => \trigger_out3_carry__4_i_4_n_0\
    );
\trigger_out3_carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \trigger_out3_carry__4_n_0\,
      CO(3) => \trigger_out3_carry__5_n_0\,
      CO(2) => \trigger_out3_carry__5_n_1\,
      CO(1) => \trigger_out3_carry__5_n_2\,
      CO(0) => \trigger_out3_carry__5_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => reference_counter(27 downto 24),
      O(3 downto 0) => trigger_out3(27 downto 24),
      S(3) => \trigger_out3_carry__5_i_1_n_0\,
      S(2) => \trigger_out3_carry__5_i_2_n_0\,
      S(1) => \trigger_out3_carry__5_i_3_n_0\,
      S(0) => \trigger_out3_carry__5_i_4_n_0\
    );
\trigger_out3_carry__5_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(27),
      I1 => trigger_presamples(27),
      O => \trigger_out3_carry__5_i_1_n_0\
    );
\trigger_out3_carry__5_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(26),
      I1 => trigger_presamples(26),
      O => \trigger_out3_carry__5_i_2_n_0\
    );
\trigger_out3_carry__5_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(25),
      I1 => trigger_presamples(25),
      O => \trigger_out3_carry__5_i_3_n_0\
    );
\trigger_out3_carry__5_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(24),
      I1 => trigger_presamples(24),
      O => \trigger_out3_carry__5_i_4_n_0\
    );
\trigger_out3_carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \trigger_out3_carry__5_n_0\,
      CO(3) => \NLW_trigger_out3_carry__6_CO_UNCONNECTED\(3),
      CO(2) => \trigger_out3_carry__6_n_1\,
      CO(1) => \trigger_out3_carry__6_n_2\,
      CO(0) => \trigger_out3_carry__6_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2 downto 0) => reference_counter(30 downto 28),
      O(3 downto 0) => trigger_out3(31 downto 28),
      S(3) => \trigger_out3_carry__6_i_1_n_0\,
      S(2) => \trigger_out3_carry__6_i_2_n_0\,
      S(1) => \trigger_out3_carry__6_i_3_n_0\,
      S(0) => \trigger_out3_carry__6_i_4_n_0\
    );
\trigger_out3_carry__6_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(31),
      I1 => trigger_presamples(31),
      O => \trigger_out3_carry__6_i_1_n_0\
    );
\trigger_out3_carry__6_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(30),
      I1 => trigger_presamples(30),
      O => \trigger_out3_carry__6_i_2_n_0\
    );
\trigger_out3_carry__6_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(29),
      I1 => trigger_presamples(29),
      O => \trigger_out3_carry__6_i_3_n_0\
    );
\trigger_out3_carry__6_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(28),
      I1 => trigger_presamples(28),
      O => \trigger_out3_carry__6_i_4_n_0\
    );
trigger_out3_carry_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(3),
      I1 => trigger_presamples(3),
      O => trigger_out3_carry_i_1_n_0
    );
trigger_out3_carry_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(2),
      I1 => trigger_presamples(2),
      O => trigger_out3_carry_i_2_n_0
    );
trigger_out3_carry_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(1),
      I1 => trigger_presamples(1),
      O => trigger_out3_carry_i_3_n_0
    );
trigger_out3_carry_i_4: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => reference_counter(0),
      I1 => trigger_presamples(0),
      O => trigger_out3_carry_i_4_n_0
    );
trigger_out_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"75757555"
    )
        port map (
      I0 => enable,
      I1 => trigger_reset,
      I2 => \^trigger_armed_int_reg_0\,
      I3 => trigger_out2,
      I4 => \^trigger\,
      O => trigger_out_i_1_n_0
    );
trigger_out_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => trigger_out_i_1_n_0,
      Q => \^trigger\,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_counter_delayed_trig_0_0 is
  port (
    clk : in STD_LOGIC;
    enable : in STD_LOGIC;
    trigger_arm : in STD_LOGIC;
    trigger_reset : in STD_LOGIC;
    dios : in STD_LOGIC_VECTOR ( 7 downto 0 );
    adc0 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    adc1 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    source_select : in STD_LOGIC_VECTOR ( 4 downto 0 );
    trigger_presamples : in STD_LOGIC_VECTOR ( 31 downto 0 );
    reference_counter : in STD_LOGIC_VECTOR ( 31 downto 0 );
    trigger : out STD_LOGIC;
    trigger_armed : out STD_LOGIC;
    last_counter : out STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of system_counter_delayed_trig_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of system_counter_delayed_trig_0_0 : entity is "system_counter_delayed_trig_0_0,counter_delayed_trigger,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of system_counter_delayed_trig_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of system_counter_delayed_trig_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of system_counter_delayed_trig_0_0 : entity is "counter_delayed_trigger,Vivado 2021.2";
end system_counter_delayed_trig_0_0;

architecture STRUCTURE of system_counter_delayed_trig_0_0 is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of trigger_reset : signal is "xilinx.com:signal:reset:1.0 trigger_reset RST";
  attribute X_INTERFACE_PARAMETER of trigger_reset : signal is "XIL_INTERFACENAME trigger_reset, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
inst: entity work.system_counter_delayed_trig_0_0_counter_delayed_trigger
     port map (
      adc0(0) => adc0(15),
      adc1(0) => adc1(15),
      clk => clk,
      dios(7 downto 0) => dios(7 downto 0),
      enable => enable,
      last_counter(31 downto 0) => last_counter(31 downto 0),
      reference_counter(31 downto 0) => reference_counter(31 downto 0),
      source_select(4 downto 0) => source_select(4 downto 0),
      trigger => trigger,
      trigger_arm => trigger_arm,
      trigger_armed_int_reg_0 => trigger_armed,
      trigger_presamples(31 downto 0) => trigger_presamples(31 downto 0),
      trigger_reset => trigger_reset
    );
end STRUCTURE;
