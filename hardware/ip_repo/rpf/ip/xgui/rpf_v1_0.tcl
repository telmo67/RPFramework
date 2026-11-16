# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "C_ACE_ACSNOOP_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_ACE_ADDR_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_ACE_DATA_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_M01_AXI_ADDR_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_M01_AXI_ARUSER_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_M01_AXI_AWUSER_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_M01_AXI_BURST_LEN" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_M01_AXI_BUSER_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_M01_AXI_DATA_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_M01_AXI_ID_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_M01_AXI_RUSER_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_M01_AXI_WUSER_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_S01_AXI_ADDR_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_S01_AXI_DATA_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "FIFO_DEPTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "NUM_ENTRIES" -parent ${Page_0}


}

proc update_PARAM_VALUE.C_ACE_ACSNOOP_WIDTH { PARAM_VALUE.C_ACE_ACSNOOP_WIDTH } {
	# Procedure called to update C_ACE_ACSNOOP_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_ACE_ACSNOOP_WIDTH { PARAM_VALUE.C_ACE_ACSNOOP_WIDTH } {
	# Procedure called to validate C_ACE_ACSNOOP_WIDTH
	return true
}

proc update_PARAM_VALUE.C_ACE_ADDR_WIDTH { PARAM_VALUE.C_ACE_ADDR_WIDTH } {
	# Procedure called to update C_ACE_ADDR_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_ACE_ADDR_WIDTH { PARAM_VALUE.C_ACE_ADDR_WIDTH } {
	# Procedure called to validate C_ACE_ADDR_WIDTH
	return true
}

proc update_PARAM_VALUE.C_ACE_DATA_WIDTH { PARAM_VALUE.C_ACE_DATA_WIDTH } {
	# Procedure called to update C_ACE_DATA_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_ACE_DATA_WIDTH { PARAM_VALUE.C_ACE_DATA_WIDTH } {
	# Procedure called to validate C_ACE_DATA_WIDTH
	return true
}

proc update_PARAM_VALUE.C_M01_AXI_ADDR_WIDTH { PARAM_VALUE.C_M01_AXI_ADDR_WIDTH } {
	# Procedure called to update C_M01_AXI_ADDR_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_M01_AXI_ADDR_WIDTH { PARAM_VALUE.C_M01_AXI_ADDR_WIDTH } {
	# Procedure called to validate C_M01_AXI_ADDR_WIDTH
	return true
}

proc update_PARAM_VALUE.C_M01_AXI_ARUSER_WIDTH { PARAM_VALUE.C_M01_AXI_ARUSER_WIDTH } {
	# Procedure called to update C_M01_AXI_ARUSER_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_M01_AXI_ARUSER_WIDTH { PARAM_VALUE.C_M01_AXI_ARUSER_WIDTH } {
	# Procedure called to validate C_M01_AXI_ARUSER_WIDTH
	return true
}

proc update_PARAM_VALUE.C_M01_AXI_AWUSER_WIDTH { PARAM_VALUE.C_M01_AXI_AWUSER_WIDTH } {
	# Procedure called to update C_M01_AXI_AWUSER_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_M01_AXI_AWUSER_WIDTH { PARAM_VALUE.C_M01_AXI_AWUSER_WIDTH } {
	# Procedure called to validate C_M01_AXI_AWUSER_WIDTH
	return true
}

proc update_PARAM_VALUE.C_M01_AXI_BURST_LEN { PARAM_VALUE.C_M01_AXI_BURST_LEN } {
	# Procedure called to update C_M01_AXI_BURST_LEN when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_M01_AXI_BURST_LEN { PARAM_VALUE.C_M01_AXI_BURST_LEN } {
	# Procedure called to validate C_M01_AXI_BURST_LEN
	return true
}

proc update_PARAM_VALUE.C_M01_AXI_BUSER_WIDTH { PARAM_VALUE.C_M01_AXI_BUSER_WIDTH } {
	# Procedure called to update C_M01_AXI_BUSER_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_M01_AXI_BUSER_WIDTH { PARAM_VALUE.C_M01_AXI_BUSER_WIDTH } {
	# Procedure called to validate C_M01_AXI_BUSER_WIDTH
	return true
}

proc update_PARAM_VALUE.C_M01_AXI_DATA_WIDTH { PARAM_VALUE.C_M01_AXI_DATA_WIDTH } {
	# Procedure called to update C_M01_AXI_DATA_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_M01_AXI_DATA_WIDTH { PARAM_VALUE.C_M01_AXI_DATA_WIDTH } {
	# Procedure called to validate C_M01_AXI_DATA_WIDTH
	return true
}

