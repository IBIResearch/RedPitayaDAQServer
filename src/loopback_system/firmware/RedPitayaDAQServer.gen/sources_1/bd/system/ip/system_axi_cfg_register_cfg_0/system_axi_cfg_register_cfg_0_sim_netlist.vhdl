-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Sat Nov  7 12:39:24 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_axi_cfg_register_cfg_0/system_axi_cfg_register_cfg_0_sim_netlist.vhdl
-- Design      : system_axi_cfg_register_cfg_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_axi_cfg_register_cfg_0_axi_cfg_register is
  port (
    cfg_data : out STD_LOGIC_VECTOR ( 127 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    aclk : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_rready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of system_axi_cfg_register_cfg_0_axi_cfg_register : entity is "axi_cfg_register";
end system_axi_cfg_register_cfg_0_axi_cfg_register;

architecture STRUCTURE of system_axi_cfg_register_cfg_0_axi_cfg_register is
  signal CE0 : STD_LOGIC;
  signal CE010_out : STD_LOGIC;
  signal CE012_out : STD_LOGIC;
  signal CE014_out : STD_LOGIC;
  signal CE016_out : STD_LOGIC;
  signal CE019_out : STD_LOGIC;
  signal CE021_out : STD_LOGIC;
  signal CE023_out : STD_LOGIC;
  signal CE025_out : STD_LOGIC;
  signal CE028_out : STD_LOGIC;
  signal CE030_out : STD_LOGIC;
  signal CE032_out : STD_LOGIC;
  signal CE034_out : STD_LOGIC;
  signal CE03_out : STD_LOGIC;
  signal CE06_out : STD_LOGIC;
  signal R0 : STD_LOGIC;
  signal \WORDS[0].BITS[7].FDRE_inst_i_1_n_0\ : STD_LOGIC;
  signal \^cfg_data\ : STD_LOGIC_VECTOR ( 127 downto 0 );
  signal int_bvalid_reg_i_1_n_0 : STD_LOGIC;
  signal int_rvalid_reg_i_1_n_0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \^s_axi_bvalid\ : STD_LOGIC;
  signal \^s_axi_rvalid\ : STD_LOGIC;
  attribute BOX_TYPE : string;
  attribute BOX_TYPE of \WORDS[0].BITS[0].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[10].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[11].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[12].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[13].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[14].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[15].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[16].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[17].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[18].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[19].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[1].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[20].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[21].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[22].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[23].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[24].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[25].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[26].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[27].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[28].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[29].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[2].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[30].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[31].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[3].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[4].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[5].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[6].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[7].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[8].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[0].BITS[9].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[0].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[10].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[11].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[12].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[13].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[14].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[15].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[16].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[17].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[18].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[19].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[1].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[20].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[21].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[22].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[23].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[24].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[25].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[26].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[27].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[28].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[29].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[2].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[30].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[31].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[3].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[4].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[5].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[6].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[7].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[8].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[1].BITS[9].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[0].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[10].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[11].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[12].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[13].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[14].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[15].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[16].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[17].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[18].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[19].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[1].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[20].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[21].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[22].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[23].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[24].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[25].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[26].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[27].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[28].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[29].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[2].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[30].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[31].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[3].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[4].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[5].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[6].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[7].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[8].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[2].BITS[9].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[0].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[10].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[11].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[12].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[13].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[14].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[15].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[16].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[17].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[18].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[19].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[1].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[20].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[21].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[22].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[23].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[24].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[25].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[26].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[27].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[28].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[29].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[2].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[30].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[31].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[3].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[4].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[5].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[6].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[7].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[8].FDRE_inst\ : label is "PRIMITIVE";
  attribute BOX_TYPE of \WORDS[3].BITS[9].FDRE_inst\ : label is "PRIMITIVE";
begin
  cfg_data(127 downto 0) <= \^cfg_data\(127 downto 0);
  s_axi_bvalid <= \^s_axi_bvalid\;
  s_axi_rvalid <= \^s_axi_rvalid\;
\WORDS[0].BITS[0].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => \WORDS[0].BITS[7].FDRE_inst_i_1_n_0\,
      D => s_axi_wdata(0),
      Q => \^cfg_data\(0),
      R => R0
    );
\WORDS[0].BITS[10].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE03_out,
      D => s_axi_wdata(10),
      Q => \^cfg_data\(10),
      R => R0
    );
\WORDS[0].BITS[11].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE03_out,
      D => s_axi_wdata(11),
      Q => \^cfg_data\(11),
      R => R0
    );
\WORDS[0].BITS[12].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE03_out,
      D => s_axi_wdata(12),
      Q => \^cfg_data\(12),
      R => R0
    );
\WORDS[0].BITS[13].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE03_out,
      D => s_axi_wdata(13),
      Q => \^cfg_data\(13),
      R => R0
    );
\WORDS[0].BITS[14].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE03_out,
      D => s_axi_wdata(14),
      Q => \^cfg_data\(14),
      R => R0
    );
\WORDS[0].BITS[15].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE03_out,
      D => s_axi_wdata(15),
      Q => \^cfg_data\(15),
      R => R0
    );
\WORDS[0].BITS[15].FDRE_inst_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"10000000"
    )
        port map (
      I0 => s_axi_awaddr(0),
      I1 => s_axi_awaddr(1),
      I2 => s_axi_awvalid,
      I3 => s_axi_wvalid,
      I4 => s_axi_wstrb(1),
      O => CE03_out
    );
