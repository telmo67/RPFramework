# register_rpf_ip.tcl
# Register the packaged RPF IP in the currently open Vivado project.
# Expected location (relative to this script):
#   ../ip_repo/rpf/ip/component.xml
# Use from hardware/rpf/build_rpf.tcl AFTER create_project:
#   source [file join $origin_dir register_rpf_ip.tcl]

if {[llength [get_projects -quiet]] == 0} {
    error "RPF IP registration requires an open Vivado project. Run create_project or open_project first."
}

set _rpf_srcset [get_filesets -quiet sources_1]
if {[llength $_rpf_srcset] == 0} {
    error "RPF IP registration: Vivado sources_1 fileset not found."
}

# Resolve the repository relative to this file, not Vivado's working directory.
set _rpf_script_dir [file dirname [file normalize [info script]]]
set _rpf_package_dir [file normalize [file join $_rpf_script_dir]]

if {![file isdirectory $_rpf_package_dir]} {
    error "RPF IP package directory not found: $_rpf_package_dir"
}

# Support a component.xml at the package root or one directory below it.
set _rpf_component [file join $_rpf_package_dir ip component.xml]
if {$_rpf_component eq ""} {
    error "RPF packaged component.xml not found under $_rpf_package_dir (root or immediate subdirectory)."
}

# Add only this IP repository, preserving all repositories already configured.
set _rpf_paths [get_property IP_REPO_PATHS $_rpf_srcset]
set _rpf_registered 0
foreach _rpf_path $_rpf_paths {
    if {[file normalize $_rpf_path] eq $_rpf_package_dir} {
        set _rpf_registered 1
        break
    }
}
if {!$_rpf_registered} {
    lappend _rpf_paths $_rpf_package_dir
    set_property IP_REPO_PATHS $_rpf_paths $_rpf_srcset
}

update_ip_catalog -rebuild

set _rpf_vlnv {user.org:user:rpf:1.0}
if {[llength [get_ipdefs -all -quiet $_rpf_vlnv]] == 0} {
    error "RPF IP $_rpf_vlnv not found in the Vivado IP catalog after registration. Check $_rpf_component, packaging, and target-device support."
}
puts "INFO: Registered RPF IP ($_rpf_vlnv) from $_rpf_package_dir"