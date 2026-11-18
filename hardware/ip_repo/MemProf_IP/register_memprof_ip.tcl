# register_memprof_ip.tcl
# Register the packaged MemProf IP in the currently open Vivado project.
# Expected location (relative to this script):
#   /ip/component.xml
# Also accepts MemProf-IP as the package directory name.

if {[llength [get_projects -quiet]] == 0} {
    error "MemProf IP registration requires an open Vivado project. Run create_project or open_project first."
}

set _memprof_srcset [get_filesets -quiet sources_1]
if {[llength $_memprof_srcset] == 0} {
    error "MemProf IP registration: Vivado sources_1 fileset not found."
}

# Resolve the repository relative to this file, not Vivado's working directory.
set _memprof_script_dir [file dirname [file normalize [info script]]]
set _memprof_package_dir [file normalize [file join $_memprof_script_dir]]

if {![file isdirectory $_memprof_package_dir]} {
    error "Memprof IP package directory not found: $_memprof_package_dir"
}

# Support a component.xml at the package root or one directory below it.
set _memprof_component [file join $_memprof_package_dir ip component.xml]
if {$_memprof_component eq ""} {
    error "Memprof-IP packaged component.xml not found under $_memprof_package_dir (root or immediate subdirectory)."
}

# Add only this IP repository, preserving all repositories already configured.
set _memprof_paths [get_property IP_REPO_PATHS $_memprof_srcset]
set _memprof_registered 0
foreach _memprof_path $_memprof_paths {
    if {[file normalize $_memprof_path] eq $_memprof_package_dir} {
        set _memprof_registered 1
        break
    }
}
if {!$_memprof_registered} {
    lappend _memprof_paths $_memprof_package_dir
    set_property IP_REPO_PATHS $_memprof_paths $_memprof_srcset
}

update_ip_catalog -rebuild

set _memprof_vlnv {user.org:user:MemProf:4.0}
if {[llength [get_ipdefs -all -quiet $_memprof_vlnv]] == 0} {
    error "MemProf IP $_memprof_vlnv not found in the Vivado IP catalog after registration. Check $_memprof_component, packaging, and target-device support."
}
puts "INFO: Registered MemProf IP ($_memprof_vlnv) from $_memprof_package_dir"