\WORDS[0].BITS[16].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE06_out,
      D => s_axi_wdata(16),
      Q => \^cfg_data\(16),
      R => R0
    );
\WORDS[0].BITS[17].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE06_out,
      D => s_axi_wdata(17),
      Q => \^cfg_data\(17),
      R => R0
    );
\WORDS[0].BITS[18].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE06_out,
      D => s_axi_wdata(18),
      Q => \^cfg_data\(18),
      R => R0
    );
\WORDS[0].BITS[19].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE06_out,
      D => s_axi_wdata(19),
      Q => \^cfg_data\(19),
      R => R0
    );
\WORDS[0].BITS[1].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => \WORDS[0].BITS[7].FDRE_inst_i_1_n_0\,
      D => s_axi_wdata(1),
      Q => \^cfg_data\(1),
      R => R0
    );
\WORDS[0].BITS[20].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE06_out,
      D => s_axi_wdata(20),
      Q => \^cfg_data\(20),
      R => R0
    );
\WORDS[0].BITS[21].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE06_out,
      D => s_axi_wdata(21),
      Q => \^cfg_data\(21),
      R => R0
    );
\WORDS[0].BITS[22].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE06_out,
      D => s_axi_wdata(22),
      Q => \^cfg_data\(22),
      R => R0
    );
\WORDS[0].BITS[23].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE06_out,
      D => s_axi_wdata(23),
      Q => \^cfg_data\(23),
      R => R0
    );
\WORDS[0].BITS[23].FDRE_inst_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"10000000"
    )
        port map (
      I0 => s_axi_awaddr(0),
      I1 => s_axi_awaddr(1),
      I2 => s_axi_awvalid,
      I3 => s_axi_wvalid,
      I4 => s_axi_wstrb(2),
      O => CE06_out
    );
\WORDS[0].BITS[24].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE010_out,
      D => s_axi_wdata(24),
      Q => \^cfg_data\(24),
      R => R0
    );
\WORDS[0].BITS[25].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE010_out,
      D => s_axi_wdata(25),
      Q => \^cfg_data\(25),
      R => R0
    );
\WORDS[0].BITS[26].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE010_out,
      D => s_axi_wdata(26),
      Q => \^cfg_data\(26),
      R => R0
    );
\WORDS[0].BITS[27].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE010_out,
      D => s_axi_wdata(27),
      Q => \^cfg_data\(27),
      R => R0
    );
\WORDS[0].BITS[28].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE010_out,
      D => s_axi_wdata(28),
      Q => \^cfg_data\(28),
      R => R0
    );
\WORDS[0].BITS[29].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE010_out,
      D => s_axi_wdata(29),
      Q => \^cfg_data\(29),
      R => R0
    );
\WORDS[0].BITS[2].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => \WORDS[0].BITS[7].FDRE_inst_i_1_n_0\,
      D => s_axi_wdata(2),
      Q => \^cfg_data\(2),
      R => R0
    );
\WORDS[0].BITS[30].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE010_out,
      D => s_axi_wdata(30),
      Q => \^cfg_data\(30),
      R => R0
    );
\WORDS[0].BITS[31].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE010_out,
      D => s_axi_wdata(31),
      Q => \^cfg_data\(31),
      R => R0
    );
\WORDS[0].BITS[31].FDRE_inst_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"10000000"
    )
        port map (
      I0 => s_axi_awaddr(0),
      I1 => s_axi_awaddr(1),
      I2 => s_axi_awvalid,
      I3 => s_axi_wvalid,
      I4 => s_axi_wstrb(3),
      O => CE010_out
    );
\WORDS[0].BITS[3].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => \WORDS[0].BITS[7].FDRE_inst_i_1_n_0\,
      D => s_axi_wdata(3),
      Q => \^cfg_data\(3),
      R => R0
    );
\WORDS[0].BITS[4].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => \WORDS[0].BITS[7].FDRE_inst_i_1_n_0\,
      D => s_axi_wdata(4),
      Q => \^cfg_data\(4),
      R => R0
    );
\WORDS[0].BITS[5].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => \WORDS[0].BITS[7].FDRE_inst_i_1_n_0\,
      D => s_axi_wdata(5),
      Q => \^cfg_data\(5),
      R => R0
    );
\WORDS[0].BITS[6].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => \WORDS[0].BITS[7].FDRE_inst_i_1_n_0\,
      D => s_axi_wdata(6),
      Q => \^cfg_data\(6),
      R => R0
    );
\WORDS[0].BITS[7].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => \WORDS[0].BITS[7].FDRE_inst_i_1_n_0\,
      D => s_axi_wdata(7),
      Q => \^cfg_data\(7),
      R => R0
    );
\WORDS[0].BITS[7].FDRE_inst_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"10000000"
    )
        port map (
      I0 => s_axi_awaddr(0),
      I1 => s_axi_awaddr(1),
      I2 => s_axi_awvalid,
      I3 => s_axi_wvalid,
      I4 => s_axi_wstrb(0),
      O => \WORDS[0].BITS[7].FDRE_inst_i_1_n_0\
    );
\WORDS[0].BITS[8].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE03_out,
      D => s_axi_wdata(8),
      Q => \^cfg_data\(8),
      R => R0
    );
\WORDS[0].BITS[9].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE03_out,
      D => s_axi_wdata(9),
      Q => \^cfg_data\(9),
      R => R0
    );
\WORDS[1].BITS[0].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE012_out,
      D => s_axi_wdata(0),
      Q => \^cfg_data\(32),
      R => R0
    );
