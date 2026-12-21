# Hardware

This directory contains the FPGA IP cores and Vivado scripts required to build the complete memory-profiling infrastructure for the AMD ZCU102 and ZCU104 development boards.

## 1. FPGA IPs and Vivado IP Catalog

The [`ip_repo/`](ip_repo/) directory contains two independently reusable, packaged IP cores:

- **[RPF](ip_repo/rpf/)** — The Rapid Prototyping Framework, which provides reusable AXI/ACE interfaces and the protocol-handling mechanisms needed for coherent and non-coherent memory operations and snoop monitoring.
- **[MemProf-IP](ip_repo/MemProf_IP/)** — A profiling accelerator built on RPF that observes coherence activity to collect set-granular last-level cache (LLC) miss information.

To add either IP **individually** to an existing Vivado project:

1. Open the project in Vivado and navigate to **Tools → Settings → IP → Repository**.
2. Select **Add Repository** and choose the packaged IP directory containing its `component.xml` file (inside `ip_repo/rpf/` or `ip_repo/MemProf_IP/`, use the `ip/` subdirectory).
3. Apply the changes and confirm that the selected IP appears in the **IP Catalog**.
4. Repeat for the other IP if your design requires it.

Alternatively, with an existing Vivado project open and the Tcl Console's working directory set to ['hardware/'](.), register either IP individually using:

```tcl
set ip_repo [file normalize [file join [pwd] ip_repo]]

# Register RPF
source [file join $ip_repo rpf register_rpf_ip.tcl]

# Register MemProf-IP
source [file join $ip_repo MemProf_IP register_memprof_ip.tcl]
```

The complete profiler build scripts register the required IP repositories automatically.

## 2. Building the Complete Profiler

The [`profile/`](profile/) directory contains the scripts for generating or inspecting the complete Vivado block design and exporting its bitstream. 

To open a Vivado project and generate and inspect the project's block design, from the repository root, do:

```bash
cd hardware/profile

# Create/open the block design in Vivado's graphical interface
./1_build.sh graph zcu104
# or (depending on the target platform)
./1_build.sh graph zcu102
```
Instead, to automatically generate a bitstream:

```bash
# Build the project and generate a bitstream
./1_build.sh build zcu104
# or
./1_build.sh build zcu102
```

After a successful build, export the corresponding bitstream with:

```bash
./2_save_bitstream.sh zcu104
# or
./2_save_bitstream.sh zcu102
```

The supported target platforms are **`zcu102`** and **`zcu104`**, `graph` opens the design for inspection while `build` runs the automated hardware build. The scripts were developed using **Vivado 2025.2**.