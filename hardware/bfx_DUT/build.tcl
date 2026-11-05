
# Set the project name
set _xil_proj_name_ "bfx_DUT"

# Set the reference directory to where the script is
set origin_dir [file dirname [info script]]

# Use origin directory path location variable, if specified in the tcl shell
if { [info exists ::origin_dir_loc] } {
  set origin_dir $::origin_dir_loc
}


# Use project name variable, if specified in the tcl shell
if { [info exists ::user_project_name] } {
  set _xil_proj_name_ $::user_project_name
}

variable script_file
set script_file "build.tcl"

# Set the directory path for the original project from where this script was exported
set orig_proj_dir "[file normalize "$origin_dir/"]"

# Create project
create_project ${_xil_proj_name_} $origin_dir/${_xil_proj_name_} -part xczu9eg-ffvb1156-2-e

# Set the directory path for the new project
set proj_dir [get_property directory [current_project]]

# Set project properties
set obj [current_project]
# set_property -name "board_part_repo_paths" -value "[file normalize "$origin_dir/../../../../../../.Xilinx/Vivado/2021.2/xhub/board_store/xilinx_board_store"]" -objects $obj
set_property -name "board_part" -value "xilinx.com:zcu102:part0:3.4" -objects $obj
set_property -name "default_lib" -value "xil_defaultlib" -objects $obj
set_property -name "enable_resource_estimation" -value "0" -objects $obj
set_property -name "enable_vhdl_2008" -value "1" -objects $obj
set_property -name "ip_cache_permissions" -value "read write" -objects $obj
set_property -name "ip_output_repo" -value "$proj_dir/${_xil_proj_name_}.cache/ip" -objects $obj
set_property -name "mem.enable_memory_map_generation" -value "1" -objects $obj
set_property -name "platform.board_id" -value "zcu102" -objects $obj
set_property -name "revised_directory_structure" -value "1" -objects $obj
set_property -name "sim.central_dir" -value "$proj_dir/${_xil_proj_name_}.ip_user_files" -objects $obj
set_property -name "sim.ip.auto_export_scripts" -value "1" -objects $obj
set_property -name "simulator_language" -value "Mixed" -objects $obj
set_property -name "webtalk.activehdl_export_sim" -value "29" -objects $obj
set_property -name "webtalk.modelsim_export_sim" -value "29" -objects $obj
set_property -name "webtalk.questa_export_sim" -value "29" -objects $obj
set_property -name "webtalk.riviera_export_sim" -value "29" -objects $obj
set_property -name "webtalk.vcs_export_sim" -value "29" -objects $obj
set_property -name "webtalk.xsim_export_sim" -value "29" -objects $obj
set_property -name "webtalk.xsim_launch_sim" -value "122" -objects $obj
set_property -name "xpm_libraries" -value "XPM_CDC" -objects $obj

#-------------------------------------------------------------------------------
# Sources
#-------------------------------------------------------------------------------
# Create 'sources_1' fileset (if not found)
if {[string equal [get_filesets -quiet sources_1] ""]} {
  create_fileset -srcset sources_1
}

# Include and package directories
set include_dirs {
  ../ip_repo/bfx/packages
  ../ip_repo/bfx/packages/3rd_party
  ../ip_repo/bfx/packages/bfx
  ../ip_repo/bfx/interfaces
  ../ip_repo/bfx/include/ace
  ../ip_repo/bfx/include/axi
  ../ip_repo/bfx/include/devil
  ../ip_repo/bfx/include/misc
  ../ip_repo/bfx/include/register_file
  ../ip_repo/bfx/3rd_party/rggen-sv-rtl
  ../ip_repo/bfx/3rd_party/pupl/common_cells/include/common_cells
  ../ip_repo/bfx/3rd_party/pupl/common_cells/src
  ../ip_repo/bfx/3rd_party/pupl/common_cells/src/deprecated
}

