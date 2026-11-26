`timescale 1ns / 1ps
// -----------------------------------------------------------------------------
// tb_signal_compose.v
// Testbench for channel 1 of fourier_synth_standard:
//   new_waveform_gen (BD container, via its HDL wrapper) -> signal_composer
//
// Wrapper ports (new_waveform_gen.bd, current version):
//   aclk_0, aresetn, resync, amplitude[15:0], freq[47:0], phase[47:0]
//   M_AXIS_DOUT_0_tdata[15:0]  (real part, sliced inside the container)
//   m_axis_dout_tvalid_0
//
// Stimulus = the values the C server actually writes (devmem dump, comp_0):
//   freq  = 0x0005_4054_0540  -> 10.016 kHz
//   amp   = 0x1FFF
//   phase = 0
//
// Test phases:
//   1. reset              : aresetn low for 20 cycles
//   2. normal run         : measure generator + composer output
//   3. resync pulse       : 10-cycle resync, then check the sine comes back
//
// Writes every clock cycle to tb_out.csv for plotting in Julia/Python.
// -----------------------------------------------------------------------------
module tb_signal_compose;

  // ---------------- widths ----------------
  localparam AMP_W   = 16;
  localparam FREQ_W  = 48;
  localparam PHASE_W = 48;
  localparam DOUT_W  = 16;

  // ---------------- stimulus (from the board's register dump) ----------------
  localparam [FREQ_W-1:0]  FREQ_WORD  = 48'h0005_4054_0540;   // 10.016 kHz
  localparam [PHASE_W-1:0] PHASE_WORD = 48'h0000_0000_0000;   // 0 deg (0x4000_0000_0000 = 90 deg)
  localparam [AMP_W-1:0]   AMP_WORD   = 16'h1FFF;

  localparam integer F_OUT_HZ      = 10016;   // only used for the expected zero-crossing count
  localparam integer RUN_CYCLES    = 25000;   // 200 us = ~2 periods of 10 kHz -> ~4 zero crossings
  localparam integer SETTLE_CYCLES = 300;     // pipeline latency of DDS/CORDIC/cmpy

  // ---------------- clock / control ----------------
  reg aclk = 1'b0;
  always #4 aclk = ~aclk;            // 125 MHz

  reg aresetn = 1'b0;
  reg resync  = 1'b0;

  reg [AMP_W-1:0]   amplitude = AMP_WORD;
  reg [FREQ_W-1:0]  freq      = FREQ_WORD;
  reg [PHASE_W-1:0] phase     = PHASE_WORD;

  // ---------------- DUT 1: new_waveform_gen ----------------
  wire [DOUT_W-1:0] g_tdata;
  wire              g_tvalid;

  new_waveform_gen_wrapper u_gen (
    .aclk_0               (aclk),
    .aresetn              (aresetn),
    .resync               (resync),
    .amplitude            (amplitude),
    .freq                 (freq),
    .phase                (phase),
    .M_AXIS_DOUT_0_tdata  (g_tdata),
    .m_axis_dout_tvalid_0 (g_tvalid)
  );

  // ---------------- DUT 2: signal_composer ----------------
  // Mirrors signal_compose: wave0..2 from new_waveform_gen_0..2 (gens 1/2 idle
  // here: wave 0, valid = generator valid), wave3 = AWG with valid3 tied to 1.
  wire [15:0] c_out;
  wire        c_valid;

  signal_composer u_comp (
    .clk         (aclk),
    .wave0       (g_tdata),
    .valid0      (g_tvalid),
    .wave1       (16'd0),
    .valid1      (g_tvalid),
    .wave2       (16'd0),
    .valid2      (g_tvalid),
    .wave3       (16'd0),
    .valid3      (1'b1),
    .offset      (16'd0),
    .seq         (16'd0),
    .disable_dac (1'b0),
    .signal_out  (c_out),
    .signal_valid(c_valid)
  );

  // ---------------- measurement ----------------
  reg     measuring = 1'b0;
  integer n_cyc, n_gvalid, n_cvalid, g_zc, c_zc, g_changes;
  reg signed [DOUT_W-1:0] g_min, g_max, g_last;
  reg signed [15:0]       c_min, c_max;
  reg g_prev_neg, c_prev_neg;

  task clear_stats;
    begin
      n_cyc = 0; n_gvalid = 0; n_cvalid = 0; g_zc = 0; c_zc = 0; g_changes = 0;
      g_min = {1'b0, {(DOUT_W-1){1'b1}}}; g_max = {1'b1, {(DOUT_W-1){1'b0}}};
      c_min = 16'sh7FFF; c_max = -16'sh8000;
      g_prev_neg = 1'b0; c_prev_neg = 1'b0; g_last = 0;
    end
  endtask

  always @(posedge aclk) if (measuring) begin
    n_cyc = n_cyc + 1;
    if (g_tvalid) begin
      n_gvalid = n_gvalid + 1;
      if ($signed(g_tdata) < g_min) g_min = g_tdata;
      if ($signed(g_tdata) > g_max) g_max = g_tdata;
      if ($signed(g_tdata) != g_last) g_changes = g_changes + 1;
      if (($signed(g_tdata) < 0) != g_prev_neg) g_zc = g_zc + 1;
      g_prev_neg = ($signed(g_tdata) < 0);
      g_last = g_tdata;
    end
    if (c_valid) n_cvalid = n_cvalid + 1;
    if ($signed(c_out) < c_min) c_min = c_out;
    if ($signed(c_out) > c_max) c_max = c_out;
    if (($signed(c_out) < 0) != c_prev_neg) c_zc = c_zc + 1;
    c_prev_neg = ($signed(c_out) < 0);
  end

  task report(input [8*32-1:0] name);
    begin
      $display("--------------------------------------------------------------");
      $display(" %0s  (%0d cycles)", name, n_cyc);
      $display("  generator : tvalid %0d/%0d, min %0d, max %0d, changes %0d, zero-crossings %0d",
               n_gvalid, n_cyc, g_min, g_max, g_changes, g_zc);
      $display("  composer  : valid  %0d/%0d, min %0d, max %0d, zero-crossings %0d",
               n_cvalid, n_cyc, c_min, c_max, c_zc);
      if (n_gvalid == 0)            $display("  >> generator tvalid never high: handshake problem inside new_waveform_gen");
      else if (g_changes < 10)      $display("  >> generator output frozen: phase accumulator/resync/reset problem");
      else if (g_max - g_min < 16)  $display("  >> generator moves but tiny amplitude: check amplitude/phase format");
      else if (c_max == c_min)      $display("  >> generator OK but composer output flat: composer gating");
      else                          $display("  >> signal reaches composer output");
      // zero crossings = 2 * f * t, t = n_cyc * 8 ns
      $display("  expected zero-crossings for %0d Hz over %0d cycles: ~%0.1f",
               F_OUT_HZ, n_cyc, (2.0 * F_OUT_HZ * n_cyc * 8.0e-9));
    end
  endtask

  // ---------------- first samples (phase check) ----------------
  integer first_n = 0;
  always @(posedge aclk)
    if (g_tvalid && first_n < 6) begin
      $display("first sample %0d: %0d", first_n, $signed(g_tdata));
      first_n = first_n + 1;
    end

  // ---------------- CSV dump ----------------
  integer fd;
  integer cyc_all = 0;
  initial begin
    fd = $fopen("tb_out.csv", "w");
    $fwrite(fd, "cycle,aresetn,resync,g_tvalid,g_tdata,c_valid,c_out\n");
  end
  always @(posedge aclk) begin
    cyc_all = cyc_all + 1;
    $fwrite(fd, "%0d,%0d,%0d,%0d,%0d,%0d,%0d\n",
            cyc_all, aresetn, resync, g_tvalid, $signed(g_tdata), c_valid, $signed(c_out));
  end

  // ---------------- sequence ----------------
  initial begin
    clear_stats;

    // 1. reset
    repeat (20) @(posedge aclk);
    aresetn = 1'b1;

    // 2. normal run
    repeat (SETTLE_CYCLES) @(posedge aclk);
    clear_stats; measuring = 1'b1;
    repeat (RUN_CYCLES) @(posedge aclk);
    measuring = 1'b0;
    report("PHASE 2: normal run");

    // 3. resync pulse, then check the sine comes back
    resync = 1'b1;
    repeat (10) @(posedge aclk);
    resync = 1'b0;
    repeat (SETTLE_CYCLES) @(posedge aclk);
    clear_stats; measuring = 1'b1;
    repeat (RUN_CYCLES) @(posedge aclk);
    measuring = 1'b0;
    report("PHASE 3: after resync pulse");

    $display("--------------------------------------------------------------");
    $fclose(fd);
    $finish;
  end

endmodule