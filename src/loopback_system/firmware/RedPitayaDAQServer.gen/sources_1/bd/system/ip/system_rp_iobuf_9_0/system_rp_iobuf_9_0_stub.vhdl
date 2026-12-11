-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:33:45 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_rp_iobuf_9_0/system_rp_iobuf_9_0_stub.vhdl
-- Design      : system_rp_iobuf_9_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity system_rp_iobuf_9_0 is
  Port ( 
    clk : in STD_LOGIC;
    val_out : in STD_LOGIC;
    direction : in STD_LOGIC;
    val_tri : inout STD_LOGIC;
    val_in_clocked : out STD_LOGIC
  );

end system_rp_iobuf_9_0;

architecture stub of system_rp_iobuf_9_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "clk,val_out,direction,val_tri,val_in_clocked";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "rp_iobuf,Vivado 2021.2";
begin
end;