set srcs_dirs {
  ../ip_repo/bfx/rtl
  ../ip_repo/bfx/rtl/bfx_coherent_interface
  ../ip_repo/bfx/rtl/bfx_coherent_interface/ace_read_unit
  ../ip_repo/bfx/rtl/bfx_coherent_interface/ace_write_unit
  ../ip_repo/bfx/rtl/bfx_coherent_interface/snoop_unit
  ../ip_repo/bfx/rtl/bfx_controller
  ../ip_repo/bfx/rtl/bfx_controller/fetch_n_burn
  ../ip_repo/bfx/rtl/bfx_controller/fetch_n_execute
  ../ip_repo/bfx/rtl/bfx_if_arbiters
  ../ip_repo/bfx/rtl/bfx_if_arbiters/ci_arbiter
  ../ip_repo/bfx/rtl/bfx_interface_wrappers
  ../ip_repo/bfx/rtl/bfx_memory_interface
  ../ip_repo/bfx/rtl/bfx_memory_interface/read_unit
  ../ip_repo/bfx/rtl/bfx_memory_interface/write_unit
  ../ip_repo/bfx/rtl/bfx_register_file
  ../ip_repo/bfx/rtl/bfx_snoop_handler
  ../ip_repo/bfx/3rd_party/pupl/common_cells/include
  ../ip_repo/bfx/3rd_party/pupl/common_cells/include/common_cells
  ../ip_repo/bfx/3rd_party/pupl/common_cells/src
  ../ip_repo/bfx/3rd_party/pupl/common_cells/src/deprecated
  ../ip_repo/bfx/3rd_party/rggen-sv-rtl
  ../ip_repo/bfx/include
  ../ip_repo/bfx/include/ace
  ../ip_repo/bfx/include/axi
  ../ip_repo/bfx/include/devil
  ../ip_repo/bfx/include/misc
  ../ip_repo/bfx/include/register_file
  ../ip_repo/bfx/interfaces
  ../ip_repo/bfx/interfaces/3rd_party
  ../ip_repo/bfx/packages
  ../ip_repo/bfx/packages/3rd_party
  ../ip_repo/bfx/packages/bfx
}

set_property include_dirs $include_dirs [current_fileset]
add_files -fileset sources_1 -scan_for_includes $srcs_dirs

update_compile_order -fileset sources_1

# set_property top bfx_wrapper [get_filesets sim_1]
# set_property top_lib xil_defaultlib [get_filesets sim_1]

#-------------------------------------------------------------------------------
#IP Repo
#-------------------------------------------------------------------------------

# Set IP repository paths
set obj [get_filesets sources_1]
if { $obj != {} } {
   set_property "ip_repo_paths" "[file normalize "$origin_dir/../ip_repo"]" $obj

   # Rebuild user ip_repo's index before adding any source files
   update_ip_catalog -rebuild
}

# Set 'sources_1' fileset object
set obj [get_filesets sources_1]

# Create 'constrs_1' fileset (if not found)
if {[string equal [get_filesets -quiet constrs_1] ""]} {
  create_fileset -constrset constrs_1
}

# Set 'constrs_1' fileset object
set obj [get_filesets constrs_1]

# Empty (no sources present)

# Set 'constrs_1' fileset properties
set obj [get_filesets constrs_1]

# Create 'sim_1' fileset (if not found)
if {[string equal [get_filesets -quiet sim_1] ""]} {
  create_fileset -simset sim_1
}

# Set 'sim_1' fileset object
set obj [get_filesets sim_1]
set files [list \
 [file normalize "${origin_dir}/src/waves/devil_DUT.wcfg"] \
]
add_files -norecurse -fileset $obj $files

# Add local files from the original project (-no_copy_sources specified)
set files [list \
 [file normalize "${origin_dir}/src/sim/devil_tb.sv" ]\
]
set added_files [add_files -fileset sim_1 $files]

# Set 'sim_1' fileset file properties for remote files
# None

# Set 'sim_1' fileset file properties for local files
set file "${origin_dir}/src/sim/devil_tb.sv"
set file [file normalize $file]
set file_obj [get_files -of_objects [get_filesets sim_1] [list "*$file"]]
set_property -name "file_type" -value "SystemVerilog" -objects $file_obj

# Set 'sim_1' fileset properties
set obj [get_filesets sim_1]
set_property -name "top" -value "devil_tb" -objects $obj
set_property -name "top_auto_set" -value "0" -objects $obj
set_property -name "top_lib" -value "xil_defaultlib" -objects $obj

# Set 'utils_1' fileset object
set obj [get_filesets utils_1]
# Empty (no sources present)

# Set 'utils_1' fileset properties
set obj [get_filesets utils_1]

puts "INFO: Project created:${_xil_proj_name_}"

# Create block design
source $origin_dir/src/bd/design_1.tcl

 # Generate the wrapper
 set design_name [get_bd_designs]
 make_wrapper -files [get_files $design_name.bd] -top -import

# Update the compile order
update_compile_order -fileset sources_1
update_compile_order -fileset sim_1

save_bd_design

