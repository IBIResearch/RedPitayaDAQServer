-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:43:28 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_signal_cfg_slice_0_1/system_signal_cfg_slice_0_1_stub.vhdl
-- Design      : system_signal_cfg_slice_0_1
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity system_signal_cfg_slice_0_1 is
  Port ( 
    cfg_data : in STD_LOGIC_VECTOR ( 831 downto 0 );
    ramp_freq : out STD_LOGIC_VECTOR ( 47 downto 0 );
    offset : out STD_LOGIC_VECTOR ( 15 downto 0 );
    calib_scale : out STD_LOGIC_VECTOR ( 15 downto 0 );
    calib_offset : out STD_LOGIC_VECTOR ( 15 downto 0 );
    calib_limit_lower : out STD_LOGIC_VECTOR ( 15 downto 0 );
    calib_limit_upper : out STD_LOGIC_VECTOR ( 15 downto 0 );
    comp_0_cfg : out STD_LOGIC_VECTOR ( 47 downto 0 );
    comp_0_amp : out STD_LOGIC_VECTOR ( 15 downto 0 );
    comp_0_freq : out STD_LOGIC_VECTOR ( 47 downto 0 );
    comp_0_phase : out STD_LOGIC_VECTOR ( 47 downto 0 );
    comp_1_cfg : out STD_LOGIC_VECTOR ( 47 downto 0 );
    comp_1_amp : out STD_LOGIC_VECTOR ( 15 downto 0 );
    comp_1_freq : out STD_LOGIC_VECTOR ( 47 downto 0 );
    comp_1_phase : out STD_LOGIC_VECTOR ( 47 downto 0 );
    comp_2_cfg : out STD_LOGIC_VECTOR ( 47 downto 0 );
    comp_2_amp : out STD_LOGIC_VECTOR ( 15 downto 0 );
    comp_2_freq : out STD_LOGIC_VECTOR ( 47 downto 0 );
    comp_2_phase : out STD_LOGIC_VECTOR ( 47 downto 0 );
    comp_3_cfg : out STD_LOGIC_VECTOR ( 47 downto 0 );
    comp_3_amp : out STD_LOGIC_VECTOR ( 15 downto 0 );
    comp_3_freq : out STD_LOGIC_VECTOR ( 47 downto 0 );
    comp_3_phase : out STD_LOGIC_VECTOR ( 47 downto 0 )
  );

end system_signal_cfg_slice_0_1;

architecture stub of system_signal_cfg_slice_0_1 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "cfg_data[831:0],ramp_freq[47:0],offset[15:0],calib_scale[15:0],calib_offset[15:0],calib_limit_lower[15:0],calib_limit_upper[15:0],comp_0_cfg[47:0],comp_0_amp[15:0],comp_0_freq[47:0],comp_0_phase[47:0],comp_1_cfg[47:0],comp_1_amp[15:0],comp_1_freq[47:0],comp_1_phase[47:0],comp_2_cfg[47:0],comp_2_amp[15:0],comp_2_freq[47:0],comp_2_phase[47:0],comp_3_cfg[47:0],comp_3_amp[15:0],comp_3_freq[47:0],comp_3_phase[47:0]";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "signal_cfg_slice,Vivado 2021.2";
begin
end;
