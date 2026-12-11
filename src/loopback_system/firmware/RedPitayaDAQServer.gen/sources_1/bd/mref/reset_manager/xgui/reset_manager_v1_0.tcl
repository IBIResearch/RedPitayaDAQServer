# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "ALIVE_SIGNAL_HIGH_TIME" -parent ${Page_0}
  ipgui::add_param $IPINST -name "ALIVE_SIGNAL_LOW_TIME" -parent ${Page_0}
  ipgui::add_param $IPINST -name "RAMWRITER_DELAY" -parent ${Page_0}


}

proc update_PARAM_VALUE.ALIVE_SIGNAL_HIGH_TIME { PARAM_VALUE.ALIVE_SIGNAL_HIGH_TIME } {
	# Procedure called to update ALIVE_SIGNAL_HIGH_TIME when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.ALIVE_SIGNAL_HIGH_TIME { PARAM_VALUE.ALIVE_SIGNAL_HIGH_TIME } {
	# Procedure called to validate ALIVE_SIGNAL_HIGH_TIME
	return true
}

proc update_PARAM_VALUE.ALIVE_SIGNAL_LOW_TIME { PARAM_VALUE.ALIVE_SIGNAL_LOW_TIME } {
	# Procedure called to update ALIVE_SIGNAL_LOW_TIME when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.ALIVE_SIGNAL_LOW_TIME { PARAM_VALUE.ALIVE_SIGNAL_LOW_TIME } {
	# Procedure called to validate ALIVE_SIGNAL_LOW_TIME
	return true
}

proc update_PARAM_VALUE.RAMWRITER_DELAY { PARAM_VALUE.RAMWRITER_DELAY } {
	# Procedure called to update RAMWRITER_DELAY when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.RAMWRITER_DELAY { PARAM_VALUE.RAMWRITER_DELAY } {
	# Procedure called to validate RAMWRITER_DELAY
	return true
}


proc update_MODELPARAM_VALUE.ALIVE_SIGNAL_LOW_TIME { MODELPARAM_VALUE.ALIVE_SIGNAL_LOW_TIME PARAM_VALUE.ALIVE_SIGNAL_LOW_TIME } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.ALIVE_SIGNAL_LOW_TIME}] ${MODELPARAM_VALUE.ALIVE_SIGNAL_LOW_TIME}
}

proc update_MODELPARAM_VALUE.ALIVE_SIGNAL_HIGH_TIME { MODELPARAM_VALUE.ALIVE_SIGNAL_HIGH_TIME PARAM_VALUE.ALIVE_SIGNAL_HIGH_TIME } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.ALIVE_SIGNAL_HIGH_TIME}] ${MODELPARAM_VALUE.ALIVE_SIGNAL_HIGH_TIME}
}

proc update_MODELPARAM_VALUE.RAMWRITER_DELAY { MODELPARAM_VALUE.RAMWRITER_DELAY PARAM_VALUE.RAMWRITER_DELAY } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.RAMWRITER_DELAY}] ${MODELPARAM_VALUE.RAMWRITER_DELAY}
}

