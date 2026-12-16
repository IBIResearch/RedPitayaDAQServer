# Builds the DAQ bitfile for one part in a single Vivado session:
# custom cores, block design, synthesis, implementation, bitstream and reports.
#
#   vivado -mode batch -nolog -nojournal -source scripts/build_fpga.tcl -tclargs xc7z010clg400-1
#
# Works on Linux and Windows. Removes and recreates build/fpga/<part>;
# synthesized IP is cached in build/ip_cache across builds.
# Results: bitfiles/daq_<part>.bit and build/fpga/<part>/reports/.

if { $argc == 0 } {
  set part_name "xc7z010clg400-1"
} else {
  set part_name [lindex $argv 0]
}

# All paths below are relative to the repository root.
cd [file dirname [file dirname [file normalize [info script]]]]

# The block design scripts only run in the Vivado version that wrote them;
# check up front, since bd.tcl reports a mismatch but does not stop build.tcl.
set fd [open src/fpga/bd/bd.tcl]
regexp {set scripts_vivado_version (\S+)} [read $fd] -> bd_version
close $fd
if { [string first $bd_version [version -short]] == -1 } {
  error "src/fpga/bd/*.tcl were written by Vivado $bd_version, this is Vivado [version -short]. Regenerate them with write_bd_tcl in this version first."
}

# Leave two cores free for other work. At most 6 jobs: each out-of-context IP
# run is a separate Vivado process needing 1-2 GB, and runs that cannot get
# memory fail with "out of memory" or hang.
if { [info exists ::env(NUMBER_OF_PROCESSORS)] } {
  set cores $::env(NUMBER_OF_PROCESSORS)
} else {
  set fd [open /proc/cpuinfo]
  set cores [regexp -all -line {^processor\s} [read $fd]]
  close $fd
}
set jobs [expr { min(6, max(1, $cores - 2)) }]
puts "Building $part_name with Vivado [version -short], $jobs jobs"

file delete -force build/fpga/$part_name

# Custom cores (scripts/core.tcl takes its arguments from argv).
foreach core_dir [lsort [glob -type d src/fpga/cores/*]] {
  set argv [list [file tail $core_dir] $part_name]
  set argc 2
  source scripts/core.tcl
}

# Project and block design; build.tcl leaves the project open.
set argv [list $part_name]
set argc 1
source src/fpga/build.tcl

# Reuse synthesized IP from earlier builds. The cache key covers each IP's
# configuration and source files, so changed IP is synthesized again.
set_property IP_OUTPUT_REPO [file normalize build/ip_cache] [current_project]
set_property IP_CACHE_PERMISSIONS {read write} [current_project]

# Windows limits paths to 260 characters; build.tcl hides the long-path warning.
if { $tcl_platform(platform) eq "windows" } {
  reset_msg_config -id {BD 41-1753} -suppress
}

proc run_and_check { run args } {
  global jobs
  launch_runs $run {*}$args -jobs $jobs
  wait_on_run $run
  if { [get_property PROGRESS [get_runs $run]] ne "100%" } {
    error "$run failed: [get_property STATUS [get_runs $run]]"
  }
}

run_and_check synth_1
run_and_check impl_1 -to_step write_bitstream

# Reports for comparing builds.
set report_dir build/fpga/$part_name/reports
file mkdir $report_dir
open_run impl_1
report_timing_summary -file $report_dir/timing_summary.txt
report_utilization -file $report_dir/utilization.txt
report_utilization -hierarchical -file $report_dir/utilization_hierarchical.txt
report_ip_status -file $report_dir/ip_status.txt
report_methodology -file $report_dir/methodology.txt

# Timing of the final design. The run's STATS.* properties are recorded before
# the post-route hook (src/fpga/post_route.tcl) and do not include its changes.
set rts [report_timing_summary -no_detailed_paths -return_string]
set rts [string range $rts [string first "Design Timing Summary" $rts] end]
if { ![regexp {WNS\(ns\)[^\n]*\n[ \t-]*\n\s*(\S+)\s+(\S+)\s+(\S+)\s+\S+\s+(\S+)\s+(\S+)\s+(\S+)} $rts -> wns tns wns_failing whs ths whs_failing] } {
  error "could not read the design timing summary"
}
set fd [open $report_dir/summary.txt w]
puts $fd "vivado [version -short]"
puts $fd "part   $part_name"
puts $fd "WNS    $wns ns ($wns_failing failing endpoints)"
puts $fd "TNS    $tns ns"
puts $fd "WHS    $whs ns ($whs_failing failing endpoints)"
puts $fd "THS    $ths ns"
close $fd

file mkdir bitfiles
file copy -force build/fpga/$part_name/firmware/RedPitayaDAQServer.runs/impl_1/system_wrapper.bit bitfiles/daq_$part_name.bit

if { $wns < 0 || $whs < 0 } {
  error "timing not met, see $report_dir/timing_summary.txt (bitfile written anyway)"
}
puts "Done: bitfiles/daq_$part_name.bit, reports in $report_dir"
