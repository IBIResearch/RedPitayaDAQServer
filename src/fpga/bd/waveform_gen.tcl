
################################################################
# This is a generated script based on design: waveform_gen
#
# Though there are limitations about the generated script,
# the main purpose of this utility is to make learning
# IP Integrator Tcl commands easier.
################################################################

namespace eval _tcl {
proc get_script_folder {} {
   set script_path [file normalize [info script]]
   set script_folder [file dirname $script_path]
   return $script_folder
}
}
variable script_folder
set script_folder [_tcl::get_script_folder]

################################################################
# Check if script is running in correct Vivado version.
################################################################
set scripts_vivado_version 2025.1
set current_vivado_version [version -short]

if { [string first $scripts_vivado_version $current_vivado_version] == -1 } {
   puts ""
   if { [string compare $scripts_vivado_version $current_vivado_version] > 0 } {
      catch {common::send_gid_msg -ssname BD::TCL -id 2042 -severity "ERROR" " This script was generated using Vivado <$scripts_vivado_version> and is being run in <$current_vivado_version> of Vivado. Sourcing the script failed since it was created with a future version of Vivado."}

   } else {
     catch {common::send_gid_msg -ssname BD::TCL -id 2041 -severity "ERROR" "This script was generated using Vivado <$scripts_vivado_version> and is being run in <$current_vivado_version> of Vivado. Please run the script in Vivado <$scripts_vivado_version> then open the design in Vivado <$current_vivado_version>. Upgrade the design by running \"Tools => Report => Report IP Status...\", then run write_bd_tcl to create an updated script."}

   }

   return 1
}

################################################################
# START
################################################################

# To test this script, run the following commands from Vivado Tcl console:
# source waveform_gen_script.tcl

# If there is no project opened, this script will create a
# project, but make sure you do not have an existing project
# <./myproj/project_1.xpr> in the current working folder.

set list_projs [get_projects -quiet]
if { $list_projs eq "" } {
   create_project project_1 myproj -part xc7z010clg400-1
}


# CHANGE DESIGN NAME HERE
variable design_name
set design_name waveform_gen

# If you do not already have an existing IP Integrator design open,
# you can create a design using the following command:
#    create_bd_design $design_name

# Creating design if needed
set errMsg ""
set nRet 0

set cur_design [current_bd_design -quiet]
set list_cells [get_bd_cells -quiet]

if { ${design_name} eq "" } {
   # USE CASES:
   #    1) Design_name not set

   set errMsg "Please set the variable <design_name> to a non-empty value."
   set nRet 1

} elseif { ${cur_design} ne "" && ${list_cells} eq "" } {
   # USE CASES:
   #    2): Current design opened AND is empty AND names same.
   #    3): Current design opened AND is empty AND names diff; design_name NOT in project.
   #    4): Current design opened AND is empty AND names diff; design_name exists in project.

   if { $cur_design ne $design_name } {
      common::send_gid_msg -ssname BD::TCL -id 2001 -severity "INFO" "Changing value of <design_name> from <$design_name> to <$cur_design> since current design is empty."
      set design_name [get_property NAME $cur_design]
   }
   common::send_gid_msg -ssname BD::TCL -id 2002 -severity "INFO" "Constructing design in IPI design <$cur_design>..."

} elseif { ${cur_design} ne "" && $list_cells ne "" && $cur_design eq $design_name } {
   # USE CASES:
   #    5) Current design opened AND has components AND same names.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 1
} elseif { [get_files -quiet ${design_name}.bd] ne "" } {
   # USE CASES: 
   #    6) Current opened design, has components, but diff names, design_name exists in project.
   #    7) No opened design, design_name exists in project.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 2

} else {
   # USE CASES:
   #    8) No opened design, design_name not in project.
   #    9) Current opened design, has components, but diff names, design_name not in project.

   common::send_gid_msg -ssname BD::TCL -id 2003 -severity "INFO" "Currently there is no design <$design_name> in project, so creating one..."

   create_bd_design $design_name

   common::send_gid_msg -ssname BD::TCL -id 2004 -severity "INFO" "Making design <$design_name> as current_bd_design."
   current_bd_design $design_name

}

common::send_gid_msg -ssname BD::TCL -id 2005 -severity "INFO" "Currently the variable <design_name> is equal to \"$design_name\"."

