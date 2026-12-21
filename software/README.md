# Software

This directory contains the Nix-based build environment for the software components of the memory-profiling infrastructure, including the Bao hypervisor, guest applications, platform firmware, and SD-card boot files.

## 1. Directory Structure

```text
software/
├── artifacts/      # Source files, patches, and prebuilt inputs
├── pkgs/           # Nix derivations for software components
├── default.nix     # Main build entry point and parameters
├── setups.nix      # Predefined experimental configurations
└── README.md
```

## 2. Build Configurations

The build is configured through three arguments in `default.nix`:

| Parameter | Values | Default | Description |
| --- | --- | --- | --- |
| `platform` | `zcu102`, `zcu104` | `zcu104` | Target development board. |
| `setup` | See below | `linux_solo` | Selects the Bao configuration and guest applications. |
| `profiler` | `true`, `false` | `true` | Includes or excludes the hardware profiler bitstream, RPU transmitter, and associated ATF modifications. |

The available setups are:

| Setup | Description |
| --- | --- |
| `linux_solo` | Linux VM without an interfering guest. |
| `linux_gen_interf` | Linux VM with a generic bare-metal interferer. |
| `linux_target_interf` | Linux VM with a targeted bare-metal interferer. |
| `linux_solo_col` | Linux VM with cache coloring. |
| `linux_gen_interf_col` | Linux VM with generic interference and cache coloring. |
| `linux_target_interf_col` | Linux VM with targeted interference and cache coloring. |
| `spy_trojan` | Spy and Trojan bare-metal VMs without cache coloring. |
| `spy_trojan_col` | Spy and Trojan bare-metal VMs with cache coloring. |

## 3. Building

From the repository root, enter the software directory:

```bash
cd software
```

To build the complete SD-card boot image using the default configuration (`linux_solo` on `zcu104`, with profiling enabled):

```bash
nix-build -A gen_sd
```

To select a different configuration:

```bash
# Linux with targeted interference, ZCU104, profiling enabled
nix-build -A gen_sd \
  --argstr platform zcu104 \
  --argstr setup linux_target_interf \
  --arg profiler true

# Spy–Trojan with cache coloring, ZCU102, profiling disabled
nix-build -A gen_sd \
  --argstr platform zcu102 \
  --argstr setup spy_trojan_col \
  --arg profiler false
```

The resulting files are available through `result/boot_partition/`, including `BOOT.BIN` and `bao.img`.

Individual components can also be built by replacing `gen_sd` with an attribute such as `bao` or `atf`.

To copy the generated boot artifacts to an SD card, build the deployment script using the same configuration parameters:

```bash
nix-build -A sen_sd -o send-sd
```
Then execute the generated script:

```bash
./send-sd
```
The script copies the boot artifacts to the SD card mounted at `/media/$USER/BOOT`.

### 4. Cleaning Build Outputs

By default, `nix-build` creates a `result` symbolic link pointing to its output in the Nix store.

To remove this link:

```bash
rm -r result*
```
Removing `result` does not immediately delete the build from `/nix/store`. To remove store paths that are no longer referenced by any garbage-collection root:

```bash
nix-store --gc
```

**Note:** Nix garbage collection operates on the shared store, not only on this project. Outputs still referenced by other result links, profiles, or garbage-collection roots will be preserved.

For a more aggressive system-wide cleanup, `nix-collect-garbage -d` also deletes old profile generations. Use this only when those generations are no longer needed.