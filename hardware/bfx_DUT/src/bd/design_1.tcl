
################################################################
# This is a generated script based on design: design_1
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
# START
################################################################

# To test this script, run the following commands from Vivado Tcl console:
# source design_1_script.tcl


# The design that will be created by this Tcl script contains the following 
# module references:
# bfx_wrapper

# Please add the sources of those modules before sourcing this Tcl script.

# If there is no project opened, this script will create a
# project, but make sure you do not have an existing project
# <./myproj/project_1.xpr> in the current working folder.

set list_projs [get_projects -quiet]
if { $list_projs eq "" } {
   create_project project_1 myproj -part xczu9eg-ffvb1156-2-e
   set_property BOARD_PART xilinx.com:zcu102:part0:3.4 [current_project]
}


# CHANGE DESIGN NAME HERE
variable design_name
set design_name design_1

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
xilinx.com:ip:axi_vip:1.*\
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
bfx_wrapper\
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
  set ace_acaddr_0 [ create_bd_port -dir I -from 43 -to 0 ace_acaddr_0 ]
  set ace_acprot_0 [ create_bd_port -dir I -from 2 -to 0 ace_acprot_0 ]
  set ace_acready_0 [ create_bd_port -dir O ace_acready_0 ]
  set ace_acsnoop_0 [ create_bd_port -dir I -from 3 -to 0 ace_acsnoop_0 ]
  set ace_acvalid_0 [ create_bd_port -dir I ace_acvalid_0 ]
  set ace_cddata_0 [ create_bd_port -dir O -from 127 -to 0 ace_cddata_0 ]
  set ace_cdlast_0 [ create_bd_port -dir O ace_cdlast_0 ]
  set ace_cdready_0 [ create_bd_port -dir I ace_cdready_0 ]
  set ace_cdvalid_0 [ create_bd_port -dir O ace_cdvalid_0 ]
  set ace_crready_0 [ create_bd_port -dir I ace_crready_0 ]
  set ace_crresp_0 [ create_bd_port -dir O -from 4 -to 0 ace_crresp_0 ]
  set ace_crvalid_0 [ create_bd_port -dir O ace_crvalid_0 ]
  set clk_100MHz [ create_bd_port -dir I -type clk -freq_hz 100000000 clk_100MHz ]
  set reset [ create_bd_port -dir I -type rst reset ]
  set_property -dict [ list \
   CONFIG.POLARITY {ACTIVE_LOW} \
 ] $reset

  # Create instance: axi_vip_0, and set properties
  set axi_vip_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_vip:1.* axi_vip_0 ]
  set_property -dict [ list \
   CONFIG.ADDR_WIDTH {32} \
   CONFIG.ARUSER_WIDTH {0} \
   CONFIG.AWUSER_WIDTH {0} \
   CONFIG.BUSER_WIDTH {0} \
   CONFIG.DATA_WIDTH {32} \
   CONFIG.HAS_BRESP {1} \
   CONFIG.HAS_BURST {0} \
   CONFIG.HAS_CACHE {0} \
   CONFIG.HAS_LOCK {0} \
   CONFIG.HAS_PROT {1} \
   CONFIG.HAS_QOS {0} \
   CONFIG.HAS_REGION {0} \
   CONFIG.HAS_RRESP {1} \
   CONFIG.HAS_WSTRB {1} \
   CONFIG.ID_WIDTH {0} \
   CONFIG.INTERFACE_MODE {MASTER} \
   CONFIG.PROTOCOL {AXI4LITE} \
   CONFIG.READ_WRITE_MODE {READ_WRITE} \
   CONFIG.RUSER_BITS_PER_BYTE {0} \
   CONFIG.RUSER_WIDTH {0} \
   CONFIG.SUPPORTS_NARROW {0} \
   CONFIG.WUSER_BITS_PER_BYTE {0} \
   CONFIG.WUSER_WIDTH {0} \
 ] $axi_vip_0

  # Create instance: axi_vip_1, and set properties
  set axi_vip_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_vip:1.* axi_vip_1 ]
  set_property -dict [ list \
   CONFIG.INTERFACE_MODE {SLAVE} \
 ] $axi_vip_1

  # Create instance: axi_vip_2, and set properties
  set axi_vip_2 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_vip:1.* axi_vip_2 ]
  set_property -dict [ list \
   CONFIG.INTERFACE_MODE {SLAVE} \
 ] $axi_vip_2

  # Create instance: bfx_wrapper_0, and set properties
  set block_name bfx_wrapper
  set block_cell_name bfx_wrapper_0
  if { [catch {set bfx_wrapper_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $bfx_wrapper_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net axi_vip_0_M_AXI [get_bd_intf_pins axi_vip_0/M_AXI] [get_bd_intf_pins bfx_wrapper_0/s01_axi]
  connect_bd_intf_net -intf_net bfx_wrapper_0_m01_axi_decim [get_bd_intf_pins axi_vip_1/S_AXI] [get_bd_intf_pins bfx_wrapper_0/m01_axi_decim]

  # Create port connections
  connect_bd_net -net ace_acaddr_0_1 [get_bd_ports ace_acaddr_0] [get_bd_pins bfx_wrapper_0/ace_acaddr]
  connect_bd_net -net ace_acprot_0_1 [get_bd_ports ace_acprot_0] [get_bd_pins bfx_wrapper_0/ace_acprot]
  connect_bd_net -net ace_acsnoop_0_1 [get_bd_ports ace_acsnoop_0] [get_bd_pins bfx_wrapper_0/ace_acsnoop]
  connect_bd_net -net ace_acvalid_0_1 [get_bd_ports ace_acvalid_0] [get_bd_pins bfx_wrapper_0/ace_acvalid]
  connect_bd_net -net ace_cdready_0_1 [get_bd_ports ace_cdready_0] [get_bd_pins bfx_wrapper_0/ace_cdready]
  connect_bd_net -net ace_crready_0_1 [get_bd_ports ace_crready_0] [get_bd_pins bfx_wrapper_0/ace_crready]
  connect_bd_net -net axi_vip_2_s_axi_arready [get_bd_pins axi_vip_2/s_axi_arready] [get_bd_pins bfx_wrapper_0/ace_arready]
  connect_bd_net -net axi_vip_2_s_axi_awready [get_bd_pins axi_vip_2/s_axi_awready] [get_bd_pins bfx_wrapper_0/ace_awready]
  connect_bd_net -net axi_vip_2_s_axi_bresp [get_bd_pins axi_vip_2/s_axi_bresp] [get_bd_pins bfx_wrapper_0/ace_bresp]
  connect_bd_net -net axi_vip_2_s_axi_bvalid [get_bd_pins axi_vip_2/s_axi_bvalid] [get_bd_pins bfx_wrapper_0/ace_bvalid]
  connect_bd_net -net axi_vip_2_s_axi_rdata [get_bd_pins axi_vip_2/s_axi_rdata] [get_bd_pins bfx_wrapper_0/ace_rdata]
  connect_bd_net -net axi_vip_2_s_axi_rlast [get_bd_pins axi_vip_2/s_axi_rlast] [get_bd_pins bfx_wrapper_0/ace_rlast]
  connect_bd_net -net axi_vip_2_s_axi_rresp [get_bd_pins axi_vip_2/s_axi_rresp] [get_bd_pins bfx_wrapper_0/ace_rresp]
  connect_bd_net -net axi_vip_2_s_axi_rvalid [get_bd_pins axi_vip_2/s_axi_rvalid] [get_bd_pins bfx_wrapper_0/ace_rvalid]
  connect_bd_net -net axi_vip_2_s_axi_wready [get_bd_pins axi_vip_2/s_axi_wready] [get_bd_pins bfx_wrapper_0/ace_wready]
  connect_bd_net -net bfx_wrapper_0_ace_acready [get_bd_ports ace_acready_0] [get_bd_pins bfx_wrapper_0/ace_acready]
  connect_bd_net -net bfx_wrapper_0_ace_araddr [get_bd_pins axi_vip_2/s_axi_araddr] [get_bd_pins bfx_wrapper_0/ace_araddr]
  connect_bd_net -net bfx_wrapper_0_ace_arburst [get_bd_pins axi_vip_2/s_axi_arburst] [get_bd_pins bfx_wrapper_0/ace_arburst]
  connect_bd_net -net bfx_wrapper_0_ace_arcache [get_bd_pins axi_vip_2/s_axi_arcache] [get_bd_pins bfx_wrapper_0/ace_arcache]
  connect_bd_net -net bfx_wrapper_0_ace_arlen [get_bd_pins axi_vip_2/s_axi_arlen] [get_bd_pins bfx_wrapper_0/ace_arlen]
  connect_bd_net -net bfx_wrapper_0_ace_arlock [get_bd_pins axi_vip_2/s_axi_arlock] [get_bd_pins bfx_wrapper_0/ace_arlock]
  connect_bd_net -net bfx_wrapper_0_ace_arprot [get_bd_pins axi_vip_2/s_axi_arprot] [get_bd_pins bfx_wrapper_0/ace_arprot]
  connect_bd_net -net bfx_wrapper_0_ace_arqos [get_bd_pins axi_vip_2/s_axi_arqos] [get_bd_pins bfx_wrapper_0/ace_arqos]
  connect_bd_net -net bfx_wrapper_0_ace_arregion [get_bd_pins axi_vip_2/s_axi_arregion] [get_bd_pins bfx_wrapper_0/ace_arregion]
  connect_bd_net -net bfx_wrapper_0_ace_arsize [get_bd_pins axi_vip_2/s_axi_arsize] [get_bd_pins bfx_wrapper_0/ace_arsize]
  connect_bd_net -net bfx_wrapper_0_ace_arvalid [get_bd_pins axi_vip_2/s_axi_arvalid] [get_bd_pins bfx_wrapper_0/ace_arvalid]
  connect_bd_net -net bfx_wrapper_0_ace_awaddr [get_bd_pins axi_vip_2/s_axi_awaddr] [get_bd_pins bfx_wrapper_0/ace_awaddr]
  connect_bd_net -net bfx_wrapper_0_ace_awburst [get_bd_pins axi_vip_2/s_axi_awburst] [get_bd_pins bfx_wrapper_0/ace_awburst]
  connect_bd_net -net bfx_wrapper_0_ace_awcache [get_bd_pins axi_vip_2/s_axi_awcache] [get_bd_pins bfx_wrapper_0/ace_awcache]
  connect_bd_net -net bfx_wrapper_0_ace_awlen [get_bd_pins axi_vip_2/s_axi_awlen] [get_bd_pins bfx_wrapper_0/ace_awlen]
  connect_bd_net -net bfx_wrapper_0_ace_awlock [get_bd_pins axi_vip_2/s_axi_awlock] [get_bd_pins bfx_wrapper_0/ace_awlock]
  connect_bd_net -net bfx_wrapper_0_ace_awprot [get_bd_pins axi_vip_2/s_axi_awprot] [get_bd_pins bfx_wrapper_0/ace_awprot]
  connect_bd_net -net bfx_wrapper_0_ace_awqos [get_bd_pins axi_vip_2/s_axi_awqos] [get_bd_pins bfx_wrapper_0/ace_awqos]
  connect_bd_net -net bfx_wrapper_0_ace_awregion [get_bd_pins axi_vip_2/s_axi_awregion] [get_bd_pins bfx_wrapper_0/ace_awregion]
  connect_bd_net -net bfx_wrapper_0_ace_awsize [get_bd_pins axi_vip_2/s_axi_awsize] [get_bd_pins bfx_wrapper_0/ace_awsize]
  connect_bd_net -net bfx_wrapper_0_ace_awvalid [get_bd_pins axi_vip_2/s_axi_awvalid] [get_bd_pins bfx_wrapper_0/ace_awvalid]
  connect_bd_net -net bfx_wrapper_0_ace_bready [get_bd_pins axi_vip_2/s_axi_bready] [get_bd_pins bfx_wrapper_0/ace_bready]
  connect_bd_net -net bfx_wrapper_0_ace_cddata [get_bd_ports ace_cddata_0] [get_bd_pins bfx_wrapper_0/ace_cddata]
  connect_bd_net -net bfx_wrapper_0_ace_cdlast [get_bd_ports ace_cdlast_0] [get_bd_pins bfx_wrapper_0/ace_cdlast]
  connect_bd_net -net bfx_wrapper_0_ace_cdvalid [get_bd_ports ace_cdvalid_0] [get_bd_pins bfx_wrapper_0/ace_cdvalid]
  connect_bd_net -net bfx_wrapper_0_ace_crresp [get_bd_ports ace_crresp_0] [get_bd_pins bfx_wrapper_0/ace_crresp]
  connect_bd_net -net bfx_wrapper_0_ace_crvalid [get_bd_ports ace_crvalid_0] [get_bd_pins bfx_wrapper_0/ace_crvalid]
  connect_bd_net -net bfx_wrapper_0_ace_rready [get_bd_pins axi_vip_2/s_axi_rready] [get_bd_pins bfx_wrapper_0/ace_rready]
  connect_bd_net -net bfx_wrapper_0_ace_wdata [get_bd_pins axi_vip_2/s_axi_wdata] [get_bd_pins bfx_wrapper_0/ace_wdata]
  connect_bd_net -net bfx_wrapper_0_ace_wlast [get_bd_pins axi_vip_2/s_axi_wlast] [get_bd_pins bfx_wrapper_0/ace_wlast]
  connect_bd_net -net bfx_wrapper_0_ace_wstrb [get_bd_pins axi_vip_2/s_axi_wstrb] [get_bd_pins bfx_wrapper_0/ace_wstrb]
  connect_bd_net -net bfx_wrapper_0_ace_wvalid [get_bd_pins axi_vip_2/s_axi_wvalid] [get_bd_pins bfx_wrapper_0/ace_wvalid]
  connect_bd_net -net clk_100MHz_1 [get_bd_ports clk_100MHz] [get_bd_pins axi_vip_0/aclk] [get_bd_pins axi_vip_1/aclk] [get_bd_pins axi_vip_2/aclk] [get_bd_pins bfx_wrapper_0/m01_axi_decim_aclk] [get_bd_pins bfx_wrapper_0/s01_axi_aclk]
  connect_bd_net -net reset_1 [get_bd_ports reset] [get_bd_pins axi_vip_0/aresetn] [get_bd_pins axi_vip_1/aresetn] [get_bd_pins axi_vip_2/aresetn] [get_bd_pins bfx_wrapper_0/m01_axi_decim_aresetn] [get_bd_pins bfx_wrapper_0/s01_axi_aresetn]

  # Create address segments
  assign_bd_address -offset 0x80001000 -range 0x00001000 -target_address_space [get_bd_addr_spaces axi_vip_0/Master_AXI] [get_bd_addr_segs bfx_wrapper_0/s01_axi/reg0] -force
  assign_bd_address -offset 0x44A00000 -range 0x00010000 -target_address_space [get_bd_addr_spaces bfx_wrapper_0/m01_axi_decim] [get_bd_addr_segs axi_vip_1/S_AXI/Reg] -force

  # Perform GUI Layout
  regenerate_bd_layout -layout_string {
   "ActiveEmotionalView":"Default View",
   "Default View_ScaleFactor":"1.01531",
   "Default View_TopLeft":"-402,-500",
   "ExpandedHierarchyInLayout":"",
   "PinnedBlocks":"/bfx_wrapper_0|/axi_vip_2|/axi_vip_0|/axi_vip_1|",
   "PinnedPorts":"clk_100MHz|reset|ace_cdlast_0|ace_cdvalid_0|ace_cdready_0|ace_acsnoop_0|ace_acprot_0|ace_acready_0|ace_crready_0|ace_acaddr_0|ace_crvalid_0|ace_cddata_0|ace_crresp_0|ace_acvalid_0|",
   "guistr":"# # String gsaved with Nlview 7.0r4  2019-12-20 bk=1.5203 VDI=41 GEI=36 GUI=JA:10.0 TLS
#  -string -flagsOSRD
preplace port port-id_clk_100MHz -pg 1 -lvl 0 -x -260 -y -270 -defaultsOSRD
preplace port port-id_reset -pg 1 -lvl 0 -x -260 -y -290 -defaultsOSRD
preplace port port-id_ace_cdlast_0 -pg 1 -lvl 4 -x 1570 -y 980 -defaultsOSRD
preplace port port-id_ace_cdvalid_0 -pg 1 -lvl 4 -x 1570 -y 920 -defaultsOSRD
preplace port port-id_ace_cdready_0 -pg 1 -lvl 0 -x -260 -y 940 -defaultsOSRD
preplace port port-id_ace_acready_0 -pg 1 -lvl 4 -x 1570 -y 840 -defaultsOSRD
preplace port port-id_ace_crready_0 -pg 1 -lvl 0 -x -260 -y 860 -defaultsOSRD
preplace port port-id_ace_crvalid_0 -pg 1 -lvl 4 -x 1570 -y 880 -defaultsOSRD
preplace port port-id_ace_acvalid_0 -pg 1 -lvl 0 -x -260 -y 760 -defaultsOSRD
preplace portBus ace_acsnoop_0 -pg 1 -lvl 0 -x -260 -y 800 -defaultsOSRD
preplace portBus ace_acprot_0 -pg 1 -lvl 0 -x -260 -y 820 -defaultsOSRD
preplace portBus ace_acaddr_0 -pg 1 -lvl 0 -x -260 -y 780 -defaultsOSRD
preplace portBus ace_cddata_0 -pg 1 -lvl 4 -x 1570 -y 960 -defaultsOSRD
preplace portBus ace_crresp_0 -pg 1 -lvl 4 -x 1570 -y 900 -defaultsOSRD
preplace inst bfx_wrapper_0 -pg 1 -lvl 2 -x 220 -y 340 -defaultsOSRD
preplace inst axi_vip_0 -pg 1 -lvl 1 -x -110 -y -430 -defaultsOSRD
preplace inst axi_vip_1 -pg 1 -lvl 3 -x 990 -y 1170 -defaultsOSRD
preplace inst axi_vip_2 -pg 1 -lvl 3 -x 990 -y 560 -defaultsOSRD
preplace netloc reset_1 1 0 3 -240J -510 10 -390 670
preplace netloc clk_100MHz_1 1 0 3 -220J -500 0 -380 660
preplace netloc bfx_wrapper_0_ace_cdlast 1 2 2 500J 1030 1160J
preplace netloc bfx_wrapper_0_ace_cdvalid 1 2 2 510J 1040 1150J
preplace netloc ace_cdready_0_1 1 0 3 -240J 1100 NJ 1100 440
preplace netloc ace_acsnoop_0_1 1 0 3 NJ 800 0J 1080 460
preplace netloc ace_acprot_0_1 1 0 3 NJ 820 -10J 1070 430
preplace netloc bfx_wrapper_0_ace_acready 1 2 2 550J 1010 1110J
preplace netloc ace_crready_0_1 1 0 3 -230J 1110 NJ 1110 470
preplace netloc ace_acaddr_0_1 1 0 3 NJ 780 10J 1060 450
preplace netloc bfx_wrapper_0_ace_crvalid 1 2 2 540J 1000 1120J
preplace netloc bfx_wrapper_0_ace_cddata 1 2 2 520J 1020 1140J
preplace netloc bfx_wrapper_0_ace_crresp 1 2 2 530J 990 1130J
preplace netloc ace_acvalid_0_1 1 0 3 -220J 1090 NJ 1090 480
preplace netloc bfx_wrapper_0_ace_awaddr 1 2 1 860 -280n
preplace netloc bfx_wrapper_0_ace_awlen 1 2 1 850 -260n
preplace netloc bfx_wrapper_0_ace_awsize 1 2 1 810 -240n
preplace netloc bfx_wrapper_0_ace_awburst 1 2 1 840 -220n
preplace netloc bfx_wrapper_0_ace_awlock 1 2 1 820 -200n
preplace netloc bfx_wrapper_0_ace_awcache 1 2 1 830 -180n
preplace netloc bfx_wrapper_0_ace_awprot 1 2 1 800 -160n
preplace netloc bfx_wrapper_0_ace_awregion 1 2 1 780 -140n
preplace netloc bfx_wrapper_0_ace_awqos 1 2 1 790 -120n
preplace netloc bfx_wrapper_0_ace_awvalid 1 2 1 750 -80n
preplace netloc axi_vip_2_s_axi_awready 1 2 1 770 -60n
preplace netloc bfx_wrapper_0_ace_wdata 1 2 1 650 40n
preplace netloc bfx_wrapper_0_ace_wstrb 1 2 1 600 60n
preplace netloc bfx_wrapper_0_ace_wlast 1 2 1 610 80n
preplace netloc bfx_wrapper_0_ace_wvalid 1 2 1 560 120n
preplace netloc axi_vip_2_s_axi_wready 1 2 1 570 140n
preplace netloc axi_vip_2_s_axi_bresp 1 2 1 700 180n
preplace netloc axi_vip_2_s_axi_bvalid 1 2 1 640 220n
preplace netloc bfx_wrapper_0_ace_bready 1 2 1 680 240n
preplace netloc bfx_wrapper_0_ace_araddr 1 2 1 540 210n
preplace netloc bfx_wrapper_0_ace_arburst 1 2 1 580 230n
preplace netloc bfx_wrapper_0_ace_arcache 1 2 1 620 250n
preplace netloc bfx_wrapper_0_ace_arlen 1 2 1 590 270n
preplace netloc bfx_wrapper_0_ace_arsize 1 2 1 760 340n
preplace netloc bfx_wrapper_0_ace_arlock 1 2 1 630 290n
preplace netloc bfx_wrapper_0_ace_arprot 1 2 1 690 310n
preplace netloc bfx_wrapper_0_ace_arqos 1 2 1 710 330n
preplace netloc bfx_wrapper_0_ace_arvalid 1 2 1 740 410n
preplace netloc axi_vip_2_s_axi_arready 1 2 1 730 350n
preplace netloc bfx_wrapper_0_ace_arregion 1 2 1 720 370n
preplace netloc axi_vip_2_s_axi_rdata 1 2 1 580 620n
preplace netloc axi_vip_2_s_axi_rlast 1 2 1 550 660n
preplace netloc axi_vip_2_s_axi_rvalid 1 2 1 500 700n
preplace netloc bfx_wrapper_0_ace_rready 1 2 1 530 720n
preplace netloc axi_vip_2_s_axi_rresp 1 2 1 540 640n
preplace netloc axi_vip_0_M_AXI 1 1 1 -10 -430n
preplace netloc bfx_wrapper_0_m01_axi_decim 1 2 1 490 1000n
levelinfo -pg 1 -260 -110 220 990 1570
pagesize -pg 1 -db -bbox -sgen -460 -850 1770 1740
"
}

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


