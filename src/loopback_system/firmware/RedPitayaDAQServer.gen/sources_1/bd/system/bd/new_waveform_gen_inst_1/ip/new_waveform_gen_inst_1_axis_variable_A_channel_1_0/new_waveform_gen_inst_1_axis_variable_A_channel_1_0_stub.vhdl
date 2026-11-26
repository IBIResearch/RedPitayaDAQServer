-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:45:34 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub -rename_top new_waveform_gen_inst_1_axis_variable_A_channel_1_0 -prefix
--               new_waveform_gen_inst_1_axis_variable_A_channel_1_0_ signal_ramp_inst_0_axis_variable_0_0_stub.vhdl
-- Design      : signal_ramp_inst_0_axis_variable_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity new_waveform_gen_inst_1_axis_variable_A_channel_1_0 is
  Port ( 
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    cfg_data : in STD_LOGIC_VECTOR ( 47 downto 0 );
    m_axis_tready : in STD_LOGIC;
    m_axis_tdata : out STD_LOGIC_VECTOR ( 47 downto 0 );
    m_axis_tvalid : out STD_LOGIC
  );

end new_waveform_gen_inst_1_axis_variable_A_channel_1_0;

architecture stub of new_waveform_gen_inst_1_axis_variable_A_channel_1_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "aclk,aresetn,cfg_data[47:0],m_axis_tready,m_axis_tdata[47:0],m_axis_tvalid";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "axis_variable,Vivado 2021.2";
begin
end;