proc update_PARAM_VALUE.C_M01_AXI_ID_WIDTH { PARAM_VALUE.C_M01_AXI_ID_WIDTH } {
	# Procedure called to update C_M01_AXI_ID_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_M01_AXI_ID_WIDTH { PARAM_VALUE.C_M01_AXI_ID_WIDTH } {
	# Procedure called to validate C_M01_AXI_ID_WIDTH
	return true
}

proc update_PARAM_VALUE.C_M01_AXI_RUSER_WIDTH { PARAM_VALUE.C_M01_AXI_RUSER_WIDTH } {
	# Procedure called to update C_M01_AXI_RUSER_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_M01_AXI_RUSER_WIDTH { PARAM_VALUE.C_M01_AXI_RUSER_WIDTH } {
	# Procedure called to validate C_M01_AXI_RUSER_WIDTH
	return true
}

proc update_PARAM_VALUE.C_M01_AXI_WUSER_WIDTH { PARAM_VALUE.C_M01_AXI_WUSER_WIDTH } {
	# Procedure called to update C_M01_AXI_WUSER_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_M01_AXI_WUSER_WIDTH { PARAM_VALUE.C_M01_AXI_WUSER_WIDTH } {
	# Procedure called to validate C_M01_AXI_WUSER_WIDTH
	return true
}

proc update_PARAM_VALUE.C_S01_AXI_ADDR_WIDTH { PARAM_VALUE.C_S01_AXI_ADDR_WIDTH } {
	# Procedure called to update C_S01_AXI_ADDR_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_S01_AXI_ADDR_WIDTH { PARAM_VALUE.C_S01_AXI_ADDR_WIDTH } {
	# Procedure called to validate C_S01_AXI_ADDR_WIDTH
	return true
}

proc update_PARAM_VALUE.C_S01_AXI_DATA_WIDTH { PARAM_VALUE.C_S01_AXI_DATA_WIDTH } {
	# Procedure called to update C_S01_AXI_DATA_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_S01_AXI_DATA_WIDTH { PARAM_VALUE.C_S01_AXI_DATA_WIDTH } {
	# Procedure called to validate C_S01_AXI_DATA_WIDTH
	return true
}

proc update_PARAM_VALUE.FIFO_DEPTH { PARAM_VALUE.FIFO_DEPTH } {
	# Procedure called to update FIFO_DEPTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.FIFO_DEPTH { PARAM_VALUE.FIFO_DEPTH } {
	# Procedure called to validate FIFO_DEPTH
	return true
}

proc update_PARAM_VALUE.NUM_ENTRIES { PARAM_VALUE.NUM_ENTRIES } {
	# Procedure called to update NUM_ENTRIES when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.NUM_ENTRIES { PARAM_VALUE.NUM_ENTRIES } {
	# Procedure called to validate NUM_ENTRIES
	return true
}


proc update_MODELPARAM_VALUE.C_ACE_ADDR_WIDTH { MODELPARAM_VALUE.C_ACE_ADDR_WIDTH PARAM_VALUE.C_ACE_ADDR_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_ACE_ADDR_WIDTH}] ${MODELPARAM_VALUE.C_ACE_ADDR_WIDTH}
}

proc update_MODELPARAM_VALUE.C_ACE_DATA_WIDTH { MODELPARAM_VALUE.C_ACE_DATA_WIDTH PARAM_VALUE.C_ACE_DATA_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_ACE_DATA_WIDTH}] ${MODELPARAM_VALUE.C_ACE_DATA_WIDTH}
}

proc update_MODELPARAM_VALUE.C_ACE_ACSNOOP_WIDTH { MODELPARAM_VALUE.C_ACE_ACSNOOP_WIDTH PARAM_VALUE.C_ACE_ACSNOOP_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_ACE_ACSNOOP_WIDTH}] ${MODELPARAM_VALUE.C_ACE_ACSNOOP_WIDTH}
}

proc update_MODELPARAM_VALUE.C_M01_AXI_ID_WIDTH { MODELPARAM_VALUE.C_M01_AXI_ID_WIDTH PARAM_VALUE.C_M01_AXI_ID_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_M01_AXI_ID_WIDTH}] ${MODELPARAM_VALUE.C_M01_AXI_ID_WIDTH}
}

