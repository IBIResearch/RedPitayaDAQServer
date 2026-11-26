-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
-- Date        : Tue Nov 24 07:28:33 2026
-- Host        : Milu running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Vivado/xc7z020/loopback_system/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/ip/system_fir_out_sat_0_2/system_fir_out_sat_0_2_sim_netlist.vhdl
-- Design      : system_fir_out_sat_0_2
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_fir_out_sat_0_2_fir_out_sat is
  port (
    sat_a : out STD_LOGIC;
    sat_b : out STD_LOGIC;
    dout : out STD_LOGIC_VECTOR ( 29 downto 0 );
    fir_tdata : in STD_LOGIC_VECTOR ( 35 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of system_fir_out_sat_0_2_fir_out_sat : entity is "fir_out_sat";
end system_fir_out_sat_0_2_fir_out_sat;

architecture STRUCTURE of system_fir_out_sat_0_2_fir_out_sat is
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \dout[0]_INST_0\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \dout[10]_INST_0\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \dout[11]_INST_0\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \dout[12]_INST_0\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \dout[13]_INST_0\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \dout[14]_INST_0\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \dout[16]_INST_0\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \dout[17]_INST_0\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \dout[18]_INST_0\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \dout[19]_INST_0\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \dout[1]_INST_0\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \dout[20]_INST_0\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \dout[21]_INST_0\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \dout[22]_INST_0\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \dout[23]_INST_0\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \dout[24]_INST_0\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \dout[25]_INST_0\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \dout[26]_INST_0\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \dout[27]_INST_0\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \dout[28]_INST_0\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \dout[29]_INST_0\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \dout[2]_INST_0\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \dout[30]_INST_0\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \dout[3]_INST_0\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \dout[4]_INST_0\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \dout[5]_INST_0\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \dout[6]_INST_0\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \dout[7]_INST_0\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \dout[8]_INST_0\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \dout[9]_INST_0\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \sat_a__0\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \sat_b__0\ : label is "soft_lutpair8";
begin
\dout[0]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(17),
      I1 => fir_tdata(15),
      I2 => fir_tdata(16),
      I3 => fir_tdata(0),
      O => dout(0)
    );
\dout[10]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(17),
      I1 => fir_tdata(15),
      I2 => fir_tdata(16),
      I3 => fir_tdata(10),
      O => dout(10)
    );
\dout[11]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(17),
      I1 => fir_tdata(15),
      I2 => fir_tdata(16),
      I3 => fir_tdata(11),
      O => dout(11)
    );
\dout[12]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(17),
      I1 => fir_tdata(15),
      I2 => fir_tdata(16),
      I3 => fir_tdata(12),
      O => dout(12)
    );
\dout[13]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(17),
      I1 => fir_tdata(15),
      I2 => fir_tdata(16),
      I3 => fir_tdata(13),
      O => dout(13)
    );
\dout[14]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(17),
      I1 => fir_tdata(15),
      I2 => fir_tdata(16),
      I3 => fir_tdata(14),
      O => dout(14)
    );
\dout[16]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(35),
      I1 => fir_tdata(33),
      I2 => fir_tdata(34),
      I3 => fir_tdata(18),
      O => dout(15)
    );
\dout[17]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(35),
      I1 => fir_tdata(33),
      I2 => fir_tdata(34),
      I3 => fir_tdata(19),
      O => dout(16)
    );
\dout[18]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(35),
      I1 => fir_tdata(33),
      I2 => fir_tdata(34),
      I3 => fir_tdata(20),
      O => dout(17)
    );
\dout[19]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(35),
      I1 => fir_tdata(33),
      I2 => fir_tdata(34),
      I3 => fir_tdata(21),
      O => dout(18)
    );
\dout[1]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(17),
      I1 => fir_tdata(15),
      I2 => fir_tdata(16),
      I3 => fir_tdata(1),
      O => dout(1)
    );
\dout[20]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(35),
      I1 => fir_tdata(33),
      I2 => fir_tdata(34),
      I3 => fir_tdata(22),
      O => dout(19)
    );
\dout[21]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(35),
      I1 => fir_tdata(33),
      I2 => fir_tdata(34),
      I3 => fir_tdata(23),
      O => dout(20)
    );
\dout[22]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(35),
      I1 => fir_tdata(33),
      I2 => fir_tdata(34),
      I3 => fir_tdata(24),
      O => dout(21)
    );
\dout[23]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(35),
      I1 => fir_tdata(33),
      I2 => fir_tdata(34),
      I3 => fir_tdata(25),
      O => dout(22)
    );
\dout[24]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(35),
      I1 => fir_tdata(33),
      I2 => fir_tdata(34),
      I3 => fir_tdata(26),
      O => dout(23)
    );
