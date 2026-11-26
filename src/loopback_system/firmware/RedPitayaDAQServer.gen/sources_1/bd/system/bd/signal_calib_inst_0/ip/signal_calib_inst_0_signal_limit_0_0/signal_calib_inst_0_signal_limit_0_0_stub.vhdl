-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:48:43 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/bd/signal_calib_inst_0/ip/signal_calib_inst_0_signal_limit_0_0/signal_calib_inst_0_signal_limit_0_0_stub.vhdl
-- Design      : signal_calib_inst_0_signal_limit_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity signal_calib_inst_0_signal_limit_0_0 is
  Port ( 
    clk : in STD_LOGIC;
    signal_in : in STD_LOGIC_VECTOR ( 18 downto 0 );
    limit_upper : in STD_LOGIC_VECTOR ( 15 downto 0 );
    limit_lower : in STD_LOGIC_VECTOR ( 15 downto 0 );
    limited_signal : out STD_LOGIC_VECTOR ( 15 downto 0 )
  );

end signal_calib_inst_0_signal_limit_0_0;

architecture stub of signal_calib_inst_0_signal_limit_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "clk,signal_in[18:0],limit_upper[15:0],limit_lower[15:0],limited_signal[15:0]";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "signal_limit,Vivado 2021.2";
begin
end;
