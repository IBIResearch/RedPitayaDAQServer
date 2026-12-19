
`timescale 1 ns / 1 ps

module axis_red_pitaya_dac #
(
  parameter integer DAC_DATA_WIDTH = 14,
  parameter integer AXIS_TDATA_WIDTH = 32
)
(
  // Clocks; locked goes low while aclk and ddr_clk still run and may then stop
  input  wire                        aclk,
  input  wire                        ddr_clk,
  input  wire                        locked,

  // Cycles between two updates of the outputs: 0: 1, 1: 2, 2: 4, 3: 8
  input  wire [1:0]                  cfg_interval,

  // DAC signals
  output wire                        dac_clk,
  output wire                        dac_rst,
  output wire                        dac_sel,
  output wire                        dac_wrt,
  output wire [DAC_DATA_WIDTH-1:0]   dac_dat,

  // Slave side
  output wire                        s_axis_tready,
  input  wire [AXIS_TDATA_WIDTH-1:0] s_axis_tdata,
  input  wire                        s_axis_tvalid
);

  // Code for 0 V
  localparam [DAC_DATA_WIDTH-1:0] ZERO = {1'b0, {(DAC_DATA_WIDTH-1){1'b1}}};

  // Data and channel select (0: A, 1: B) of the two bus slots of a clock cycle. The ODDRs
  // take D2 at the falling and D1 at the next rising edge, so slot 2 is on the bus first.
  reg [DAC_DATA_WIDTH-1:0] int_dat_1_reg = ZERO;
  reg [DAC_DATA_WIDTH-1:0] int_dat_2_reg = ZERO;
  reg int_sel_1_reg = 1'b0;
  reg int_sel_2_reg = 1'b1;
  // Codes the DAC holds for the channels
  reg [DAC_DATA_WIDTH-1:0] int_held_a_reg = ZERO;
  reg [DAC_DATA_WIDTH-1:0] int_held_b_reg = ZERO;
  reg [15:0] refresh_cnt = 16'd0;
  reg [1:0] interval_reg = 2'd0;
  reg [2:0] update_cnt = 3'd0;
  reg int_rst_reg = 1'b0;
  (* ASYNC_REG = "TRUE" *) reg [1:0] locked_meta = 2'b00;
  reg [3:0] start_cnt = 4'd0;

  wire [DAC_DATA_WIDTH-1:0] int_dat_a_wire;
  wire [DAC_DATA_WIDTH-1:0] int_dat_b_wire;

  assign int_dat_a_wire = s_axis_tdata[DAC_DATA_WIDTH-1:0];
  assign int_dat_b_wire = s_axis_tdata[AXIS_TDATA_WIDTH/2+DAC_DATA_WIDTH-1:AXIS_TDATA_WIDTH/2];

  genvar j;

  // The switching of the data lines disturbs the analog outputs. If both channels were sent in
  // every cycle, the lines would switch between their codes every 4 ns, and the disturbance
  // would depend on the signal: harmonics at about -72 dBFS. So a channel is only sent when
  // its code changes; otherwise the bus keeps its state and the DAC is given the word it
  // already holds. Both channels are sent in 8 cycles after a reset of the DAC and every
  // 2^16 cycles, which limits the time a word lost on the bus has an effect.
  // Channel A must only change in slot 1: the DAC updates its outputs at the write edge of
  // slot 2 and would take a mixture of the old and the new code of channel A there.
  // A longer update interval reduces the switching further. It is counted from the start of
  // the waveform, so it does not change the delay from start to start.
  wire int_run_wire = locked_meta[1] & (&start_cnt);
  wire int_update_wire = ~|(update_cnt & {&interval_reg, interval_reg[1], |interval_reg});
  wire int_force_wire = ~int_run_wire | (int_update_wire & ~|refresh_cnt[15:3]);
  wire int_valid_wire = int_run_wire & s_axis_tvalid;
  wire [DAC_DATA_WIDTH-1:0] int_code_a_wire = int_valid_wire ? {int_dat_a_wire[DAC_DATA_WIDTH-1], ~int_dat_a_wire[DAC_DATA_WIDTH-2:0]} : ZERO;
  wire [DAC_DATA_WIDTH-1:0] int_code_b_wire = int_valid_wire ? {int_dat_b_wire[DAC_DATA_WIDTH-1], ~int_dat_b_wire[DAC_DATA_WIDTH-2:0]} : ZERO;
  wire int_send_a_wire = int_force_wire | (int_update_wire & (int_code_a_wire != int_held_a_reg));
  wire int_send_b_wire = int_force_wire | (int_update_wire & (int_code_b_wire != int_held_b_reg));

  // The DAC holds the last value it latched when its clock stops, and it latches nothing
  // while dac_rst is high. So after a loss of lock the 0 V code is sent with dac_rst low.
  // Once the clock is back, dac_rst is pulsed to align the DAC's internal clock divider
  // with the first slot again.
  always @(posedge aclk)
  begin
    locked_meta <= {locked_meta[0], locked};
    if(~locked_meta[1])
      start_cnt <= 4'd0;
    else if(~&start_cnt)
      start_cnt <= start_cnt + 1'b1;
    int_rst_reg <= locked_meta[1] & start_cnt[3] & ~&start_cnt;
    refresh_cnt <= int_run_wire ? refresh_cnt + 1'b1 : 16'd0;

    interval_reg <= cfg_interval;
    update_cnt <= s_axis_tvalid ? update_cnt + 1'b1 : 3'd0;

    if(int_send_a_wire) int_held_a_reg <= int_code_a_wire;
    if(int_send_b_wire) int_held_b_reg <= int_code_b_wire;
    int_dat_2_reg <= int_send_b_wire ? int_code_b_wire : int_dat_1_reg;
    int_sel_2_reg <= int_send_b_wire | int_sel_1_reg;
    if(int_send_a_wire)
    begin
      int_dat_1_reg <= int_code_a_wire;
      int_sel_1_reg <= 1'b0;
    end
    else if(int_send_b_wire)
    begin
      int_dat_1_reg <= int_code_b_wire;
      int_sel_1_reg <= 1'b1;
    end
  end

  ODDR ODDR_rst(.Q(dac_rst), .D1(int_rst_reg), .D2(int_rst_reg), .C(aclk), .CE(1'b1), .R(1'b0), .S(1'b0));
  ODDR ODDR_sel(.Q(dac_sel), .D1(int_sel_1_reg), .D2(int_sel_2_reg), .C(aclk), .CE(1'b1), .R(1'b0), .S(1'b0));
  ODDR ODDR_wrt(.Q(dac_wrt), .D1(1'b0), .D2(1'b1), .C(ddr_clk), .CE(1'b1), .R(1'b0), .S(1'b0));
  ODDR ODDR_clk(.Q(dac_clk), .D1(1'b0), .D2(1'b1), .C(ddr_clk), .CE(1'b1), .R(1'b0), .S(1'b0));

  generate
    for(j = 0; j < DAC_DATA_WIDTH; j = j + 1)
    begin : DAC_DAT
      ODDR ODDR_inst(
        .Q(dac_dat[j]),
        .D1(int_dat_1_reg[j]),
        .D2(int_dat_2_reg[j]),
        .C(aclk),
        .CE(1'b1),
        .R(1'b0),
        .S(1'b0)
      );
    end
  endgenerate

  assign s_axis_tready = 1'b1;

endmodule
