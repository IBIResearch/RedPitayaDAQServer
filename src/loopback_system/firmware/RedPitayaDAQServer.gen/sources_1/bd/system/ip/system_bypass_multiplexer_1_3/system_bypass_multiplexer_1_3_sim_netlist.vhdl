-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:27:25 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top system_bypass_multiplexer_1_3 -prefix
--               system_bypass_multiplexer_1_3_ system_bypass_multiplexer_1_0_sim_netlist.vhdl
-- Design      : system_bypass_multiplexer_1_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_bypass_multiplexer_1_3_bypass_multiplexer is
  port (
    outsignal : out STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    insignal1 : in STD_LOGIC_VECTOR ( 0 to 0 );
    idx : in STD_LOGIC;
    insignal0 : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
end system_bypass_multiplexer_1_3_bypass_multiplexer;

architecture STRUCTURE of system_bypass_multiplexer_1_3_bypass_multiplexer is
  signal \signal[0]_i_1_n_0\ : STD_LOGIC;
begin
\signal[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A808"
    )
        port map (
      I0 => aresetn,
      I1 => insignal1(0),
      I2 => idx,
      I3 => insignal0(0),
      O => \signal[0]_i_1_n_0\
    );
\signal_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \signal[0]_i_1_n_0\,
      Q => outsignal(0),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_bypass_multiplexer_1_3 is
  port (
    insignal0 : in STD_LOGIC_VECTOR ( 0 to 0 );
    insignal1 : in STD_LOGIC_VECTOR ( 0 to 0 );
    outsignal : out STD_LOGIC_VECTOR ( 0 to 0 );
    idx : in STD_LOGIC;
    clk : in STD_LOGIC;
    aresetn : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of system_bypass_multiplexer_1_3 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of system_bypass_multiplexer_1_3 : entity is "system_bypass_multiplexer_1_0,bypass_multiplexer,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of system_bypass_multiplexer_1_3 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of system_bypass_multiplexer_1_3 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of system_bypass_multiplexer_1_3 : entity is "bypass_multiplexer,Vivado 2021.2";
end system_bypass_multiplexer_1_3;

architecture STRUCTURE of system_bypass_multiplexer_1_3 is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of aresetn : signal is "xilinx.com:signal:reset:1.0 aresetn RST";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aresetn : signal is "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
begin
inst: entity work.system_bypass_multiplexer_1_3_bypass_multiplexer
     port map (
      aresetn => aresetn,
      clk => clk,
      idx => idx,
      insignal0(0) => insignal0(0),
      insignal1(0) => insignal1(0),
      outsignal(0) => outsignal(0)
    );
end STRUCTURE;
