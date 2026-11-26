-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Tue Nov 24 07:29:21 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Vivado/xc7z020/loopback_system/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/bd/new_waveform_gen_inst_0/ip/new_waveform_gen_inst_0_Amp_phase_G_0_0/new_waveform_gen_inst_0_Amp_phase_G_0_0_stub.vhdl
-- Design      : new_waveform_gen_inst_0_Amp_phase_G_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity new_waveform_gen_inst_0_Amp_phase_G_0_0 is
  Port ( 
    clk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    phase : in STD_LOGIC_VECTOR ( 15 downto 0 );
    amplitude : in STD_LOGIC_VECTOR ( 15 downto 0 );
    G : out STD_LOGIC_VECTOR ( 31 downto 0 )
  );

end new_waveform_gen_inst_0_Amp_phase_G_0_0;

architecture stub of new_waveform_gen_inst_0_Amp_phase_G_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "clk,aresetn,phase[15:0],amplitude[15:0],G[31:0]";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "Amp_phase_G,Vivado 2021.2";
begin
end;
