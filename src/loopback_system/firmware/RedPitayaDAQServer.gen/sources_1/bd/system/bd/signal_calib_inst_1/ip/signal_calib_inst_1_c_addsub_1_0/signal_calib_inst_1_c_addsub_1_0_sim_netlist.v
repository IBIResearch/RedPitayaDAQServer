// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:42:08 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top signal_calib_inst_1_c_addsub_1_0 -prefix
//               signal_calib_inst_1_c_addsub_1_0_ signal_calib_inst_0_c_addsub_1_0_sim_netlist.v
// Design      : signal_calib_inst_0_c_addsub_1_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "signal_calib_inst_0_c_addsub_1_0,c_addsub_v12_0_14,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_addsub_v12_0_14,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module signal_calib_inst_1_c_addsub_1_0
   (A,
    B,
    CLK,
    S);
  (* x_interface_info = "xilinx.com:signal:data:1.0 a_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME a_intf, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value data} bitwidth {attribs {resolve_type generated dependency bitwidth format long minimum {} maximum {}} value 19} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} integer {signed {attribs {resolve_type generated dependency signed format bool minimum {} maximum {}} value TRUE}}}} DATA_WIDTH 19}" *) input [18:0]A;
  (* x_interface_info = "xilinx.com:signal:data:1.0 b_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef" *) input [15:0]B;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF s_intf:c_out_intf:sinit_intf:sset_intf:bypass_intf:c_in_intf:add_intf:b_intf:a_intf, ASSOCIATED_RESET SCLR, ASSOCIATED_CLKEN CE, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:data:1.0 s_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME s_intf, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value data} bitwidth {attribs {resolve_type generated dependency bitwidth format long minimum {} maximum {}} value 19} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} integer {signed {attribs {resolve_type generated dependency signed format bool minimum {} maximum {}} value TRUE}}}} DATA_WIDTH 19}" *) output [18:0]S;

  wire [18:0]A;
  wire [15:0]B;
  wire CLK;
  wire [18:0]S;
  wire NLW_U0_C_OUT_UNCONNECTED;

  (* C_ADD_MODE = "0" *) 
  (* C_AINIT_VAL = "0" *) 
  (* C_A_TYPE = "0" *) 
  (* C_A_WIDTH = "19" *) 
  (* C_BORROW_LOW = "1" *) 
  (* C_BYPASS_LOW = "0" *) 
  (* C_B_CONSTANT = "0" *) 
  (* C_B_TYPE = "0" *) 
  (* C_B_VALUE = "0000000000000000" *) 
  (* C_B_WIDTH = "16" *) 
  (* C_CE_OVERRIDES_BYPASS = "1" *) 
  (* C_CE_OVERRIDES_SCLR = "0" *) 
  (* C_HAS_BYPASS = "0" *) 
  (* C_HAS_CE = "0" *) 
  (* C_HAS_C_IN = "0" *) 
  (* C_HAS_C_OUT = "0" *) 
  (* C_HAS_SCLR = "0" *) 
  (* C_HAS_SINIT = "0" *) 
  (* C_HAS_SSET = "0" *) 
  (* C_IMPLEMENTATION = "1" *) 
  (* C_LATENCY = "1" *) 
  (* C_OUT_WIDTH = "19" *) 
  (* C_SCLR_OVERRIDES_SSET = "1" *) 
  (* C_SINIT_VAL = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "zynq" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  signal_calib_inst_1_c_addsub_1_0_c_addsub_v12_0_14 U0
       (.A(A),
        .ADD(1'b1),
        .B(B),
        .BYPASS(1'b0),
        .CE(1'b1),
        .CLK(CLK),
        .C_IN(1'b0),
        .C_OUT(NLW_U0_C_OUT_UNCONNECTED),
        .S(S),
        .SCLR(1'b0),
        .SINIT(1'b0),
        .SSET(1'b0));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2021.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
iNiDb0ekPhRUbs/MzEotkv91aS3Hn7NpPOvNwhBA71ib54e/iuFgxDWsHQhG//uPFNOQcsw48NJ/
Jex9v3jJpOAvrsbpE1xtyr06RPHTtBrhLn5oy/JPLRnDikCjDL7pl2nz8/4NFppZ4IOdMQSsgZ6s
7cLy3ssFtw8YHgZpBBI=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
xMdWfJ9yC+dW7Z4tqvPOuJC1+I94TxwMeGVXcRxTpVQudL778iGxfViPG7+xFYupI1L28MxOHog5
8UcMSrFy49thnK0phUnIHj0aC6gyX5BTyX9O2yqRn+Tb0ViZwaw8RNb32PlwlnlwQ/6N6ZU9Y9aG
YFAdhmgN+2Xk4zUSzRuS4Fkh8aeMb+9XdKOXvagJC/n45GdxH8sqkEUbk/QiV8gGerqj5/G5/GwS
QvuOB3Sq1YSyUp1D7w4IQ4bJiFJESFOi5U2UE7u1h+1gzpJDnRrR1s84sELZRdUDynvMahqLleXZ
IWFY2+0qfSJmtHyzvV5D7u27zKevnVVSjKft+g==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
BXcxoAPS0tOe7iNiaiBkfnEQ6RK9h9ZdYl0ZQZ9gD+ivSxvHRqUQaNUJXADK+j/yHS3kFc9O9bHv
9apdYXON7IMZ9RLTfkh4tIbx4BGrm/PD1bNIEZES7Ggj/xNmgG+KoydQMFTsML7SQ21p7edBUfV2
az9eYYO2SbJM4Vnex/4=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
PWOAiRdoP7UJP31mBYgem1wyfxKBGPCYYuy7qK1OPyroUHrsrRm0rZWFQbakJzsfCiqiBbes1Pdp
FoS53FX/0oO/nGzrbleR9IKNRGwjSKaUMfAwPhBe3I31YsUwdVUMEm0draA/0Bu0frhCP/0jFhKQ
HicTG99WiRHsLh+F6Xz6QXtxjRhNhWEmp7tK+Z+a7g+N8LWRI2JpIQ272d9VQ61BaLlYfCqHUkHw
ThTl6gfzihr1Ngg2QM5mtIXn8OB6+fq3s9W2CR6TBAvGrx17Z8ej+u3fxiXxC+hBvQjWJ6ri0Top
bA0fhxTpucHxWUd+X+DhmNLTh/f+O3HV2Qpcsw==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
botoKE8YfJkzZ/fegvRBoauY+UFblsqeTMPajI8WL2DBCRzCZJ9Qk/AYzzg+PUnrWUsoMrTJBGyn
gi8WNpzpMX8vvcpKlw8goBzVjdTNmI1s9S0E+VsI1yVv6BIJNCpUF+5EMLdX8/DiJlnuRanoMrvC
KGgBmcKqG7oRhK8xe5pzt7tMew5ocXeCa73sQSLmXuEgUF3UVgaIEpZcsxwiXmE2Av9Y6V+8CSvq
+Kfe/xfivs0EagmHnRhzTM0RvsI3OWHwM7UoosrQd3SFdhg0MFJga+3RHNAK/K7GDL4b3RHD5bQj
9a1gFdowA72kPKeFSBiYlgX6Vk9Uwm2F+V/kSg==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2021_01", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
lihXgVbpHCLec3zc0ec/06bvVG8syHdsLieKcT9rurQvsbFuEgs53hupuKiQVpUO75Rlflsu9Uv7
M1kUEvj0hLqSwp51FfBdIFyDn69Y/AR9B3nk5K135817Ii5ef0MMxeTSV36GglTaxPcxRJbXKlei
Nh0/cGeo0C8fqlrdb7l2aLKeeo9GaYgnzabE/VAGK3Kvr/UJbmK2eRfLlPygyEE2Hz4VYkVXisIZ
MLfZuqs0KBE7OdqwtqhW0cv/zMjRCl+Ton6KCq1NDbf5iAJGaVns2C8FlvsDnvW98hupBmOnntWx
+cSxLW5CnVkSSDuLYwSmB/VDFDZoKbAAPHcKWg==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
bslnbMuzuE/h0dU1KUmyBtZ9YobdFoUvmIJOrSIMm1QHKHywokHfs/tstG3kbnleE5Ro3QbFvkee
MAslPB9/9GMe/K/9oy/NUwk7CdOKMDnWe6bjAzHdnN6rqGH8LyHfwibusv1+Ggl/dI+eT7fXvxNf
GalIV+qeXkw58Q8O8q/FoJMuwbuwcSGXWGWU+qSZ44Vj4aHHqMw6AvrJ3nWXG1Aa99MNUc7H9KAC
fL/xXWAYYUs0Aqqfj7hdBSkcTp8RLAb0NH2e/+ve6WJ5Y8lWNAyNlqNz/PW/FvxJwZvYCN5ALqAn
XPV0+dZ+1F6SjA2qB8uYqVSHe2sF4AgOSUb0Yg==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
KUnwEk0xEpdk2Q3CoTxn9CRe6h/F7eWo/AjrPR0pRlPkFpPN084BeB9Y0fdrjgkq+3HXC4zvjgDR
HGtLYulQ/DDCcVou7MBx+WsobjDsPw4aytnHFJhdPl1/gu90mG3irpFwUndHqHd5KOIno4hRyyVj
ntNaLqfhtx97ZFT7dzeS4sr9hR5umMXx8eagFMAL0SKuooqN5ma5Kn5yRTlFXeVZaOVeeodaDaTe
u+OLoCcbLeOyuraazX0w05ROt1RWuQhiAHJr5D+PdtFH6PTheFQIQp72F4YJVS/Xw+0kGSBAkqw0
FleW7Pxa+YHT/FS6kuvwJ5uAhLIHGM1453HF6YOB/1TCDOa2ntNezXMJIFtsfvAAHyaSJ2XMNrD3
feFFBLqTImohKBoaNkp7O7foRfLi5R/oAlMMzRg83P/99YLyjfIm3xkD3eia2CAK/2qk4ZtC2JQ3
4aJcd5YcoSYGjVfXix9p+pfKHaa/jbY+Vh5Z3dVT8Romtkzvu5jg+UbJ

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
P0U2cnGBY9QMyeqr0dOgxj1qNLQ9oatsneQM/zp8ImZGMa9l89mK7lP6/iTxsbrSbC19vRKLXHpw
FTJYNfqvgRZhS7DxQb5OwgYRsbNrhsqUkrU6fD4YcLCVJvUsq4FGf2GMp0SBEmXMlu0H57IA3Ycx
grGxw4dQSY2pM7fKezkaKsACbitFQrg/Q6XzNrg49L/dKrBnQzoDIcgA4wyQrdpLLWdScsi34/UM
96uXBX5B4OAKjIMOlIKwRQov3zD06mx28NQD4VizPa1T5UyqFMRb5eW6zlTHzEI6+x7KVH1IEyUn
4tcbk3Sz3i/RmX3lguEbJEV6kLotF8iEhuyTHw==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
d9xlr5thwOrK5Npow3+Ub40yBnUUijdsBADeiIexNcQp/KFGssTXloyCr5nGgf76kLwUVu1vzgY9
yptISPNsAM13gwhm+ASApQ8iOTPQqbl1DwukaflMn1YphN0Kr5DnEXE0uec/+yzTUgrsslF0Z6rY
UnmBnjE4FqRVnISfsfr/4/dYXwwqjtsvdBB8Ol5WO+NA4zaZlElp4rRuEqKte8Be/l7SxVon9u2n
K4uk0OLrBePcnhpenL/f4z4x/NsHEbDLtGeIz3yen8WIIYFyKK2JsIp4f771AZw4NGhwH7WKqbOI
hAdV13VRs99L+W4a94zl5VIDcf/bmot/lN9DhQ==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
GPzrgEeiOGJem/TR6HgPc/4wrxhERIYugXx5Eyp0afquZsAujzmlG9TnDtXYc7KYCxd125chgE6Q
BS6sJPgShY7MXQUdqlOiWNi+CzfhE2s0hsjcBsb4SnSGuZboY1UfjyjfKv14BCYUePSg7TIWc4tl
H1bZgPueW04365cgSGGL8GHUKOt3mHEMMe3Q6kNHNlLc8lcrsCNqd1VVAxZNos6l4U1h6xUTDR2n
B7LeV/QbykLFoofcJvLyuC+hwx4wT0g7wURFm03AOdoai6lltDDozdV93FMzfDsZQS/X/agvedCg
0/KtS42ezF+Brhr+SCHwsWLDaty4F1tjzYMQng==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 15040)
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
