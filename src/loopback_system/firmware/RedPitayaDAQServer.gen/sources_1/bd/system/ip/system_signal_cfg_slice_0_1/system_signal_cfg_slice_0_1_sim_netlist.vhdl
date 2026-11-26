-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:43:28 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_signal_cfg_slice_0_1/system_signal_cfg_slice_0_1_sim_netlist.vhdl
-- Design      : system_signal_cfg_slice_0_1
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_signal_cfg_slice_0_1 is
  port (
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
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of system_signal_cfg_slice_0_1 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of system_signal_cfg_slice_0_1 : entity is "system_signal_cfg_slice_0_1,signal_cfg_slice,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of system_signal_cfg_slice_0_1 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of system_signal_cfg_slice_0_1 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of system_signal_cfg_slice_0_1 : entity is "signal_cfg_slice,Vivado 2021.2";
end system_signal_cfg_slice_0_1;

architecture STRUCTURE of system_signal_cfg_slice_0_1 is
  signal \^cfg_data\ : STD_LOGIC_VECTOR ( 831 downto 0 );
begin
  \^cfg_data\(815 downto 768) <= cfg_data(815 downto 768);
  \^cfg_data\(751 downto 640) <= cfg_data(751 downto 640);
  \^cfg_data\(623 downto 576) <= cfg_data(623 downto 576);
  \^cfg_data\(559 downto 0) <= cfg_data(559 downto 0);
  calib_limit_lower(15 downto 0) <= \^cfg_data\(383 downto 368);
  calib_limit_upper(15 downto 0) <= \^cfg_data\(447 downto 432);
  calib_offset(15 downto 0) <= \^cfg_data\(255 downto 240);
  calib_scale(15 downto 0) <= \^cfg_data\(191 downto 176);
  comp_0_amp(15 downto 0) <= \^cfg_data\(127 downto 112);
  comp_0_cfg(47 downto 0) <= \^cfg_data\(111 downto 64);
  comp_0_freq(47 downto 0) <= \^cfg_data\(175 downto 128);
  comp_0_phase(47 downto 0) <= \^cfg_data\(239 downto 192);
  comp_1_amp(15 downto 0) <= \^cfg_data\(319 downto 304);
  comp_1_cfg(47 downto 0) <= \^cfg_data\(303 downto 256);
  comp_1_freq(47 downto 0) <= \^cfg_data\(367 downto 320);
  comp_1_phase(47 downto 0) <= \^cfg_data\(431 downto 384);
  comp_2_amp(15 downto 0) <= \^cfg_data\(511 downto 496);
  comp_2_cfg(47 downto 0) <= \^cfg_data\(495 downto 448);
  comp_2_freq(47 downto 0) <= \^cfg_data\(559 downto 512);
  comp_2_phase(47 downto 0) <= \^cfg_data\(623 downto 576);
  comp_3_amp(15 downto 0) <= \^cfg_data\(703 downto 688);
  comp_3_cfg(47 downto 0) <= \^cfg_data\(687 downto 640);
  comp_3_freq(47 downto 0) <= \^cfg_data\(751 downto 704);
  comp_3_phase(47 downto 0) <= \^cfg_data\(815 downto 768);
  offset(15 downto 0) <= \^cfg_data\(63 downto 48);
  ramp_freq(47 downto 0) <= \^cfg_data\(47 downto 0);
end STRUCTURE;
