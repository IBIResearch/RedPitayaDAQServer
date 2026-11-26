# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "FRAC" -parent ${Page_0}


}

proc update_PARAM_VALUE.FRAC { PARAM_VALUE.FRAC } {
	# Procedure called to update FRAC when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.FRAC { PARAM_VALUE.FRAC } {
	# Procedure called to validate FRAC
	return true
}


proc update_MODELPARAM_VALUE.FRAC { MODELPARAM_VALUE.FRAC PARAM_VALUE.FRAC } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.FRAC}] ${MODELPARAM_VALUE.FRAC}
}

