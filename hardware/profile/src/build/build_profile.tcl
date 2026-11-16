# RPF Vivado 2025.2 project builder for ZCU102 and ZCU104
#
# Layout (relative to this file):
#   hardware/profile/src/build/build_profile.tcl
#   hardware/ip_repo/<packaged IP>/.../component.xml
#
# Usage (arguments may be given in either order):
#   vivado -mode gui   -source build_profile.tcl -tclargs zcu104 gui
#   vivado -mode gui   -source build_profile.tcl -tclargs zcu102 gui
#   vivado -mode batch -source build_profile.tcl -tclargs zcu104 bitstream
#   vivado -mode batch -source build_profile.tcl -tclargs zcu102 bitstream
# Default: zcu104 gui

set project_name profile
set bd_name design_1

# -----------------------------------------------------------------------------
# CLI arguments
# -----------------------------------------------------------------------------
set ::profile_target_board zcu104
set mode gui
set seen_board 0
set seen_mode 0

foreach argument $::argv {
    set argument [string tolower $argument]
    switch -exact -- $argument {
        zcu102 -
        zcu104 {
            if {$seen_board} { error "Specify only one board (zcu102 or zcu104)." }
            set ::profile_target_board $argument
            set seen_board 1
        }
        gui -
        bitstream {
            if {$seen_mode} { error "Specify only one mode (gui or bitstream)." }
            set mode $argument
            set seen_mode 1
        }
        default {
            error "Unknown argument '$argument'. Usage: -tclargs <zcu102|zcu104> <gui|bitstream>"
        }
    }
}

# Board's FPGA device: board files supply the DDR/MIO presets separately.
array set device_parts {
    zcu102 xczu9eg-ffvb1156-2-e
    zcu104 xczu7ev-ffvc1156-2-e
}
set device_part $device_parts($::profile_target_board)

if {[version -short] ne "2025.2"} {
    error "This block design was exported by Vivado 2025.2; running [version -short]. Re-export for this version before building."
}

# Resolve paths relative to this Tcl file, not the launching shell.
set origin_dir [file dirname [file normalize [info script]]]
set project_root [file join $origin_dir "profile_$::profile_target_board"]
set ip_repo [file normalize [file join $origin_dir .. .. .. ip_repo]]
set bd_script [file join $origin_dir .. bd design_1.tcl]
set project_file [file join $project_root ${project_name}.xpr]

if {![file isfile $bd_script]} {
    error "Required block-design script not found: $bd_script"
}
if {![file isdirectory $ip_repo]} {
    error "Packaged IP repository not found: $ip_repo"
}
if {[file exists $project_root]} {
    error "Build directory already exists: $project_root. Archive/remove it before rebuilding, or open its existing project."
}

puts "INFO: Board=$::profile_target_board; mode=$mode; part=$device_part"
puts "INFO: Project path=$project_file"

create_project $project_name $project_root -part $device_part

# Prefer installed board metadata over a hardcoded board-file version.
set board_parts [get_board_parts -quiet -latest_file_version -latest_hw_revision "xilinx.com:$::profile_target_board:part0:*"]
if {[llength $board_parts] == 0} {
    error "Board file for $::profile_target_board not installed. Install it in Vivado Board Store before continuing."
}
set board_part [lindex $board_parts 0]
set_property BOARD_PART $board_part [current_project]
set_property target_language Verilog [current_project]
puts "INFO: Selected board definition: $board_part"

# Register packaged RPF and MemProf IP (do not add their HDL recursively).
set_property ip_repo_paths [list $ip_repo] [get_filesets sources_1]
update_ip_catalog -rebuild

# Build design using the selected board's PS configuration.
source $bd_script
set bd_file [get_files -quiet ${bd_name}.bd]
if {[llength $bd_file] != 1} {
    error "Expected exactly one ${bd_name}.bd after sourcing $bd_script; got '$bd_file'."
}
current_bd_design $bd_name
validate_bd_design
save_bd_design

# Generate output products and the top-level HDL wrapper.
generate_target all $bd_file
make_wrapper -files $bd_file -top -import
set_property top ${bd_name}_wrapper [get_filesets sources_1]
update_compile_order -fileset sources_1
# Project properties are persisted by Vivado; no separate save_project Tcl call.

puts "INFO: Block design and wrapper ready: ${bd_name}_wrapper"
puts "INFO: Project: $project_file"

if {$mode eq "bitstream"} {
    puts "INFO: Launching synthesis..."
    launch_runs synth_1 -jobs 2
    wait_on_run synth_1
    set synth_progress [get_property PROGRESS [get_runs synth_1]]
    set synth_status [get_property STATUS [get_runs synth_1]]
    if {$synth_progress ne "100%" || ![string match "*Complete!*" $synth_status]} {
        error "Synthesis failed: status='$synth_status', progress='$synth_progress'"
    }

    puts "INFO: Launching implementation and write_bitstream..."
    launch_runs impl_1 -to_step write_bitstream -jobs 2
    wait_on_run impl_1
    set impl_progress [get_property PROGRESS [get_runs impl_1]]
    set impl_status [get_property STATUS [get_runs impl_1]]
    if {$impl_progress ne "100%" || ![string match "*Complete!*" $impl_status]} {
        error "Implementation/bitstream failed: status='$impl_status', progress='$impl_progress'"
    }

    set bitstream [file join $project_root ${project_name}.runs impl_1 ${bd_name}_wrapper.bit]
    if {![file isfile $bitstream]} {
        error "Bitstream run completed but the expected .bit file is missing: $bitstream"
    }
    puts "INFO: Bitstream: $bitstream"
} else {
    puts "INFO: GUI mode: project is ready for inspection and interactive runs."
}