\WORDS[1].BITS[10].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE014_out,
      D => s_axi_wdata(10),
      Q => \^cfg_data\(42),
      R => R0
    );
\WORDS[1].BITS[11].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE014_out,
      D => s_axi_wdata(11),
      Q => \^cfg_data\(43),
      R => R0
    );
\WORDS[1].BITS[12].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE014_out,
      D => s_axi_wdata(12),
      Q => \^cfg_data\(44),
      R => R0
    );
\WORDS[1].BITS[13].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE014_out,
      D => s_axi_wdata(13),
      Q => \^cfg_data\(45),
      R => R0
    );
\WORDS[1].BITS[14].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE014_out,
      D => s_axi_wdata(14),
      Q => \^cfg_data\(46),
      R => R0
    );
\WORDS[1].BITS[15].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE014_out,
      D => s_axi_wdata(15),
      Q => \^cfg_data\(47),
      R => R0
    );
\WORDS[1].BITS[15].FDRE_inst_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => s_axi_awaddr(0),
      I1 => s_axi_awaddr(1),
      I2 => s_axi_awvalid,
      I3 => s_axi_wvalid,
      I4 => s_axi_wstrb(1),
      O => CE014_out
    );
\WORDS[1].BITS[16].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE016_out,
      D => s_axi_wdata(16),
      Q => \^cfg_data\(48),
      R => R0
    );
\WORDS[1].BITS[17].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE016_out,
      D => s_axi_wdata(17),
      Q => \^cfg_data\(49),
      R => R0
    );
\WORDS[1].BITS[18].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE016_out,
      D => s_axi_wdata(18),
      Q => \^cfg_data\(50),
      R => R0
    );
\WORDS[1].BITS[19].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE016_out,
      D => s_axi_wdata(19),
      Q => \^cfg_data\(51),
      R => R0
    );
\WORDS[1].BITS[1].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE012_out,
      D => s_axi_wdata(1),
      Q => \^cfg_data\(33),
      R => R0
    );
\WORDS[1].BITS[20].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE016_out,
      D => s_axi_wdata(20),
      Q => \^cfg_data\(52),
      R => R0
    );
\WORDS[1].BITS[21].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE016_out,
      D => s_axi_wdata(21),
      Q => \^cfg_data\(53),
      R => R0
    );
\WORDS[1].BITS[22].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE016_out,
      D => s_axi_wdata(22),
      Q => \^cfg_data\(54),
      R => R0
    );
\WORDS[1].BITS[23].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE016_out,
      D => s_axi_wdata(23),
      Q => \^cfg_data\(55),
      R => R0
    );
\WORDS[1].BITS[23].FDRE_inst_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => s_axi_awaddr(0),
      I1 => s_axi_awaddr(1),
      I2 => s_axi_awvalid,
      I3 => s_axi_wvalid,
      I4 => s_axi_wstrb(2),
      O => CE016_out
    );
\WORDS[1].BITS[24].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE019_out,
      D => s_axi_wdata(24),
      Q => \^cfg_data\(56),
      R => R0
    );
\WORDS[1].BITS[25].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE019_out,
      D => s_axi_wdata(25),
      Q => \^cfg_data\(57),
      R => R0
    );
\WORDS[1].BITS[26].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE019_out,
      D => s_axi_wdata(26),
      Q => \^cfg_data\(58),
      R => R0
    );
\WORDS[1].BITS[27].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE019_out,
      D => s_axi_wdata(27),
      Q => \^cfg_data\(59),
      R => R0
    );
\WORDS[1].BITS[28].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE019_out,
      D => s_axi_wdata(28),
      Q => \^cfg_data\(60),
      R => R0
    );
\WORDS[1].BITS[29].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE019_out,
      D => s_axi_wdata(29),
      Q => \^cfg_data\(61),
      R => R0
    );
\WORDS[1].BITS[2].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE012_out,
      D => s_axi_wdata(2),
      Q => \^cfg_data\(34),
      R => R0
    );
\WORDS[1].BITS[30].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE019_out,
      D => s_axi_wdata(30),
      Q => \^cfg_data\(62),
      R => R0
    );
\WORDS[1].BITS[31].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE019_out,
      D => s_axi_wdata(31),
      Q => \^cfg_data\(63),
      R => R0
    );
\WORDS[1].BITS[31].FDRE_inst_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => s_axi_awaddr(0),
      I1 => s_axi_awaddr(1),
      I2 => s_axi_awvalid,
      I3 => s_axi_wvalid,
      I4 => s_axi_wstrb(3),
      O => CE019_out
    );
\WORDS[1].BITS[3].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE012_out,
      D => s_axi_wdata(3),
      Q => \^cfg_data\(35),
      R => R0
    );
\WORDS[1].BITS[4].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE012_out,
      D => s_axi_wdata(4),
      Q => \^cfg_data\(36),
      R => R0
    );
\WORDS[1].BITS[5].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE012_out,
      D => s_axi_wdata(5),
      Q => \^cfg_data\(37),
      R => R0
    );
\WORDS[1].BITS[6].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE012_out,
      D => s_axi_wdata(6),
      Q => \^cfg_data\(38),
      R => R0
    );
\WORDS[1].BITS[7].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE012_out,
      D => s_axi_wdata(7),
      Q => \^cfg_data\(39),
      R => R0
    );
\WORDS[1].BITS[7].FDRE_inst_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => s_axi_awaddr(0),
      I1 => s_axi_awaddr(1),
      I2 => s_axi_awvalid,
      I3 => s_axi_wvalid,
      I4 => s_axi_wstrb(0),
      O => CE012_out
    );
