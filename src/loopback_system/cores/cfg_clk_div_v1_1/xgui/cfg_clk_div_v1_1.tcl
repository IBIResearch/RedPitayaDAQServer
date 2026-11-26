# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "CFG_DATA_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "CONFIGURABLE" -parent ${Page_0}
  ipgui::add_param $IPINST -name "N" -parent ${Page_0}
  ipgui::add_param $IPINST -name "WIDTH" -parent ${Page_0}


}

proc update_PARAM_VALUE.CFG_DATA_WIDTH { PARAM_VALUE.CFG_DATA_WIDTH } {
	# Procedure called to update CFG_DATA_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.CFG_DATA_WIDTH { PARAM_VALUE.CFG_DATA_WIDTH } {
	# Procedure called to validate CFG_DATA_WIDTH
	return true
}

proc update_PARAM_VALUE.CONFIGURABLE { PARAM_VALUE.CONFIGURABLE } {
	# Procedure called to update CONFIGURABLE when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.CONFIGURABLE { PARAM_VALUE.CONFIGURABLE } {
	# Procedure called to validate CONFIGURABLE
	return true
}

proc update_PARAM_VALUE.N { PARAM_VALUE.N } {
	# Procedure called to update N when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.N { PARAM_VALUE.N } {
	# Procedure called to validate N
	return true
}

proc update_PARAM_VALUE.WIDTH { PARAM_VALUE.WIDTH } {
	# Procedure called to update WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.WIDTH { PARAM_VALUE.WIDTH } {
	# Procedure called to validate WIDTH
	return true
}


proc update_MODELPARAM_VALUE.WIDTH { MODELPARAM_VALUE.WIDTH PARAM_VALUE.WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.WIDTH}] ${MODELPARAM_VALUE.WIDTH}
}

proc update_MODELPARAM_VALUE.N { MODELPARAM_VALUE.N PARAM_VALUE.N } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.N}] ${MODELPARAM_VALUE.N}
}

proc update_MODELPARAM_VALUE.CONFIGURABLE { MODELPARAM_VALUE.CONFIGURABLE PARAM_VALUE.CONFIGURABLE } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.CONFIGURABLE}] ${MODELPARAM_VALUE.CONFIGURABLE}
}

proc update_MODELPARAM_VALUE.CFG_DATA_WIDTH { MODELPARAM_VALUE.CFG_DATA_WIDTH PARAM_VALUE.CFG_DATA_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.CFG_DATA_WIDTH}] ${MODELPARAM_VALUE.CFG_DATA_WIDTH}
}

