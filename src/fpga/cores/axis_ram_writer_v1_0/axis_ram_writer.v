
`timescale 1 ns / 1 ps

module axis_ram_writer #
(
  parameter integer ADDR_WIDTH = 20,
  parameter integer ADDR_WIDTH_COUNTER = 64,
  parameter integer AXI_ID_WIDTH = 6,
  parameter integer AXI_ADDR_WIDTH = 32,
  parameter integer AXI_DATA_WIDTH = 64,
  parameter integer AXIS_TDATA_WIDTH = 64
)
(
  // System signals
  input  wire                        aclk,
  input  wire                        aresetn,

  input  wire [AXI_ADDR_WIDTH-1:0]   cfg_data,
  output wire [ADDR_WIDTH-1:0]       sts_data,
  output wire [ADDR_WIDTH_COUNTER-1:0] sts_total_data,

  // Master side
  output wire [AXI_ID_WIDTH-1:0]     m_axi_awid,    // AXI master: Write address ID
  output wire [AXI_ADDR_WIDTH-1:0]   m_axi_awaddr,  // AXI master: Write address
  output wire [3:0]                  m_axi_awlen,   // AXI master: Write burst length
  output wire [2:0]                  m_axi_awsize,  // AXI master: Write burst size
  output wire [1:0]                  m_axi_awburst, // AXI master: Write burst type
  output wire [3:0]                  m_axi_awcache, // AXI master: Write memory type
  output wire                        m_axi_awvalid, // AXI master: Write address valid
  input  wire                        m_axi_awready, // AXI master: Write address ready
  output wire [AXI_ID_WIDTH-1:0]     m_axi_wid,     // AXI master: Write data ID
  output wire [AXI_DATA_WIDTH-1:0]   m_axi_wdata,   // AXI master: Write data
  output wire [AXI_DATA_WIDTH/8-1:0] m_axi_wstrb,   // AXI master: Write strobes
  output wire                        m_axi_wlast,   // AXI master: Write last
  output wire                        m_axi_wvalid,  // AXI master: Write valid
  input  wire                        m_axi_wready,  // AXI master: Write ready
  input  wire                        m_axi_bvalid,  // AXI master: Write response valid
  output wire                        m_axi_bready,  // AXI master: Write response ready

  // Slave side
  output wire                        s_axis_tready,
  input  wire [AXIS_TDATA_WIDTH-1:0] s_axis_tdata,
  input  wire                        s_axis_tvalid
);

  function integer clogb2 (input integer value);
    for(clogb2 = 0; value > 0; clogb2 = clogb2 + 1) value = value >> 1;
  endfunction

  localparam integer ADDR_SIZE = clogb2((AXI_DATA_WIDTH/8)-1);

  reg int_awvalid_reg = 1'b0, int_awvalid_next;
  reg int_wvalid_reg = 1'b0, int_wvalid_next;
  reg [ADDR_WIDTH-1:0] int_addr_reg, int_addr_next;
  reg [ADDR_WIDTH_COUNTER-1:0] int_addr_reg_total, int_addr_next_total;
  reg [AXI_ID_WIDTH-1:0] int_wid_reg, int_wid_next;

  wire int_full_wire, int_empty_wire, int_rden_wire, int_fifo_rden_wire;
  wire int_wlast_wire, int_tready_wire;
  wire [71:0] int_wdata_wire;

  // Reset (aresetn low) takes effect only between bursts: a burst on the HP
  // port must end with its 16 beats and wlast. A reset request is stored
  // until it has been executed, also when aresetn returns high during the
  // burst. Executing the reset sets the write pointer to 0 and discards the
  // words of the stopped acquisition from the FIFO by reading them out. The
  // FIFO is never reset after its initialization, so words of the new
  // acquisition that arrive while the reset is still pending are kept.
  //
  // Every FIFO word carries the number of the acquisition it belongs to in
  // the parity bits of the FIFO; the number counts the falling edges of
  // aresetn.
  localparam integer TAG_WIDTH = 4;

  reg [TAG_WIDTH-1:0] int_tag_reg = {(TAG_WIDTH){1'b0}};
  reg int_aresetn_reg = 1'b0;
  reg int_pending_reg = 1'b1;
  // FIFO36E1 initialization: RST high for 7 cycles, then RDEN and WREN low
  // for 5 more cycles.
  reg [3:0] int_init_cnt = 4'd12;
  // Words in the FIFO. A burst starts only with all its 16 words in the FIFO;
  // the ALMOSTEMPTY flag can go low with fewer.
  reg [9:0] int_count_reg = 10'd0;

  wire int_init_wire = |int_init_cnt;
  wire int_burst_wire = int_awvalid_reg | int_wvalid_reg;
  wire int_pending_wire = ~aresetn | int_pending_reg;
  wire int_reset_wire = int_pending_wire & ~int_burst_wire;
  wire [7:0] int_wtag_wire;
  wire int_old_wire = ~int_empty_wire & (int_wtag_wire[TAG_WIDTH-1:0] != int_tag_reg);

  assign int_tready_wire = ~int_full_wire & aresetn & ~int_init_wire;
  assign int_wlast_wire = &int_addr_reg[3:0];
  assign int_rden_wire = m_axi_wready & int_wvalid_reg;
  assign int_fifo_rden_wire = ~int_init_wire & (int_rden_wire | (int_reset_wire & int_old_wire));

  always @(posedge aclk)
  begin
    int_aresetn_reg <= aresetn;
    int_count_reg <= int_count_reg + (int_tready_wire & s_axis_tvalid) - (int_fifo_rden_wire & ~int_empty_wire);
    if(int_init_wire)
    begin
      int_init_cnt <= int_init_cnt - 1'b1;
    end
    if(int_aresetn_reg & ~aresetn)
    begin
      int_tag_reg <= int_tag_reg + 1'b1;
    end
    if(~aresetn | int_init_wire)
    begin
      int_pending_reg <= 1'b1;
    end
    else if(int_reset_wire & ~int_old_wire)
    begin
      int_pending_reg <= 1'b0;
    end
  end

  FIFO36E1 #(
    .FIRST_WORD_FALL_THROUGH("TRUE"),
    .DATA_WIDTH(72),
    .FIFO_MODE("FIFO36_72")
  ) fifo_0 (
    .FULL(int_full_wire),
    .EMPTY(int_empty_wire),
    .RST(int_init_cnt > 4'd5),
    .WRCLK(aclk),
    .WREN(int_tready_wire & s_axis_tvalid),
    .DI({{(72-AXIS_TDATA_WIDTH){1'b0}}, s_axis_tdata}),
    .DIP({{(8-TAG_WIDTH){1'b0}}, int_tag_reg}),
    .RDCLK(aclk),
    .RDEN(int_fifo_rden_wire),
    .DO(int_wdata_wire),
    .DOP(int_wtag_wire)
  );

  always @(posedge aclk)
  begin
    if(int_reset_wire)
    begin
      int_awvalid_reg <= 1'b0;
      int_wvalid_reg <= 1'b0;
      int_addr_reg <= {(ADDR_WIDTH){1'b0}};
      int_addr_reg_total <= {(ADDR_WIDTH_COUNTER){1'b0}};
      int_wid_reg <= {(AXI_ID_WIDTH){1'b0}};
    end
    else
    begin
      int_awvalid_reg <= int_awvalid_next;
      int_wvalid_reg <= int_wvalid_next;
      int_addr_reg <= int_addr_next;
      int_addr_reg_total <= int_addr_next_total;
      int_wid_reg <= int_wid_next;
    end
  end

  always @*
  begin
    int_awvalid_next = int_awvalid_reg;
    int_wvalid_next = int_wvalid_reg;
    int_addr_next = int_addr_reg;
    int_addr_next_total = int_addr_reg_total;
    int_wid_next = int_wid_reg;


     if((int_count_reg >= 10'd16) & ~int_awvalid_reg & ~int_wvalid_reg & ~int_pending_wire)
    begin
      int_awvalid_next = 1'b1;
      int_wvalid_next = 1'b1;
    end

    if(m_axi_awready & int_awvalid_reg)
    begin
      int_awvalid_next = 1'b0;
    end

    if(int_rden_wire)
    begin
      int_addr_next = int_addr_reg + 1'b1;
      int_addr_next_total = int_addr_reg_total + 1'b1;
    end

    if(m_axi_wready & int_wlast_wire)
    begin
      int_wid_next = int_wid_reg + 1'b1;
      if((int_count_reg < 10'd17) | int_pending_wire)
      begin
        int_wvalid_next = 1'b0;
      end
      else
      begin
        int_awvalid_next = 1'b1;
      end
    end
  end

  assign sts_data = int_addr_reg;
  assign sts_total_data = int_addr_reg_total << 1;

  assign m_axi_awid = int_wid_reg;
  assign m_axi_awaddr = cfg_data + {int_addr_reg, {(ADDR_SIZE){1'b0}}};
  assign m_axi_awlen = 4'd15;
  assign m_axi_awsize = ADDR_SIZE;
  assign m_axi_awburst = 2'b01;
  assign m_axi_awcache = 4'b0011;
  assign m_axi_awvalid = int_awvalid_reg;
  assign m_axi_wid = int_wid_reg;
  assign m_axi_wdata = int_wdata_wire[AXI_DATA_WIDTH-1:0];
  assign m_axi_wstrb = {(AXI_DATA_WIDTH/8){1'b1}};
  assign m_axi_wlast = int_wlast_wire;
  assign m_axi_wvalid = int_wvalid_reg;
  assign m_axi_bready = 1'b1;

  assign s_axis_tready = int_tready_wire;

endmodule