\WORDS[1].BITS[8].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE014_out,
      D => s_axi_wdata(8),
      Q => \^cfg_data\(40),
      R => R0
    );
\WORDS[1].BITS[9].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE014_out,
      D => s_axi_wdata(9),
      Q => \^cfg_data\(41),
      R => R0
    );
\WORDS[2].BITS[0].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE021_out,
      D => s_axi_wdata(0),
      Q => \^cfg_data\(64),
      R => R0
    );
\WORDS[2].BITS[10].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE023_out,
      D => s_axi_wdata(10),
      Q => \^cfg_data\(74),
      R => R0
    );
\WORDS[2].BITS[11].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE023_out,
      D => s_axi_wdata(11),
      Q => \^cfg_data\(75),
      R => R0
    );
\WORDS[2].BITS[12].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE023_out,
      D => s_axi_wdata(12),
      Q => \^cfg_data\(76),
      R => R0
    );
\WORDS[2].BITS[13].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE023_out,
      D => s_axi_wdata(13),
      Q => \^cfg_data\(77),
      R => R0
    );
\WORDS[2].BITS[14].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE023_out,
      D => s_axi_wdata(14),
      Q => \^cfg_data\(78),
      R => R0
    );
\WORDS[2].BITS[15].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE023_out,
      D => s_axi_wdata(15),
      Q => \^cfg_data\(79),
      R => R0
    );
\WORDS[2].BITS[15].FDRE_inst_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => s_axi_awaddr(1),
      I1 => s_axi_awaddr(0),
      I2 => s_axi_awvalid,
      I3 => s_axi_wvalid,
      I4 => s_axi_wstrb(1),
      O => CE023_out
    );
\WORDS[2].BITS[16].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE025_out,
      D => s_axi_wdata(16),
      Q => \^cfg_data\(80),
      R => R0
    );
\WORDS[2].BITS[17].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE025_out,
      D => s_axi_wdata(17),
      Q => \^cfg_data\(81),
      R => R0
    );
\WORDS[2].BITS[18].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE025_out,
      D => s_axi_wdata(18),
      Q => \^cfg_data\(82),
      R => R0
    );
\WORDS[2].BITS[19].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE025_out,
      D => s_axi_wdata(19),
      Q => \^cfg_data\(83),
      R => R0
    );
\WORDS[2].BITS[1].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE021_out,
      D => s_axi_wdata(1),
      Q => \^cfg_data\(65),
      R => R0
    );
\WORDS[2].BITS[20].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE025_out,
      D => s_axi_wdata(20),
      Q => \^cfg_data\(84),
      R => R0
    );
\WORDS[2].BITS[21].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE025_out,
      D => s_axi_wdata(21),
      Q => \^cfg_data\(85),
      R => R0
    );
\WORDS[2].BITS[22].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE025_out,
      D => s_axi_wdata(22),
      Q => \^cfg_data\(86),
      R => R0
    );
\WORDS[2].BITS[23].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE025_out,
      D => s_axi_wdata(23),
      Q => \^cfg_data\(87),
      R => R0
    );
\WORDS[2].BITS[23].FDRE_inst_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => s_axi_awaddr(1),
      I1 => s_axi_awaddr(0),
      I2 => s_axi_awvalid,
      I3 => s_axi_wvalid,
      I4 => s_axi_wstrb(2),
      O => CE025_out
    );
\WORDS[2].BITS[24].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE028_out,
      D => s_axi_wdata(24),
      Q => \^cfg_data\(88),
      R => R0
    );
\WORDS[2].BITS[25].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE028_out,
      D => s_axi_wdata(25),
      Q => \^cfg_data\(89),
      R => R0
    );
\WORDS[2].BITS[26].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE028_out,
      D => s_axi_wdata(26),
      Q => \^cfg_data\(90),
      R => R0
    );
\WORDS[2].BITS[27].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE028_out,
      D => s_axi_wdata(27),
      Q => \^cfg_data\(91),
      R => R0
    );
\WORDS[2].BITS[28].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE028_out,
      D => s_axi_wdata(28),
      Q => \^cfg_data\(92),
      R => R0
    );
\WORDS[2].BITS[29].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE028_out,
      D => s_axi_wdata(29),
      Q => \^cfg_data\(93),
      R => R0
    );
\WORDS[2].BITS[2].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE021_out,
      D => s_axi_wdata(2),
      Q => \^cfg_data\(66),
      R => R0
    );
\WORDS[2].BITS[30].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE028_out,
      D => s_axi_wdata(30),
      Q => \^cfg_data\(94),
      R => R0
    );
\WORDS[2].BITS[31].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE028_out,
      D => s_axi_wdata(31),
      Q => \^cfg_data\(95),
      R => R0
    );
\WORDS[2].BITS[31].FDRE_inst_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => s_axi_awaddr(1),
      I1 => s_axi_awaddr(0),
      I2 => s_axi_awvalid,
      I3 => s_axi_wvalid,
      I4 => s_axi_wstrb(3),
      O => CE028_out
    );
\WORDS[2].BITS[3].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE021_out,
      D => s_axi_wdata(3),
      Q => \^cfg_data\(67),
      R => R0
    );
\WORDS[2].BITS[4].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE021_out,
      D => s_axi_wdata(4),
      Q => \^cfg_data\(68),
      R => R0
    );
