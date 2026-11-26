-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:44:21 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_enable_ramping_slice_0_0/system_enable_ramping_slice_0_0_stub.vhdl
-- Design      : system_enable_ramping_slice_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity system_enable_ramping_slice_0_0 is
  Port ( 
    enable_ramping : in STD_LOGIC_VECTOR ( 1 downto 0 );
    start_ramp_down : in STD_LOGIC_VECTOR ( 1 downto 0 );
    seq_ramp_down : in STD_LOGIC_VECTOR ( 1 downto 0 );
    enable_ramping_0 : out STD_LOGIC;
    enable_ramping_1 : out STD_LOGIC;
    start_ramp_down_0 : out STD_LOGIC;
    start_ramp_down_1 : out STD_LOGIC
  );

end system_enable_ramping_slice_0_0;

architecture stub of system_enable_ramping_slice_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "enable_ramping[1:0],start_ramp_down[1:0],seq_ramp_down[1:0],enable_ramping_0,enable_ramping_1,start_ramp_down_0,start_ramp_down_1";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "enable_ramping_slice,Vivado 2021.2";
begin
end;
