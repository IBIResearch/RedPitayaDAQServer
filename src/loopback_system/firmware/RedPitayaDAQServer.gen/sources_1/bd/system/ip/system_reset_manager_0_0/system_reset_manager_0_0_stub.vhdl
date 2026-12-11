-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:37:56 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_reset_manager_0_0/system_reset_manager_0_0_stub.vhdl
-- Design      : system_reset_manager_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity system_reset_manager_0_0 is
  Port ( 
    clk : in STD_LOGIC;
    isMaster : in STD_LOGIC;
    peripheral_aresetn : in STD_LOGIC;
    reset_cfg : in STD_LOGIC_VECTOR ( 7 downto 0 );
    sata_trigger : in STD_LOGIC;
    sata_out : out STD_LOGIC;
    trigger : inout STD_LOGIC;
    watchdog : inout STD_LOGIC;
    instant_reset : inout STD_LOGIC;
    write_to_ram_aresetn : out STD_LOGIC;
    keep_alive_aresetn : out STD_LOGIC;
    xadc_aresetn : out STD_LOGIC;
    fourier_synth_aresetn_1 : out STD_LOGIC;
    fourier_synth_aresetn_2 : out STD_LOGIC;
    pdm_aresetn : out STD_LOGIC;
    bram_aresetn : out STD_LOGIC;
    reset_sts : out STD_LOGIC_VECTOR ( 31 downto 0 );
    led : out STD_LOGIC_VECTOR ( 7 downto 0 );
    counter_trigger : in STD_LOGIC;
    ramping_cfg : in STD_LOGIC_VECTOR ( 7 downto 0 );
    ramp_state_0 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    ramp_state_1 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    ramping_enable : out STD_LOGIC_VECTOR ( 1 downto 0 );
    start_ramp_down : out STD_LOGIC_VECTOR ( 1 downto 0 );
    pdm_output_on : out STD_LOGIC_VECTOR ( 3 downto 0 );
    reset_ack : inout STD_LOGIC;
    alive_signal : inout STD_LOGIC;
    master_trigger : inout STD_LOGIC
  );

end system_reset_manager_0_0;

architecture stub of system_reset_manager_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "clk,isMaster,peripheral_aresetn,reset_cfg[7:0],sata_trigger,sata_out,trigger,watchdog,instant_reset,write_to_ram_aresetn,keep_alive_aresetn,xadc_aresetn,fourier_synth_aresetn_1,fourier_synth_aresetn_2,pdm_aresetn,bram_aresetn,reset_sts[31:0],led[7:0],counter_trigger,ramping_cfg[7:0],ramp_state_0[1:0],ramp_state_1[1:0],ramping_enable[1:0],start_ramp_down[1:0],pdm_output_on[3:0],reset_ack,alive_signal,master_trigger";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "reset_manager,Vivado 2021.2";
begin
end;