\dout[25]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(35),
      I1 => fir_tdata(33),
      I2 => fir_tdata(34),
      I3 => fir_tdata(27),
      O => dout(24)
    );
\dout[26]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(35),
      I1 => fir_tdata(33),
      I2 => fir_tdata(34),
      I3 => fir_tdata(28),
      O => dout(25)
    );
\dout[27]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(35),
      I1 => fir_tdata(33),
      I2 => fir_tdata(34),
      I3 => fir_tdata(29),
      O => dout(26)
    );
\dout[28]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(35),
      I1 => fir_tdata(33),
      I2 => fir_tdata(34),
      I3 => fir_tdata(30),
      O => dout(27)
    );
\dout[29]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(35),
      I1 => fir_tdata(33),
      I2 => fir_tdata(34),
      I3 => fir_tdata(31),
      O => dout(28)
    );
\dout[2]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(17),
      I1 => fir_tdata(15),
      I2 => fir_tdata(16),
      I3 => fir_tdata(2),
      O => dout(2)
    );
\dout[30]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(35),
      I1 => fir_tdata(33),
      I2 => fir_tdata(34),
      I3 => fir_tdata(32),
      O => dout(29)
    );
\dout[3]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(17),
      I1 => fir_tdata(15),
      I2 => fir_tdata(16),
      I3 => fir_tdata(3),
      O => dout(3)
    );
\dout[4]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(17),
      I1 => fir_tdata(15),
      I2 => fir_tdata(16),
      I3 => fir_tdata(4),
      O => dout(4)
    );
\dout[5]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(17),
      I1 => fir_tdata(15),
      I2 => fir_tdata(16),
      I3 => fir_tdata(5),
      O => dout(5)
    );
\dout[6]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(17),
      I1 => fir_tdata(15),
      I2 => fir_tdata(16),
      I3 => fir_tdata(6),
      O => dout(6)
    );
\dout[7]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(17),
      I1 => fir_tdata(15),
      I2 => fir_tdata(16),
      I3 => fir_tdata(7),
      O => dout(7)
    );
\dout[8]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(17),
      I1 => fir_tdata(15),
      I2 => fir_tdata(16),
      I3 => fir_tdata(8),
      O => dout(8)
    );
\dout[9]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D554"
    )
        port map (
      I0 => fir_tdata(17),
      I1 => fir_tdata(15),
      I2 => fir_tdata(16),
      I3 => fir_tdata(9),
      O => dout(9)
    );
\sat_a__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7E"
    )
        port map (
      I0 => fir_tdata(17),
      I1 => fir_tdata(15),
      I2 => fir_tdata(16),
      O => sat_a
    );
\sat_b__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7E"
    )
        port map (
      I0 => fir_tdata(35),
      I1 => fir_tdata(33),
      I2 => fir_tdata(34),
      O => sat_b
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_fir_out_sat_0_2 is
  port (
    fir_tdata : in STD_LOGIC_VECTOR ( 47 downto 0 );
    dout : out STD_LOGIC_VECTOR ( 31 downto 0 );
    sat_a : out STD_LOGIC;
    sat_b : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of system_fir_out_sat_0_2 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of system_fir_out_sat_0_2 : entity is "system_fir_out_sat_0_2,fir_out_sat,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of system_fir_out_sat_0_2 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of system_fir_out_sat_0_2 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of system_fir_out_sat_0_2 : entity is "fir_out_sat,Vivado 2021.2";
end system_fir_out_sat_0_2;

architecture STRUCTURE of system_fir_out_sat_0_2 is
  signal \^dout\ : STD_LOGIC_VECTOR ( 30 downto 0 );
  signal \^fir_tdata\ : STD_LOGIC_VECTOR ( 47 downto 0 );
begin
  \^fir_tdata\(41 downto 24) <= fir_tdata(41 downto 24);
  \^fir_tdata\(17 downto 0) <= fir_tdata(17 downto 0);
  dout(31) <= \^fir_tdata\(41);
  dout(30 downto 16) <= \^dout\(30 downto 16);
  dout(15) <= \^fir_tdata\(17);
  dout(14 downto 0) <= \^dout\(14 downto 0);
inst: entity work.system_fir_out_sat_0_2_fir_out_sat
     port map (
      dout(29 downto 15) => \^dout\(30 downto 16),
      dout(14 downto 0) => \^dout\(14 downto 0),
      fir_tdata(35 downto 18) => \^fir_tdata\(41 downto 24),
      fir_tdata(17 downto 0) => \^fir_tdata\(17 downto 0),
      sat_a => sat_a,
      sat_b => sat_b
    );
end STRUCTURE;
