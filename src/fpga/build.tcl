
################################################################
# This is the script for rebuilding the project.
# Please run the IP core generation first.
################################################################

if { $argc == 0 } {
	set part_name "xc7z010clg400-1"
} else {
	set part_name [lindex $argv 0]
}

# Create project
create_project RedPitayaDAQServer build/fpga/$part_name/firmware -part $part_name

# Suppress warnings for long filenames, since we are using Linux only
set_msg_config -id {BD 41-1753} -suppress

# Add HDL
add_files -scan_for_includes src/fpga/hdl

# Add constraints
add_files -fileset constrs_1 src/fpga/constraints/

# Import IPs
set_property ip_repo_paths build/fpga/$part_name/cores [current_project]
update_ip_catalog

# Recreate blockdesign
source src/fpga/bd/signal_calib.tcl
source src/fpga/bd/signal_ramp.tcl
source src/fpga/bd/waveform_gen.tcl
source src/fpga/bd/hbridgewaveform.tcl
source src/fpga/bd/bd.tcl

# Create HDL wrapper for blockdesign
make_wrapper -files [get_files build/fpga/$part_name/firmware/RedPitayaDAQServer.srcs/sources_1/bd/system/system.bd] -top
add_files -norecurse build/fpga/$part_name/firmware/RedPitayaDAQServer.srcs/sources_1/bd/system/hdl/system_wrapper.v
set_property top system_wrapper [current_fileset]
update_compile_order -fileset sources_1

# The clocking wizards' own constraints define primary clocks on their inputs.
# Those inputs are driven from inside the design, so these definitions would
# replace adc_clk and daisy_clk. src/fpga/constraints/clocks.xdc defines the
# clocks at the board pins instead.
generate_target all [get_files system.bd]
set_property IS_ENABLED false [get_files -all -of_objects [get_files system.bd] {system_clk_wiz_0_0.xdc system_clk_wiz_1_0.xdc}]
set_property USED_IN_SYNTHESIS false [get_files clk_wiz_impl.xdc]

# The default implementation leaves setup and hold violations on clock
# crossings and on xc7z010, where the design fills most slices.
# Explore directives, post-route optimization with hold fixing and the
# rerouting in post_route.tcl resolve most of them.
set_property strategy Performance_ExplorePostRoutePhysOpt [get_runs impl_1]
set_property STEPS.POST_ROUTE_PHYS_OPT_DESIGN.ARGS.DIRECTIVE ExploreWithAggressiveHoldFix [get_runs impl_1]
set_property STEPS.POST_ROUTE_PHYS_OPT_DESIGN.TCL.POST [file normalize src/fpga/post_route.tcl] [get_runs impl_1]

# Enable creation of .bin file
set_property STEPS.WRITE_BITSTREAM.ARGS.BIN_FILE true [get_runs impl_1]
