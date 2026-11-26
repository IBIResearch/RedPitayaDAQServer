-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:37:56 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_reset_manager_0_0/system_reset_manager_0_0_sim_netlist.vhdl
-- Design      : system_reset_manager_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_reset_manager_0_0_reset_manager is
  port (
    start_ramp_down : out STD_LOGIC_VECTOR ( 1 downto 0 );
    stateOutputOn_reg_0 : out STD_LOGIC;
    led : out STD_LOGIC_VECTOR ( 6 downto 0 );
    reset_sts : out STD_LOGIC_VECTOR ( 0 to 0 );
    fourier_synth_aresetn_1 : out STD_LOGIC;
    fourier_synth_aresetn_2 : out STD_LOGIC;
    sata_out : out STD_LOGIC;
    keep_alive_aresetn : out STD_LOGIC;
    trigger : inout STD_LOGIC;
    watchdog : inout STD_LOGIC;
    instant_reset : inout STD_LOGIC;
    reset_ack : inout STD_LOGIC;
    alive_signal : inout STD_LOGIC;
    master_trigger : inout STD_LOGIC;
    ramping_cfg : in STD_LOGIC_VECTOR ( 3 downto 0 );
    peripheral_aresetn : in STD_LOGIC;
    clk : in STD_LOGIC;
    sata_trigger : in STD_LOGIC;
    reset_cfg : in STD_LOGIC_VECTOR ( 5 downto 0 );
    counter_trigger : in STD_LOGIC;
    isMaster : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of system_reset_manager_0_0_reset_manager : entity is "reset_manager";
end system_reset_manager_0_0_reset_manager;

architecture STRUCTURE of system_reset_manager_0_0_reset_manager is
  signal \alive_signal_counter0_carry__0_n_0\ : STD_LOGIC;
  signal \alive_signal_counter0_carry__0_n_1\ : STD_LOGIC;
  signal \alive_signal_counter0_carry__0_n_2\ : STD_LOGIC;
  signal \alive_signal_counter0_carry__0_n_3\ : STD_LOGIC;
  signal \alive_signal_counter0_carry__1_n_0\ : STD_LOGIC;
  signal \alive_signal_counter0_carry__1_n_1\ : STD_LOGIC;
  signal \alive_signal_counter0_carry__1_n_2\ : STD_LOGIC;
  signal \alive_signal_counter0_carry__1_n_3\ : STD_LOGIC;
  signal \alive_signal_counter0_carry__2_n_0\ : STD_LOGIC;
  signal \alive_signal_counter0_carry__2_n_1\ : STD_LOGIC;
  signal \alive_signal_counter0_carry__2_n_2\ : STD_LOGIC;
  signal \alive_signal_counter0_carry__2_n_3\ : STD_LOGIC;
  signal \alive_signal_counter0_carry__3_n_0\ : STD_LOGIC;
  signal \alive_signal_counter0_carry__3_n_1\ : STD_LOGIC;
  signal \alive_signal_counter0_carry__3_n_2\ : STD_LOGIC;
  signal \alive_signal_counter0_carry__3_n_3\ : STD_LOGIC;
  signal \alive_signal_counter0_carry__4_n_2\ : STD_LOGIC;
  signal \alive_signal_counter0_carry__4_n_3\ : STD_LOGIC;
  signal alive_signal_counter0_carry_n_0 : STD_LOGIC;
  signal alive_signal_counter0_carry_n_1 : STD_LOGIC;
  signal alive_signal_counter0_carry_n_2 : STD_LOGIC;
  signal alive_signal_counter0_carry_n_3 : STD_LOGIC;
  signal \alive_signal_counter[23]_i_1_n_0\ : STD_LOGIC;
  signal \alive_signal_counter[23]_i_2_n_0\ : STD_LOGIC;
  signal \alive_signal_counter[23]_i_3_n_0\ : STD_LOGIC;
  signal \alive_signal_counter[23]_i_4_n_0\ : STD_LOGIC;
  signal \alive_signal_counter[23]_i_5_n_0\ : STD_LOGIC;
  signal \alive_signal_counter[23]_i_6_n_0\ : STD_LOGIC;
  signal \alive_signal_counter_reg_n_0_[0]\ : STD_LOGIC;
  signal \alive_signal_counter_reg_n_0_[10]\ : STD_LOGIC;
  signal \alive_signal_counter_reg_n_0_[11]\ : STD_LOGIC;
  signal \alive_signal_counter_reg_n_0_[12]\ : STD_LOGIC;
  signal \alive_signal_counter_reg_n_0_[13]\ : STD_LOGIC;
  signal \alive_signal_counter_reg_n_0_[14]\ : STD_LOGIC;
  signal \alive_signal_counter_reg_n_0_[15]\ : STD_LOGIC;
  signal \alive_signal_counter_reg_n_0_[16]\ : STD_LOGIC;
  signal \alive_signal_counter_reg_n_0_[17]\ : STD_LOGIC;
  signal \alive_signal_counter_reg_n_0_[18]\ : STD_LOGIC;
  signal \alive_signal_counter_reg_n_0_[19]\ : STD_LOGIC;
  signal \alive_signal_counter_reg_n_0_[1]\ : STD_LOGIC;
  signal \alive_signal_counter_reg_n_0_[20]\ : STD_LOGIC;
  signal \alive_signal_counter_reg_n_0_[21]\ : STD_LOGIC;
  signal \alive_signal_counter_reg_n_0_[22]\ : STD_LOGIC;
  signal \alive_signal_counter_reg_n_0_[23]\ : STD_LOGIC;
  signal \alive_signal_counter_reg_n_0_[2]\ : STD_LOGIC;
  signal \alive_signal_counter_reg_n_0_[3]\ : STD_LOGIC;
  signal \alive_signal_counter_reg_n_0_[4]\ : STD_LOGIC;
  signal \alive_signal_counter_reg_n_0_[5]\ : STD_LOGIC;
  signal \alive_signal_counter_reg_n_0_[6]\ : STD_LOGIC;
  signal \alive_signal_counter_reg_n_0_[7]\ : STD_LOGIC;
  signal \alive_signal_counter_reg_n_0_[8]\ : STD_LOGIC;
  signal \alive_signal_counter_reg_n_0_[9]\ : STD_LOGIC;
  signal alive_signal_int_i_1_n_0 : STD_LOGIC;
  signal alive_signal_int_i_2_n_0 : STD_LOGIC;
  signal alive_signal_int_i_3_n_0 : STD_LOGIC;
  signal alive_signal_int_i_4_n_0 : STD_LOGIC;
  signal alive_signal_out : STD_LOGIC;
  signal \fourier_synth_aresetn_1_int1__1\ : STD_LOGIC;
  signal fourier_synth_aresetn_1_int_i_1_n_0 : STD_LOGIC;
  signal fourier_synth_aresetn_2_int_i_1_n_0 : STD_LOGIC;
  signal instant_reset_in : STD_LOGIC;
  signal instant_reset_in_int_pre : STD_LOGIC;
  signal \^keep_alive_aresetn\ : STD_LOGIC;
  signal keep_alive_aresetn_int_i_1_n_0 : STD_LOGIC;
  signal \^led\ : STD_LOGIC_VECTOR ( 6 downto 0 );
  signal masterTriggerState_pre : STD_LOGIC;
  signal master_trigger_out : STD_LOGIC;
  signal p_1_in : STD_LOGIC_VECTOR ( 23 downto 0 );
  signal pdm_aresetn_int_i_1_n_0 : STD_LOGIC;
  signal pdm_aresetn_int_i_2_n_0 : STD_LOGIC;
  signal peripheral_aresetn_int_pre : STD_LOGIC;
  signal \^reset_sts\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal sata_trigger_int : STD_LOGIC;
  signal stateOutputOnNext : STD_LOGIC;
  signal stateOutputOnNext_i_1_n_0 : STD_LOGIC;
  signal stateOutputOn_i_1_n_0 : STD_LOGIC;
  signal \^stateoutputon_reg_0\ : STD_LOGIC;
  signal triggerState1 : STD_LOGIC;
  signal triggerState_i_1_n_0 : STD_LOGIC;
  signal trigger_in : STD_LOGIC;
  signal trigger_in_int_pre : STD_LOGIC;
  signal watchdog_in : STD_LOGIC;
  signal watchdog_in_int_pre : STD_LOGIC;
  signal write_to_ram_aresetn_int_i_1_n_0 : STD_LOGIC;
  signal NLW_IOBUF_alive_signal_O_UNCONNECTED : STD_LOGIC;
  signal NLW_IOBUF_master_trigger_O_UNCONNECTED : STD_LOGIC;
  signal NLW_IOBUF_reset_ack_O_UNCONNECTED : STD_LOGIC;
  signal \NLW_alive_signal_counter0_carry__4_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_alive_signal_counter0_carry__4_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute BOX_TYPE : string;
  attribute BOX_TYPE of IOBUF_alive_signal : label is "PRIMITIVE";
  attribute BOX_TYPE of IOBUF_instant_reset : label is "PRIMITIVE";
  attribute BOX_TYPE of IOBUF_master_trigger : label is "PRIMITIVE";
  attribute BOX_TYPE of IOBUF_reset_ack : label is "PRIMITIVE";
  attribute BOX_TYPE of IOBUF_trigger : label is "PRIMITIVE";
  attribute BOX_TYPE of IOBUF_watchdog : label is "PRIMITIVE";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of alive_signal_counter0_carry : label is 35;
  attribute ADDER_THRESHOLD of \alive_signal_counter0_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \alive_signal_counter0_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \alive_signal_counter0_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \alive_signal_counter0_carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \alive_signal_counter0_carry__4\ : label is 35;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \alive_signal_counter[23]_i_2\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of alive_signal_int_i_3 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of fourier_synth_aresetn_1_int_i_2 : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of pdm_aresetn_int_i_1 : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \start_ramp_down[1]_INST_0\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of stateOutputOnNext_i_1 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of stateOutputOn_i_1 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of write_to_ram_aresetn_int_i_1 : label is "soft_lutpair2";
begin
  keep_alive_aresetn <= \^keep_alive_aresetn\;
  led(6 downto 0) <= \^led\(6 downto 0);
  reset_sts(0) <= \^reset_sts\(0);
  stateOutputOn_reg_0 <= \^stateoutputon_reg_0\;
IOBUF_alive_signal: unisim.vcomponents.IOBUF
     port map (
      I => alive_signal_out,
      IO => alive_signal,
      O => NLW_IOBUF_alive_signal_O_UNCONNECTED,
      T => '0'
    );
IOBUF_instant_reset: unisim.vcomponents.IOBUF
     port map (
      I => '0',
      IO => instant_reset,
      O => instant_reset_in,
      T => '1'
    );
IOBUF_master_trigger: unisim.vcomponents.IOBUF
     port map (
      I => master_trigger_out,
      IO => master_trigger,
      O => NLW_IOBUF_master_trigger_O_UNCONNECTED,
      T => '0'
    );
IOBUF_reset_ack: unisim.vcomponents.IOBUF
     port map (
      I => watchdog_in,
      IO => reset_ack,
      O => NLW_IOBUF_reset_ack_O_UNCONNECTED,
      T => '0'
    );
IOBUF_trigger: unisim.vcomponents.IOBUF
     port map (
      I => '0',
      IO => trigger,
      O => trigger_in,
      T => '1'
    );
IOBUF_watchdog: unisim.vcomponents.IOBUF
     port map (
      I => '0',
      IO => watchdog,
      O => watchdog_in,
      T => '1'
    );
alive_signal_counter0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => alive_signal_counter0_carry_n_0,
      CO(2) => alive_signal_counter0_carry_n_1,
      CO(1) => alive_signal_counter0_carry_n_2,
      CO(0) => alive_signal_counter0_carry_n_3,
      CYINIT => \alive_signal_counter_reg_n_0_[0]\,
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => p_1_in(4 downto 1),
      S(3) => \alive_signal_counter_reg_n_0_[4]\,
      S(2) => \alive_signal_counter_reg_n_0_[3]\,
      S(1) => \alive_signal_counter_reg_n_0_[2]\,
      S(0) => \alive_signal_counter_reg_n_0_[1]\
    );
