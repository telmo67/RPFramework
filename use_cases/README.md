# Use Cases

This directory contains the experimental use cases and visualization tools developed to evaluate and demonstrate RPFramework and its MemProf-IP memory-profiling accelerator, covering cache-activity characterization and safety- and security-oriented applications of coherent memory profiling.

## 1. Available Use Cases

| Area | Use Case | Description |
| --- | --- | --- |
| Profiling · Visualization | [Cache Activity Visualization](cache_visualization/) | Generates a video representation of LLC-set miss activity over successive profiling windows, allowing the spatial and temporal distribution of cache misses to be inspected. |
| Safety · Attack | [Profile-Guided Cache Interference](cache_interf/) | Identifies workload-sensitive LLC sets to generate targeted cache interference and evaluate its impact on execution performance. |
| Safety · Defense | [Cache-Usage Inference for Coloring](cache_usage/) | Uses memory-profiling information to infer workload-specific cache-color allocations and evaluate their effectiveness in reducing interference. |
| Security · Attack | [Cache Covert-Channel Detection](covert_channel/) | Detects and characterizes a Spy–Trojan cache covert channel through LLC miss profiling and Prime+Probe measurements. |
| Security · Defense | [Cache Covert-Channel Suppression](covert_channel_suppression/) | Evaluates the effectiveness of cache coloring in suppressing information leakage through shared cache resources. |

Each use-case directory contains the necessary configurations, source code, and instructions to reproduce the corresponding experiments presented in the developed work.

## 2. Requirements

### Hardware

- **Target platform:** AMD Zynq UltraScale+ MPSoC development board:
  - **ZCU104** — Primary platform used for the work experiments.
  - **ZCU102** — Supported by the build infrastructure, experimental results may require additional validation.
- **SD card:** For loading the generated boot artifacts.
- **USB-UART connection:** For serial communication with the board.
- **Ethernet connection:** For receiving memory-profiling data from the board.
- **Host computer:** For building, controlling, and collecting experimental measurements.

### Software

- **AMD Vivado 2025.2:** For FPGA IP integration and hardware generation.
- **Nix package manager:** For reproducible software builds, using the `nixpkgs` 22.11 dependency set.
- **Serial terminal application:** For interacting with the target platform through UART.
- **Python:** To execute scripts for receiving and analysing profiling data.

### Python Dependencies

The host-side data collection, processing, and visualization scripts require Python 3 and the external packages listed in [`requirements.txt`](requirements.txt).

To install the dependencies in an isolated environment:

```bash
cd use_cases
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
```

To leave the isolated environemnt, use:

```bash
deactivate
```

The same environment can be reused across all use cases.