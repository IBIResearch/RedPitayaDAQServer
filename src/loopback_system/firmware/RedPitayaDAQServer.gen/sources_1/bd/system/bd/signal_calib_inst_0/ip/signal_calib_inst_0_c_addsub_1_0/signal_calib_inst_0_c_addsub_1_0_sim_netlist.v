// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.2 (win64) Build 3367213 Tue Oct 19 02:48:09 MDT 2021
// Date        : Sat Nov  7 12:42:09 2026
// Host        : Milu running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Vivado/xc7z020/stage1/firmware/RedPitayaDAQServer.gen/sources_1/bd/system/bd/signal_calib_inst_0/ip/signal_calib_inst_0_c_addsub_1_0/signal_calib_inst_0_c_addsub_1_0_sim_netlist.v
// Design      : signal_calib_inst_0_c_addsub_1_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "signal_calib_inst_0_c_addsub_1_0,c_addsub_v12_0_14,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_addsub_v12_0_14,Vivado 2021.2" *) 
(* NotValidForBitStream *)
module signal_calib_inst_0_c_addsub_1_0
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
  signal_calib_inst_0_c_addsub_1_0_c_addsub_v12_0_14 U0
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
DYGA1t4ZZxnB7PJkWYM2m5fxV7GcnuIv6LcK8ek3s7w2K2HDoORz2f8yc1TgSHPWi2SrCVK0wHQw
NPCahRuBWaSkO9NaDrV6nlfRf1Gl10/1E57OTIVdhH7w9TACuSDYalQ0E1UhYLh+ieRml5FhIlEt
Ssuh5zMdQxwJeVoy4Emjz3cShwUR55+jC0dcuUFAY29fKbuau9jSFbF9bIjrWR+cDIyBhER7FJRz
T8lt6oErORXDumOz8k4fTbnJrenZlUKUAtC3CKz+N7yEPLPzeKW4i85tEF7GJ033+KovMk1xn411
hoyY09IUfGVDZCR5WbrVu+HzFE/pvz/tsGO0QA==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
RHygArrpK8LdWX39/tpPuRWh3dBGRyDciJ8dOp11gYjWpdLiVJ2zw3W4pCunGkBOzNlCIy0gzv1H
rU37fyAwAn1Ux+OEv/O97mWUZkFvwXo/+kwscJOXm5SxoVLla7wBZr3ZOU8TEen1S4S5S+IJyC/J
Tru0+QvsolVDCraCUXrT9z0Q8+Vy5SmS37NqU+pyKx+JK86aNzAS0jFNq//nNbOTfAzN7wptMheh
SUPHZJox++RSGj/Jev5j6hbfBPWznH108OXT3mg9DVoHlE1iuanjddDOrYwKeS3FiYCzeUYTM0h9
e5/V67BMJaG1Cji0d8S9nH5GB/c1BJZlqcs0iw==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 15376)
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