\alive_signal_counter0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => alive_signal_counter0_carry_n_0,
      CO(3) => \alive_signal_counter0_carry__0_n_0\,
      CO(2) => \alive_signal_counter0_carry__0_n_1\,
      CO(1) => \alive_signal_counter0_carry__0_n_2\,
      CO(0) => \alive_signal_counter0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => p_1_in(8 downto 5),
      S(3) => \alive_signal_counter_reg_n_0_[8]\,
      S(2) => \alive_signal_counter_reg_n_0_[7]\,
      S(1) => \alive_signal_counter_reg_n_0_[6]\,
      S(0) => \alive_signal_counter_reg_n_0_[5]\
    );
\alive_signal_counter0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \alive_signal_counter0_carry__0_n_0\,
      CO(3) => \alive_signal_counter0_carry__1_n_0\,
      CO(2) => \alive_signal_counter0_carry__1_n_1\,
      CO(1) => \alive_signal_counter0_carry__1_n_2\,
      CO(0) => \alive_signal_counter0_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => p_1_in(12 downto 9),
      S(3) => \alive_signal_counter_reg_n_0_[12]\,
      S(2) => \alive_signal_counter_reg_n_0_[11]\,
      S(1) => \alive_signal_counter_reg_n_0_[10]\,
      S(0) => \alive_signal_counter_reg_n_0_[9]\
    );