proc update_MODELPARAM_VALUE.C_M01_AXI_BURST_LEN { MODELPARAM_VALUE.C_M01_AXI_BURST_LEN PARAM_VALUE.C_M01_AXI_BURST_LEN } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_M01_AXI_BURST_LEN}] ${MODELPARAM_VALUE.C_M01_AXI_BURST_LEN}
}

proc update_MODELPARAM_VALUE.C_M01_AXI_ADDR_WIDTH { MODELPARAM_VALUE.C_M01_AXI_ADDR_WIDTH PARAM_VALUE.C_M01_AXI_ADDR_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_M01_AXI_ADDR_WIDTH}] ${MODELPARAM_VALUE.C_M01_AXI_ADDR_WIDTH}
}

proc update_MODELPARAM_VALUE.C_M01_AXI_DATA_WIDTH { MODELPARAM_VALUE.C_M01_AXI_DATA_WIDTH PARAM_VALUE.C_M01_AXI_DATA_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_M01_AXI_DATA_WIDTH}] ${MODELPARAM_VALUE.C_M01_AXI_DATA_WIDTH}
}

proc update_MODELPARAM_VALUE.C_M01_AXI_AWUSER_WIDTH { MODELPARAM_VALUE.C_M01_AXI_AWUSER_WIDTH PARAM_VALUE.C_M01_AXI_AWUSER_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_M01_AXI_AWUSER_WIDTH}] ${MODELPARAM_VALUE.C_M01_AXI_AWUSER_WIDTH}
}

proc update_MODELPARAM_VALUE.C_M01_AXI_ARUSER_WIDTH { MODELPARAM_VALUE.C_M01_AXI_ARUSER_WIDTH PARAM_VALUE.C_M01_AXI_ARUSER_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_M01_AXI_ARUSER_WIDTH}] ${MODELPARAM_VALUE.C_M01_AXI_ARUSER_WIDTH}
}

proc update_MODELPARAM_VALUE.C_M01_AXI_WUSER_WIDTH { MODELPARAM_VALUE.C_M01_AXI_WUSER_WIDTH PARAM_VALUE.C_M01_AXI_WUSER_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_M01_AXI_WUSER_WIDTH}] ${MODELPARAM_VALUE.C_M01_AXI_WUSER_WIDTH}
}

proc update_MODELPARAM_VALUE.C_M01_AXI_RUSER_WIDTH { MODELPARAM_VALUE.C_M01_AXI_RUSER_WIDTH PARAM_VALUE.C_M01_AXI_RUSER_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_M01_AXI_RUSER_WIDTH}] ${MODELPARAM_VALUE.C_M01_AXI_RUSER_WIDTH}
}

proc update_MODELPARAM_VALUE.C_M01_AXI_BUSER_WIDTH { MODELPARAM_VALUE.C_M01_AXI_BUSER_WIDTH PARAM_VALUE.C_M01_AXI_BUSER_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_M01_AXI_BUSER_WIDTH}] ${MODELPARAM_VALUE.C_M01_AXI_BUSER_WIDTH}
}

proc update_MODELPARAM_VALUE.C_S01_AXI_DATA_WIDTH { MODELPARAM_VALUE.C_S01_AXI_DATA_WIDTH PARAM_VALUE.C_S01_AXI_DATA_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_S01_AXI_DATA_WIDTH}] ${MODELPARAM_VALUE.C_S01_AXI_DATA_WIDTH}
}

proc update_MODELPARAM_VALUE.C_S01_AXI_ADDR_WIDTH { MODELPARAM_VALUE.C_S01_AXI_ADDR_WIDTH PARAM_VALUE.C_S01_AXI_ADDR_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_S01_AXI_ADDR_WIDTH}] ${MODELPARAM_VALUE.C_S01_AXI_ADDR_WIDTH}
}

proc update_MODELPARAM_VALUE.NUM_ENTRIES { MODELPARAM_VALUE.NUM_ENTRIES PARAM_VALUE.NUM_ENTRIES } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.NUM_ENTRIES}] ${MODELPARAM_VALUE.NUM_ENTRIES}
}

proc update_MODELPARAM_VALUE.FIFO_DEPTH { MODELPARAM_VALUE.FIFO_DEPTH PARAM_VALUE.FIFO_DEPTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.FIFO_DEPTH}] ${MODELPARAM_VALUE.FIFO_DEPTH}
}

