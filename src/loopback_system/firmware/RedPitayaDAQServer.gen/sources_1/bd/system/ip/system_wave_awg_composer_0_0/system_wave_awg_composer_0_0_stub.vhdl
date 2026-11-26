-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:37:56 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_wave_awg_composer_0_0/system_wave_awg_composer_0_0_stub.vhdl
-- Design      : system_wave_awg_composer_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity system_wave_awg_composer_0_0 is
  Port ( 
    odd : in STD_LOGIC;
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    wave_in : in STD_LOGIC_VECTOR ( 31 downto 0 );
    wave_out : out STD_LOGIC_VECTOR ( 15 downto 0 )
  );

end system_wave_awg_composer_0_0;

architecture stub of system_wave_awg_composer_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "odd,aclk,aresetn,wave_in[31:0],wave_out[15:0]";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "wave_awg_composer,Vivado 2021.2";
begin
end;