\alive_signal_counter0_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \alive_signal_counter0_carry__1_n_0\,
      CO(3) => \alive_signal_counter0_carry__2_n_0\,
      CO(2) => \alive_signal_counter0_carry__2_n_1\,
      CO(1) => \alive_signal_counter0_carry__2_n_2\,
      CO(0) => \alive_signal_counter0_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => p_1_in(16 downto 13),
      S(3) => \alive_signal_counter_reg_n_0_[16]\,
      S(2) => \alive_signal_counter_reg_n_0_[15]\,
      S(1) => \alive_signal_counter_reg_n_0_[14]\,
      S(0) => \alive_signal_counter_reg_n_0_[13]\
    );
\alive_signal_counter0_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \alive_signal_counter0_carry__2_n_0\,
      CO(3) => \alive_signal_counter0_carry__3_n_0\,
      CO(2) => \alive_signal_counter0_carry__3_n_1\,
      CO(1) => \alive_signal_counter0_carry__3_n_2\,
      CO(0) => \alive_signal_counter0_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => p_1_in(20 downto 17),
      S(3) => \alive_signal_counter_reg_n_0_[20]\,
      S(2) => \alive_signal_counter_reg_n_0_[19]\,
      S(1) => \alive_signal_counter_reg_n_0_[18]\,
      S(0) => \alive_signal_counter_reg_n_0_[17]\
    );
