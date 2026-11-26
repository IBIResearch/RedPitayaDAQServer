-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:37:44 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/bd/signal_ramp_inst_1/ip/signal_ramp_inst_1_signal_ramper_0_0/signal_ramp_inst_1_signal_ramper_0_0_sim_netlist.vhdl
-- Design      : signal_ramp_inst_1_signal_ramper_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity signal_ramp_inst_1_signal_ramper_0_0_signal_ramper is
  port (
    \FSM_sequential_state_reg[1]_0\ : out STD_LOGIC;
    ramp : out STD_LOGIC_VECTOR ( 13 downto 0 );
    rampState : out STD_LOGIC_VECTOR ( 0 to 0 );
    startRampDown : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    clk : in STD_LOGIC;
    s_axis_tdata_phase : in STD_LOGIC_VECTOR ( 12 downto 0 );
    enableRamping : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of signal_ramp_inst_1_signal_ramper_0_0_signal_ramper : entity is "signal_ramper";
end signal_ramp_inst_1_signal_ramper_0_0_signal_ramper;

architecture STRUCTURE of signal_ramp_inst_1_signal_ramper_0_0_signal_ramper is
  signal \FSM_sequential_state[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_1_n_0\ : STD_LOGIC;
  signal \^fsm_sequential_state_reg[1]_0\ : STD_LOGIC;
  signal phase : STD_LOGIC_VECTOR ( 12 downto 0 );
  signal phasePrev : STD_LOGIC_VECTOR ( 12 downto 0 );
  signal phaseRising : STD_LOGIC;
  signal \phaseRising0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \phaseRising0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \phaseRising0_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \phaseRising0_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \phaseRising0_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \phaseRising0_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \phaseRising0_carry__0_n_1\ : STD_LOGIC;
  signal \phaseRising0_carry__0_n_2\ : STD_LOGIC;
  signal \phaseRising0_carry__0_n_3\ : STD_LOGIC;
  signal phaseRising0_carry_i_1_n_0 : STD_LOGIC;
  signal phaseRising0_carry_i_2_n_0 : STD_LOGIC;
  signal phaseRising0_carry_i_3_n_0 : STD_LOGIC;
  signal phaseRising0_carry_i_4_n_0 : STD_LOGIC;
  signal phaseRising0_carry_i_5_n_0 : STD_LOGIC;
  signal phaseRising0_carry_i_6_n_0 : STD_LOGIC;
  signal phaseRising0_carry_i_7_n_0 : STD_LOGIC;
  signal phaseRising0_carry_i_8_n_0 : STD_LOGIC;
  signal phaseRising0_carry_n_0 : STD_LOGIC;
  signal phaseRising0_carry_n_1 : STD_LOGIC;
  signal phaseRising0_carry_n_2 : STD_LOGIC;
  signal phaseRising0_carry_n_3 : STD_LOGIC;
  signal state : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_phaseRising0_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_phaseRising0_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_phaseRising0_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state[0]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \FSM_sequential_state[1]_i_1\ : label is "soft_lutpair0";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "stateRampUp:00,stateNormal:01,stateRampDown:10,stateDone:11";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "stateRampUp:00,stateNormal:01,stateRampDown:10,stateDone:11";
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of phaseRising0_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \phaseRising0_carry__0\ : label is 11;
  attribute SOFT_HLUTNM of \rampState[1]_INST_0\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \ramp[0]_INST_0\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \ramp[13]_INST_0\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \ramp[1]_INST_0\ : label is "soft_lutpair2";
begin
  \FSM_sequential_state_reg[1]_0\ <= \^fsm_sequential_state_reg[1]_0\;
\FSM_sequential_state[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"C4F70000"
    )
        port map (
      I0 => startRampDown,
      I1 => state(0),
      I2 => \^fsm_sequential_state_reg[1]_0\,
      I3 => phaseRising,
      I4 => aresetn,
      O => \FSM_sequential_state[0]_i_1_n_0\
    );
\FSM_sequential_state[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F800"
    )
        port map (
      I0 => state(0),
      I1 => startRampDown,
      I2 => \^fsm_sequential_state_reg[1]_0\,
      I3 => aresetn,
      O => \FSM_sequential_state[1]_i_1_n_0\
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \FSM_sequential_state[0]_i_1_n_0\,
      Q => state(0),
      R => '0'
    );
\FSM_sequential_state_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \FSM_sequential_state[1]_i_1_n_0\,
      Q => \^fsm_sequential_state_reg[1]_0\,
      R => '0'
    );
\phasePrev_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => phase(0),
      Q => phasePrev(0),
      R => '0'
    );
