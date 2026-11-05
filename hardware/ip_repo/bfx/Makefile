# This script was inspired from the great blog https://www.itsembedded.com/dhd/vivado_sim_3/

# Define the root directory
ROOT_DIR := $(shell pwd)

INC_DIR = $(ROOT_DIR)/include
PKG_DIR = $(ROOT_DIR)/packages
RTL_DIR = $(ROOT_DIR)/rtl
SIM_DIR = $(ROOT_DIR)/sim
VND_DIR = $(ROOT_DIR)/3rd_party

# List include directories 
INCLUDE_DIRS += $(INC_DIR)
INCLUDE_DIRS += $(INC_DIR)/ace 
INCLUDE_DIRS += $(INC_DIR)/axi 
INCLUDE_DIRS += $(INC_DIR)/devil 
INCLUDE_DIRS += $(INC_DIR)/register_file 
INCLUDE_DIRS += $(INC_DIR)/misc
INCLUDE_DIRS += $(SIM_DIR)/3rd_party/xilinx_vip/include 
INCLUDE_DIRS += $(VND_DIR)/pupl/common_cells/include/common_cells

# List package directories
PACKAGE_DIRS += $(PKG_DIR)/bfx 
PACKAGE_DIRS += $(PKG_DIR)/3rd_party 
PACKAGE_DIRS += $(ROOT_DIR)/interfaces
PACKAGE_DIRS += $(ROOT_DIR)/interfaces/3rd_party
PACKAGE_DIRS += $(SIM_DIR)/3rd_party/xilinx_vip/hdl
PACKAGE_DIRS += $(SIM_DIR)/ips/design_1_axi_vip_0_0/sim
PACKAGE_DIRS += $(SIM_DIR)/ips/design_1_axi_vip_1_0/sim
PACKAGE_DIRS += $(SIM_DIR)/ips/design_1_axi_vip_2_0/sim
PACKAGE_DIRS += $(VND_DIR)/pupl/common_cells/src/
PACKAGE_DIRS += $(VND_DIR)/rggen-sv-rtl

# List SIM directories 
SIMULATION_DIRS += $(SIM_DIR)

# Find all SystemVerilog and Verilog files (.sv and .v) 
RTL_FILES += $(shell find $(RTL_DIR) -name "*.sv")
RTL_FILES += $(shell find $(RTL_DIR) -name "*.v")
RTL_FILES += $(shell find $(VND_DIR)/pupl/common_cells/src/ -name "*.sv")
RTL_FILES += $(shell find $(VND_DIR)/pupl/common_cells/src/ -name "*.v")
RTL_FILES += $(shell find $(VND_DIR)/rggen-sv-rtl -name "*.sv")
RTL_FILES += $(shell find $(VND_DIR)/rggen-sv-rtl -name "*.v")

# Find all Simulation SystemVerilog and Verilog files (.sv and .v) 
SIM_FILES += $(shell find $(SIMULATION_DIRS) -name "*.sv")

XVLOG_ARGS = --sv --incr --relax -L uvm -L axi_vip_v1_1_12 -L xilinx_vip
XELAB_ARGS = --incr --debug typical --relax --mt 8 -v 0 --override_timeunit --timescale 1ns/1ps -L xil_defaultlib -L uvm 

# TB_TOP := bfx
TB_TOP := bfx_tb

.PHONY: no-waves
sim: $(TB_TOP)_snapshot.wdb

#**************************** WAVEFORM ***************************************** 
.PHONY: waves
waves: $(TB_TOP)_snapshot.wdb
	@echo
	@echo "### OPENING WAVES ###"
	xsim --gui $(TB_TOP)_snapshot.wdb

#**************************** SIMULATION *************************************** 
$(TB_TOP)_snapshot.wdb : elaborate
	@echo
	@echo "### RUNNING SIMULATION ###"
	xsim  $(TB_TOP)_snapshot --tclbatch xsim_cfg.tcl

#**************************** ELABORATION ************************************** 
elaborate.checkpoint: compile
	@echo
	@echo "### ELABORATING ###"
	xelab $(XELAB_ARGS) -top $(TB_TOP) -snapshot $(TB_TOP)_snapshot -log elaborate.log
# Create a file just to avoid recompilation if don't needed
	touch elaborate.checkpoint

#**************************** COMPILING **************************************** 
compile.checkpoint: $(PACKAGE_FILES) $(RTL_FILES) $(SIM_FILES) clean
	@echo
	@echo "### COMPILING SYSTEMVERILOG ###"
	xvlog $(XVLOG_ARGS) $(foreach dir,$(INCLUDE_DIRS) $(PACKAGE_DIRS),-i $(dir)) $(SIM_FILES) $(RTL_FILES)
# Create a file just to avoid recompilation if don't needed
	touch compile.checkpoint

.PHONY: compile elaborate
compile: compile.checkpoint
elaborate: elaborate.checkpoint

clean:
	rm -rf *.jou *.log *.pb *.wdb xsim.* .Xil *.checkpoint

# Display variables (for debugging purposes)
vars:
	@echo "SIM_DIR = $(SIM_DIR)"
	@echo
	@echo "INCLUDE_DIRS = $(INCLUDE_DIRS)"
	@echo
	@echo "PACKAGE_DIRS = $(PACKAGE_DIRS)"
	@echo
	@echo "RTL_FILES = $(RTL_FILES)" 
	@echo
	@echo "SIM_FILES = $(SIM_FILES)" 
