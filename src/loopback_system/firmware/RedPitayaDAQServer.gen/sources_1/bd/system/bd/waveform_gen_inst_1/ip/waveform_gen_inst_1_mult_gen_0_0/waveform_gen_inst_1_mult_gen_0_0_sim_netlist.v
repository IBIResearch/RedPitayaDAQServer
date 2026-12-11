// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:33:46 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/bd/waveform_gen_inst_1/ip/waveform_gen_inst_1_mult_gen_0_0/waveform_gen_inst_1_mult_gen_0_0_sim_netlist.v
// Design      : waveform_gen_inst_1_mult_gen_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "waveform_gen_inst_1_mult_gen_0_0,mult_gen_v12_0_17,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "mult_gen_v12_0_17,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module waveform_gen_inst_1_mult_gen_0_0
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
  waveform_gen_inst_1_mult_gen_0_0_mult_gen_v12_0_17 U0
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
NOVpVBBYWR6gxvKWhEA5DncyL1QHYhvHdGbsL3jEyj2tphjx4nI0gsK8BFObGvSZyRkhLmVHyU+q
A/UoI15ao4nkmiAHY78Em9AxO/NMx8eX1/sTpKltCjGTX9xblnQuNIj0+n0fZAK6C4yu0U5M7tj6
wVPRZEYGeYHn2V/m0GoAk8r6DIebUWAzFZVI8TPEDPgAUZVFaWFKixvYPQA4d0e0rkB0ETYWoRna
BvK1B+JDW5n5t4NiA7Ahdv4xXJZIOsa8eC1DXcC1QXlyoxVPe11jBDTiJFoMM66WFdB7SyNfI9Uq
swUw24PN+GRuQ/T6RtoUFzsWvhqStNj9kKcmxw==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
yx1lA3Ql8SbWkQLgNGn6YKFdvQpb4Vw0p2SSXFU6FPCsZI4lXq4m20KYcOuMJRobwc53wmERigG1
cJj1/vI1arHWFXUCjNwNlM4S98E2Thodt5/ObQ6ZAjgnF71NEDJoNlu8NeD/7US6q2rNkfH9P7ka
sR5LPV+//vhkuNaP+wclD968wE3ovflIDaAFEp5yuoplc9j0U5N0/OTrTVL/MCbcM+cBGY2nBDtx
Rzqb29PLBOD2II6TzU9goHKUIOCaJgc8imVU3lRsTsiAGbxJoKvfRckIKXHyMQuQ8IjX5JSCnb7B
tAiDvjwu8ns/uFUK+IQrMp3e/JvrPqMGbjgGog==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 12512)
`pragma protect data_block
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
MeEu/cPKimZiGUViNDHnMmRd+LW8TfyqHIydD/c=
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
