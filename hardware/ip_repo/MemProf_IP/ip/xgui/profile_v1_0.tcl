# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "CACHE_LINE_SIZE_BYTES" -parent ${Page_0}
  ipgui::add_param $IPINST -name "COUNTER_SIZE_BITS" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_CONFIG_AXI_ADDR_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_CONFIG_AXI_DATA_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "DATA_BETWEEN_IRQ_BYTES" -parent ${Page_0}
  ipgui::add_param $IPINST -name "FPGA_CLK_HZ" -parent ${Page_0}
  ipgui::add_param $IPINST -name "GIC_FREQ_HZ" -parent ${Page_0}
  ipgui::add_param $IPINST -name "GIC_PULSE_TICKS" -parent ${Page_0}
  ipgui::add_param $IPINST -name "NUM_BANKS" -parent ${Page_0}
  ipgui::add_param $IPINST -name "NUM_IRQ_BEFORE_LOOP" -parent ${Page_0}
  ipgui::add_param $IPINST -name "NUM_SETS" -parent ${Page_0}
  ipgui::add_param $IPINST -name "SAMPLING_HZ" -parent ${Page_0}


}

proc update_PARAM_VALUE.CACHE_LINE_SIZE_BYTES { PARAM_VALUE.CACHE_LINE_SIZE_BYTES } {
	# Procedure called to update CACHE_LINE_SIZE_BYTES when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.CACHE_LINE_SIZE_BYTES { PARAM_VALUE.CACHE_LINE_SIZE_BYTES } {
	# Procedure called to validate CACHE_LINE_SIZE_BYTES
	return true
}

proc update_PARAM_VALUE.COUNTER_SIZE_BITS { PARAM_VALUE.COUNTER_SIZE_BITS } {
	# Procedure called to update COUNTER_SIZE_BITS when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.COUNTER_SIZE_BITS { PARAM_VALUE.COUNTER_SIZE_BITS } {
	# Procedure called to validate COUNTER_SIZE_BITS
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

proc update_PARAM_VALUE.DATA_BETWEEN_IRQ_BYTES { PARAM_VALUE.DATA_BETWEEN_IRQ_BYTES } {
	# Procedure called to update DATA_BETWEEN_IRQ_BYTES when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.DATA_BETWEEN_IRQ_BYTES { PARAM_VALUE.DATA_BETWEEN_IRQ_BYTES } {
	# Procedure called to validate DATA_BETWEEN_IRQ_BYTES
	return true
}

proc update_PARAM_VALUE.FPGA_CLK_HZ { PARAM_VALUE.FPGA_CLK_HZ } {
	# Procedure called to update FPGA_CLK_HZ when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.FPGA_CLK_HZ { PARAM_VALUE.FPGA_CLK_HZ } {
	# Procedure called to validate FPGA_CLK_HZ
	return true
}

proc update_PARAM_VALUE.GIC_FREQ_HZ { PARAM_VALUE.GIC_FREQ_HZ } {
	# Procedure called to update GIC_FREQ_HZ when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.GIC_FREQ_HZ { PARAM_VALUE.GIC_FREQ_HZ } {
	# Procedure called to validate GIC_FREQ_HZ
	return true
}

proc update_PARAM_VALUE.GIC_PULSE_TICKS { PARAM_VALUE.GIC_PULSE_TICKS } {
	# Procedure called to update GIC_PULSE_TICKS when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.GIC_PULSE_TICKS { PARAM_VALUE.GIC_PULSE_TICKS } {
	# Procedure called to validate GIC_PULSE_TICKS
	return true
}

proc update_PARAM_VALUE.NUM_BANKS { PARAM_VALUE.NUM_BANKS } {
	# Procedure called to update NUM_BANKS when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.NUM_BANKS { PARAM_VALUE.NUM_BANKS } {
	# Procedure called to validate NUM_BANKS
	return true
}

proc update_PARAM_VALUE.NUM_IRQ_BEFORE_LOOP { PARAM_VALUE.NUM_IRQ_BEFORE_LOOP } {
	# Procedure called to update NUM_IRQ_BEFORE_LOOP when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.NUM_IRQ_BEFORE_LOOP { PARAM_VALUE.NUM_IRQ_BEFORE_LOOP } {
	# Procedure called to validate NUM_IRQ_BEFORE_LOOP
	return true
}

proc update_PARAM_VALUE.NUM_SETS { PARAM_VALUE.NUM_SETS } {
	# Procedure called to update NUM_SETS when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.NUM_SETS { PARAM_VALUE.NUM_SETS } {
	# Procedure called to validate NUM_SETS
	return true
}

proc update_PARAM_VALUE.SAMPLING_HZ { PARAM_VALUE.SAMPLING_HZ } {
	# Procedure called to update SAMPLING_HZ when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.SAMPLING_HZ { PARAM_VALUE.SAMPLING_HZ } {
	# Procedure called to validate SAMPLING_HZ
	return true
}


proc update_MODELPARAM_VALUE.C_CONFIG_AXI_DATA_WIDTH { MODELPARAM_VALUE.C_CONFIG_AXI_DATA_WIDTH PARAM_VALUE.C_CONFIG_AXI_DATA_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_CONFIG_AXI_DATA_WIDTH}] ${MODELPARAM_VALUE.C_CONFIG_AXI_DATA_WIDTH}
}

