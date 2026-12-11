# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "PDM_BUFFER_ADRESS_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "PDM_BUFFER_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "PDM_DATA_WIDTH" -parent ${Page_0}


}

proc update_PARAM_VALUE.PDM_BUFFER_ADRESS_WIDTH { PARAM_VALUE.PDM_BUFFER_ADRESS_WIDTH } {
	# Procedure called to update PDM_BUFFER_ADRESS_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.PDM_BUFFER_ADRESS_WIDTH { PARAM_VALUE.PDM_BUFFER_ADRESS_WIDTH } {
	# Procedure called to validate PDM_BUFFER_ADRESS_WIDTH
	return true
}

proc update_PARAM_VALUE.PDM_BUFFER_WIDTH { PARAM_VALUE.PDM_BUFFER_WIDTH } {
	# Procedure called to update PDM_BUFFER_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.PDM_BUFFER_WIDTH { PARAM_VALUE.PDM_BUFFER_WIDTH } {
	# Procedure called to validate PDM_BUFFER_WIDTH
	return true
}

proc update_PARAM_VALUE.PDM_DATA_WIDTH { PARAM_VALUE.PDM_DATA_WIDTH } {
	# Procedure called to update PDM_DATA_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.PDM_DATA_WIDTH { PARAM_VALUE.PDM_DATA_WIDTH } {
	# Procedure called to validate PDM_DATA_WIDTH
	return true
}


proc update_MODELPARAM_VALUE.PDM_BUFFER_WIDTH { MODELPARAM_VALUE.PDM_BUFFER_WIDTH PARAM_VALUE.PDM_BUFFER_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.PDM_BUFFER_WIDTH}] ${MODELPARAM_VALUE.PDM_BUFFER_WIDTH}
}

proc update_MODELPARAM_VALUE.PDM_DATA_WIDTH { MODELPARAM_VALUE.PDM_DATA_WIDTH PARAM_VALUE.PDM_DATA_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.PDM_DATA_WIDTH}] ${MODELPARAM_VALUE.PDM_DATA_WIDTH}
}

proc update_MODELPARAM_VALUE.PDM_BUFFER_ADRESS_WIDTH { MODELPARAM_VALUE.PDM_BUFFER_ADRESS_WIDTH PARAM_VALUE.PDM_BUFFER_ADRESS_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.PDM_BUFFER_ADRESS_WIDTH}] ${MODELPARAM_VALUE.PDM_BUFFER_ADRESS_WIDTH}
}

