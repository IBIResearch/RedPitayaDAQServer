-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:37:44 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/bd/signal_ramp_inst_1/ip/signal_ramp_inst_1_signal_ramper_0_0/signal_ramp_inst_1_signal_ramper_0_0_stub.vhdl
-- Design      : signal_ramp_inst_1_signal_ramper_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity signal_ramp_inst_1_signal_ramper_0_0 is
  Port ( 
    s_axis_tdata_phase : in STD_LOGIC_VECTOR ( 47 downto 0 );
    s_axis_tvalid_phase : in STD_LOGIC;
    clk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    enableRamping : in STD_LOGIC;
    startRampDown : in STD_LOGIC;
    ramp : out STD_LOGIC_VECTOR ( 15 downto 0 );
    rampState : out STD_LOGIC_VECTOR ( 1 downto 0 )
  );

end signal_ramp_inst_1_signal_ramper_0_0;

architecture stub of signal_ramp_inst_1_signal_ramper_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "s_axis_tdata_phase[47:0],s_axis_tvalid_phase,clk,aresetn,enableRamping,startRampDown,ramp[15:0],rampState[1:0]";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "signal_ramper,Vivado 2021.2";
begin
end;
