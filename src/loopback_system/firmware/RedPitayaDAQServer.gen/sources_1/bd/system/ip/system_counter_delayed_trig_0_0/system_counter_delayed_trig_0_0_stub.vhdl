-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:44:57 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_counter_delayed_trig_0_0/system_counter_delayed_trig_0_0_stub.vhdl
-- Design      : system_counter_delayed_trig_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity system_counter_delayed_trig_0_0 is
  Port ( 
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

end system_counter_delayed_trig_0_0;

architecture stub of system_counter_delayed_trig_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "clk,enable,trigger_arm,trigger_reset,dios[7:0],adc0[15:0],adc1[15:0],source_select[4:0],trigger_presamples[31:0],reference_counter[31:0],trigger,trigger_armed,last_counter[31:0]";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "counter_delayed_trigger,Vivado 2021.2";
begin
end;
