# Clock supervisor / AXI guard
# Two-flop synchronizers into the FCLK_CLK0 domain (lock, activity, pin, interconnect reset)
set_false_path -to [get_cells -hier -filter {NAME =~ *clk_supervisor*_meta_reg*}]
# Latched role: only changes while the MMCMs are held in reset
set_false_path -from [get_cells -hier -filter {NAME =~ *clk_supervisor*/clk_in_sel_reg* || NAME =~ *clk_supervisor*/sata_clk_sel_reg* || NAME =~ *clk_supervisor*/is_primary_reg*}]
# Clock state into the clk_internal domain (synchronized in the DAC interface and in rst_ps7_0_125M)
set_false_path -from [get_cells -hier -filter {NAME =~ *clk_supervisor*/clk_ok_reg*}]
# Reset request into rst_ps7_0_125M (proc_sys_reset synchronizes ext_reset_in itself)
set_false_path -from [get_cells -hier -filter {NAME =~ *clk_supervisor*/ic_ext_resetn_reg*}]