\phasePrev_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => phase(10),
      Q => phasePrev(10),
      R => '0'
    );
\phasePrev_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => phase(11),
      Q => phasePrev(11),
      R => '0'
    );
\phasePrev_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => phase(12),
      Q => phasePrev(12),
      R => '0'
    );
\phasePrev_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => phase(1),
      Q => phasePrev(1),
      R => '0'
    );
\phasePrev_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => phase(2),
      Q => phasePrev(2),
      R => '0'
    );
\phasePrev_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => phase(3),
      Q => phasePrev(3),
      R => '0'
    );
\phasePrev_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => phase(4),
      Q => phasePrev(4),
      R => '0'
    );
\phasePrev_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => phase(5),
      Q => phasePrev(5),
      R => '0'
    );
\phasePrev_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => phase(6),
      Q => phasePrev(6),
      R => '0'
    );
\phasePrev_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => phase(7),
      Q => phasePrev(7),
      R => '0'
    );
\phasePrev_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => phase(8),
      Q => phasePrev(8),
      R => '0'
    );
\phasePrev_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => phase(9),
      Q => phasePrev(9),
      R => '0'
    );
phaseRising0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => phaseRising0_carry_n_0,
      CO(2) => phaseRising0_carry_n_1,
      CO(1) => phaseRising0_carry_n_2,
      CO(0) => phaseRising0_carry_n_3,
      CYINIT => '1',
      DI(3) => phaseRising0_carry_i_1_n_0,
      DI(2) => phaseRising0_carry_i_2_n_0,
      DI(1) => phaseRising0_carry_i_3_n_0,
      DI(0) => phaseRising0_carry_i_4_n_0,
      O(3 downto 0) => NLW_phaseRising0_carry_O_UNCONNECTED(3 downto 0),
      S(3) => phaseRising0_carry_i_5_n_0,
      S(2) => phaseRising0_carry_i_6_n_0,
      S(1) => phaseRising0_carry_i_7_n_0,
      S(0) => phaseRising0_carry_i_8_n_0
    );
\phaseRising0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => phaseRising0_carry_n_0,
      CO(3) => \NLW_phaseRising0_carry__0_CO_UNCONNECTED\(3),
      CO(2) => \phaseRising0_carry__0_n_1\,
      CO(1) => \phaseRising0_carry__0_n_2\,
      CO(0) => \phaseRising0_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \phaseRising0_carry__0_i_1_n_0\,
      DI(1) => \phaseRising0_carry__0_i_2_n_0\,
      DI(0) => \phaseRising0_carry__0_i_3_n_0\,
      O(3 downto 0) => \NLW_phaseRising0_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => '0',
      S(2) => \phaseRising0_carry__0_i_4_n_0\,
      S(1) => \phaseRising0_carry__0_i_5_n_0\,
      S(0) => \phaseRising0_carry__0_i_6_n_0\
    );
\phaseRising0_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase(12),
      I1 => phasePrev(12),
      O => \phaseRising0_carry__0_i_1_n_0\
    );
\phaseRising0_carry__0_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => phase(10),
      I1 => phasePrev(10),
      I2 => phasePrev(11),
      I3 => phase(11),
      O => \phaseRising0_carry__0_i_2_n_0\
    );
\phaseRising0_carry__0_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => phase(8),
      I1 => phasePrev(8),
      I2 => phasePrev(9),
      I3 => phase(9),
      O => \phaseRising0_carry__0_i_3_n_0\
    );
\phaseRising0_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => phasePrev(12),
      I1 => phase(12),
      O => \phaseRising0_carry__0_i_4_n_0\
    );
\phaseRising0_carry__0_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => phase(10),
      I1 => phasePrev(10),
      I2 => phase(11),
      I3 => phasePrev(11),
      O => \phaseRising0_carry__0_i_5_n_0\
    );
\phaseRising0_carry__0_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => phase(8),
      I1 => phasePrev(8),
      I2 => phase(9),
      I3 => phasePrev(9),
      O => \phaseRising0_carry__0_i_6_n_0\
    );
