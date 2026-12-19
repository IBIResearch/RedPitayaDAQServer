`timescale 1ns / 1ps
// AXI3 guard between a Zynq PS GP master port (FCLK domain) and the PL interconnect.
//
// The PS GP ports have no bus timeout: if the PL clock behind the interconnect stops
// (e.g. slave without SATA clock), the next register access never completes and the
// CPU hangs. This guard runs on FCLK_CLK0, which is always present, and
//  * forwards transactions only while link_ok is high (PL clock locked and running,
//    downstream out of reset),
//  * answers every other transaction itself (OKAY, read data = POISON) so the CPU
//    never stalls and no external abort is raised,
//  * completes a forwarded transaction locally when the downstream side is reset
//    (ds_aresetn low) before it finished,
//  * aborts a forwarded transaction that makes no progress for 2^TIMEOUT_W cycles,
//    completes it locally and then stays "dead" (answers locally) until the
//    downstream side has been reset (ds_aresetn low),
//  * optionally (HAS_REGS) provides a local 4 KiB register window at REG_BASE that is
//    always accessible, used for the clock supervisor's status and control.
// Only one read and one write are in flight at a time; the PS simply sees a slower bus.
module axi_gp_guard #
(
  parameter integer ID_W      = 12,
  parameter integer TIMEOUT_W = 12,            // 4096 cycles @ 50 MHz = 82 us without progress
  parameter [31:0]  POISON    = 32'hDEADC10C,
  parameter integer HAS_REGS  = 0,
  parameter [31:0]  REG_BASE  = 32'h4000A000,
  parameter [31:0]  BUILD_ID  = 32'h00000000
)
(
  (* X_INTERFACE_PARAMETER = "ASSOCIATED_BUSIF s_axi:m_axi, ASSOCIATED_RESET aresetn" *)
  input  wire            aclk,
  input  wire            aresetn,
  input  wire            link_ok,
  input  wire            ds_aresetn,
  output reg             dead,
  output wire            timeout_evt,
  output wire            blocked_evt,
  // local registers (HAS_REGS only)
  input  wire [31:0]     reg_status,
  input  wire [31:0]     reg_counters,
  output reg  [31:0]     reg_ctrl,
  output reg             reg_clr,

  // slave side (from PS M_AXI_GPx)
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
  output wire [ID_W-1:0] s_axi_bid,
  output wire [1:0]      s_axi_bresp,
  output wire            s_axi_bvalid,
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
  output wire [ID_W-1:0] s_axi_rid,
  output wire [31:0]     s_axi_rdata,
  output wire [1:0]      s_axi_rresp,
  output wire            s_axi_rlast,
  output wire            s_axi_rvalid,
  input  wire            s_axi_rready,

  // master side (to the interconnect, still FCLK domain)
  // No ID signals: the guard serializes transactions and returns the IDs itself.
  (* X_INTERFACE_PARAMETER = "PROTOCOL AXI3, ID_WIDTH 0, ADDR_WIDTH 32, DATA_WIDTH 32" *)
  output wire [31:0]     m_axi_awaddr,
  output wire [3:0]      m_axi_awlen,
  output wire [2:0]      m_axi_awsize,
  output wire [1:0]      m_axi_awburst,
  output wire [1:0]      m_axi_awlock,
  output wire [3:0]      m_axi_awcache,
  output wire [2:0]      m_axi_awprot,
  output wire [3:0]      m_axi_awqos,
  output wire            m_axi_awvalid,
  input  wire            m_axi_awready,
  output wire [31:0]     m_axi_wdata,
  output wire [3:0]      m_axi_wstrb,
  output wire            m_axi_wlast,
  output wire            m_axi_wvalid,
  input  wire            m_axi_wready,
  input  wire [1:0]      m_axi_bresp,
  input  wire            m_axi_bvalid,
  output wire            m_axi_bready,
  output wire [31:0]     m_axi_araddr,
  output wire [3:0]      m_axi_arlen,
  output wire [2:0]      m_axi_arsize,
  output wire [1:0]      m_axi_arburst,
  output wire [1:0]      m_axi_arlock,
  output wire [3:0]      m_axi_arcache,
  output wire [2:0]      m_axi_arprot,
  output wire [3:0]      m_axi_arqos,
  output wire            m_axi_arvalid,
  input  wire            m_axi_arready,
  input  wire [31:0]     m_axi_rdata,
  input  wire [1:0]      m_axi_rresp,
  input  wire            m_axi_rlast,
  input  wire            m_axi_rvalid,
  output wire            m_axi_rready
);

  // aresetn only blocks forwarding: the guard itself is never held in reset (state comes
  // from the configuration init values), so it answers the CPU even while FCLK_RESET0_N
  // is asserted.
  wire pass_ok = aresetn & link_ok & ds_aresetn & ~dead;
  initial begin
    dead = 1'b0;
    reg_ctrl = 32'h00000002;            // bit1: automatic MMCM relock enabled
    reg_clr = 1'b0;
  end

  function is_reg_addr(input [31:0] a);
    is_reg_addr = (HAS_REGS != 0) && (a[31:12] == REG_BASE[31:12]);
  endfunction

  // ------------------------------------------------------------------ write path
  localparam [2:0] W_IDLE = 3'd0, W_AW = 3'd1, W_DATA = 3'd2, W_RESP = 3'd3,
                   W_LDATA = 3'd4, W_LRESP = 3'd5;
  reg [2:0]      wst = 3'd0;
  reg [ID_W-1:0] aw_id;
  reg [31:0]     aw_addr;
  reg [3:0]      aw_len;
  reg [2:0]      aw_size;
  reg [1:0]      aw_burst, aw_lock;
  reg [3:0]      aw_cache, aw_qos;
  reg [2:0]      aw_prot;
  reg            aw_reg, w_first;
  reg [TIMEOUT_W-1:0] wtmr = 0;

  wire w_hs_aw = (wst == W_AW)   & m_axi_awready;
  wire w_hs_w  = (wst == W_DATA) & s_axi_wvalid & m_axi_wready;
  wire w_hs_b  = (wst == W_RESP) & m_axi_bvalid & s_axi_bready;
  wire w_pass  = (wst == W_AW) | (wst == W_DATA) | (wst == W_RESP);
  wire w_tmo   = w_pass & (&wtmr) & ~(w_hs_aw | w_hs_w | w_hs_b);
  wire w_abort = w_pass & ~ds_aresetn & ~(w_hs_aw | w_hs_w | w_hs_b);
  wire w_end   = w_tmo | w_abort;

  assign s_axi_awready = (wst == W_IDLE);
  assign m_axi_awvalid = (wst == W_AW);
  assign m_axi_awaddr  = aw_addr;
  assign m_axi_awlen   = aw_len;
  assign m_axi_awsize  = aw_size;
  assign m_axi_awburst = aw_burst;
  assign m_axi_awlock  = aw_lock;
  assign m_axi_awcache = aw_cache;
  assign m_axi_awprot  = aw_prot;
  assign m_axi_awqos   = aw_qos;

  assign m_axi_wdata   = s_axi_wdata;
  assign m_axi_wstrb   = s_axi_wstrb;
  assign m_axi_wlast   = s_axi_wlast;
  assign m_axi_wvalid  = (wst == W_DATA) & s_axi_wvalid;
  assign s_axi_wready  = ((wst == W_DATA) & m_axi_wready) | (wst == W_LDATA);

  assign s_axi_bvalid  = ((wst == W_RESP) & m_axi_bvalid) | (wst == W_LRESP);
  assign s_axi_bresp   = (wst == W_RESP) ? m_axi_bresp : 2'b00;
  assign s_axi_bid     = aw_id;
  assign m_axi_bready  = (wst == W_RESP) ? s_axi_bready : 1'b1;   // swallow stale responses

  // ------------------------------------------------------------------ read path
  localparam [1:0] R_IDLE = 2'd0, R_AR = 2'd1, R_DATA = 2'd2, R_LDATA = 2'd3;
  reg [1:0]      rst_q = 2'd0;
  reg [ID_W-1:0] ar_id;
  reg [31:0]     ar_addr;
  reg [3:0]      ar_len, r_left;
  reg [2:0]      ar_size;
  reg [1:0]      ar_burst, ar_lock;
  reg [3:0]      ar_cache, ar_qos;
  reg [2:0]      ar_prot;
  reg            ar_reg;
  reg [TIMEOUT_W-1:0] rtmr = 0;

  wire r_hs_ar = (rst_q == R_AR)   & m_axi_arready;
  wire r_hs_r  = (rst_q == R_DATA) & m_axi_rvalid & s_axi_rready;
  wire r_pass  = (rst_q == R_AR) | (rst_q == R_DATA);
  wire r_tmo   = r_pass & (&rtmr) & ~(r_hs_ar | r_hs_r);
  wire r_abort = r_pass & ~ds_aresetn & ~(r_hs_ar | r_hs_r);
  wire r_end   = r_tmo | r_abort;

  reg [31:0] reg_rdata;
  always @*
    case (ar_addr[3:2])
      2'd0: reg_rdata = reg_status;
      2'd1: reg_rdata = reg_counters;
      2'd2: reg_rdata = reg_ctrl;
      default: reg_rdata = BUILD_ID;
    endcase

  assign s_axi_arready = (rst_q == R_IDLE);
  assign m_axi_arvalid = (rst_q == R_AR);
  assign m_axi_araddr  = ar_addr;
  assign m_axi_arlen   = ar_len;
  assign m_axi_arsize  = ar_size;
  assign m_axi_arburst = ar_burst;
  assign m_axi_arlock  = ar_lock;
  assign m_axi_arcache = ar_cache;
  assign m_axi_arprot  = ar_prot;
  assign m_axi_arqos   = ar_qos;

  assign s_axi_rvalid  = ((rst_q == R_DATA) & m_axi_rvalid) | (rst_q == R_LDATA);
  assign s_axi_rid     = ar_id;
  assign s_axi_rdata   = (rst_q == R_DATA) ? m_axi_rdata : (ar_reg ? reg_rdata : POISON);
  assign s_axi_rresp   = (rst_q == R_DATA) ? m_axi_rresp : 2'b00;
  assign s_axi_rlast   = (rst_q == R_DATA) ? m_axi_rlast : (r_left == 4'd0);
  assign m_axi_rready  = (rst_q == R_DATA) ? s_axi_rready : 1'b1;  // swallow stale data

  reg blocked_w = 1'b0, blocked_r = 1'b0;
  assign timeout_evt = w_tmo | r_tmo;
  assign blocked_evt = blocked_w | blocked_r;

  always @(posedge aclk)
  begin
    blocked_w <= w_abort;
    blocked_r <= r_abort;
    reg_clr   <= 1'b0;
    begin
      // -------- dead state: leave it only after the downstream side was reset
      if (~ds_aresetn)
        dead <= 1'b0;
      else if (w_tmo | r_tmo)
        dead <= 1'b1;

      // -------- write FSM
      if (w_pass & ~(w_hs_aw | w_hs_w | w_hs_b))
        wtmr <= wtmr + 1'b1;
      else
        wtmr <= 0;

      case (wst)
        W_IDLE:
          if (s_axi_awvalid)
          begin
            aw_id <= s_axi_awid;   aw_addr <= s_axi_awaddr;   aw_len <= s_axi_awlen;
            aw_size <= s_axi_awsize; aw_burst <= s_axi_awburst; aw_lock <= s_axi_awlock;
            aw_cache <= s_axi_awcache; aw_prot <= s_axi_awprot; aw_qos <= s_axi_awqos;
            aw_reg  <= is_reg_addr(s_axi_awaddr);
            w_first <= 1'b1;
            if (is_reg_addr(s_axi_awaddr))
              wst <= W_LDATA;
            else if (pass_ok)
              wst <= W_AW;
            else
            begin
              wst <= W_LDATA;
              blocked_w <= 1'b1;
            end
          end
        W_AW:
          if (w_end)              wst <= W_LDATA;
          else if (m_axi_awready) wst <= W_DATA;
        W_DATA:
          if (w_end)                      wst <= W_LDATA;
          else if (w_hs_w & s_axi_wlast)  wst <= W_RESP;
        W_RESP:
          if (w_end)       wst <= W_LRESP;
          else if (w_hs_b) wst <= W_IDLE;
        W_LDATA:
          if (s_axi_wvalid)
          begin
            w_first <= 1'b0;
            if (aw_reg & w_first & (aw_addr[3:2] == 2'd2))
            begin
              reg_ctrl <= s_axi_wdata & 32'h0000006F;
              reg_clr  <= s_axi_wdata[4];
            end
            if (s_axi_wlast) wst <= W_LRESP;
          end
        W_LRESP:
          if (s_axi_bready) wst <= W_IDLE;
        default: wst <= W_IDLE;
      endcase

      // -------- read FSM
      if (r_pass & ~(r_hs_ar | r_hs_r))
        rtmr <= rtmr + 1'b1;
      else
        rtmr <= 0;

      case (rst_q)
        R_IDLE:
          if (s_axi_arvalid)
          begin
            ar_id <= s_axi_arid;   ar_addr <= s_axi_araddr;   ar_len <= s_axi_arlen;
            ar_size <= s_axi_arsize; ar_burst <= s_axi_arburst; ar_lock <= s_axi_arlock;
            ar_cache <= s_axi_arcache; ar_prot <= s_axi_arprot; ar_qos <= s_axi_arqos;
            ar_reg <= is_reg_addr(s_axi_araddr);
            r_left <= s_axi_arlen;
            if (is_reg_addr(s_axi_araddr))
              rst_q <= R_LDATA;
            else if (pass_ok)
              rst_q <= R_AR;
            else
            begin
              rst_q <= R_LDATA;
              blocked_r <= 1'b1;
            end
          end
        R_AR:
          if (r_end)              rst_q <= R_LDATA;
          else if (m_axi_arready) rst_q <= R_DATA;
        R_DATA:
          if (r_end)
            rst_q <= R_LDATA;
          else if (r_hs_r)
          begin
            r_left <= r_left - 1'b1;
            if (m_axi_rlast) rst_q <= R_IDLE;
          end
        R_LDATA:
          if (s_axi_rready)
          begin
            if (r_left == 4'd0) rst_q <= R_IDLE;
            else                r_left <= r_left - 1'b1;
          end
        default: rst_q <= R_IDLE;
      endcase
    end
  end

endmodule
