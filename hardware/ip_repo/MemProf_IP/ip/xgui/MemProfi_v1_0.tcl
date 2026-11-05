# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "CACHE_LINE_SIZE_BYTES" -parent ${Page_0}
  ipgui::add_param $IPINST -name "NUM_SETS" -parent ${Page_0}

  ipgui::add_param $IPINST -name "C_CONFIG_AXI_DATA_WIDTH"
  ipgui::add_param $IPINST -name "C_CONFIG_AXI_ADDR_WIDTH"

}

proc update_PARAM_VALUE.CACHE_LINE_SIZE_BYTES { PARAM_VALUE.CACHE_LINE_SIZE_BYTES } {
	# Procedure called to update CACHE_LINE_SIZE_BYTES when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.CACHE_LINE_SIZE_BYTES { PARAM_VALUE.CACHE_LINE_SIZE_BYTES } {
	# Procedure called to validate CACHE_LINE_SIZE_BYTES
	return true
}

proc update_PARAM_VALUE.C_CONFIG_AXI_ADDR_WIDTH { PARAM_VALUE.C_CONFIG_AXI_ADDR_WIDTH } {
	# Procedure called to update C_CONFIG_AXI_ADDR_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_CONFIG_AXI_ADDR_WIDTH { PARAM_VALUE.C_CONFIG_AXI_ADDR_WIDTH } {
	# Procedure called to validate C_CONFIG_AXI_ADDR_WIDTH
	return true
}

proc update_PARAM_VALUE.C_CONFIG_AXI_DATA_WIDTH { PARAM_VALUE.C_CONFIG_AXI_DATA_WIDTH } {
	# Procedure called to update C_CONFIG_AXI_DATA_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_CONFIG_AXI_DATA_WIDTH { PARAM_VALUE.C_CONFIG_AXI_DATA_WIDTH } {
	# Procedure called to validate C_CONFIG_AXI_DATA_WIDTH
	return true
}

proc update_PARAM_VALUE.NUM_SETS { PARAM_VALUE.NUM_SETS } {
	# Procedure called to update NUM_SETS when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.NUM_SETS { PARAM_VALUE.NUM_SETS } {
	# Procedure called to validate NUM_SETS
	return true
}


proc update_MODELPARAM_VALUE.NUM_SETS { MODELPARAM_VALUE.NUM_SETS PARAM_VALUE.NUM_SETS } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.NUM_SETS}] ${MODELPARAM_VALUE.NUM_SETS}
}

proc update_MODELPARAM_VALUE.CACHE_LINE_SIZE_BYTES { MODELPARAM_VALUE.CACHE_LINE_SIZE_BYTES PARAM_VALUE.CACHE_LINE_SIZE_BYTES } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.CACHE_LINE_SIZE_BYTES}] ${MODELPARAM_VALUE.CACHE_LINE_SIZE_BYTES}
}

proc update_MODELPARAM_VALUE.C_CONFIG_AXI_DATA_WIDTH { MODELPARAM_VALUE.C_CONFIG_AXI_DATA_WIDTH PARAM_VALUE.C_CONFIG_AXI_DATA_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_CONFIG_AXI_DATA_WIDTH}] ${MODELPARAM_VALUE.C_CONFIG_AXI_DATA_WIDTH}
}

proc update_MODELPARAM_VALUE.C_CONFIG_AXI_ADDR_WIDTH { MODELPARAM_VALUE.C_CONFIG_AXI_ADDR_WIDTH PARAM_VALUE.C_CONFIG_AXI_ADDR_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_CONFIG_AXI_ADDR_WIDTH}] ${MODELPARAM_VALUE.C_CONFIG_AXI_ADDR_WIDTH}
}