\alive_signal_counter0_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \alive_signal_counter0_carry__3_n_0\,
      CO(3 downto 2) => \NLW_alive_signal_counter0_carry__4_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \alive_signal_counter0_carry__4_n_2\,
      CO(0) => \alive_signal_counter0_carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_alive_signal_counter0_carry__4_O_UNCONNECTED\(3),
      O(2 downto 0) => p_1_in(23 downto 21),
      S(3) => '0',
      S(2) => \alive_signal_counter_reg_n_0_[23]\,
      S(1) => \alive_signal_counter_reg_n_0_[22]\,
      S(0) => \alive_signal_counter_reg_n_0_[21]\
    );
\alive_signal_counter[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \alive_signal_counter_reg_n_0_[0]\,
      O => p_1_in(0)
    );
\alive_signal_counter[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8880888880808080"
    )
        port map (
      I0 => \alive_signal_counter_reg_n_0_[23]\,
      I1 => \alive_signal_counter_reg_n_0_[22]\,
      I2 => \alive_signal_counter_reg_n_0_[21]\,
      I3 => \alive_signal_counter[23]_i_2_n_0\,
      I4 => \alive_signal_counter[23]_i_3_n_0\,
      I5 => \alive_signal_counter_reg_n_0_[20]\,
      O => \alive_signal_counter[23]_i_1_n_0\
    );
\alive_signal_counter[23]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => \alive_signal_counter_reg_n_0_[17]\,
      I1 => \alive_signal_counter_reg_n_0_[19]\,
      I2 => \alive_signal_counter_reg_n_0_[18]\,
      O => \alive_signal_counter[23]_i_2_n_0\
    );
\alive_signal_counter[23]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"11101111FFFFFFFF"
    )
        port map (
      I0 => \alive_signal_counter_reg_n_0_[12]\,
      I1 => \alive_signal_counter_reg_n_0_[13]\,
      I2 => \alive_signal_counter[23]_i_4_n_0\,
      I3 => \alive_signal_counter[23]_i_5_n_0\,
      I4 => \alive_signal_counter_reg_n_0_[9]\,
      I5 => \alive_signal_counter[23]_i_6_n_0\,
      O => \alive_signal_counter[23]_i_3_n_0\
    );
\alive_signal_counter[23]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"15555555"
    )
        port map (
      I0 => \alive_signal_counter_reg_n_0_[8]\,
      I1 => \alive_signal_counter_reg_n_0_[6]\,
      I2 => \alive_signal_counter_reg_n_0_[7]\,
      I3 => \alive_signal_counter_reg_n_0_[4]\,
      I4 => \alive_signal_counter_reg_n_0_[5]\,
      O => \alive_signal_counter[23]_i_4_n_0\
    );
\alive_signal_counter[23]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \alive_signal_counter_reg_n_0_[10]\,
      I1 => \alive_signal_counter_reg_n_0_[11]\,
      O => \alive_signal_counter[23]_i_5_n_0\
    );
\alive_signal_counter[23]_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \alive_signal_counter_reg_n_0_[14]\,
      I1 => \alive_signal_counter_reg_n_0_[16]\,
      I2 => \alive_signal_counter_reg_n_0_[15]\,
      O => \alive_signal_counter[23]_i_6_n_0\
    );
\alive_signal_counter_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_1_in(0),
      Q => \alive_signal_counter_reg_n_0_[0]\,
      R => \alive_signal_counter[23]_i_1_n_0\
    );
\alive_signal_counter_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_1_in(10),
      Q => \alive_signal_counter_reg_n_0_[10]\,
      R => \alive_signal_counter[23]_i_1_n_0\
    );
\alive_signal_counter_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_1_in(11),
      Q => \alive_signal_counter_reg_n_0_[11]\,
      R => \alive_signal_counter[23]_i_1_n_0\
    );
\alive_signal_counter_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_1_in(12),
      Q => \alive_signal_counter_reg_n_0_[12]\,
      R => \alive_signal_counter[23]_i_1_n_0\
    );
\alive_signal_counter_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_1_in(13),
      Q => \alive_signal_counter_reg_n_0_[13]\,
      R => \alive_signal_counter[23]_i_1_n_0\
    );
\alive_signal_counter_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_1_in(14),
      Q => \alive_signal_counter_reg_n_0_[14]\,
      R => \alive_signal_counter[23]_i_1_n_0\
    );
\alive_signal_counter_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_1_in(15),
      Q => \alive_signal_counter_reg_n_0_[15]\,
      R => \alive_signal_counter[23]_i_1_n_0\
    );