if { $nRet != 0 } {
   catch {common::send_gid_msg -ssname BD::TCL -id 2006 -severity "ERROR" $errMsg}
   return $nRet
}

set bCheckIPsPassed 1
##################################################################
# CHECK IPs
##################################################################
set bCheckIPs 1
if { $bCheckIPs == 1 } {
   set list_check_ips "\ 
xilinx.com:ip:dds_compiler:6.0\
jbeuke:user:signal_generator:1.0\
xilinx.com:ip:util_vector_logic:2.0\
xilinx.com:ip:xlslice:1.0\
"

   set list_ips_missing ""
   common::send_gid_msg -ssname BD::TCL -id 2011 -severity "INFO" "Checking if the following IPs exist in the project's IP catalog: $list_check_ips ."

   foreach ip_vlnv $list_check_ips {
      set ip_obj [get_ipdefs -all $ip_vlnv]
      if { $ip_obj eq "" } {
         lappend list_ips_missing $ip_vlnv
      }
   }

   if { $list_ips_missing ne "" } {
      catch {common::send_gid_msg -ssname BD::TCL -id 2012 -severity "ERROR" "The following IPs are not found in the IP Catalog:\n  $list_ips_missing\n\nResolution: Please add the repository containing the IP(s) to the project." }
      set bCheckIPsPassed 0
   }

}

##################################################################
# CHECK Modules
##################################################################
set bCheckModules 1
if { $bCheckModules == 1 } {
   set list_check_mods "\ 
chirp_pinc\
component_mult\
"

   set list_mods_missing ""
   common::send_gid_msg -ssname BD::TCL -id 2020 -severity "INFO" "Checking if the following modules exist in the project's sources: $list_check_mods ."

   foreach mod_vlnv $list_check_mods {
      if { [can_resolve_reference $mod_vlnv] == 0 } {
         lappend list_mods_missing $mod_vlnv
      }
   }

   if { $list_mods_missing ne "" } {
      catch {common::send_gid_msg -ssname BD::TCL -id 2021 -severity "ERROR" "The following module(s) are not found in the project: $list_mods_missing" }
      common::send_gid_msg -ssname BD::TCL -id 2022 -severity "INFO" "Please add source files for the missing module(s) above."
      set bCheckIPsPassed 0
   }
}

if { $bCheckIPsPassed != 1 } {
  common::send_gid_msg -ssname BD::TCL -id 2023 -severity "WARNING" "Will not continue with creation of design due to the error(s) above."
  return 3
}

##################################################################
# DESIGN PROCs
##################################################################