\WORDS[2].BITS[5].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE021_out,
      D => s_axi_wdata(5),
      Q => \^cfg_data\(69),
      R => R0
    );
\WORDS[2].BITS[6].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE021_out,
      D => s_axi_wdata(6),
      Q => \^cfg_data\(70),
      R => R0
    );
\WORDS[2].BITS[7].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE021_out,
      D => s_axi_wdata(7),
      Q => \^cfg_data\(71),
      R => R0
    );
\WORDS[2].BITS[7].FDRE_inst_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => s_axi_awaddr(1),
      I1 => s_axi_awaddr(0),
      I2 => s_axi_awvalid,
      I3 => s_axi_wvalid,
      I4 => s_axi_wstrb(0),
      O => CE021_out
    );
\WORDS[2].BITS[8].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE023_out,
      D => s_axi_wdata(8),
      Q => \^cfg_data\(72),
      R => R0
    );
\WORDS[2].BITS[9].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE023_out,
      D => s_axi_wdata(9),
      Q => \^cfg_data\(73),
      R => R0
    );
\WORDS[3].BITS[0].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE030_out,
      D => s_axi_wdata(0),
      Q => \^cfg_data\(96),
      R => R0
    );
\WORDS[3].BITS[10].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE032_out,
      D => s_axi_wdata(10),
      Q => \^cfg_data\(106),
      R => R0
    );
\WORDS[3].BITS[11].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE032_out,
      D => s_axi_wdata(11),
      Q => \^cfg_data\(107),
      R => R0
    );
\WORDS[3].BITS[12].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE032_out,
      D => s_axi_wdata(12),
      Q => \^cfg_data\(108),
      R => R0
    );
\WORDS[3].BITS[13].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE032_out,
      D => s_axi_wdata(13),
      Q => \^cfg_data\(109),
      R => R0
    );
\WORDS[3].BITS[14].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE032_out,
      D => s_axi_wdata(14),
      Q => \^cfg_data\(110),
      R => R0
    );
\WORDS[3].BITS[15].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE032_out,
      D => s_axi_wdata(15),
      Q => \^cfg_data\(111),
      R => R0
    );
\WORDS[3].BITS[15].FDRE_inst_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => s_axi_awaddr(0),
      I1 => s_axi_awaddr(1),
      I2 => s_axi_awvalid,
      I3 => s_axi_wvalid,
      I4 => s_axi_wstrb(1),
      O => CE032_out
    );
\WORDS[3].BITS[16].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE034_out,
      D => s_axi_wdata(16),
      Q => \^cfg_data\(112),
      R => R0
    );
\WORDS[3].BITS[17].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE034_out,
      D => s_axi_wdata(17),
      Q => \^cfg_data\(113),
      R => R0
    );
\WORDS[3].BITS[18].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE034_out,
      D => s_axi_wdata(18),
      Q => \^cfg_data\(114),
      R => R0
    );
\WORDS[3].BITS[19].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE034_out,
      D => s_axi_wdata(19),
      Q => \^cfg_data\(115),
      R => R0
    );
\WORDS[3].BITS[1].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE030_out,
      D => s_axi_wdata(1),
      Q => \^cfg_data\(97),
      R => R0
    );
\WORDS[3].BITS[20].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE034_out,
      D => s_axi_wdata(20),
      Q => \^cfg_data\(116),
      R => R0
    );
\WORDS[3].BITS[21].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE034_out,
      D => s_axi_wdata(21),
      Q => \^cfg_data\(117),
      R => R0
    );
\WORDS[3].BITS[22].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE034_out,
      D => s_axi_wdata(22),
      Q => \^cfg_data\(118),
      R => R0
    );
\WORDS[3].BITS[23].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE034_out,
      D => s_axi_wdata(23),
      Q => \^cfg_data\(119),
      R => R0
    );
\WORDS[3].BITS[23].FDRE_inst_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => s_axi_awaddr(0),
      I1 => s_axi_awaddr(1),
      I2 => s_axi_awvalid,
      I3 => s_axi_wvalid,
      I4 => s_axi_wstrb(2),
      O => CE034_out
    );
\WORDS[3].BITS[24].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE0,
      D => s_axi_wdata(24),
      Q => \^cfg_data\(120),
      R => R0
    );
\WORDS[3].BITS[25].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE0,
      D => s_axi_wdata(25),
      Q => \^cfg_data\(121),
      R => R0
    );
\WORDS[3].BITS[26].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE0,
      D => s_axi_wdata(26),
      Q => \^cfg_data\(122),
      R => R0
    );
\WORDS[3].BITS[27].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE0,
      D => s_axi_wdata(27),
      Q => \^cfg_data\(123),
      R => R0
    );
\WORDS[3].BITS[28].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE0,
      D => s_axi_wdata(28),
      Q => \^cfg_data\(124),
      R => R0
    );
\WORDS[3].BITS[29].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE0,
      D => s_axi_wdata(29),
      Q => \^cfg_data\(125),
      R => R0
    );
\WORDS[3].BITS[2].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE030_out,
      D => s_axi_wdata(2),
      Q => \^cfg_data\(98),
      R => R0
    );
\WORDS[3].BITS[30].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE0,
      D => s_axi_wdata(30),
      Q => \^cfg_data\(126),
      R => R0
    );
\WORDS[3].BITS[31].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE0,
      D => s_axi_wdata(31),
      Q => \^cfg_data\(127),
      R => R0
    );
\WORDS[3].BITS[31].FDRE_inst_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => aresetn,
      O => R0
    );
