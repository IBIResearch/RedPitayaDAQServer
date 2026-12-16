# Clock supervisor / AXI guard
# Two-flop synchronizers into the FCLK_CLK0 domain (lock, activity, pin, interconnect reset)
set_false_path -to [get_cells -hier -filter {NAME =~ *clk_supervisor*_meta_reg*}]
# Latched clock select: only changes while the MMCMs are held in reset
set_false_path -from [get_cells -hier -filter {NAME =~ *clk_supervisor*/clk_in_sel_reg*}]
# Reset request into rst_ps7_0_125M (proc_sys_reset synchronizes ext_reset_in itself)
set_false_path -from [get_cells -hier -filter {NAME =~ *clk_supervisor*/ic_ext_resetn_reg*}]
