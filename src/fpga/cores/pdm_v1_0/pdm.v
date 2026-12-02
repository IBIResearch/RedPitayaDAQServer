// Pulse density Modulator

`timescale 1 ns / 1 ps

module pdm #
(
  parameter NBITS = 11
)
(
  input wire                      aclk,
  input wire                      clk,
  input wire [NBITS-1:0]          din,
  input wire                      aresetn,

  output reg                      dout,
  output reg [NBITS-1:0]          error
);
 
  localparam integer MAX = 2**NBITS - 1;
  // din and aresetn are synchronous to aclk, a slower clock derived from the
  // same source as clk. Registering them in the aclk domain first gives the
  // route from their source a full aclk cycle; only a short hop into clk
  // remains.
  reg aresetn_aclk;
  reg aresetn_reg;
  reg [NBITS-1:0] din_aclk;
  reg [NBITS-1:0] din_reg;
  reg [NBITS-1:0] error_0;
  reg [NBITS-1:0] error_1;
  
  always @(posedge aclk) begin
    aresetn_aclk <= aresetn;
    din_aclk <= din;
  end

  always @(posedge clk) begin
    aresetn_reg <= aresetn_aclk;
    din_reg <= din_aclk;
    error_1 <= error + MAX - din_reg;
    error_0 <= error - din_reg;
  end

  always @(posedge clk) begin
    if (~aresetn_reg) begin
      dout <= 0;
    end else begin
      dout <= (din_reg >= error);
    end
  end

  always @(posedge clk) begin
    if (~aresetn_reg) begin
      error <= 0;
    end else if (dout) begin
      error <= error_1;
    end else begin
      error <= error_0;
    end
  end

endmodule
