-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Tue Nov 24 07:28:19 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Vivado/xc7z020/loopback_system/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_amp_phase_ctrl_0_0/system_amp_phase_ctrl_0_0_stub.vhdl
-- Design      : system_amp_phase_ctrl_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity system_amp_phase_ctrl_0_0 is
  Port ( 
    clk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    amp_set : in STD_LOGIC_VECTOR ( 15 downto 0 );
    phase_set : in STD_LOGIC_VECTOR ( 47 downto 0 );
    ctrl_cfg : in STD_LOGIC_VECTOR ( 47 downto 0 );
    target_cfg : in STD_LOGIC_VECTOR ( 47 downto 0 );
    amp_out : out STD_LOGIC_VECTOR ( 15 downto 0 );
    phase_out : out STD_LOGIC_VECTOR ( 47 downto 0 );
    corr_amp_dbg : out STD_LOGIC_VECTOR ( 15 downto 0 );
    corr_phase_dbg : out STD_LOGIC_VECTOR ( 21 downto 0 );
    update_count : out STD_LOGIC_VECTOR ( 31 downto 0 );
    meas_sts : in STD_LOGIC_VECTOR ( 95 downto 0 )
  );

end system_amp_phase_ctrl_0_0;

architecture stub of system_amp_phase_ctrl_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "clk,aresetn,amp_set[15:0],phase_set[47:0],ctrl_cfg[47:0],target_cfg[47:0],amp_out[15:0],phase_out[47:0],corr_amp_dbg[15:0],corr_phase_dbg[21:0],update_count[31:0],meas_sts[95:0]";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "amp_phase_ctrl,Vivado 2021.2";
begin
end;
