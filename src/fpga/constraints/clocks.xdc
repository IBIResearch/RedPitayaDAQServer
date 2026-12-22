create_clock -period 8.000 -name adc_clk [get_ports adc_clk_p_i]
set_input_jitter adc_clk 0.080

set_input_delay -clock adc_clk -max 3.400 [get_ports {adc_dat_a_i[*]}]
set_input_delay -clock adc_clk -max 3.400 [get_ports {adc_dat_b_i[*]}]

# Clock from the previous board in a daisy chain (slave mode)
create_clock -period 8.000 -name daisy_clk [get_ports daisy_clk_i_clk_p]
set_input_jitter daisy_clk 0.080

# clk_wiz_0 runs from adc_clk on a primary, from daisy_clk on a secondary and from
# clk_fpga_1 (FCLK_CLK1 of the PS) on a standalone board (clk_supervisor), so the
# clock trees are never timed against each other (clk_fpga_1: clk_wiz_impl.xdc).
# On a secondary and on a standalone board, adc_clk returns from the ADC with a phase set by board delays.
set_clock_groups -name master_slave_clocks -physically_exclusive \
  -group [get_clocks -include_generated_clocks adc_clk] \
  -group [get_clocks -include_generated_clocks daisy_clk]

set_false_path -from [get_clocks clk_fpga_0] -to [get_clocks adc_clk]
set_false_path -from [get_clocks adc_clk] -to [get_clocks clk_fpga_0]
