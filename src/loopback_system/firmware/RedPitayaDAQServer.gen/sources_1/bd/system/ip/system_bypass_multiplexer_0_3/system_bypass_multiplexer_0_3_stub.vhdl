-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:27:25 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub -rename_top system_bypass_multiplexer_0_3 -prefix
--               system_bypass_multiplexer_0_3_ system_bypass_multiplexer_0_0_stub.vhdl
-- Design      : system_bypass_multiplexer_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity system_bypass_multiplexer_0_3 is
  Port ( 
    insignal0 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    insignal1 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    outsignal : out STD_LOGIC_VECTOR ( 31 downto 0 );
    idx : in STD_LOGIC;
    clk : in STD_LOGIC;
    aresetn : in STD_LOGIC
  );

end system_bypass_multiplexer_0_3;

architecture stub of system_bypass_multiplexer_0_3 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "insignal0[31:0],insignal1[31:0],outsignal[31:0],idx,clk,aresetn";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "bypass_multiplexer,Vivado 2021.2";
begin
end;
