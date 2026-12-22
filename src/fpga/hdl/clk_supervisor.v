`timescale 1ns / 1ps
// PL clock supervisor in the always-running FCLK_CLK0 domain.
//
//  * The role of the board is latched while both MMCMs are held in reset (bitstream
//    load, FCLK_RESET0_N, ctrl bit 2) and then frozen, so neither a glitch on DIO0_N
//    nor the loss of a clock changes the clock source:
//      primary     own ADC clock            clk_wiz_0 input 1
//      secondary   SATA clock               clk_wiz_1 -> clk_source_mux -> clk_wiz_0 input 2
//      standalone  PS clock FCLK_CLK1       clk_source_mux -> clk_wiz_0 input 2
//    Standalone is for a board whose ADC takes its clock from the FPGA (modified
//    secondary) and that runs without SATA clock. DIO0_N high always selects secondary;
//    it counts as high if it was high in 15/16 of the samples of the last 84 ms, so
//    hum or noise on an open pin does not select it. With DIO0_N low, ctrl[6:5] selects the role (0 and 1: primary, 2: secondary,
//    3: standalone).
//  * Lock of both MMCMs and activity of clk_internal are visible in a status word
//    that is readable even without PL clock (via axi_gp_guard registers).
//    The clock counts as lost when any MMCM in its path loses lock: without SATA clock,
//    MMCM0 can stay locked to the free-running output of MMCM1.
//    After a lock loss the MMCMs are reset automatically (UG472: an MMCM has to be
//    reset after losing its input clock) and the interconnect/registers are reset
//    once the clock is back, so the AXI domain is clean again. Sticky bits tell the
//    server that the PL configuration was lost.
//  * clk_ok goes low HOLD_CYCLES before the MMCMs are reset, while the PL clock still
//    runs, so that the outputs can be set to zero before the clock stops.
//  * link_ok / ds_aresetn gate the AXI guard and reset the FCLK side of the
//    interconnect clock converters together with the clk_internal side.
module clk_supervisor #
(
  parameter integer FCLK_HZ = 50000000,
  parameter integer PIN_DIV = 1024             // FCLK cycles per sample of DIO0_N
)
(
  input  wire        fclk,
  input  wire        fclk_resetn,      // PS FCLK_RESET0_N (async)
  input  wire        clk_mon,          // clk_internal (monitored clock)
  input  wire        locked0,          // clk_wiz_0 (main MMCM)
  input  wire        locked1,          // clk_wiz_1 (SATA clock MMCM)
  input  wire        dio0_n,           // high: secondary (SATA clock)
  input  wire        ic_aresetn,       // interconnect reset of the clk_internal domain
  input  wire [31:0] ctrl,             // bit0 force MMCM reset, bit1 auto relock, bit2 relatch role, bit3 request PL AXI reset, bits 6:5 role
  input  wire        clr,              // clear sticky bits and counters
  input  wire        dead0,
  input  wire        timeout0,
  input  wire        blocked0,
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 fclk_aresetn RST", X_INTERFACE_PARAMETER = "POLARITY ACTIVE_LOW" *)
  output wire        fclk_aresetn,     // FCLK_RESET0_N synchronized to fclk
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 mmcm0_reset RST", X_INTERFACE_PARAMETER = "POLARITY ACTIVE_HIGH" *)
  output wire        mmcm0_reset,
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 mmcm1_reset RST", X_INTERFACE_PARAMETER = "POLARITY ACTIVE_HIGH" *)
  output wire        mmcm1_reset,
  output reg         clk_in_sel,       // clk_wiz_0 input, 1: own ADC clock, 0: clk_source_mux
  output reg         sata_clk_sel,     // clk_source_mux, 1: SATA clock, 0: FCLK_CLK1
  output reg         is_primary,       // 0: secondary, takes the trigger from SATA
  output reg         clk_ok,           // all MMCMs in the clock path locked, no reset pending
  output wire        link_ok,
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 ds_aresetn RST", X_INTERFACE_PARAMETER = "POLARITY ACTIVE_LOW" *)
  output reg         ds_aresetn,
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 ic_ext_resetn RST", X_INTERFACE_PARAMETER = "POLARITY ACTIVE_LOW" *)
  output reg         ic_ext_resetn,
  output wire [31:0] status,
  output wire [31:0] counters
);

  localparam integer MS = FCLK_HZ / 1000;

  // ---------------------------------------------------------------- synchronizers
  (* ASYNC_REG = "TRUE" *) reg [1:0] rstn_meta = 2'b00;
  (* ASYNC_REG = "TRUE" *) reg [1:0] lk0_meta = 2'b00, lk1_meta = 2'b00, pin_meta = 2'b00, ic_meta = 2'b00;
  (* ASYNC_REG = "TRUE" *) reg [2:0] act_meta = 3'b000;
  always @(posedge fclk or negedge fclk_resetn)
    if (~fclk_resetn) rstn_meta <= 2'b00;
    else              rstn_meta <= {rstn_meta[0], 1'b1};
  wire frst_n = rstn_meta[1];
  assign fclk_aresetn = frst_n;
  wire timeout_evt = timeout0;
  wire blocked_evt = blocked0;

  always @(posedge fclk)
  begin
    lk0_meta <= {lk0_meta[0], locked0};
    lk1_meta <= {lk1_meta[0], locked1};
    pin_meta <= {pin_meta[0], dio0_n};
    ic_meta  <= {ic_meta[0], ic_aresetn};
  end
  wire lk0 = lk0_meta[1], lk1 = lk1_meta[1], pin = pin_meta[1], ic_s = ic_meta[1];

  // ---------------------------------------------------------------- clock activity
  reg [3:0] mon_div = 4'd0;
  always @(posedge clk_mon) mon_div <= mon_div + 1'b1;   // bit 3 toggles every 64 ns
  always @(posedge fclk) act_meta <= {act_meta[1:0], mon_div[3]};
  reg [5:0] act_cnt = 6'd63;
  reg       alive = 1'b0;
  always @(posedge fclk)
  begin
    if (act_meta[2] ^ act_meta[1]) act_cnt <= 6'd0;
    else if (~&act_cnt)            act_cnt <= act_cnt + 1'b1;
    alive <= (act_cnt < 6'd32);
  end

  // ---------------------------------------------------------------- role latch
  reg r0 = 1'b1, r1 = 1'b1;
  // Average of DIO0_N over windows of 4096 samples (84 ms: several mains periods)
  reg [$clog2(PIN_DIV):0] pin_div = 0;
  reg [11:0] pin_samples = 12'd0;
  reg [11:0] pin_highs = 12'd0;
  reg        pin_high = 1'b0;                  // result of the last window
  reg        pin_valid = 1'b0;                 // the first window is complete
  always @(posedge fclk)
  begin
    if (pin_div != PIN_DIV - 1) pin_div <= pin_div + 1'b1;
    else
    begin
      pin_div <= 0;
      pin_samples <= pin_samples + 1'b1;
      if (&pin_samples)
      begin
        pin_high  <= (pin_highs >= 12'd3840);
        pin_valid <= 1'b1;
        pin_highs <= 12'd0;
      end
      else if (pin) pin_highs <= pin_highs + 1'b1;
    end
  end

  reg        latch_done = 1'b0;
  initial begin clk_in_sel = 1'b1; sata_clk_sel = 1'b1; is_primary = 1'b1; end
  wire secondary  = pin_high | (ctrl[6:5] == 2'd2);
  wire standalone = ~pin_high & (ctrl[6:5] == 2'd3);
  // The input clock of an MMCM may be switched only during its reset.
  wire latch_role = ~latch_done & pin_valid & r0 & r1;
  always @(posedge fclk)
  begin
    if (latch_role)
    begin
      clk_in_sel   <= ~(secondary | standalone);
      sata_clk_sel <= ~standalone;
      is_primary   <= ~secondary;
    end
    if (~frst_n | ctrl[2]) latch_done <= 1'b0;
    else if (latch_role)   latch_done <= 1'b1;
  end

  // ---------------------------------------------------------------- MMCM reset / relock
  localparam integer HOLD_CYCLES = 64;
  wire sata_used = ~clk_in_sel & sata_clk_sel;   // MMCM1 is in the clock path
  wire locked = lk0 & (~sata_used | lk1);
  wire hold = ~frst_n | ~latch_done | ctrl[0];
  reg [6:0]  hold_cnt = HOLD_CYCLES;
  reg [23:0] sata_cnt = 24'd0;
  reg [23:0] unlock_cnt = 24'd0;
  reg [23:0] seq_cnt = 24'd0;
  reg [1:0]  seq = 2'd0;            // 0 idle, 1 both in reset, 2 wait for MMCM1, 3 holdoff
  reg [7:0]  relock_count = 8'd0;
  always @(posedge fclk)
  begin
    clk_ok <= locked & ~hold;
    if (~hold)                        hold_cnt <= 7'd0;
    else if (hold_cnt != HOLD_CYCLES) hold_cnt <= hold_cnt + 1'b1;

    // Where MMCM1 is not in the clock path, its lock only shows whether a SATA
    // clock is there. An MMCM that started without input clock needs a reset to lock, so
    // it is reset every 10 ms until it locks.
    if (sata_used | lk1 | (sata_cnt >= 10 * MS)) sata_cnt <= 24'd0;
    else                                           sata_cnt <= sata_cnt + 1'b1;

    if (hold)
    begin
      if (hold_cnt == HOLD_CYCLES) begin r0 <= 1'b1; r1 <= 1'b1; end
      seq <= 2'd1; seq_cnt <= 24'd0; unlock_cnt <= 24'd0;
    end
    else
    begin
      if (locked) unlock_cnt <= 24'd0;
      else if (unlock_cnt != 24'hFFFFFF) unlock_cnt <= unlock_cnt + 1'b1;
      case (seq)
        2'd0: begin
          r0 <= 1'b0;
          r1 <= (sata_cnt >= 10 * MS - MS / 50);        // 20 us
          if (ctrl[1] & ~locked & (unlock_cnt >= MS))    // unlocked for 1 ms -> reset both MMCMs
          begin
            seq <= 2'd1; seq_cnt <= 24'd0;
            if (relock_count != 8'hFF) relock_count <= relock_count + 1'b1;
          end
        end
        2'd1: begin                                      // 20 us reset pulse
          r0 <= 1'b1; r1 <= 1'b1;
          seq_cnt <= seq_cnt + 1'b1;
          if (seq_cnt >= MS / 50) begin seq <= 2'd2; seq_cnt <= 24'd0; end
        end
        2'd2: begin                                      // release MMCM1, wait for it if it is in the clock path
          r1 <= 1'b0;
          seq_cnt <= seq_cnt + 1'b1;
          if (~sata_used | lk1 | (seq_cnt >= MS)) begin r0 <= 1'b0; seq <= 2'd3; seq_cnt <= 24'd0; end
        end
        default: begin                                   // 10 ms hold-off before the next attempt
          r0 <= 1'b0; r1 <= 1'b0;
          seq_cnt <= seq_cnt + 1'b1;
          if (seq_cnt >= 10 * MS) begin seq <= 2'd0; unlock_cnt <= 24'd0; end
        end
      endcase
    end
  end
  assign mmcm0_reset = ~fclk_resetn | r0;
  assign mmcm1_reset = ~fclk_resetn | r1;

  // ---------------------------------------------------------------- AXI domain resets
  // Pulse the clk_internal reset (rst_ps7 ext_reset_in) whenever the clock comes back,
  // so the clk_internal side of the interconnect is reset even if it never saw the
  // lock loss (clock was stopped the whole time).
  wire good = locked & alive & ~hold;
  reg  good_d = 1'b0, ctrl3_d = 1'b0;
  reg [7:0] icp_cnt = 8'd0;
  always @(posedge fclk)
  begin
    good_d  <= good;
    ctrl3_d <= ctrl[3];
    if (~frst_n | (good & ~good_d) | (ctrl[3] & ~ctrl3_d))
      icp_cnt <= 8'd255;                             // 5 us = 640 clk_internal cycles
    else if (icp_cnt != 8'd0)
      icp_cnt <= icp_cnt - 1'b1;
    ic_ext_resetn <= (icp_cnt == 8'd0);
  end

  // FCLK side of the clock converters: in reset while the PL side is unusable or in reset,
  // released 64 cycles after the PL side came out of reset.
  reg [5:0] ds_cnt = 6'd0;
  always @(posedge fclk)
  begin
    if (~frst_n | ~good | ~ic_s | ~ic_ext_resetn)
    begin
      ds_cnt <= 6'd0; ds_aresetn <= 1'b0;
    end
    else if (~&ds_cnt) ds_cnt <= ds_cnt + 1'b1;
    else               ds_aresetn <= 1'b1;
  end
  assign link_ok = good & ds_aresetn;

  // ---------------------------------------------------------------- sticky status
  reg st_lk0 = 1'b0, st_lk1 = 1'b0, st_dead = 1'b0, st_tmo = 1'b0, st_blk = 1'b0, st_rst = 1'b0;
  reg lk0_d = 1'b0, lk1_d = 1'b0, alive_d = 1'b0, ds_d = 1'b0;
  reg [15:0] blk_cnt = 16'd0, tmo_cnt = 16'd0;
  always @(posedge fclk)
  begin
    lk0_d <= lk0; lk1_d <= lk1; alive_d <= alive; ds_d <= ds_aresetn;
    if (clr)
    begin
      st_lk0 <= 1'b0; st_lk1 <= 1'b0; st_dead <= 1'b0; st_tmo <= 1'b0; st_blk <= 1'b0; st_rst <= 1'b0;
      blk_cnt <= 16'd0; tmo_cnt <= 16'd0;
    end
    else
    begin
      if (lk0_d & ~lk0)       st_lk0  <= 1'b1;
      if (lk1_d & ~lk1)       st_lk1  <= 1'b1;
      if (alive_d & ~alive)   st_dead <= 1'b1;
      if (timeout_evt)        st_tmo  <= 1'b1;
      if (blocked_evt)        st_blk  <= 1'b1;
      if (ds_d & ~ds_aresetn) st_rst  <= 1'b1;     // PL registers have been reset
      if (blocked_evt & ~&blk_cnt) blk_cnt <= blk_cnt + 1'b1;
      if (timeout_evt & ~&tmo_cnt) tmo_cnt <= tmo_cnt + 1'b1;
    end
  end

  assign status = { 8'hA5,                 // [31:24] magic, marks a bitstream with clock supervisor
                    relock_count,          // [23:16]
                    ds_aresetn,            // [15]
                    latch_done,            // [14]
                    st_rst,                // [13] PL registers were reset since last clear
                    st_blk,                // [12] accesses were blocked
                    st_tmo,                // [11] a forwarded access timed out
                    st_dead,               // [10] clk_internal stopped at least once
                    st_lk1,                // [9]  MMCM1 (SATA) lost lock
                    st_lk0,                // [8]  MMCM0 lost lock
                    ~sata_clk_sel,         // [7]  standalone on FCLK_CLK1
                    dead0,                 // [6]  GP0 guard dead
                    pin_high,              // [5]  DIO0_N, averaged
                    clk_in_sel,            // [4]  primary on its own ADC clock
                    link_ok,               // [3]
                    alive,                 // [2]
                    lk1,                   // [1]
                    lk0 };                 // [0]
  assign counters = { tmo_cnt, blk_cnt };

endmodule
