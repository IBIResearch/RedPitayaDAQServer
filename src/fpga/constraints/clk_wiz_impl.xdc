# Replaces the property setting from the clocking wizards' constraint files,
# which build.tcl disables. Implementation only: the MMCM cells do not exist
# during top-level synthesis, where the clocking wizards are black boxes.
set_property PHASESHIFT_MODE WAVEFORM [get_cells {system_i/clk_wiz_0/inst/mmcm_adv_inst system_i/clk_wiz_1/inst/mmcm_adv_inst}]

# Standalone clock against the clocks of a primary and a secondary, see clocks.xdc. The PS
# clocks do not exist during top-level synthesis either.
set_clock_groups -name standalone_clock -physically_exclusive \
  -group [get_clocks -include_generated_clocks clk_fpga_1] \
  -group [get_clocks -include_generated_clocks {adc_clk daisy_clk}]
