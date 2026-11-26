// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:45:52 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/bd/signal_ramp_inst_0/ip/signal_ramp_inst_0_mult_gen_0_0/signal_ramp_inst_0_mult_gen_0_0_sim_netlist.v
// Design      : signal_ramp_inst_0_mult_gen_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "signal_ramp_inst_0_mult_gen_0_0,mult_gen_v12_0_17,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "mult_gen_v12_0_17,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module signal_ramp_inst_0_mult_gen_0_0
   (CLK,
    A,
    B,
    P);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF p_intf:b_intf:a_intf, ASSOCIATED_RESET sclr, ASSOCIATED_CLKEN ce, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:data:1.0 a_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME a_intf, LAYERED_METADATA undef" *) input [18:0]A;
  (* x_interface_info = "xilinx.com:signal:data:1.0 b_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef" *) input [15:0]B;
  (* x_interface_info = "xilinx.com:signal:data:1.0 p_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME p_intf, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value data} bitwidth {attribs {resolve_type generated dependency bitwidth format long minimum {} maximum {}} value 19} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} integer {signed {attribs {resolve_type generated dependency signed format bool minimum {} maximum {}} value TRUE}}}} DATA_WIDTH 19}" *) output [18:0]P;

  wire [18:0]A;
  wire [15:0]B;
  wire CLK;
  wire [18:0]P;
  wire [47:0]NLW_U0_PCASC_UNCONNECTED;
  wire [1:0]NLW_U0_ZERO_DETECT_UNCONNECTED;

  (* C_A_TYPE = "0" *) 
  (* C_A_WIDTH = "19" *) 
  (* C_B_TYPE = "0" *) 
  (* C_B_VALUE = "10000001" *) 
  (* C_B_WIDTH = "16" *) 
  (* C_CCM_IMP = "0" *) 
  (* C_CE_OVERRIDES_SCLR = "0" *) 
  (* C_HAS_CE = "0" *) 
  (* C_HAS_SCLR = "0" *) 
  (* C_HAS_ZERO_DETECT = "0" *) 
  (* C_LATENCY = "3" *) 
  (* C_MODEL_TYPE = "0" *) 
  (* C_MULT_TYPE = "1" *) 
  (* C_OPTIMIZE_GOAL = "1" *) 
  (* C_OUT_HIGH = "31" *) 
  (* C_OUT_LOW = "13" *) 
  (* C_ROUND_OUTPUT = "0" *) 
  (* C_ROUND_PT = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "zynq" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  signal_ramp_inst_0_mult_gen_0_0_mult_gen_v12_0_17 U0
       (.A(A),
        .B(B),
        .CE(1'b1),
        .CLK(CLK),
        .P(P),
        .PCASC(NLW_U0_PCASC_UNCONNECTED[47:0]),
        .SCLR(1'b0),
        .ZERO_DETECT(NLW_U0_ZERO_DETECT_UNCONNECTED[1:0]));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2021.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
DKwuQ0aO1o4xPWv3S7X2cQqcGZzRcHdILcDz5vFiiL+gKhHJ8EmLqT+obUmKFllosTfWWPfw6o3W
EKYijlr22e4tsyftrP5Ih1htSs5AUS9J+ITMIu7ifuRAa3P6969W8N26ZMayyL4kkcKVGKN2+V1C
EWOo+ySD86Dq4uTey7s=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
aqM4G1eN04rHMaC8dEp3T/UB2ShUS+ZTZwphdITgIxVjSglVesOcBWUX4H0PsKXFPcrMSYKBM00q
St3XVkf4drCO5UvaKpQy7cUv5ibJB8r34nEZhWLbTky0zBrOBFRfq7Uwig59sqovSN1xahMIAENz
wUbvWdnMBJJkCLY1VloiJSJn0jGCKdRX2ygt8/zTJSEcHLIVqJY7ZkONI9AO4k220pXbdMC3CV5p
FZfxKmE7Vz5B7Po3n50llghcIFjWmsWPyKuUN0TII6bE/YWZtaJSc1DDuIwZ7dUkMs3znU5ZWmfX
vfA5KpFoFhQAitqrvx+XocD+ncnK5umzxfaA9Q==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
Ype2ywNiYBXzN1iZQECBgP2i6SrYunJy26pUNb1ybpjvE9rrB8zVifRkVKzsA7TxlKrkdIbz5gf5
UoZnyozLVF40I3gSh7+ELuZZdRvRsRbEKm7E+BYUxgfCNX+6eGBskiPW7T+/a9P4HaYmvFvNrxKE
JkkXUp2ZEtgqnToxSoA=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
OfiaJt80KOLyjWTQXazqAPYmtf9Lhrm9yq6orR9DcIoVyic4vuIqanWgU9z9axkww4ZXeOe/rGx4
MWfhvnU/S1x0bMtHhdBEL9f0saR0/Bo9XvXu6PVfHA0qzsjOZpLSyICwVtwAMC/kDTYxHC4JXWc+
9U51kkq5kLykUj1RHUQD9C0cWNvboTZVdFT8YRi8BainccoghSTgmsQwiEfjRyCGxVxiOCJBP66J
op5bdGwwxCLVo0SSHbxtIJ+texL7T3V/AuNqWFX11SpSaKgPTuhIKuCdt7fcD558s8Kvhv2XaqWK
HXEIk0gB/0biGjMdmu77OvtqpVuoaUBA3RECtg==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
GAZu0sZ3H6bB1x7QA9PnZrXP5ytYTLR6AyMXzjtnNPeIuZwuMSXsJKfa8boTcLWX4PTOiRousiX+
MkSA8SyC1LklSsGtdw2dT5nkWhNTLUC2hkda3nTdLKeUdQB0uFZet1YP34ETkJvEu84qk+8ZhCf1
OFoZJE9wC6mXj9i7bWVYaDoC7dZ1vGWaA3ispjcy8cRn6rHqnemOrr3XqjhqqXSocecO6G6cPeDn
c2X7HbK5mxvNquvWm7h1rtbXLCiouuXY1dpBRkpBfwxtEbuyZCebDK1v68VlKa2IHjFrxfXUdy/m
bh2vF1gXJdYYz+bzFYNivhlihyhlNknv6gNL1Q==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2021_01", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
TBjqZD8oi2AcKjw6iu/gXbnfB0Dbb/mLSKiruFcTjny2EE6BVUMqqkqLon3+m1WDjCEYJG8TkTBT
0uhAWnMkiynyLKt/cYDgdpRDD1iTT1Kyo1afxYrb+0xopdGNdTjZbY2WLwxQ2f1rJgdm10w4F7mf
bsKl7LuczR5UT54nAJVsXLqgc6Gg5LTU5XIsF2X63nSpNnfGv9vwxJcr/ZOO8erM05SY5xKqDI6k
Nifa3mIOziue42T9ydV5f5FzZDuoIxwC5u6XCQG5phskysXna0YHtCvTrNGaGCIRrBbXt3Zw6jYi
o3TgMMbFQzglMlfA+i+o8L3vYteDQhvvVpDjDQ==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
PFhF3YUeMn8Z6JD0iZT2JSKLHEQ6pneGVVZDtBqANmoc80MpV5jfAs1PcO6Es+Uzo4SvwX4DuQMp
55yYLsgETICw9nBFknffC++KC5xUSO4srJpckAilF0doP4Yt+sUvqaUGGoM3X2//b5PK7kEW3sF0
CX3G98OGHzG1TINaGqHo+QoYKxdGBOelZKxsa5Vmc2Wdui7ywLa1ESp5CAh9zU6OLG5qS+9FoivM
t1wjLZgLoblCeUjFR9Zo9AsAsZf4pnPMVWhuAHVfwABicVJ/zeE8Sr/vG3iLEinLmePaZ4cRc+7c
JXbxLkJNfwTCk2q1HHnv43ImGo41GtSC8gbtRg==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
F3MJyXRNsShA4O1pkfdP1+3LFymNSmMgUmD41fPmFw2FTmlNplDfy76rxe+V9euf+V0Rf204q94P
zSvQuREQI5J98HA7i0d9BFOsktiReC+6iuu6GGLpV3ibUAbcJLevD3GqNPlgMkzZbz5xehOcht6X
G26h1C+cqZ7dgydCx57tUlE+KgvHDC4+7arPkyn2/+G/t025wy4ilGgD3NcSJjnxpX6xxtW4VGxl
g+kX08/gPxUbUsZhFZ7xYz588YBwQPPNDuDwwQapBHqs8C11vFOSIJ8NovvyeceFe6ZGb5herR5/
hh5KlaW/r+XYjkzP9Rv8uNgxFp9gw5KweP/DUn4bXmZM3TzsIZpbiWcmi2GjtGD5Ufm+cpu+3t5J
kgI8ioWPUCy3GM7vVNDmqcEQifR+ujkl+pDQyQwMI0/sPx86ayNthszNF/UmL3pnuUKu0q+FiuHe
Gcp5kq2qC0nPy2PHexipzJ/sAUZT77515/TrSq8vJjPbpV8EvqAyE/tl

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
GZhGCeBM6/VimBKe4YMng3rXDM/FrhYvQy96160w9zP+pTr46M3ISuLle+Zvqx1gB3Knhrgr4MsG
NP0nMs5NJxBYYEksBLNU8Wt+DIdyy32F3aN8+Dm/zppNw/UPGR7sNhcxTBEhDMOzdxLEXpVdjLe7
pQeo1ZEPTqfkqVNkzs9I2LcLxcJV0n9cBDj7dH8/Ny2q/99ExQn0lcTMRmXh4omAnaDRWL6nLoWw
ukL4BGdSYFRfqvyxm+GpqMefW39OJyAftww3pV2qR9kZk5r7p1uWWdO4dl4Cli3AjEJAfuEcySQ/
w+o+bXfXx2DKhPZ3pYjPmLeTXOdw6Kz23NzY5A==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
TlFV0ukSWcvcdPepR1v7GpBEl+VytjbVOQzoPkYJ5SQwRQSk1Jv4DoTWOn5A15cojB+AXd4m3b7R
JgPk3spbXAGsuiq7sMe043yJ+8pqp9LwDzMLWq/jPjJSQgInPQjh5LStmdUxxN03MXQiqp432qGd
vNilOs8l8u6Sb0IGaDME/3q0VB/jMzd1QXgxa1hl2j/M4w56x8dOLoH5YJjx0g0a2R7wJiW1Ugce
0pG+p/BcODu46vd7hdk6Hflscj2AtmEiH/oWBGItDC12rtoJih9aKcqkNtYM9/uXO5vI4OG9oYNL
QElc4hwCEqegyAvkoX1wgd528/BEllJGfNmUgA==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
cmOEL3PiDzITDvkf/cauDVICSg3tDCc97Z5lhTPYI1zmPuiOk3EWf3+lCvGTxT5S4l5cQPjokVUV
+uEGOoYaplh2vSvqebobDu8MaNbXKh0KqFiJrLwJmKF3AB0B1RO99BkZmbaatsSU2cXdmr6U8O9D
6XYymYUM5vnqTJeRzsmL2eAPCtUgT1l+F5SDxPa4odNoec0dLyV6HCy3QUXuECiMnxxQE7TmAze8
i47MuwGIDkDFdPU58/wF2Igop+6jureZYZBPaalluqhB9WFo9EGZsfH6s+I4dreyLKFm0xu58ZfD
58s8mzo8jchrdSrU80Kp2EvtUfCCrld5nhqRSg==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 12336)
`pragma protect data_block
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
pN4Zu74yJCq4/4Bk2TOXMsHAg6leMiSy
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
