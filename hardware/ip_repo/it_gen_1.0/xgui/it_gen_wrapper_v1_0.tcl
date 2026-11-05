# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "CLK_FREQ_MHZ" -parent ${Page_0}
  ipgui::add_param $IPINST -name "COUNTER_SIZE" -parent ${Page_0}
  ipgui::add_param $IPINST -name "GIC_FREQ_MHZ" -parent ${Page_0}
  ipgui::add_param $IPINST -name "GIC_PULSE_TICKS" -parent ${Page_0}


}

proc update_PARAM_VALUE.CLK_FREQ_MHZ { PARAM_VALUE.CLK_FREQ_MHZ } {
	# Procedure called to update CLK_FREQ_MHZ when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.CLK_FREQ_MHZ { PARAM_VALUE.CLK_FREQ_MHZ } {
	# Procedure called to validate CLK_FREQ_MHZ
	return true
}

proc update_PARAM_VALUE.COUNTER_SIZE { PARAM_VALUE.COUNTER_SIZE } {
	# Procedure called to update COUNTER_SIZE when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.COUNTER_SIZE { PARAM_VALUE.COUNTER_SIZE } {
	# Procedure called to validate COUNTER_SIZE
	return true
}

proc update_PARAM_VALUE.GIC_FREQ_MHZ { PARAM_VALUE.GIC_FREQ_MHZ } {
	# Procedure called to update GIC_FREQ_MHZ when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.GIC_FREQ_MHZ { PARAM_VALUE.GIC_FREQ_MHZ } {
	# Procedure called to validate GIC_FREQ_MHZ
	return true
}

proc update_PARAM_VALUE.GIC_PULSE_TICKS { PARAM_VALUE.GIC_PULSE_TICKS } {
	# Procedure called to update GIC_PULSE_TICKS when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.GIC_PULSE_TICKS { PARAM_VALUE.GIC_PULSE_TICKS } {
	# Procedure called to validate GIC_PULSE_TICKS
	return true
}


proc update_MODELPARAM_VALUE.CLK_FREQ_MHZ { MODELPARAM_VALUE.CLK_FREQ_MHZ PARAM_VALUE.CLK_FREQ_MHZ } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.CLK_FREQ_MHZ}] ${MODELPARAM_VALUE.CLK_FREQ_MHZ}
}

proc update_MODELPARAM_VALUE.COUNTER_SIZE { MODELPARAM_VALUE.COUNTER_SIZE PARAM_VALUE.COUNTER_SIZE } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.COUNTER_SIZE}] ${MODELPARAM_VALUE.COUNTER_SIZE}
}

proc update_MODELPARAM_VALUE.GIC_PULSE_TICKS { MODELPARAM_VALUE.GIC_PULSE_TICKS PARAM_VALUE.GIC_PULSE_TICKS } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.GIC_PULSE_TICKS}] ${MODELPARAM_VALUE.GIC_PULSE_TICKS}
}

proc update_MODELPARAM_VALUE.GIC_FREQ_MHZ { MODELPARAM_VALUE.GIC_FREQ_MHZ PARAM_VALUE.GIC_FREQ_MHZ } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.GIC_FREQ_MHZ}] ${MODELPARAM_VALUE.GIC_FREQ_MHZ}
}

