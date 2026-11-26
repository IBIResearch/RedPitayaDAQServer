// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:33:45 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top waveform_gen_inst_0_mult_gen_0_0 -prefix
//               waveform_gen_inst_0_mult_gen_0_0_ waveform_gen_inst_1_mult_gen_0_0_sim_netlist.v
// Design      : waveform_gen_inst_1_mult_gen_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "waveform_gen_inst_1_mult_gen_0_0,mult_gen_v12_0_17,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "mult_gen_v12_0_17,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module waveform_gen_inst_0_mult_gen_0_0
   (CLK,
    A,
    B,
    P);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF p_intf:b_intf:a_intf, ASSOCIATED_RESET sclr, ASSOCIATED_CLKEN ce, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:data:1.0 a_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME a_intf, LAYERED_METADATA undef" *) input [15:0]A;
  (* x_interface_info = "xilinx.com:signal:data:1.0 b_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef" *) input [15:0]B;
  (* x_interface_info = "xilinx.com:signal:data:1.0 p_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME p_intf, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value data} bitwidth {attribs {resolve_type generated dependency bitwidth format long minimum {} maximum {}} value 16} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} integer {signed {attribs {resolve_type generated dependency signed format bool minimum {} maximum {}} value TRUE}}}} DATA_WIDTH 16}" *) output [15:0]P;

  wire [15:0]A;
  wire [15:0]B;
  wire CLK;
  wire [15:0]P;
  wire [47:0]NLW_U0_PCASC_UNCONNECTED;
  wire [1:0]NLW_U0_ZERO_DETECT_UNCONNECTED;

  (* C_A_TYPE = "1" *) 
  (* C_A_WIDTH = "16" *) 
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
  (* C_OUT_HIGH = "30" *) 
  (* C_OUT_LOW = "15" *) 
  (* C_ROUND_OUTPUT = "0" *) 
  (* C_ROUND_PT = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "zynq" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  waveform_gen_inst_0_mult_gen_0_0_mult_gen_v12_0_17 U0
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
Fie996UuZ2Dev+J3ykuGNoYy0Y7TMZbHQBtdliW5ErAqCeQyEWnOPhqz0+tmuyVbYelgmUaHp3yX
TiwakpF/WQq88CVpEJiU4lgOeYMt0Tb7X2ZsWKROBcvLQ5GpOikiiD+hWAYVqchmuValXyeDx5nQ
cQygn50Nr04D+MGaqVYrtVKkMqnOiImteQI5L0Y6eTWm0BSu9FpCm3PtBT6hrYDY7UxaeenxkZV7
DogDxp/0S2hKo6zkcBnG5DvM+dSbNs+w2E/TzmpgJAaxhwjHjEvH1KAz86mrG6Y/VS+VKSVXWTcp
hoO3ukLgfuFpdy5kc2xLB+Bd31Fl8mf/gUQhww==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
d6YvRvZKNf+0YOvw4ZYTC2WPa42QzlsCVANsCMIbAl1YdSzsrpNR8+eLE6YalrjlfBhH2FLWCk3+
iFKRQuL/6yLAvgVYDcHPTtv+CqUtZNoynDMYPnrrVblCnVCgTcDJ8YmvYy4Hiln71IEBhUvv9XN3
KSng+ptq0stqx9eBTLhiZcewb3WGG2Tj14WyRHvamMnoDCURTs58XZ0qG+6n/v/Qs5RzfSTCJYFK
koF9KR/BzBUhxu5BALPzL7YrPFEVw6cbNxeebzRGVkFCe3SYboacXxYnNDVrIfa44Mf/RoKvVgqx
AHH7DmHnts4HxpYnbSyNH++b3WluhcNcIOg4bg==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 12400)
`pragma protect data_block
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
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