\alive_signal_counter_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_1_in(16),
      Q => \alive_signal_counter_reg_n_0_[16]\,
      R => \alive_signal_counter[23]_i_1_n_0\
    );
\alive_signal_counter_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_1_in(17),
      Q => \alive_signal_counter_reg_n_0_[17]\,
      R => \alive_signal_counter[23]_i_1_n_0\
    );
\alive_signal_counter_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_1_in(18),
      Q => \alive_signal_counter_reg_n_0_[18]\,
      R => \alive_signal_counter[23]_i_1_n_0\
    );
\alive_signal_counter_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_1_in(19),
      Q => \alive_signal_counter_reg_n_0_[19]\,
      R => \alive_signal_counter[23]_i_1_n_0\
    );
\alive_signal_counter_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_1_in(1),
      Q => \alive_signal_counter_reg_n_0_[1]\,
      R => \alive_signal_counter[23]_i_1_n_0\
    );
\alive_signal_counter_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_1_in(20),
      Q => \alive_signal_counter_reg_n_0_[20]\,
      R => \alive_signal_counter[23]_i_1_n_0\
    );
\alive_signal_counter_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_1_in(21),
      Q => \alive_signal_counter_reg_n_0_[21]\,
      R => \alive_signal_counter[23]_i_1_n_0\
    );
\alive_signal_counter_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_1_in(22),
      Q => \alive_signal_counter_reg_n_0_[22]\,
      R => \alive_signal_counter[23]_i_1_n_0\
    );
\alive_signal_counter_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_1_in(23),
      Q => \alive_signal_counter_reg_n_0_[23]\,
      R => \alive_signal_counter[23]_i_1_n_0\
    );
\alive_signal_counter_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_1_in(2),
      Q => \alive_signal_counter_reg_n_0_[2]\,
      R => \alive_signal_counter[23]_i_1_n_0\
    );
\alive_signal_counter_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_1_in(3),
      Q => \alive_signal_counter_reg_n_0_[3]\,
      R => \alive_signal_counter[23]_i_1_n_0\
    );
\alive_signal_counter_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_1_in(4),
      Q => \alive_signal_counter_reg_n_0_[4]\,
      R => \alive_signal_counter[23]_i_1_n_0\
    );
\alive_signal_counter_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_1_in(5),
      Q => \alive_signal_counter_reg_n_0_[5]\,
      R => \alive_signal_counter[23]_i_1_n_0\
    );
\alive_signal_counter_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_1_in(6),
      Q => \alive_signal_counter_reg_n_0_[6]\,
      R => \alive_signal_counter[23]_i_1_n_0\
    );
\alive_signal_counter_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_1_in(7),
      Q => \alive_signal_counter_reg_n_0_[7]\,
      R => \alive_signal_counter[23]_i_1_n_0\
    );
\alive_signal_counter_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_1_in(8),
      Q => \alive_signal_counter_reg_n_0_[8]\,
      R => \alive_signal_counter[23]_i_1_n_0\
    );
\alive_signal_counter_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => p_1_in(9),
      Q => \alive_signal_counter_reg_n_0_[9]\,
      R => \alive_signal_counter[23]_i_1_n_0\
    );
alive_signal_int_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A8AAA8A888888888"
    )
        port map (
      I0 => \alive_signal_counter_reg_n_0_[23]\,
      I1 => \alive_signal_counter_reg_n_0_[22]\,
      I2 => \alive_signal_counter_reg_n_0_[16]\,
      I3 => alive_signal_int_i_2_n_0,
      I4 => \alive_signal_counter_reg_n_0_[15]\,
      I5 => alive_signal_int_i_3_n_0,
      O => alive_signal_int_i_1_n_0
    );
alive_signal_int_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000FFFF7FFF"
    )
        port map (
      I0 => \alive_signal_counter_reg_n_0_[11]\,
      I1 => \alive_signal_counter_reg_n_0_[10]\,
      I2 => \alive_signal_counter_reg_n_0_[13]\,
      I3 => \alive_signal_counter_reg_n_0_[12]\,
      I4 => alive_signal_int_i_4_n_0,
      I5 => \alive_signal_counter_reg_n_0_[14]\,
      O => alive_signal_int_i_2_n_0
    );
alive_signal_int_i_3: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => \alive_signal_counter_reg_n_0_[17]\,
      I1 => \alive_signal_counter_reg_n_0_[20]\,
      I2 => \alive_signal_counter_reg_n_0_[21]\,
      I3 => \alive_signal_counter_reg_n_0_[18]\,
      I4 => \alive_signal_counter_reg_n_0_[19]\,
      O => alive_signal_int_i_3_n_0
    );
alive_signal_int_i_4: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000001"
    )
        port map (
      I0 => \alive_signal_counter_reg_n_0_[8]\,
      I1 => \alive_signal_counter_reg_n_0_[9]\,
      I2 => \alive_signal_counter_reg_n_0_[6]\,
      I3 => \alive_signal_counter_reg_n_0_[7]\,
      I4 => \alive_signal_counter_reg_n_0_[5]\,
      O => alive_signal_int_i_4_n_0
    );