proc update_MODELPARAM_VALUE.C_CONFIG_AXI_ADDR_WIDTH { MODELPARAM_VALUE.C_CONFIG_AXI_ADDR_WIDTH PARAM_VALUE.C_CONFIG_AXI_ADDR_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_CONFIG_AXI_ADDR_WIDTH}] ${MODELPARAM_VALUE.C_CONFIG_AXI_ADDR_WIDTH}
}

proc update_MODELPARAM_VALUE.NUM_SETS { MODELPARAM_VALUE.NUM_SETS PARAM_VALUE.NUM_SETS } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.NUM_SETS}] ${MODELPARAM_VALUE.NUM_SETS}
}

proc update_MODELPARAM_VALUE.CACHE_LINE_SIZE_BYTES { MODELPARAM_VALUE.CACHE_LINE_SIZE_BYTES PARAM_VALUE.CACHE_LINE_SIZE_BYTES } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.CACHE_LINE_SIZE_BYTES}] ${MODELPARAM_VALUE.CACHE_LINE_SIZE_BYTES}
}

proc update_MODELPARAM_VALUE.FPGA_CLK_HZ { MODELPARAM_VALUE.FPGA_CLK_HZ PARAM_VALUE.FPGA_CLK_HZ } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.FPGA_CLK_HZ}] ${MODELPARAM_VALUE.FPGA_CLK_HZ}
}

proc update_MODELPARAM_VALUE.SAMPLING_HZ { MODELPARAM_VALUE.SAMPLING_HZ PARAM_VALUE.SAMPLING_HZ } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.SAMPLING_HZ}] ${MODELPARAM_VALUE.SAMPLING_HZ}
}

proc update_MODELPARAM_VALUE.COUNTER_SIZE_BITS { MODELPARAM_VALUE.COUNTER_SIZE_BITS PARAM_VALUE.COUNTER_SIZE_BITS } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.COUNTER_SIZE_BITS}] ${MODELPARAM_VALUE.COUNTER_SIZE_BITS}
}

proc update_MODELPARAM_VALUE.DATA_BETWEEN_IRQ_BYTES { MODELPARAM_VALUE.DATA_BETWEEN_IRQ_BYTES PARAM_VALUE.DATA_BETWEEN_IRQ_BYTES } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.DATA_BETWEEN_IRQ_BYTES}] ${MODELPARAM_VALUE.DATA_BETWEEN_IRQ_BYTES}
}

proc update_MODELPARAM_VALUE.NUM_IRQ_BEFORE_LOOP { MODELPARAM_VALUE.NUM_IRQ_BEFORE_LOOP PARAM_VALUE.NUM_IRQ_BEFORE_LOOP } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.NUM_IRQ_BEFORE_LOOP}] ${MODELPARAM_VALUE.NUM_IRQ_BEFORE_LOOP}
}

proc update_MODELPARAM_VALUE.GIC_PULSE_TICKS { MODELPARAM_VALUE.GIC_PULSE_TICKS PARAM_VALUE.GIC_PULSE_TICKS } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.GIC_PULSE_TICKS}] ${MODELPARAM_VALUE.GIC_PULSE_TICKS}
}

proc update_MODELPARAM_VALUE.GIC_FREQ_HZ { MODELPARAM_VALUE.GIC_FREQ_HZ PARAM_VALUE.GIC_FREQ_HZ } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.GIC_FREQ_HZ}] ${MODELPARAM_VALUE.GIC_FREQ_HZ}
}

proc update_MODELPARAM_VALUE.NUM_BANKS { MODELPARAM_VALUE.NUM_BANKS PARAM_VALUE.NUM_BANKS } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.NUM_BANKS}] ${MODELPARAM_VALUE.NUM_BANKS}
}

