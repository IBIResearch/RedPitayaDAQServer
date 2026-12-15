# Replaces the property setting from the clocking wizards' constraint files,
# which build.tcl disables. Implementation only: the MMCM cells do not exist
# during top-level synthesis, where the clocking wizards are black boxes.
set_property PHASESHIFT_MODE WAVEFORM [get_cells {system_i/clk_wiz_0/inst/mmcm_adv_inst system_i/clk_wiz_1/inst/mmcm_adv_inst}]