alive_signal_int_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => alive_signal_int_i_1_n_0,
      Q => alive_signal_out,
      R => '0'
    );
fourier_synth_aresetn_1_int_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B8FFFFFFB8000000"
    )
        port map (
      I0 => ramping_cfg(0),
      I1 => \fourier_synth_aresetn_1_int1__1\,
      I2 => \^reset_sts\(0),
      I3 => reset_cfg(0),
      I4 => peripheral_aresetn,
      I5 => \^led\(0),
      O => fourier_synth_aresetn_1_int_i_1_n_0
    );
fourier_synth_aresetn_1_int_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8F"
    )
        port map (
      I0 => reset_cfg(2),
      I1 => \^led\(6),
      I2 => \^stateoutputon_reg_0\,
      O => \fourier_synth_aresetn_1_int1__1\
    );
fourier_synth_aresetn_1_int_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => fourier_synth_aresetn_1_int_i_1_n_0,
      Q => fourier_synth_aresetn_1,
      R => '0'
    );
fourier_synth_aresetn_2_int_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B8FFFFFFB8000000"
    )
        port map (
      I0 => ramping_cfg(1),
      I1 => \fourier_synth_aresetn_1_int1__1\,
      I2 => \^reset_sts\(0),
      I3 => reset_cfg(0),
      I4 => peripheral_aresetn,
      I5 => \^led\(0),
      O => fourier_synth_aresetn_2_int_i_1_n_0
    );
fourier_synth_aresetn_2_int_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => fourier_synth_aresetn_2_int_i_1_n_0,
      Q => fourier_synth_aresetn_2,
      R => '0'
    );
instant_reset_in_int_pre_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => instant_reset_in,
      Q => instant_reset_in_int_pre,
      R => '0'
    );
instant_reset_in_int_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => instant_reset_in_int_pre,
      Q => \^led\(6),
      R => '0'
    );
keep_alive_aresetn_int_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => reset_cfg(5),
      I1 => peripheral_aresetn,
      I2 => \^keep_alive_aresetn\,
      O => keep_alive_aresetn_int_i_1_n_0
    );
keep_alive_aresetn_int_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => keep_alive_aresetn_int_i_1_n_0,
      Q => \^keep_alive_aresetn\,
      R => '0'
    );
masterTriggerState_pre_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => reset_cfg(4),
      I1 => counter_trigger,
      O => triggerState1
    );
masterTriggerState_pre_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => triggerState1,
      Q => masterTriggerState_pre,
      R => '0'
    );
masterTriggerState_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => masterTriggerState_pre,
      Q => master_trigger_out,
      R => '0'
    );
pdm_aresetn_int_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BF80"
    )
        port map (
      I0 => pdm_aresetn_int_i_2_n_0,
      I1 => reset_cfg(0),
      I2 => peripheral_aresetn,
      I3 => \^led\(0),
      O => pdm_aresetn_int_i_1_n_0
    );
pdm_aresetn_int_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFFFEEEEE000EEEE"
    )
        port map (
      I0 => ramping_cfg(0),
      I1 => ramping_cfg(1),
      I2 => reset_cfg(2),
      I3 => \^led\(6),
      I4 => \^stateoutputon_reg_0\,
      I5 => \^reset_sts\(0),
      O => pdm_aresetn_int_i_2_n_0
    );
pdm_aresetn_int_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => pdm_aresetn_int_i_1_n_0,
      Q => \^led\(1),
      R => '0'
    );
peripheral_aresetn_int_pre_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => peripheral_aresetn,
      Q => peripheral_aresetn_int_pre,
      R => '0'
    );
peripheral_aresetn_int_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => peripheral_aresetn_int_pre,
      Q => \^led\(0),
      R => '0'
    );
sata_out_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^reset_sts\(0),
      I1 => reset_cfg(1),
      O => sata_out
    );
sata_trigger_int_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => sata_trigger,
      Q => sata_trigger_int,
      R => '0'
    );
\start_ramp_down[0]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => ramping_cfg(2),
      I1 => \^stateoutputon_reg_0\,
      O => start_ramp_down(0)
    );
\start_ramp_down[1]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => ramping_cfg(3),
      I1 => \^stateoutputon_reg_0\,
      O => start_ramp_down(1)
    );
stateOutputOnNext_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2EEEFFFF"
    )
        port map (
      I0 => stateOutputOnNext,
      I1 => reset_cfg(0),
      I2 => \^reset_sts\(0),
      I3 => \fourier_synth_aresetn_1_int1__1\,
      I4 => peripheral_aresetn,
      O => stateOutputOnNext_i_1_n_0
    );
stateOutputOnNext_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => stateOutputOnNext_i_1_n_0,
      Q => stateOutputOnNext,
      R => '0'
    );
