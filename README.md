# RPFramework — Framework for Rapid Prototyping of Coherent Hardware Accelerators

RPFramework is an FPGA-based framework for rapidly prototyping fully coherent hardware accelerators in heterogeneous CPU+FPGA systems. It separates accelerator-specific functionality from the protocol and interface logic required for coherent integration, exposing an instruction-driven interface for non-coherent memory accesses, coherent transactions, and coherence monitoring.

The repository also includes **MemProf-IP**, a coherent memory-profiling accelerator built on the framework, and an end-to-end infrastructure for collecting set-granular last-level cache (LLC) miss information. The accompanying experiments explore memory-system **safety** and **security** through interference, cache partitioning, and covert-channel analysis.

## Repository Structure

- [`hardware/`](hardware/) — RTL sources, packaged FPGA IPs (RPFramework and MemProf-IP), Vivado integration scripts, and automated hardware builds. See the [hardware guide](hardware/README.md).
- [`software/`](software/) — Nix-based build environment for Bao, guest applications, platform firmware, profiling software, and SD-card boot artifacts. See the [software guide](software/README.md).
- [`use_cases/`](use_cases/) — Experiment-specific source code, configurations, and reproduction instructions for the evaluated use cases.

## Supported Platforms

The build environment targets **AMD Zynq UltraScale+ MPSoC** development boards:

- **ZCU104** — primary platform used for the work's experimental evaluation.
- **ZCU102** — supported by the parameterized hardware/software build configurations. Individual experiments may require board-specific validation.

## Use Cases

The framework is demonstrated through four experimental use cases spanning safety and security, from both attack and defense perspectives, alongside a cache-activity visualization use case:

| Area | Use case | Description |
| --- | --- | --- |
| Profiling · Visualization | [Cache Activity Visualization](use_cases/cache_visualization/) | Generates an animated visualization of LLC-set miss activity over time using profiling data collected by MemProf-IP. |
| Safety · Attack | [Profile-Guided Cache Interference](use_cases/cache_interf/) | Uses memory profiles to identify LLC sets for selective interference against Linux workloads. |
| Safety · Defense | [Cache-Usage Inference for Coloring](use_cases/cache_usage/) | Derives workload-specific LLC cache-color allocations from profiling information and evaluates cache partitioning. |
| Security · Attack | [Cache Covert-Channel Detection](use_cases/covert_channel/) | Observes a Spy–Trojan cache covert channel using set-granular LLC profiling and Prime+Probe measurements. |
| Security · Defense | [Cache Covert-Channel Suppression](use_cases/covert_channel_suppression/) | Evaluates the effect of cache coloring on communication between isolated Spy and Trojan VMs. |

Each use-case directory provides the relevant source code, configurations, and instructions to reproduce the corresponding experiment or visualization.