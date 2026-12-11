// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:33:45 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top waveform_gen_inst_2_mult_gen_0_0 -prefix
//               waveform_gen_inst_2_mult_gen_0_0_ waveform_gen_inst_1_mult_gen_0_0_sim_netlist.v
// Design      : waveform_gen_inst_1_mult_gen_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "waveform_gen_inst_1_mult_gen_0_0,mult_gen_v12_0_17,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "mult_gen_v12_0_17,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module waveform_gen_inst_2_mult_gen_0_0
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
  waveform_gen_inst_2_mult_gen_0_0_mult_gen_v12_0_17 U0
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
