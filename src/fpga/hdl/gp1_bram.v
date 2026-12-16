`timescale 1ns / 1ps
// AXI3 slave for the PS M_AXI_GP1 port that drives port A of three block RAMs directly:
//   0x8000_0000 - 0x8001_FFFF  sequence memory, 128-bit words (8192 x 128)
//   0x8002_0000 - 0x8002_7FFF  AWG 0 memory, 32-bit words (8192 x 32)
//   0x8002_8000 - 0x8002_FFFF  AWG 1 memory, 32-bit words (8192 x 32)
// Each 32-bit lane of a sequence memory word has its own address (lane = addr[3:2]).
// Other addresses answer DECERR (writes dropped, read data 0); FIXED and WRAP bursts
// answer SLVERR. INCR bursts transfer one beat per cycle, narrow bursts included.
//
// The block RAM port A runs on aclk (FCLK_CLK0) with a read latency of one cycle and
// no output register:
//  * read: AR is accepted in the cycle the block RAM is read, RVALID follows one cycle
//    later. The next read of a burst is issued in the cycle the previous beat is
//    accepted.
//  * write: AW and W are accepted together when both are valid, the block RAM is
//    written in that cycle and BVALID follows one cycle later. AW alone is accepted and
//    the beats follow; W is not accepted before its AW.
// Read and write share the block RAM port. On a conflict the read wins, unless the
// write has already lost a conflict since its last beat; then the write wins. Under
// continuous contention read and write beats alternate.
// The port is not used while read data waits for RREADY: the RAM output holds the
// beat until it is accepted.
module gp1_bram #
(
  parameter integer ID_W = 12
)
(
  (* X_INTERFACE_PARAMETER = "ASSOCIATED_BUSIF s_axi, ASSOCIATED_RESET aresetn" *)
  input  wire            aclk,
  input  wire            aresetn,

  (* X_INTERFACE_PARAMETER = "PROTOCOL AXI3, ID_WIDTH 12, ADDR_WIDTH 32, DATA_WIDTH 32" *)
  input  wire [ID_W-1:0] s_axi_awid,
  input  wire [31:0]     s_axi_awaddr,
  input  wire [3:0]      s_axi_awlen,
  input  wire [2:0]      s_axi_awsize,
  input  wire [1:0]      s_axi_awburst,
  input  wire [1:0]      s_axi_awlock,
  input  wire [3:0]      s_axi_awcache,
  input  wire [2:0]      s_axi_awprot,
  input  wire [3:0]      s_axi_awqos,
  input  wire            s_axi_awvalid,
  output wire            s_axi_awready,
  input  wire [ID_W-1:0] s_axi_wid,
  input  wire [31:0]     s_axi_wdata,
  input  wire [3:0]      s_axi_wstrb,
  input  wire            s_axi_wlast,
  input  wire            s_axi_wvalid,
  output wire            s_axi_wready,
  output reg  [ID_W-1:0] s_axi_bid,
  output reg  [1:0]      s_axi_bresp,
  output reg             s_axi_bvalid,
  input  wire            s_axi_bready,
  input  wire [ID_W-1:0] s_axi_arid,
  input  wire [31:0]     s_axi_araddr,
  input  wire [3:0]      s_axi_arlen,
  input  wire [2:0]      s_axi_arsize,
  input  wire [1:0]      s_axi_arburst,
  input  wire [1:0]      s_axi_arlock,
  input  wire [3:0]      s_axi_arcache,
  input  wire [2:0]      s_axi_arprot,
  input  wire [3:0]      s_axi_arqos,
  input  wire            s_axi_arvalid,
  output wire            s_axi_arready,
  output reg  [ID_W-1:0] s_axi_rid,
  output reg  [31:0]     s_axi_rdata,
  output reg  [1:0]      s_axi_rresp,
  output wire            s_axi_rlast,
  output reg             s_axi_rvalid,
  input  wire            s_axi_rready,

  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 seq_bram CLK" *)
  (* X_INTERFACE_PARAMETER = "MASTER_TYPE BRAM_CTRL, MEM_SIZE 131072, MEM_WIDTH 128, MEM_ECC NONE, READ_LATENCY 1" *)
  output wire            seq_clk,
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 seq_bram RST" *)
  output wire            seq_rst,
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 seq_bram EN" *)
  output wire            seq_en,
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 seq_bram WE" *)
  output wire [15:0]     seq_we,
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 seq_bram ADDR" *)
  output wire [31:0]     seq_addr,
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 seq_bram DIN" *)
  output wire [127:0]    seq_din,
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 seq_bram DOUT" *)
  input  wire [127:0]    seq_dout,

  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 awg0_bram CLK" *)
  (* X_INTERFACE_PARAMETER = "MASTER_TYPE BRAM_CTRL, MEM_SIZE 32768, MEM_WIDTH 32, MEM_ECC NONE, READ_LATENCY 1" *)
  output wire            awg0_clk,
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 awg0_bram RST" *)
  output wire            awg0_rst,
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 awg0_bram EN" *)
  output wire            awg0_en,
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 awg0_bram WE" *)
  output wire [3:0]      awg0_we,
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 awg0_bram ADDR" *)
  output wire [31:0]     awg0_addr,
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 awg0_bram DIN" *)
  output wire [31:0]     awg0_din,
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 awg0_bram DOUT" *)
  input  wire [31:0]     awg0_dout,

  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 awg1_bram CLK" *)
  (* X_INTERFACE_PARAMETER = "MASTER_TYPE BRAM_CTRL, MEM_SIZE 32768, MEM_WIDTH 32, MEM_ECC NONE, READ_LATENCY 1" *)
  output wire            awg1_clk,
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 awg1_bram RST" *)
  output wire            awg1_rst,
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 awg1_bram EN" *)
  output wire            awg1_en,
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 awg1_bram WE" *)
  output wire [3:0]      awg1_we,
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 awg1_bram ADDR" *)
  output wire [31:0]     awg1_addr,
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 awg1_bram DIN" *)
  output wire [31:0]     awg1_din,
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 awg1_bram DOUT" *)
  input  wire [31:0]     awg1_dout
);

  localparam [1:0] T_NONE = 2'd0, T_SEQ = 2'd1, T_AWG0 = 2'd2, T_AWG1 = 2'd3;
  localparam [1:0] OKAY = 2'b00, SLVERR = 2'b10, DECERR = 2'b11;

  function [1:0] target(input [31:0] a);
    if (a[31:17] == 15'h4000)       target = T_SEQ;    // 0x8000_0000, 128 KiB
    else if (a[31:15] == 17'h10004) target = T_AWG0;   // 0x8002_0000, 32 KiB
    else if (a[31:15] == 17'h10005) target = T_AWG1;   // 0x8002_8000, 32 KiB
    else                            target = T_NONE;
  endfunction

  function [1:0] resp(input [1:0] tgt, input [1:0] burst);
    if (tgt == T_NONE)       resp = DECERR;
    else if (burst != 2'b01) resp = SLVERR;            // only INCR bursts
    else                     resp = OKAY;
  endfunction

  // Address of the next beat of an INCR burst. A burst does not cross a 4 KiB boundary,
  // so only the low 12 bits count.
  function [16:0] next_addr(input [16:0] a, input [2:0] size);
    case (size[1:0])
      2'd0:    next_addr = {a[16:12], a[11:0] + 12'd1};
      2'd1:    next_addr = {a[16:12], a[11:1] + 11'd1, 1'b0};
      default: next_addr = {a[16:12], a[11:2] + 10'd1, 2'b00};
    endcase
  endfunction

  // ------------------------------------------------------------------ read side
  reg            r_busy;              // a read burst has beats left to deliver
  reg  [3:0]     r_cnt;               // beats after the one in the RAM output / on R
  reg  [16:0]    r_addr;              // address of the next beat to read
  reg  [2:0]     r_size;
  reg  [1:0]     r_tgt;               // target of the burst
  reg  [1:0]     r_lane;              // lane of the beat on R (sequence memory)

  // The RAM output may change only when no beat waits for RREADY.
  wire port_free = ~s_axi_rvalid | s_axi_rready;

  wire        ar_take = s_axi_arvalid & port_free & (~r_busy | (r_cnt == 4'd0));
  wire        r_more  = r_busy & (r_cnt != 4'd0) & port_free;
  wire        rd_req  = ar_take | r_more;
  wire [1:0]  ar_tgt  = target(s_axi_araddr);
  wire [16:0] rd_addr = ar_take ? s_axi_araddr[16:0] : r_addr;
  wire [1:0]  rd_tgt  = ar_take ? ar_tgt : r_tgt;
  wire        rd_ok, rd_go;

  assign rd_ok = ar_take ? (resp(ar_tgt, s_axi_arburst) == OKAY) : (s_axi_rresp == OKAY);
  assign s_axi_arready = ar_take & rd_go;
  assign s_axi_rlast   = (r_cnt == 4'd0);

  // ------------------------------------------------------------------ write side
  reg            w_data;              // AW accepted, W beats pending
  reg  [16:0]    w_addr;              // address of the next beat to write
  reg  [2:0]     w_size;
  reg  [1:0]     w_tgt;

  wire        aw_ok    = ~w_data & (~s_axi_bvalid | s_axi_bready);
  wire        aw_hs    = aw_ok & s_axi_awvalid;
  wire        wr_req   = (w_data | aw_hs) & s_axi_wvalid & port_free;
  wire [1:0]  aw_tgt   = target(s_axi_awaddr);
  wire [1:0]  aw_resp  = resp(aw_tgt, s_axi_awburst);
  wire [16:0] wr_addr  = w_data ? w_addr : s_axi_awaddr[16:0];
  wire [1:0]  wr_tgt   = w_data ? w_tgt : aw_tgt;
  wire        wr_ok, wr_go;

  assign wr_ok = w_data ? (s_axi_bresp == OKAY) : (aw_resp == OKAY);
  assign s_axi_awready = aw_ok;
  assign s_axi_wready  = wr_go;

  // ------------------------------------------------------------------ port arbitration
  reg w_waited;
  assign wr_go = wr_req & (~rd_req | w_waited);
  assign rd_go = rd_req & ~wr_go;

  wire [16:0] p_addr = wr_go ? wr_addr : rd_addr;
  wire [1:0]  p_tgt  = wr_go ? wr_tgt : rd_tgt;
  wire        p_en   = (wr_go & wr_ok) | (rd_go & rd_ok);

  wire [15:0] seq_we_lanes = {12'd0, s_axi_wstrb} << {wr_addr[3:2], 2'b00};

  assign seq_clk   = aclk;
  assign seq_rst   = 1'b0;
  assign seq_en    = p_en & (p_tgt == T_SEQ);
  assign seq_we    = (wr_go & wr_ok) ? seq_we_lanes : 16'd0;
  assign seq_addr  = {15'd0, p_addr[16:4], 4'd0};
  assign seq_din   = {4{s_axi_wdata}};

  assign awg0_clk  = aclk;
  assign awg0_rst  = 1'b0;
  assign awg0_en   = p_en & (p_tgt == T_AWG0);
  assign awg0_we   = (wr_go & wr_ok) ? s_axi_wstrb : 4'd0;
  assign awg0_addr = {17'd0, p_addr[14:2], 2'd0};
  assign awg0_din  = s_axi_wdata;

  assign awg1_clk  = aclk;
  assign awg1_rst  = 1'b0;
  assign awg1_en   = p_en & (p_tgt == T_AWG1);
  assign awg1_we   = awg0_we;
  assign awg1_addr = awg0_addr;
  assign awg1_din  = s_axi_wdata;

  always @*
    if (s_axi_rresp != OKAY)
      s_axi_rdata = 32'd0;
    else
      case (r_tgt)
        T_SEQ:   s_axi_rdata = seq_dout[32*r_lane +: 32];
        T_AWG0:  s_axi_rdata = awg0_dout;
        default: s_axi_rdata = awg1_dout;
      endcase

  always @(posedge aclk)
  begin
    if (~aresetn)
    begin
      r_busy <= 1'b0; s_axi_rvalid <= 1'b0;
      w_data <= 1'b0; s_axi_bvalid <= 1'b0;
      w_waited <= 1'b0;
    end
    else
    begin
      if (wr_go)       w_waited <= 1'b0;
      else if (wr_req) w_waited <= 1'b1;

      // -------- read
      if (rd_go)
      begin
        s_axi_rvalid <= 1'b1;
        r_busy  <= 1'b1;
        r_addr  <= next_addr(rd_addr, ar_take ? s_axi_arsize : r_size);
        r_lane  <= rd_addr[3:2];
        if (ar_take)
        begin
          s_axi_rid <= s_axi_arid;
          r_cnt  <= s_axi_arlen;
          r_size <= s_axi_arsize;
          r_tgt  <= ar_tgt;
          s_axi_rresp <= resp(ar_tgt, s_axi_arburst);
        end
        else
          r_cnt <= r_cnt - 1'b1;
      end
      else if (s_axi_rvalid & s_axi_rready)
      begin
        s_axi_rvalid <= 1'b0;
        if (r_cnt == 4'd0) r_busy <= 1'b0;
      end

      // -------- write
      if (s_axi_bvalid & s_axi_bready)
        s_axi_bvalid <= 1'b0;
      if (aw_hs)
      begin
        s_axi_bid   <= s_axi_awid;
        s_axi_bresp <= aw_resp;
        w_size <= s_axi_awsize;
        w_tgt  <= aw_tgt;
        w_addr <= s_axi_awaddr[16:0];
        w_data <= 1'b1;
      end
      if (wr_go)
      begin
        w_addr <= next_addr(wr_addr, w_data ? w_size : s_axi_awsize);
        if (s_axi_wlast)
        begin
          w_data <= 1'b0;
          s_axi_bvalid <= 1'b1;
        end
        else
          w_data <= 1'b1;
      end
    end
  end

endmodule