\WORDS[3].BITS[31].FDRE_inst_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => s_axi_awaddr(0),
      I1 => s_axi_awaddr(1),
      I2 => s_axi_awvalid,
      I3 => s_axi_wvalid,
      I4 => s_axi_wstrb(3),
      O => CE0
    );
\WORDS[3].BITS[3].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE030_out,
      D => s_axi_wdata(3),
      Q => \^cfg_data\(99),
      R => R0
    );
\WORDS[3].BITS[4].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE030_out,
      D => s_axi_wdata(4),
      Q => \^cfg_data\(100),
      R => R0
    );
\WORDS[3].BITS[5].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE030_out,
      D => s_axi_wdata(5),
      Q => \^cfg_data\(101),
      R => R0
    );
\WORDS[3].BITS[6].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE030_out,
      D => s_axi_wdata(6),
      Q => \^cfg_data\(102),
      R => R0
    );
\WORDS[3].BITS[7].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE030_out,
      D => s_axi_wdata(7),
      Q => \^cfg_data\(103),
      R => R0
    );
\WORDS[3].BITS[7].FDRE_inst_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => s_axi_awaddr(0),
      I1 => s_axi_awaddr(1),
      I2 => s_axi_awvalid,
      I3 => s_axi_wvalid,
      I4 => s_axi_wstrb(0),
      O => CE030_out
    );
\WORDS[3].BITS[8].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE032_out,
      D => s_axi_wdata(8),
      Q => \^cfg_data\(104),
      R => R0
    );
\WORDS[3].BITS[9].FDRE_inst\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0',
      IS_C_INVERTED => '0',
      IS_D_INVERTED => '0',
      IS_R_INVERTED => '0'
    )
        port map (
      C => aclk,
      CE => CE032_out,
      D => s_axi_wdata(9),
      Q => \^cfg_data\(105),
      R => R0
    );
int_bvalid_reg_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00F08080"
    )
        port map (
      I0 => s_axi_awvalid,
      I1 => s_axi_wvalid,
      I2 => aresetn,
      I3 => s_axi_bready,
      I4 => \^s_axi_bvalid\,
      O => int_bvalid_reg_i_1_n_0
    );
int_bvalid_reg_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => int_bvalid_reg_i_1_n_0,
      Q => \^s_axi_bvalid\,
      R => '0'
    );
\int_rdata_reg[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(64),
      I1 => \^cfg_data\(96),
      I2 => \^cfg_data\(0),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(32),
      O => p_0_in(0)
    );
\int_rdata_reg[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(74),
      I1 => \^cfg_data\(106),
      I2 => \^cfg_data\(10),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(42),
      O => p_0_in(10)
    );
\int_rdata_reg[11]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(75),
      I1 => \^cfg_data\(107),
      I2 => \^cfg_data\(11),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(43),
      O => p_0_in(11)
    );
\int_rdata_reg[12]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(76),
      I1 => \^cfg_data\(108),
      I2 => \^cfg_data\(12),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(44),
      O => p_0_in(12)
    );
\int_rdata_reg[13]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(77),
      I1 => \^cfg_data\(109),
      I2 => \^cfg_data\(13),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(45),
      O => p_0_in(13)
    );
\int_rdata_reg[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(78),
      I1 => \^cfg_data\(110),
      I2 => \^cfg_data\(14),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(46),
      O => p_0_in(14)
    );
\int_rdata_reg[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(79),
      I1 => \^cfg_data\(111),
      I2 => \^cfg_data\(15),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(47),
      O => p_0_in(15)
    );
\int_rdata_reg[16]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(80),
      I1 => \^cfg_data\(112),
      I2 => \^cfg_data\(16),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(48),
      O => p_0_in(16)
    );
\int_rdata_reg[17]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(81),
      I1 => \^cfg_data\(113),
      I2 => \^cfg_data\(17),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(49),
      O => p_0_in(17)
    );
\int_rdata_reg[18]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(82),
      I1 => \^cfg_data\(114),
      I2 => \^cfg_data\(18),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(50),
      O => p_0_in(18)
    );
\int_rdata_reg[19]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(83),
      I1 => \^cfg_data\(115),
      I2 => \^cfg_data\(19),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(51),
      O => p_0_in(19)
    );
\int_rdata_reg[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(65),
      I1 => \^cfg_data\(97),
      I2 => \^cfg_data\(1),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(33),
      O => p_0_in(1)
    );
\int_rdata_reg[20]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(84),
      I1 => \^cfg_data\(116),
      I2 => \^cfg_data\(20),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(52),
      O => p_0_in(20)
    );
\int_rdata_reg[21]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(85),
      I1 => \^cfg_data\(117),
      I2 => \^cfg_data\(21),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(53),
      O => p_0_in(21)
    );
\int_rdata_reg[22]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(86),
      I1 => \^cfg_data\(118),
      I2 => \^cfg_data\(22),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(54),
      O => p_0_in(22)
    );
\int_rdata_reg[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(87),
      I1 => \^cfg_data\(119),
      I2 => \^cfg_data\(23),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(55),
      O => p_0_in(23)
    );
\int_rdata_reg[24]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(88),
      I1 => \^cfg_data\(120),
      I2 => \^cfg_data\(24),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(56),
      O => p_0_in(24)
    );
\int_rdata_reg[25]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(89),
      I1 => \^cfg_data\(121),
      I2 => \^cfg_data\(25),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(57),
      O => p_0_in(25)
    );