phaseRising0_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => phase(6),
      I1 => phasePrev(6),
      I2 => phasePrev(7),
      I3 => phase(7),
      O => phaseRising0_carry_i_1_n_0
    );
phaseRising0_carry_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => phase(4),
      I1 => phasePrev(4),
      I2 => phasePrev(5),
      I3 => phase(5),
      O => phaseRising0_carry_i_2_n_0
    );
phaseRising0_carry_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => phase(2),
      I1 => phasePrev(2),
      I2 => phasePrev(3),
      I3 => phase(3),
      O => phaseRising0_carry_i_3_n_0
    );
phaseRising0_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => phase(0),
      I1 => phasePrev(0),
      I2 => phasePrev(1),
      I3 => phase(1),
      O => phaseRising0_carry_i_4_n_0
    );
phaseRising0_carry_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => phase(6),
      I1 => phasePrev(6),
      I2 => phase(7),
      I3 => phasePrev(7),
      O => phaseRising0_carry_i_5_n_0
    );
phaseRising0_carry_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => phase(4),
      I1 => phasePrev(4),
      I2 => phase(5),
      I3 => phasePrev(5),
      O => phaseRising0_carry_i_6_n_0
    );
phaseRising0_carry_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => phase(2),
      I1 => phasePrev(2),
      I2 => phase(3),
      I3 => phasePrev(3),
      O => phaseRising0_carry_i_7_n_0
    );
phaseRising0_carry_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => phase(0),
      I1 => phasePrev(0),
      I2 => phase(1),
      I3 => phasePrev(1),
      O => phaseRising0_carry_i_8_n_0
    );
phaseRising_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \phaseRising0_carry__0_n_1\,
      Q => phaseRising,
      R => '0'
    );
\phase_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => s_axis_tdata_phase(0),
      Q => phase(0),
      R => '0'
    );
\phase_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => s_axis_tdata_phase(10),
      Q => phase(10),
      R => '0'
    );
\phase_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => s_axis_tdata_phase(11),
      Q => phase(11),
      R => '0'
    );
\phase_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => s_axis_tdata_phase(12),
      Q => phase(12),
      R => '0'
    );
\phase_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => s_axis_tdata_phase(1),
      Q => phase(1),
      R => '0'
    );
\phase_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => s_axis_tdata_phase(2),
      Q => phase(2),
      R => '0'
    );
\phase_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => s_axis_tdata_phase(3),
      Q => phase(3),
      R => '0'
    );
\phase_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => s_axis_tdata_phase(4),
      Q => phase(4),
      R => '0'
    );
\phase_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => s_axis_tdata_phase(5),
      Q => phase(5),
      R => '0'
    );
\phase_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => s_axis_tdata_phase(6),
      Q => phase(6),
      R => '0'
    );
\phase_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => s_axis_tdata_phase(7),
      Q => phase(7),
      R => '0'
    );
\phase_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => s_axis_tdata_phase(8),
      Q => phase(8),
      R => '0'
    );
\phase_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => s_axis_tdata_phase(9),
      Q => phase(9),
      R => '0'
    );
\rampState[1]_INST_0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => state(0),
      O => rampState(0)
    );
\ramp[0]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02002000"
    )
        port map (
      I0 => enableRamping,
      I1 => state(0),
      I2 => \^fsm_sequential_state_reg[1]_0\,
      I3 => phaseRising,
      I4 => phase(0),
      O => ramp(0)
    );
\ramp[10]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02002000"
    )
        port map (
      I0 => enableRamping,
      I1 => state(0),
      I2 => \^fsm_sequential_state_reg[1]_0\,
      I3 => phaseRising,
      I4 => phase(10),
      O => ramp(10)
    );
\ramp[11]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02002000"
    )
        port map (
      I0 => enableRamping,
      I1 => state(0),
      I2 => \^fsm_sequential_state_reg[1]_0\,
      I3 => phaseRising,
      I4 => phase(11),
      O => ramp(11)
    );
\ramp[12]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02002000"
    )
        port map (
      I0 => enableRamping,
      I1 => state(0),
      I2 => \^fsm_sequential_state_reg[1]_0\,
      I3 => phaseRising,
      I4 => phase(12),
      O => ramp(12)
    );
\ramp[13]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0DFF"
    )
        port map (
      I0 => phaseRising,
      I1 => state(0),
      I2 => \^fsm_sequential_state_reg[1]_0\,
      I3 => enableRamping,
      O => ramp(13)
    );
