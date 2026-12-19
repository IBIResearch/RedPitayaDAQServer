# Turns the hardware descriptions of image/hw/export_ps.tcl into the system device tree
# and ps7_init.c/h in image/hw/sdt. Both parts must give the same ps7_init.c: one FSBL
# serves xc7z010 and xc7z020.
#
# Usage (Vivado 2025.1, from the repository root, after export_ps.tcl):
#   sdtgen image/hw/sdt.tcl
set here   [file dirname [file normalize [info script]]]
set outdir [file normalize $here/../../build/hw-export]
set parts  {xc7z010clg400-1 xc7z020clg400-1}

foreach part $parts {
  file delete -force $outdir/sdt_$part
  sdtgen set_dt_param -xsa $outdir/ps7_$part.xsa -dir $outdir/sdt_$part
  sdtgen generate_sdt
  # The next part needs a fresh session state; without this its ps7_init files are missing.
  hsi::close_hw_design [hsi::current_hw_design]
}

proc read_file {path} {
  set f [open $path]
  set data [read $f]
  close $f
  return $data
}
set a [read_file $outdir/sdt_[lindex $parts 0]/ps7_init.c]
set b [read_file $outdir/sdt_[lindex $parts 1]/ps7_init.c]
if {$a ne $b} {
  error "ps7_init.c differs between [lindex $parts 0] and [lindex $parts 1]"
}

set src $outdir/sdt_[lindex $parts 0]
set dst $here/sdt
file delete -force $dst
file mkdir $dst
file copy $src/include $dst/include
# sdtgen writes some files with CRLF; the repository keeps LF.
foreach name {system-top.dts pcw.dtsi pl.dtsi skeleton.dtsi zynq-7000.dtsi ps7_init.c ps7_init.h} {
  set f [open $dst/$name w]
  fconfigure $f -translation lf
  puts -nonewline $f [read_file $src/$name]
  close $f
}