\int_rdata_reg[26]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(90),
      I1 => \^cfg_data\(122),
      I2 => \^cfg_data\(26),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(58),
      O => p_0_in(26)
    );
\int_rdata_reg[27]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(91),
      I1 => \^cfg_data\(123),
      I2 => \^cfg_data\(27),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(59),
      O => p_0_in(27)
    );
\int_rdata_reg[28]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(92),
      I1 => \^cfg_data\(124),
      I2 => \^cfg_data\(28),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(60),
      O => p_0_in(28)
    );
\int_rdata_reg[29]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(93),
      I1 => \^cfg_data\(125),
      I2 => \^cfg_data\(29),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(61),
      O => p_0_in(29)
    );
\int_rdata_reg[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(66),
      I1 => \^cfg_data\(98),
      I2 => \^cfg_data\(2),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(34),
      O => p_0_in(2)
    );
\int_rdata_reg[30]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(94),
      I1 => \^cfg_data\(126),
      I2 => \^cfg_data\(30),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(62),
      O => p_0_in(30)
    );
\int_rdata_reg[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(95),
      I1 => \^cfg_data\(127),
      I2 => \^cfg_data\(31),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(63),
      O => p_0_in(31)
    );
\int_rdata_reg[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(67),
      I1 => \^cfg_data\(99),
      I2 => \^cfg_data\(3),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(35),
      O => p_0_in(3)
    );
\int_rdata_reg[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(68),
      I1 => \^cfg_data\(100),
      I2 => \^cfg_data\(4),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(36),
      O => p_0_in(4)
    );
\int_rdata_reg[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(69),
      I1 => \^cfg_data\(101),
      I2 => \^cfg_data\(5),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(37),
      O => p_0_in(5)
    );
\int_rdata_reg[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(70),
      I1 => \^cfg_data\(102),
      I2 => \^cfg_data\(6),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(38),
      O => p_0_in(6)
    );
\int_rdata_reg[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(71),
      I1 => \^cfg_data\(103),
      I2 => \^cfg_data\(7),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(39),
      O => p_0_in(7)
    );
\int_rdata_reg[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(72),
      I1 => \^cfg_data\(104),
      I2 => \^cfg_data\(8),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(40),
      O => p_0_in(8)
    );
\int_rdata_reg[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCFFAAF0CC00AAF0"
    )
        port map (
      I0 => \^cfg_data\(73),
      I1 => \^cfg_data\(105),
      I2 => \^cfg_data\(9),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => \^cfg_data\(41),
      O => p_0_in(9)
    );
\int_rdata_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(0),
      Q => s_axi_rdata(0),
      R => R0
    );
\int_rdata_reg_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(10),
      Q => s_axi_rdata(10),
      R => R0
    );
\int_rdata_reg_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(11),
      Q => s_axi_rdata(11),
      R => R0
    );
\int_rdata_reg_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(12),
      Q => s_axi_rdata(12),
      R => R0
    );
\int_rdata_reg_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(13),
      Q => s_axi_rdata(13),
      R => R0
    );
\int_rdata_reg_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(14),
      Q => s_axi_rdata(14),
      R => R0
    );
\int_rdata_reg_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(15),
      Q => s_axi_rdata(15),
      R => R0
    );
\int_rdata_reg_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(16),
      Q => s_axi_rdata(16),
      R => R0
    );
\int_rdata_reg_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(17),
      Q => s_axi_rdata(17),
      R => R0
    );
\int_rdata_reg_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(18),
      Q => s_axi_rdata(18),
      R => R0
    );
\int_rdata_reg_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(19),
      Q => s_axi_rdata(19),
      R => R0
    );
\int_rdata_reg_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(1),
      Q => s_axi_rdata(1),
      R => R0
    );
\int_rdata_reg_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(20),
      Q => s_axi_rdata(20),
      R => R0
    );
\int_rdata_reg_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(21),
      Q => s_axi_rdata(21),
      R => R0
    );
\int_rdata_reg_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(22),
      Q => s_axi_rdata(22),
      R => R0
    );
\int_rdata_reg_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(23),
      Q => s_axi_rdata(23),
      R => R0
    );
\int_rdata_reg_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(24),
      Q => s_axi_rdata(24),
      R => R0
    );
\int_rdata_reg_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(25),
      Q => s_axi_rdata(25),
      R => R0
    );
\int_rdata_reg_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(26),
      Q => s_axi_rdata(26),
      R => R0
    );
\int_rdata_reg_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(27),
      Q => s_axi_rdata(27),
      R => R0
    );
\int_rdata_reg_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(28),
      Q => s_axi_rdata(28),
      R => R0
    );
\int_rdata_reg_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(29),
      Q => s_axi_rdata(29),
      R => R0
    );
\int_rdata_reg_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(2),
      Q => s_axi_rdata(2),
      R => R0
    );
\int_rdata_reg_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(30),
      Q => s_axi_rdata(30),
      R => R0
    );
\int_rdata_reg_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(31),
      Q => s_axi_rdata(31),
      R => R0
    );
\int_rdata_reg_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(3),
      Q => s_axi_rdata(3),
      R => R0
    );
\int_rdata_reg_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(4),
      Q => s_axi_rdata(4),
      R => R0
    );
\int_rdata_reg_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(5),
      Q => s_axi_rdata(5),
      R => R0
    );
\int_rdata_reg_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(6),
      Q => s_axi_rdata(6),
      R => R0
    );
\int_rdata_reg_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(7),
      Q => s_axi_rdata(7),
      R => R0
    );
\int_rdata_reg_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(8),
      Q => s_axi_rdata(8),
      R => R0
    );
