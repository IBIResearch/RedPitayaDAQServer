-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Tue Nov 24 07:28:14 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Vivado/xc7z020/loopback_system/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_iq_result_hold_0_2/system_iq_result_hold_0_2_stub.vhdl
-- Design      : system_iq_result_hold_0_2
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity system_iq_result_hold_0_2 is
  Port ( 
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axis_tdata : in STD_LOGIC_VECTOR ( 47 downto 0 );
    s_axis_tvalid : in STD_LOGIC;
    sts_data : out STD_LOGIC_VECTOR ( 95 downto 0 )
  );

end system_iq_result_hold_0_2;

architecture stub of system_iq_result_hold_0_2 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "aclk,aresetn,s_axis_tdata[47:0],s_axis_tvalid,sts_data[95:0]";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "iq_result_hold,Vivado 2021.2";
begin
end;