stateOutputOn_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => stateOutputOnNext,
      I1 => peripheral_aresetn,
      O => stateOutputOn_i_1_n_0
    );
stateOutputOn_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => stateOutputOn_i_1_n_0,
      Q => \^stateoutputon_reg_0\,
      R => '0'
    );
triggerState_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B888BBBBB888B888"
    )
        port map (
      I0 => \^led\(4),
      I1 => reset_cfg(3),
      I2 => counter_trigger,
      I3 => reset_cfg(4),
      I4 => isMaster,
      I5 => sata_trigger_int,
      O => triggerState_i_1_n_0
    );
triggerState_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => triggerState_i_1_n_0,
      Q => \^reset_sts\(0),
      R => '0'
    );
trigger_in_int_pre_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => trigger_in,
      Q => trigger_in_int_pre,
      R => '0'
    );
trigger_in_int_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => trigger_in_int_pre,
      Q => \^led\(4),
      R => '0'
    );
watchdog_in_int_pre_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => watchdog_in,
      Q => watchdog_in_int_pre,
      R => '0'
    );
watchdog_in_int_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => watchdog_in_int_pre,
      Q => \^led\(5),
      R => '0'
    );
write_to_ram_aresetn_int_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BF80"
    )
        port map (
      I0 => \^reset_sts\(0),
      I1 => reset_cfg(0),
      I2 => peripheral_aresetn,
      I3 => \^led\(0),
      O => write_to_ram_aresetn_int_i_1_n_0
    );
write_to_ram_aresetn_int_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => write_to_ram_aresetn_int_i_1_n_0,
      Q => \^led\(2),
      R => '0'
    );
