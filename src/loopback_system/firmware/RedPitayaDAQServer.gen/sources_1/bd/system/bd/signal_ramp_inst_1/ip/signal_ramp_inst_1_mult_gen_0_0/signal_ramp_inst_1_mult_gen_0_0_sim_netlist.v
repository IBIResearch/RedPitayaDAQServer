// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:45:51 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top signal_ramp_inst_1_mult_gen_0_0 -prefix
//               signal_ramp_inst_1_mult_gen_0_0_ signal_ramp_inst_0_mult_gen_0_0_sim_netlist.v
// Design      : signal_ramp_inst_0_mult_gen_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "signal_ramp_inst_0_mult_gen_0_0,mult_gen_v12_0_17,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "mult_gen_v12_0_17,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module signal_ramp_inst_1_mult_gen_0_0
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
  signal_ramp_inst_1_mult_gen_0_0_mult_gen_v12_0_17 U0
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
Ss2HtcsXZDUBsMYzwEX7Ch84Dxg+Wa7CXsWBmQT/TFShXgc6ICFKtZFHXzbJkdaNN/GV8t41vZuS
nyZSRjDEntGaN3GoqYoK4/n6I7ndHiu9cG9lpsorU/fs4WzBpLV0bMwlLAofUVtZbtgw+eqmd1q2
jCGNFWSXZV8jOz9VOhwTObzxHcIJIiYlYhkfIApivuNmK+OI3yz8wQTtXbUPI+ttSq4BODolywGb
Utwalmvcyx5PUex00Qwc/aQHnUlFG2sPT81BPY0+A8ecXP1lWgNtr86fSW1xjzIFJsELJu6rCG3c
etpu6uTZfOfG6XL7jgVVkpNxLEZAltgzxlQHnA==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
0Yosiak+iKszEJDELbhaGnwcufbnvDciTMUSrQOHLidAlkUw4ktFxnLD4/oX3Ho7wc0hYuGwPAYC
GgCLkprzy7VNNwb0FQ+Aox7Ytzdm3q2UeT+ObmGW3gj0zMwkh9huKm7/E6XL0mODaQmxPMMq2zP+
HdBiE7JpJ/b4tnjIME8AS132Z3+p5n99SRzrUD0Ct359F5XqnHkAbmy/uKDFJQms+nFznnKSR59I
jJWNM4OSVebOf3lRLYtksZC0kLtjFBjXc+NQBW8y7/5+Gjywpya/GCkIXrq6AfpEKvdShqN16Qig
5RrqK5Ew85xRB+cLjS5bT8ewVfjy+B5O7efx+Q==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 12208)
`pragma protect data_block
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
OqIiurfdHbMkWw==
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
