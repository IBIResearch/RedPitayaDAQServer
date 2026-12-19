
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

  reg [DAC_DATA_WIDTH-1:0] int_dat_a_reg = ZERO;
  reg [DAC_DATA_WIDTH-1:0] int_dat_b_reg = ZERO;
  reg int_rst_reg = 1'b0;
  (* ASYNC_REG = "TRUE" *) reg [1:0] locked_meta = 2'b00;
  reg [3:0] start_cnt = 4'd0;

  wire [DAC_DATA_WIDTH-1:0] int_dat_a_wire;
  wire [DAC_DATA_WIDTH-1:0] int_dat_b_wire;

  assign int_dat_a_wire = s_axis_tdata[DAC_DATA_WIDTH-1:0];
  assign int_dat_b_wire = s_axis_tdata[AXIS_TDATA_WIDTH/2+DAC_DATA_WIDTH-1:AXIS_TDATA_WIDTH/2];

  genvar j;

  // The DAC holds the last value it latched when its clock stops, and it latches nothing
  // while dac_rst is high. So after a loss of lock the 0 V code is sent with dac_rst low.
  // Once the clock is back, dac_rst is pulsed to align the DAC's internal clock divider
  // with dac_sel again.
  always @(posedge aclk)
  begin
    locked_meta <= {locked_meta[0], locked};
    if(~locked_meta[1])
      start_cnt <= 4'd0;
    else if(~&start_cnt)
      start_cnt <= start_cnt + 1'b1;
    int_rst_reg <= locked_meta[1] & start_cnt[3] & ~&start_cnt;

    if(~locked_meta[1] | ~&start_cnt | ~s_axis_tvalid)
    begin
      int_dat_a_reg <= ZERO;
      int_dat_b_reg <= ZERO;
    end
    else
    begin
      int_dat_a_reg <= {int_dat_a_wire[DAC_DATA_WIDTH-1], ~int_dat_a_wire[DAC_DATA_WIDTH-2:0]};
      int_dat_b_reg <= {int_dat_b_wire[DAC_DATA_WIDTH-1], ~int_dat_b_wire[DAC_DATA_WIDTH-2:0]};
    end
  end

  ODDR ODDR_rst(.Q(dac_rst), .D1(int_rst_reg), .D2(int_rst_reg), .C(aclk), .CE(1'b1), .R(1'b0), .S(1'b0));
  ODDR ODDR_sel(.Q(dac_sel), .D1(1'b0), .D2(1'b1), .C(aclk), .CE(1'b1), .R(1'b0), .S(1'b0));
  ODDR ODDR_wrt(.Q(dac_wrt), .D1(1'b0), .D2(1'b1), .C(ddr_clk), .CE(1'b1), .R(1'b0), .S(1'b0));
  ODDR ODDR_clk(.Q(dac_clk), .D1(1'b0), .D2(1'b1), .C(ddr_clk), .CE(1'b1), .R(1'b0), .S(1'b0));

  generate
    for(j = 0; j < DAC_DATA_WIDTH; j = j + 1)
    begin : DAC_DAT
      ODDR ODDR_inst(
        .Q(dac_dat[j]),
        .D1(int_dat_a_reg[j]),
        .D2(int_dat_b_reg[j]),
        .C(aclk),
        .CE(1'b1),
        .R(1'b0),
        .S(1'b0)
      );
    end
  endgenerate

  assign s_axis_tready = 1'b1;

endmodule