xadc_aresetn_int_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \^led\(0),
      Q => \^led\(3),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_reset_manager_0_0 is
  port (
    clk : in STD_LOGIC;
    isMaster : in STD_LOGIC;
    peripheral_aresetn : in STD_LOGIC;
    reset_cfg : in STD_LOGIC_VECTOR ( 7 downto 0 );
    sata_trigger : in STD_LOGIC;
    sata_out : out STD_LOGIC;
    trigger : inout STD_LOGIC;
    watchdog : inout STD_LOGIC;
    instant_reset : inout STD_LOGIC;
    write_to_ram_aresetn : out STD_LOGIC;
    keep_alive_aresetn : out STD_LOGIC;
    xadc_aresetn : out STD_LOGIC;
    fourier_synth_aresetn_1 : out STD_LOGIC;
    fourier_synth_aresetn_2 : out STD_LOGIC;
    pdm_aresetn : out STD_LOGIC;
    bram_aresetn : out STD_LOGIC;
    reset_sts : out STD_LOGIC_VECTOR ( 31 downto 0 );
    led : out STD_LOGIC_VECTOR ( 7 downto 0 );
    counter_trigger : in STD_LOGIC;
    ramping_cfg : in STD_LOGIC_VECTOR ( 7 downto 0 );
    ramp_state_0 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    ramp_state_1 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    ramping_enable : out STD_LOGIC_VECTOR ( 1 downto 0 );
    start_ramp_down : out STD_LOGIC_VECTOR ( 1 downto 0 );
    pdm_output_on : out STD_LOGIC_VECTOR ( 3 downto 0 );
    reset_ack : inout STD_LOGIC;
    alive_signal : inout STD_LOGIC;
    master_trigger : inout STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of system_reset_manager_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of system_reset_manager_0_0 : entity is "system_reset_manager_0_0,reset_manager,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of system_reset_manager_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of system_reset_manager_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of system_reset_manager_0_0 : entity is "reset_manager,Vivado 2021.2";
end system_reset_manager_0_0;

architecture STRUCTURE of system_reset_manager_0_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \^led\ : STD_LOGIC_VECTOR ( 6 downto 0 );
  signal \^ramp_state_0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \^ramp_state_1\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \^ramping_cfg\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \^reset_sts\ : STD_LOGIC_VECTOR ( 8 downto 1 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of bram_aresetn : signal is "xilinx.com:signal:reset:1.0 bram_aresetn RST";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of bram_aresetn : signal is "XIL_INTERFACENAME bram_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of instant_reset : signal is "xilinx.com:signal:reset:1.0 instant_reset RST";
  attribute X_INTERFACE_PARAMETER of instant_reset : signal is "XIL_INTERFACENAME instant_reset, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of keep_alive_aresetn : signal is "xilinx.com:signal:reset:1.0 keep_alive_aresetn RST";
  attribute X_INTERFACE_PARAMETER of keep_alive_aresetn : signal is "XIL_INTERFACENAME keep_alive_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of pdm_aresetn : signal is "xilinx.com:signal:reset:1.0 pdm_aresetn RST";
  attribute X_INTERFACE_PARAMETER of pdm_aresetn : signal is "XIL_INTERFACENAME pdm_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of peripheral_aresetn : signal is "xilinx.com:signal:reset:1.0 peripheral_aresetn RST";
  attribute X_INTERFACE_PARAMETER of peripheral_aresetn : signal is "XIL_INTERFACENAME peripheral_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of reset_ack : signal is "xilinx.com:signal:reset:1.0 reset_ack RST";
  attribute X_INTERFACE_PARAMETER of reset_ack : signal is "XIL_INTERFACENAME reset_ack, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of write_to_ram_aresetn : signal is "xilinx.com:signal:reset:1.0 write_to_ram_aresetn RST";
  attribute X_INTERFACE_PARAMETER of write_to_ram_aresetn : signal is "XIL_INTERFACENAME write_to_ram_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of xadc_aresetn : signal is "xilinx.com:signal:reset:1.0 xadc_aresetn RST";
  attribute X_INTERFACE_PARAMETER of xadc_aresetn : signal is "XIL_INTERFACENAME xadc_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
  \^ramp_state_0\(1 downto 0) <= ramp_state_0(1 downto 0);
  \^ramp_state_1\(1 downto 0) <= ramp_state_1(1 downto 0);
  \^ramping_cfg\(3 downto 0) <= ramping_cfg(3 downto 0);
  bram_aresetn <= \^led\(4);
  led(7) <= \^reset_sts\(7);
  led(6) <= \^led\(6);
  led(5) <= \^reset_sts\(5);
  led(4 downto 2) <= \^led\(4 downto 2);
  led(1) <= \^reset_sts\(1);
  led(0) <= \^led\(0);
  pdm_aresetn <= \^led\(2);
  pdm_output_on(3) <= \^reset_sts\(1);
  pdm_output_on(2) <= \^reset_sts\(1);
  pdm_output_on(1) <= \^reset_sts\(1);
  pdm_output_on(0) <= \^reset_sts\(1);
  ramping_enable(1 downto 0) <= \^ramping_cfg\(1 downto 0);
  reset_sts(31) <= \<const0>\;
  reset_sts(30) <= \<const0>\;
  reset_sts(29) <= \<const0>\;
  reset_sts(28) <= \<const0>\;
  reset_sts(27) <= \<const0>\;
  reset_sts(26) <= \<const0>\;
  reset_sts(25) <= \<const0>\;
  reset_sts(24) <= \<const0>\;
  reset_sts(23) <= \<const0>\;
  reset_sts(22 downto 21) <= \^ramp_state_1\(1 downto 0);
  reset_sts(20) <= \^ramping_cfg\(1);
  reset_sts(19) <= \<const0>\;
  reset_sts(18 downto 17) <= \^ramp_state_0\(1 downto 0);
  reset_sts(16) <= \^ramping_cfg\(0);
  reset_sts(15) <= \<const0>\;
  reset_sts(14) <= \<const0>\;
  reset_sts(13) <= \<const0>\;
  reset_sts(12) <= \<const0>\;
  reset_sts(11) <= \<const0>\;
  reset_sts(10) <= \<const0>\;
  reset_sts(9) <= \<const0>\;
  reset_sts(8 downto 7) <= \^reset_sts\(8 downto 7);
  reset_sts(6) <= \^led\(6);
  reset_sts(5) <= \^reset_sts\(5);
  reset_sts(4 downto 2) <= \^led\(4 downto 2);
  reset_sts(1) <= \^reset_sts\(1);
  reset_sts(0) <= \^led\(0);
  write_to_ram_aresetn <= \^led\(3);
  xadc_aresetn <= \^led\(4);
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
inst: entity work.system_reset_manager_0_0_reset_manager
     port map (
      alive_signal => alive_signal,
      clk => clk,
      counter_trigger => counter_trigger,
      fourier_synth_aresetn_1 => fourier_synth_aresetn_1,
      fourier_synth_aresetn_2 => fourier_synth_aresetn_2,
      instant_reset => instant_reset,
      isMaster => isMaster,
      keep_alive_aresetn => keep_alive_aresetn,
      led(6) => \^reset_sts\(7),
      led(5) => \^led\(6),
      led(4) => \^reset_sts\(5),
      led(3 downto 1) => \^led\(4 downto 2),
      led(0) => \^led\(0),
      master_trigger => master_trigger,
      peripheral_aresetn => peripheral_aresetn,
      ramping_cfg(3 downto 0) => \^ramping_cfg\(3 downto 0),
      reset_ack => reset_ack,
      reset_cfg(5 downto 1) => reset_cfg(6 downto 2),
      reset_cfg(0) => reset_cfg(0),
      reset_sts(0) => \^reset_sts\(8),
      sata_out => sata_out,
      sata_trigger => sata_trigger,
      start_ramp_down(1 downto 0) => start_ramp_down(1 downto 0),
      stateOutputOn_reg_0 => \^reset_sts\(1),
      trigger => trigger,
      watchdog => watchdog
    );
end STRUCTURE;
