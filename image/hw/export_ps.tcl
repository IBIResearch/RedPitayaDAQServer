# Exports the configuration of the Zynq processing system (PS7) as a hardware
# description (.xsa, no bitstream) for xc7z010 and xc7z020. image/hw/sdt.tcl turns it
# into image/hw/sdt, the input of the FSBL build.
#
# The PS7 cell gets the board preset red_pitaya.xml (DDR, MIO, clocks), then the
# PL-facing settings of the DAQ design (src/fpga/bd/bd.tcl): M_AXI_GP0, M_AXI_GP1,
# S_AXI_HP0 with 64 bits, FCLK0 at 50 MHz, direct interrupts. The server sets up FCLK1.
#
# Usage (Vivado 2025.1, from the repository root):
#   vivado -mode batch -nojournal -nolog -source image/hw/export_ps.tcl
# Output: build/hw-export/ps7_<part>.xsa
set here   [file dirname [file normalize [info script]]]
set root   [file normalize $here/../..]
set preset $here/red_pitaya.xml
set outdir $root/build/hw-export
file mkdir $outdir

foreach part {xc7z010clg400-1 xc7z020clg400-1} {
  set proj $outdir/project_$part
  file delete -force $proj
  create_project -part $part ps7 $proj
  create_bd_design system
  set ps [create_bd_cell -type ip -vlnv xilinx.com:ip:processing_system7:5.5 ps]
  set_property CONFIG.PCW_IMPORT_BOARD_PRESET $preset $ps
  set_property -dict [list \
    CONFIG.PCW_USE_M_AXI_GP0 1 CONFIG.PCW_USE_M_AXI_GP1 1 \
    CONFIG.PCW_USE_S_AXI_HP0 1 CONFIG.PCW_S_AXI_HP0_DATA_WIDTH 64 \
    CONFIG.PCW_EN_CLK0_PORT 1 CONFIG.PCW_FPGA_FCLK0_ENABLE 1 \
    CONFIG.PCW_FPGA0_PERIPHERAL_FREQMHZ 50 CONFIG.PCW_FCLK_CLK0_BUF TRUE \
    CONFIG.PCW_IRQ_F2P_MODE DIRECT CONFIG.PCW_USE_FABRIC_INTERRUPT 0 \
  ] $ps
  # The preset must have taken effect; Vivado ignores a preset it cannot read.
  foreach {key expected} {PCW_UIPARAM_DDR_PARTNO {MT41J256M16 RE-125} PCW_UIPARAM_DDR_BUS_WIDTH {16 Bit} PCW_UART0_PERIPHERAL_ENABLE 1 PCW_SD0_PERIPHERAL_ENABLE 1 PCW_ENET0_PERIPHERAL_ENABLE 1} {
    set actual [get_property CONFIG.$key $ps]
    if {$actual ne $expected} {
      error "$key is '$actual', expected '$expected' from $preset"
    }
  }
  apply_bd_automation -rule xilinx.com:bd_rule:processing_system7 \
    -config {make_external {FIXED_IO, DDR} Master Disable Slave Disable} $ps
  # Clock the enabled AXI ports, so that the design validates.
  foreach p [get_bd_pins -quiet ps/*ACLK] {
    connect_bd_net [get_bd_pins ps/FCLK_CLK0] $p
  }
  validate_bd_design
  save_bd_design
  set bd [get_files system.bd]
  generate_target all $bd
  add_files -norecurse [make_wrapper -files $bd -top]
  update_compile_order -fileset sources_1
  write_hw_platform -fixed -force -file $outdir/ps7_$part.xsa
  close_project
}
