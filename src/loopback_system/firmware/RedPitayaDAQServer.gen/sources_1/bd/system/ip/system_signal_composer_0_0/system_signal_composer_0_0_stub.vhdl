-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:33:45 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_signal_composer_0_0/system_signal_composer_0_0_stub.vhdl
-- Design      : system_signal_composer_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity system_signal_composer_0_0 is
  Port ( 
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

end system_signal_composer_0_0;

architecture stub of system_signal_composer_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "clk,wave0[15:0],wave1[15:0],wave2[15:0],wave3[15:0],valid0,valid1,valid2,valid3,offset[15:0],seq[15:0],disable_dac,signal_valid,signal_out[18:0]";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "signal_composer,Vivado 2021.2";
begin
end;
