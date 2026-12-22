/**
 * $Id: red_pitaya_dfilt1.v 964 2014-01-24 12:58:17Z matej.oblak $
 *
 * @brief Red Pitaya equalization filter.
 *
 * @Author Matej Oblak
 *
 * (c) Red Pitaya  http://www.redpitaya.com
 *
 * This part of code is written in Verilog hardware description language (HDL).
 * Please visit http://en.wikipedia.org/wiki/Verilog
 * for more details on the language used herein.
 */

/**
 * GENERAL DESCRIPTION:
 *
 * Filter to equalize input analog chain. 
 *
 * The output has two fraction bits: 16 bits with the weight of one ADC code at bit 2.
 * It is limited to +-32764, the range of the ADC codes -8191 to 8191.
 *
 */

module red_pitaya_dfilt1 (
   // ADC
   input                 adc_clk_i       ,  //!< ADC clock
   input                 adc_rstn_i      ,  //!< ADC reset - active low
   input      [ 14-1: 0] adc_dat_i       ,  //!< ADC data
   output     [ 16-1: 0] adc_dat_o       ,  //!< filtered data, ADC code * 4

   // configuration
   input      [ 18-1: 0] cfg_aa_i        ,  //!< config AA coefficient
   input      [ 25-1: 0] cfg_bb_i        ,  //!< config BB coefficient
   input      [ 25-1: 0] cfg_kk_i        ,  //!< config KK coefficient
   input      [ 25-1: 0] cfg_pp_i           //!< config PP coefficient
);

//---------------------------------------------------------------------------------
//  register configuration - timing improvements

reg  [ 18-1: 0] cfg_aa_r  ;
reg  [ 25-1: 0] cfg_bb_r  ;
reg  [ 25-1: 0] cfg_kk_r  ;
reg  [ 25-1: 0] cfg_pp_r  ;

always @(posedge adc_clk_i) begin
   cfg_aa_r <= cfg_aa_i ;
   cfg_bb_r <= cfg_bb_i ;
   cfg_kk_r <= cfg_kk_i ;
   cfg_pp_r <= cfg_pp_i ;
end

//---------------------------------------------------------------------------------
//  FIR

wire [ 39-1: 0] bb_mult   ;
wire [ 33-1: 0] r2_sum    ;
reg  [ 33-1: 0] r1_reg    ;
reg  [ 23-1: 0] r2_reg    ;
reg  [ 10-1: 0] r2_rem    ;
reg  [ 32-1: 0] r01_reg   ;
reg  [ 28-1: 0] r02_reg   ;


assign bb_mult = $signed(adc_dat_i) * $signed(cfg_bb_r);
// The bits cut off from r2 are added to the next sample: IIR 1 sums r2 over about
// 2^25 / AA samples, so a constant rounding error would grow to several ADC codes.
assign r2_sum  = $signed(r01_reg) + $signed(r1_reg) + $signed({1'b0, r2_rem});

always @(posedge adc_clk_i) begin
   if (adc_rstn_i == 1'b0) begin
      r1_reg  <= 33'h0 ;
      r2_reg  <= 23'h0 ;
      r2_rem  <= 10'h0 ;
      r01_reg <= 32'h0 ;
      r02_reg <= 28'h0 ;
   end
   else begin
      r1_reg  <= $signed(r02_reg) - $signed(r01_reg) ;
      r2_reg  <= r2_sum[33-1:10];
      r2_rem  <= r2_sum[10-1:0];
      r01_reg <= {adc_dat_i,18'h0};
      r02_reg <= bb_mult[39-2:10];
   end
end

//---------------------------------------------------------------------------------
//  IIR 1

// r3_p = r3_p + r2 * 2^25 - r3 * AA with r3 = r3_p[47:25]. The lower 25 bits stay in
// the sum: without them r3 could not settle closer than 2^25 / AA (about 1000) to its
// final value, several ADC codes. Written as P = C - A*B with the state in the P
// register, so the recursive loop fits into one DSP48 at 125 MHz.
wire [ 41-1: 0] aa_mult   ;
wire [ 23-1: 0] r23_sum   ;
reg  [ 48-1: 0] r3_p      ;
wire [ 23-1: 0] r3_reg = r3_p[48-1:25];

assign aa_mult = $signed(r3_reg) * $signed(cfg_aa_r);
assign r23_sum = r2_reg + r3_reg;

always @(posedge adc_clk_i) begin
   if (adc_rstn_i == 1'b0) begin
      r3_p  <= 48'h0 ;
   end
   else begin
      r3_p  <= {r23_sum, r3_p[25-1:0]} - {{7{aa_mult[41-1]}}, aa_mult};
   end
end

//---------------------------------------------------------------------------------
//  IIR 2

// r4 = r3 + r4 * PP / 2^16, rounded once, with two fraction bits; r3 has eight. The
// rounding constant 2^15 is added to r3, as 2^5 * 2^10: a third summand in r4_sum would
// need a second DSP48.
wire [ 42-1: 0] pp_mult   ;
wire [ 43-1: 0] r4_sum    ;
reg  [ 17-1: 0] r4_reg    ;
reg  [ 23-1: 0] r3_reg_r  ;

assign pp_mult = $signed(r4_reg) * $signed(cfg_pp_r);
assign r4_sum  = $signed({r3_reg_r, 10'h0}) + $signed(pp_mult);

always @(posedge adc_clk_i) begin
   if (adc_rstn_i == 1'b0) begin
      r3_reg_r <= 23'h0 ;
      r4_reg   <= 17'h0 ;
   end
   else begin
      r3_reg_r <= r3_reg + 23'd32 ;
      r4_reg   <= r4_sum[33-1:16] ;
   end
end

//---------------------------------------------------------------------------------
//  Scaling

localparam signed [19-1: 0] LIMIT = 19'sd32764 ;

wire [ 42-1: 0] kk_mult   ;
reg  [ 43-1: 0] kk_sum    ;
wire [ 19-1: 0] kk_round = kk_sum[43-1:24] ;
reg  [ 17-1: 0] r4_reg_r  ;
reg  [ 16-1: 0] r5_reg    ;

assign kk_mult = $signed(r4_reg_r) * $signed(cfg_kk_r);

always @(posedge adc_clk_i) begin
   if (adc_rstn_i == 1'b0) begin
      r4_reg_r <= 17'h0 ;
      kk_sum   <= 43'h0 ;
      r5_reg   <= 16'h0 ;
   end
   else begin
      r4_reg_r <= r4_reg ;
      kk_sum   <= $signed(kk_mult) + $signed(43'h800000) ;

      if ($signed(kk_round) > LIMIT)
         r5_reg <= LIMIT[16-1:0] ;
      else if ($signed(kk_round) < -LIMIT)
         r5_reg <= -LIMIT[16-1:0] ;
      else
         r5_reg <= kk_round[16-1:0] ;
   end
end

assign adc_dat_o = r5_reg ;

endmodule

