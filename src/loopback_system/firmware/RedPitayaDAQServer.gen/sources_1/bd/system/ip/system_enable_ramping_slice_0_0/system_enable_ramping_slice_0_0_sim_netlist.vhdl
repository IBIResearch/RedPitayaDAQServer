-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:44:21 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_enable_ramping_slice_0_0/system_enable_ramping_slice_0_0_sim_netlist.vhdl
-- Design      : system_enable_ramping_slice_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_enable_ramping_slice_0_0 is
  port (
    enable_ramping : in STD_LOGIC_VECTOR ( 1 downto 0 );
    start_ramp_down : in STD_LOGIC_VECTOR ( 1 downto 0 );
    seq_ramp_down : in STD_LOGIC_VECTOR ( 1 downto 0 );
    enable_ramping_0 : out STD_LOGIC;
    enable_ramping_1 : out STD_LOGIC;
    start_ramp_down_0 : out STD_LOGIC;
    start_ramp_down_1 : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of system_enable_ramping_slice_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of system_enable_ramping_slice_0_0 : entity is "system_enable_ramping_slice_0_0,enable_ramping_slice,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of system_enable_ramping_slice_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of system_enable_ramping_slice_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of system_enable_ramping_slice_0_0 : entity is "enable_ramping_slice,Vivado 2021.2";
end system_enable_ramping_slice_0_0;

architecture STRUCTURE of system_enable_ramping_slice_0_0 is
  signal \^enable_ramping\ : STD_LOGIC_VECTOR ( 1 downto 0 );
begin
  \^enable_ramping\(1 downto 0) <= enable_ramping(1 downto 0);
  enable_ramping_0 <= \^enable_ramping\(0);
  enable_ramping_1 <= \^enable_ramping\(1);
start_ramp_down_0_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => start_ramp_down(0),
      I1 => seq_ramp_down(0),
      O => start_ramp_down_0
    );
start_ramp_down_1_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => start_ramp_down(1),
      I1 => seq_ramp_down(1),
      O => start_ramp_down_1
    );
end STRUCTURE;
