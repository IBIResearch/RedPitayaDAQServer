-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Tue Nov 24 07:28:18 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Vivado/xc7z020/loopback_system/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/bd/iq_demod_inst_2/ip/iq_demod_inst_2_iq_mixer_axis_0_0/iq_demod_inst_2_iq_mixer_axis_0_0_stub.vhdl
-- Design      : iq_demod_inst_2_iq_mixer_axis_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity iq_demod_inst_2_iq_mixer_axis_0_0 is
  Port ( 
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axis_data_tdata : in STD_LOGIC_VECTOR ( 23 downto 0 );
    s_axis_data_tvalid : in STD_LOGIC;
    s_axis_ref_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axis_ref_tvalid : in STD_LOGIC;
    m_axis_i_tdata : out STD_LOGIC_VECTOR ( 23 downto 0 );
    m_axis_i_tvalid : out STD_LOGIC;
    m_axis_q_tdata : out STD_LOGIC_VECTOR ( 23 downto 0 );
    m_axis_q_tvalid : out STD_LOGIC
  );

end iq_demod_inst_2_iq_mixer_axis_0_0;

architecture stub of iq_demod_inst_2_iq_mixer_axis_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "aclk,aresetn,s_axis_data_tdata[23:0],s_axis_data_tvalid,s_axis_ref_tdata[31:0],s_axis_ref_tvalid,m_axis_i_tdata[23:0],m_axis_i_tvalid,m_axis_q_tdata[23:0],m_axis_q_tvalid";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "iq_mixer_axis,Vivado 2021.2";
begin
end;