\ramp[1]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02002000"
    )
        port map (
      I0 => enableRamping,
      I1 => state(0),
      I2 => \^fsm_sequential_state_reg[1]_0\,
      I3 => phaseRising,
      I4 => phase(1),
      O => ramp(1)
    );
\ramp[2]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02002000"
    )
        port map (
      I0 => enableRamping,
      I1 => state(0),
      I2 => \^fsm_sequential_state_reg[1]_0\,
      I3 => phaseRising,
      I4 => phase(2),
      O => ramp(2)
    );
\ramp[3]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02002000"
    )
        port map (
      I0 => enableRamping,
      I1 => state(0),
      I2 => \^fsm_sequential_state_reg[1]_0\,
      I3 => phaseRising,
      I4 => phase(3),
      O => ramp(3)
    );
\ramp[4]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02002000"
    )
        port map (
      I0 => enableRamping,
      I1 => state(0),
      I2 => \^fsm_sequential_state_reg[1]_0\,
      I3 => phaseRising,
      I4 => phase(4),
      O => ramp(4)
    );
\ramp[5]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02002000"
    )
        port map (
      I0 => enableRamping,
      I1 => state(0),
      I2 => \^fsm_sequential_state_reg[1]_0\,
      I3 => phaseRising,
      I4 => phase(5),
      O => ramp(5)
    );
\ramp[6]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02002000"
    )
        port map (
      I0 => enableRamping,
      I1 => state(0),
      I2 => \^fsm_sequential_state_reg[1]_0\,
      I3 => phaseRising,
      I4 => phase(6),
      O => ramp(6)
    );
\ramp[7]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02002000"
    )
        port map (
      I0 => enableRamping,
      I1 => state(0),
      I2 => \^fsm_sequential_state_reg[1]_0\,
      I3 => phaseRising,
      I4 => phase(7),
      O => ramp(7)
    );
\ramp[8]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02002000"
    )
        port map (
      I0 => enableRamping,
      I1 => state(0),
      I2 => \^fsm_sequential_state_reg[1]_0\,
      I3 => phaseRising,
      I4 => phase(8),
      O => ramp(8)
    );
\ramp[9]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02002000"
    )
        port map (
      I0 => enableRamping,
      I1 => state(0),
      I2 => \^fsm_sequential_state_reg[1]_0\,
      I3 => phaseRising,
      I4 => phase(9),
      O => ramp(9)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity signal_ramp_inst_1_signal_ramper_0_0 is
  port (
    s_axis_tdata_phase : in STD_LOGIC_VECTOR ( 47 downto 0 );
    s_axis_tvalid_phase : in STD_LOGIC;
    clk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    enableRamping : in STD_LOGIC;
    startRampDown : in STD_LOGIC;
    ramp : out STD_LOGIC_VECTOR ( 15 downto 0 );
    rampState : out STD_LOGIC_VECTOR ( 1 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of signal_ramp_inst_1_signal_ramper_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of signal_ramp_inst_1_signal_ramper_0_0 : entity is "signal_ramp_inst_1_signal_ramper_0_0,signal_ramper,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of signal_ramp_inst_1_signal_ramper_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of signal_ramp_inst_1_signal_ramper_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of signal_ramp_inst_1_signal_ramper_0_0 : entity is "signal_ramper,Vivado 2021.2";
end signal_ramp_inst_1_signal_ramper_0_0;

architecture STRUCTURE of signal_ramp_inst_1_signal_ramper_0_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \^ramp\ : STD_LOGIC_VECTOR ( 13 downto 0 );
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
  ramp(15) <= \<const0>\;
  ramp(14) <= \<const0>\;
  ramp(13 downto 0) <= \^ramp\(13 downto 0);
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
inst: entity work.signal_ramp_inst_1_signal_ramper_0_0_signal_ramper
     port map (
      \FSM_sequential_state_reg[1]_0\ => rampState(0),
      aresetn => aresetn,
      clk => clk,
      enableRamping => enableRamping,
      ramp(13 downto 0) => \^ramp\(13 downto 0),
      rampState(0) => rampState(1),
      s_axis_tdata_phase(12 downto 0) => s_axis_tdata_phase(47 downto 35),
      startRampDown => startRampDown
    );
end STRUCTURE;