\int_rdata_reg_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => s_axi_arvalid,
      D => p_0_in(9),
      Q => s_axi_rdata(9),
      R => R0
    );
int_rvalid_reg_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0C88"
    )
        port map (
      I0 => s_axi_arvalid,
      I1 => aresetn,
      I2 => s_axi_rready,
      I3 => \^s_axi_rvalid\,
      O => int_rvalid_reg_i_1_n_0
    );
int_rvalid_reg_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => int_rvalid_reg_i_1_n_0,
      Q => \^s_axi_rvalid\,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_axi_cfg_register_cfg_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    cfg_data : out STD_LOGIC_VECTOR ( 127 downto 0 );
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of system_axi_cfg_register_cfg_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of system_axi_cfg_register_cfg_0 : entity is "system_axi_cfg_register_cfg_0,axi_cfg_register,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of system_axi_cfg_register_cfg_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of system_axi_cfg_register_cfg_0 : entity is "package_project";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of system_axi_cfg_register_cfg_0 : entity is "axi_cfg_register,Vivado 2021.2";
end system_axi_cfg_register_cfg_0;

architecture STRUCTURE of system_axi_cfg_register_cfg_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \<const1>\ : STD_LOGIC;
  signal \^s_axi_awready\ : STD_LOGIC;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of aclk : signal is "xilinx.com:signal:clock:1.0 aclk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk : signal is "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF S_AXI, ASSOCIATED_RESET aresetn, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of aresetn : signal is "xilinx.com:signal:reset:1.0 aresetn RST";
  attribute X_INTERFACE_PARAMETER of aresetn : signal is "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_arready : signal is "xilinx.com:interface:aximm:1.0 S_AXI ARREADY";
  attribute X_INTERFACE_INFO of s_axi_arvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI ARVALID";
  attribute X_INTERFACE_INFO of s_axi_awready : signal is "xilinx.com:interface:aximm:1.0 S_AXI AWREADY";
  attribute X_INTERFACE_INFO of s_axi_awvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI AWVALID";
  attribute X_INTERFACE_INFO of s_axi_bready : signal is "xilinx.com:interface:aximm:1.0 S_AXI BREADY";
  attribute X_INTERFACE_INFO of s_axi_bvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI BVALID";
  attribute X_INTERFACE_INFO of s_axi_rready : signal is "xilinx.com:interface:aximm:1.0 S_AXI RREADY";
  attribute X_INTERFACE_PARAMETER of s_axi_rready : signal is "XIL_INTERFACENAME S_AXI, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 125000000, ID_WIDTH 0, ADDR_WIDTH 32, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_rvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI RVALID";
  attribute X_INTERFACE_INFO of s_axi_wready : signal is "xilinx.com:interface:aximm:1.0 S_AXI WREADY";
  attribute X_INTERFACE_INFO of s_axi_wvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI WVALID";
  attribute X_INTERFACE_INFO of s_axi_araddr : signal is "xilinx.com:interface:aximm:1.0 S_AXI ARADDR";
  attribute X_INTERFACE_INFO of s_axi_awaddr : signal is "xilinx.com:interface:aximm:1.0 S_AXI AWADDR";
  attribute X_INTERFACE_INFO of s_axi_bresp : signal is "xilinx.com:interface:aximm:1.0 S_AXI BRESP";
  attribute X_INTERFACE_INFO of s_axi_rdata : signal is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of s_axi_rresp : signal is "xilinx.com:interface:aximm:1.0 S_AXI RRESP";
  attribute X_INTERFACE_INFO of s_axi_wdata : signal is "xilinx.com:interface:aximm:1.0 S_AXI WDATA";
  attribute X_INTERFACE_INFO of s_axi_wstrb : signal is "xilinx.com:interface:aximm:1.0 S_AXI WSTRB";
begin
  s_axi_arready <= \<const1>\;
  s_axi_awready <= \^s_axi_awready\;
  s_axi_bresp(1) <= \<const0>\;
  s_axi_bresp(0) <= \<const0>\;
  s_axi_rresp(1) <= \<const0>\;
  s_axi_rresp(0) <= \<const0>\;
  s_axi_wready <= \^s_axi_awready\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
VCC: unisim.vcomponents.VCC
     port map (
      P => \<const1>\
    );
inst: entity work.system_axi_cfg_register_cfg_0_axi_cfg_register
     port map (
      aclk => aclk,
      aresetn => aresetn,
      cfg_data(127 downto 0) => cfg_data(127 downto 0),
      s_axi_araddr(1 downto 0) => s_axi_araddr(3 downto 2),
      s_axi_arvalid => s_axi_arvalid,
      s_axi_awaddr(1 downto 0) => s_axi_awaddr(3 downto 2),
      s_axi_awvalid => s_axi_awvalid,
      s_axi_bready => s_axi_bready,
      s_axi_bvalid => s_axi_bvalid,
      s_axi_rdata(31 downto 0) => s_axi_rdata(31 downto 0),
      s_axi_rready => s_axi_rready,
      s_axi_rvalid => s_axi_rvalid,
      s_axi_wdata(31 downto 0) => s_axi_wdata(31 downto 0),
      s_axi_wstrb(3 downto 0) => s_axi_wstrb(3 downto 0),
      s_axi_wvalid => s_axi_wvalid
    );
s_axi_wready_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => s_axi_awvalid,
      I1 => s_axi_wvalid,
      O => \^s_axi_awready\
    );
end STRUCTURE;