# Procedure to create entire design; Provide argument to make
# procedure reusable. If parentCell is "", will use root.
proc create_root_design { parentCell } {

  variable script_folder
  variable design_name

  if { $parentCell eq "" } {
     set parentCell [get_bd_cells /]
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj


  # Create interface ports

  # Create ports
  set aclk [ create_bd_port -dir I -type clk -freq_hz 125000000 aclk ]
  set_property -dict [ list \
   CONFIG.ASSOCIATED_RESET {aresetn} \
 ] $aclk
  set amplitude [ create_bd_port -dir I -from 15 -to 0 -type data amplitude ]
  set aresetn [ create_bd_port -dir I -type rst aresetn ]
  set cfg_data [ create_bd_port -dir I -from 47 -to 0 cfg_data ]
  set chirp_cfg [ create_bd_port -dir I -from 63 -to 0 chirp_cfg ]
  set freq [ create_bd_port -dir I -from 47 -to 0 freq ]
  set m_axis_data_tvalid_1 [ create_bd_port -dir O m_axis_data_tvalid_1 ]
  set phase [ create_bd_port -dir I -from 47 -to 0 phase ]
  set resync [ create_bd_port -dir I resync ]
  set wave [ create_bd_port -dir O -from 15 -to 0 -type data wave ]

  # Create instance: chirp_pinc_0, and set properties
  set block_name chirp_pinc
  set block_cell_name chirp_pinc_0
  if { [catch {set chirp_pinc_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $chirp_pinc_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: component_mult_0, and set properties
  set block_name component_mult
  set block_cell_name component_mult_0
  if { [catch {set component_mult_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $component_mult_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: dds_compiler_A_channel_1, and set properties
  set dds_compiler_A_channel_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:dds_compiler:6.0 dds_compiler_A_channel_1 ]
  set_property -dict [list \
    CONFIG.Amplitude_Mode {Unit_Circle} \
    CONFIG.DATA_Has_TLAST {Not_Required} \
    CONFIG.DDS_Clock_Rate {125} \
    CONFIG.DSP48_Use {Minimal} \
    CONFIG.Frequency_Resolution {0.4} \
    CONFIG.Has_ACLKEN {false} \
    CONFIG.Has_ARESETn {true} \
    CONFIG.Has_Phase_Out {true} \
    CONFIG.Has_TREADY {false} \
    CONFIG.Latency {8} \
    CONFIG.Latency_Configuration {Configurable} \
    CONFIG.M_DATA_Has_TUSER {Not_Required} \
    CONFIG.M_PHASE_Has_TUSER {Not_Required} \
    CONFIG.Memory_Type {Block_ROM} \
    CONFIG.Noise_Shaping {Taylor_Series_Corrected} \
    CONFIG.Optimization_Goal {Auto} \
    CONFIG.Output_Frequency1 {0} \
    CONFIG.Output_Selection {Sine_and_Cosine} \
    CONFIG.Output_Width {16} \
    CONFIG.PINC1 {0} \
    CONFIG.POFF1 {0} \
    CONFIG.Parameter_Entry {Hardware_Parameters} \
    CONFIG.PartsPresent {Phase_Generator_and_SIN_COS_LUT} \
    CONFIG.Phase_Increment {Programmable} \
    CONFIG.Phase_Offset_Angles1 {0} \
    CONFIG.Phase_Width {48} \
    CONFIG.Phase_offset {Programmable} \
    CONFIG.Resync {false} \
    CONFIG.S_PHASE_Has_TUSER {Not_Required} \
    CONFIG.Spurious_Free_Dynamic_Range {45} \
  ] $dds_compiler_A_channel_1


  # Create instance: signal_generator_0, and set properties
  set signal_generator_0 [ create_bd_cell -type ip -vlnv jbeuke:user:signal_generator:1.0 signal_generator_0 ]
  set_property -dict [list \
    CONFIG.AXIS_TDATA_PHASE_WIDTH {48} \
    CONFIG.CFG_DATA_WIDTH {48} \
    CONFIG.DAC_WIDTH {15} \
  ] $signal_generator_0


  # Create instance: util_vector_logic_0, and set properties
  set util_vector_logic_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_vector_logic:2.0 util_vector_logic_0 ]
  set_property -dict [list \
    CONFIG.C_OPERATION {not} \
    CONFIG.C_SIZE {1} \
  ] $util_vector_logic_0


  # Create instance: util_vector_logic_1, and set properties
  set util_vector_logic_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_vector_logic:2.0 util_vector_logic_1 ]
  set_property CONFIG.C_SIZE {1} $util_vector_logic_1


  # Create instance: cos_slice, and set properties
  set cos_slice [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 cos_slice ]
  set_property -dict [list \
    CONFIG.DIN_FROM {15} \
    CONFIG.DIN_TO {0} \
    CONFIG.DIN_WIDTH {32} \
  ] $cos_slice

  # Create instance: iq_mode_slice, and set properties
  set iq_mode_slice [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 iq_mode_slice ]
  set_property -dict [list \
    CONFIG.DIN_FROM {16} \
    CONFIG.DIN_TO {16} \
    CONFIG.DIN_WIDTH {48} \
  ] $iq_mode_slice

  # Create instance: q_slice, and set properties
  set q_slice [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 q_slice ]
  set_property -dict [list \
    CONFIG.DIN_FROM {47} \
    CONFIG.DIN_TO {32} \
    CONFIG.DIN_WIDTH {48} \
  ] $q_slice

  # Create instance: sin_slice, and set properties
  set sin_slice [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 sin_slice ]
  set_property -dict [list \
    CONFIG.DIN_FROM {31} \
    CONFIG.DIN_TO {16} \
    CONFIG.DIN_WIDTH {32} \
  ] $sin_slice


  # Create interface connections
  connect_bd_intf_net -intf_net chirp_pinc_0_m_axis [get_bd_intf_pins chirp_pinc_0/m_axis] [get_bd_intf_pins dds_compiler_A_channel_1/S_AXIS_CONFIG]
  connect_bd_intf_net -intf_net dds_compiler_A_channel_1_M_AXIS_PHASE [get_bd_intf_pins dds_compiler_A_channel_1/M_AXIS_PHASE] [get_bd_intf_pins signal_generator_0/s_axis_phase]

  # Create port connections
  connect_bd_net -net amplitude_A_channel_1_slice1_Dout  [get_bd_ports amplitude] \
  [get_bd_pins component_mult_0/amplitude]
  connect_bd_net -net aresetn_1  [get_bd_ports aresetn] \
  [get_bd_pins signal_generator_0/aresetn] \
  [get_bd_pins util_vector_logic_1/Op2]
  connect_bd_net -net chirp_cfg_1  [get_bd_ports chirp_cfg] \
  [get_bd_pins chirp_pinc_0/chirp_cfg]
  connect_bd_net -net clk_wiz_0_clk_internal  [get_bd_ports aclk] \
  [get_bd_pins chirp_pinc_0/aclk] \
  [get_bd_pins component_mult_0/clk] \
  [get_bd_pins dds_compiler_A_channel_1/aclk] \
  [get_bd_pins signal_generator_0/clk]
  connect_bd_net -net cos_slice_Dout  [get_bd_pins cos_slice/Dout] \
  [get_bd_pins component_mult_0/cos_in]
  connect_bd_net -net dds_compiler_A_channel_1_m_axis_data_tdata  [get_bd_pins dds_compiler_A_channel_1/m_axis_data_tdata] \
  [get_bd_pins cos_slice/Din] \
  [get_bd_pins sin_slice/Din]
  connect_bd_net -net dds_compiler_A_channel_1_m_axis_data_tvalid  [get_bd_pins dds_compiler_A_channel_1/m_axis_data_tvalid] \
  [get_bd_pins component_mult_0/valid] \
  [get_bd_pins signal_generator_0/s_axis_tvalid]
  connect_bd_net -net freq_1  [get_bd_ports freq] \
  [get_bd_pins chirp_pinc_0/pinc0]
  connect_bd_net -net component_mult_0_wave  [get_bd_pins component_mult_0/wave] \
  [get_bd_ports wave]
  connect_bd_net -net iq_mode_slice_Dout  [get_bd_pins iq_mode_slice/Dout] \
  [get_bd_pins component_mult_0/iq_mode]
  connect_bd_net -net phase_1  [get_bd_ports phase] \
  [get_bd_pins chirp_pinc_0/poff]
  connect_bd_net -net phase_A_channel_1_slice1_Dout  [get_bd_ports cfg_data] \
  [get_bd_pins iq_mode_slice/Din] \
  [get_bd_pins q_slice/Din] \
  [get_bd_pins signal_generator_0/cfg_data]
  connect_bd_net -net q_slice_Dout  [get_bd_pins q_slice/Dout] \
  [get_bd_pins component_mult_0/q]
  connect_bd_net -net resync_1  [get_bd_ports resync] \
  [get_bd_pins util_vector_logic_0/Op1]
  connect_bd_net -net signal_generator_0_m_axis_tdata  [get_bd_pins signal_generator_0/m_axis_tdata] \
  [get_bd_pins component_mult_0/x]
  connect_bd_net -net signal_generator_0_m_axis_tvalid  [get_bd_pins signal_generator_0/m_axis_tvalid] \
  [get_bd_ports m_axis_data_tvalid_1]
  connect_bd_net -net util_vector_logic_0_Res  [get_bd_pins util_vector_logic_0/Res] \
  [get_bd_pins util_vector_logic_1/Op1]
  connect_bd_net -net sin_slice_Dout  [get_bd_pins sin_slice/Dout] \
  [get_bd_pins signal_generator_0/s_axis_tdata]
  connect_bd_net -net util_vector_logic_1_Res  [get_bd_pins util_vector_logic_1/Res] \
  [get_bd_pins chirp_pinc_0/aresetn] \
  [get_bd_pins dds_compiler_A_channel_1/aresetn]

  # Create address segments


  # Restore current instance
  current_bd_instance $oldCurInst

  validate_bd_design
  save_bd_design
}
# End of create_root_design()


##################################################################
# MAIN FLOW
##################################################################

create_root_design ""


