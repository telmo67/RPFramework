# Cache-Usage Inference for Coloring

This use case evaluates whether **set-granular LLC miss profiles** collected by MemProf-IP can estimate the cache capacity meaningfully used by a Linux workload and guide its **cache-color allocation**. The workload executes in a Bao VM on one Cortex-A53 core, while a generic bare-metal interferer uses the other three cores during profiling. The inferred allocation is then compared with execution times measured under different cache partitions, **with profiling disabled**.

The procedure below reproduces **one experiment** using `susanc-small` on the **ZCU104**, with an eight-color LLC. Afterward, the same procedure can be repeated for other benchmarks and color allocations.

## 1. Hardware Preparation

Follow the [hardware guide](../../hardware/README.md) to build and export the profiler hardware for the **ZCU104**, including RPF and MemProf-IP. If the appropriate bitstream has already been built for another use case, this step can be skipped.

Ensure that the resulting bitstream is available in the location expected by the software build's `artifacts` derivation. The reference configuration monitors **1,024 LLC sets** using **1 ms profiling windows**.

## 2. Software Build for Profiling

Follow the [software guide](../../software/README.md) for the Nix build environment and SD-card deployment. Cache-usage inference requires **one profiling configuration**: `linux_gen_interf` with `profiler = true`. Generic interference increases evictions and exposes cache regions whose frequently reused lines might otherwise remain resident and produce few observable misses.

From the repository root:

```bash
cd software

nix-build -A gen_sd \
  --argstr platform zcu104 \
  --argstr setup linux_gen_interf \
  --arg profiler true
```

Deploy the generated `result/boot_partition/` to an SD card, following the [software guide](../../software/README.md). To use the provided deployment script, build it with the **same parameters**:

```bash
nix-build -A sen_sd -o send-sd \
  --argstr platform zcu104 \
  --argstr setup linux_gen_interf \
  --arg profiler true

./send-sd
```

Verify that the intended SD card is mounted at `/media/$USER/BOOT` before deployment.

## 3. Receiving and Saving Profiling Data

On the host, use [`receive_ocm_frames.py`](src/receive_ocm_frames.py) to collect the frames transmitted by the RPU. Install the Python dependencies described in the [use-cases guide](../README.md) beforehand.

From the repository root, open a separate host terminal:

```bash
cd use_cases/cache_usage/src

python3 receive_ocm_frames.py \
  --host 192.168.1.10 \
  --port 7 \
  --out-dir ../results/susanc-small/profile_interf \
  --dump-words 0
```

`192.168.1.10` and port `7` are the receiver defaults, change them if your RPU transmitter uses different settings. Each received frame is saved as a binary payload (`frame_XXXXXXXX.bin`) and a matching text header (`frame_XXXXXXXX.txt`). Use a **new output directory for each independent capture**, since reusing one can overwrite frames with identical IDs.

Start the receiver **before booting Bao**, when possible, and keep it running while the benchmark executes. The receiver connects only once: if the TCP service is not ready, restart the receiver when the RPU becomes reachable. After the benchmark completes, stop reception with `Ctrl+C`.

The receiver records continuously while connected, it cannot identify the benchmark interval automatically. Keep the captured trace focused on the selected workload and exclude startup/shutdown activity during analysis.

## 4. Booting the Board

Connect the **SD card**, **USB-UART serial console**, and **Ethernet** interface, and ensure that the board is configured to boot from the SD card.

1. Insert the SD card containing the profiling-enabled `linux_gen_interf` image and power on the board.
2. Open the board's serial console and stop at the **U-Boot prompt**.
3. Start the receiver described in Section 3 on the host, preferably before starting Bao.
4. Execute the following commands in U-Boot:

```text
fatload mmc 0 0x200000 bao.img
bootm start 0x200000
bootm loados
bootm go
```

Bao starts the Linux benchmark VM and generic-interference VM. Wait until Linux is ready before starting a benchmark.

## 5. Running a Profiling Benchmark in Linux

The Linux VM contains benchmark scripts in the `linux_prof/` and `linux_solo/` directories.

In the **Linux VM's terminal** (not the host), navigate to `linux_prof/` and run the chosen benchmark:

```bash
cd linux_prof
./3_run_prof_susanc-small.sh
```

To run all available benchmarks instead:

```bash
./3_run_prof_all.sh
```

The scripts execute the selected benchmark under `perf stat`. For this initial reproduction, capture **only `susanc-small`** and preserve its complete profiling frames in `results/susanc-small/profile_interf/`. Other benchmarks require separate captures and analyses.

## 6. Inferring the Cache-Color Allocation

After capturing the profile, process it on the **host**, from `use_cases/cache_usage/src/`:

```bash
python3 cache_usage.py \
  --input-dir ../results/susanc-small/profile_interf \
  --ignore-first 10 \
  --ignore-last 10 \
  | tee ../results/susanc-small/inference.txt
```

The included [`cache_usage.py`](src/cache_usage.py) implements the two-stage cache-usage inference procedure:

1. Reconstructs the profiling data as a matrix of profiling windows × LLC sets, excluding the specified initial and final windows.
2. Applies a logarithmic transformation (`log1p`) and **Otsu thresholding** to nonzero miss counts to determine an activity threshold (`T_count`).
3. Computes, for each LLC set, the **fraction of profiling windows** in which its miss count meets or exceeds `T_count`.
4. Applies Otsu thresholding to nonzero presence values to determine a persistence threshold (`T_presence`), identifying the relevant LLC sets (`R`).
5. Converts the number of relevant sets into an estimated cache-color requirement, using **128 LLC sets per color** in the reference configuration:

   `suggested colors = ceil(R / 128)`

The script prints the calculated thresholds, the number of relevant sets, and the suggested number of colors. The reference configuration assumes **1,024 LLC sets and 8 cache colors**, defined directly in `cache_usage.py`.

The **first and last 10 profiling windows** are excluded by default, although these values can be adjusted to isolate the benchmark execution interval. The inference estimates **useful LLC capacity**, rather than specific physical colors, and does not necessarily identify the performance-optimal allocation.


## 7. Measuring Execution Time with Cache Coloring

Performance measurements must be performed **without the profiler**. Compare the inferred allocation against measured times under reduced LLC capacity, both with and without an interference VM.

| Measurement | `setup` | `profiler` | Color allocation |
| --- | --- | --- | --- |
| Unpartitioned solo baseline | `linux_solo` | `false` | Full LLC, no color restriction |
| Solo with cache coloring | `linux_solo_col` | `false` | 2–8 colors assigned to Linux |
| Unpartitioned generic interference | `linux_gen_interf` | `false` | Shared LLC, no color restriction |
| Generic interference with cache coloring | `linux_gen_interf_col` | `false` | 2–7 colors to Linux, remaining colors to interferer |

For **one example measurement**, assign four LLC colors to each VM in the corresponding Bao configuration, then build:

```bash
# From the repository root
cd software

nix-build -A gen_sd \
  --argstr platform zcu104 \
  --argstr setup linux_gen_interf_col \
  --arg profiler false
```

**Important:** The `setup` option selects the Bao configuration, but does **not** select the number of colors automatically. Before each colored build, modify or verify the LLC color assignments in the corresponding Bao configuration source. With eight available colors, Linux and the interferer must receive disjoint allocations whose totals reflect the desired partition (for example, **four colors each**). Rebuild the SD-card image after any change.

Deploy the new boot files using the [software guide](../../software/README.md), restart the board, and repeat the **U-Boot sequence in Section 4**. For each performance run, use the `linux_solo/` scripts in the **prebuilt Linux VM**, irrespective of whether an interference VM is present:

```bash
cd linux_solo
./3_run_susanc-small.sh
```

Or run all benchmarks:

```bash
./3_run_all.sh
```

These scripts measure execution using `perf stat`. The reference procedure uses **10 warm-up executions followed by 100 measured repetitions**, comparing the arithmetic mean for each configuration. Save the benchmark output separately for every allocation (for example, `solo_8`, `solo_col_4`, `interf_unpartitioned`, and `interf_col_4`).

To evaluate the complete capacity sweep, rebuild and repeat the measurements with **2 through 8 colors** assigned to the solo Linux VM, and with **2 through 7 colors** assigned to Linux under generic interference (the remaining colors going to the interferer). Keep the same benchmark, input size, and CPU allocation across the comparisons.

## 8. Comparing Results and Additional Configurations

Normalize each mean execution time against the **unpartitioned solo** execution:

```text
Normalized execution time = mean execution time (selected scenario)
                            / mean execution time (unpartitioned solo)
```

Compare the measured results across color counts, and identify the best-performing allocation under generic interference. Then compare that empirical result with the number of colors estimated from the profiling trace in Section 6. The objective is to determine whether the inferred allocation preserves most of the workload's performance while reserving fewer colors than the full LLC.

To repeat this experiment for other conditions:

- **Different benchmarks:** Run the corresponding `3_run_prof_<benchmark>.sh` and `3_run_<benchmark>.sh` scripts, create a separate profile directory, and recompute the inferred allocation for each workload.
- **Different LLC color counts:** Modify the relevant Bao configuration before rebuilding each `linux_solo_col` or `linux_gen_interf_col` image. Change only the intended allocation between measurements.
- **Different profiling intervals:** If the capture includes initialization or shutdown windows, adjust `--ignore-first` and `--ignore-last` in the host analysis. Hardware-level sampling-period changes require regenerating the profiler design.

Cache coloring isolates LLC capacity but does not isolate all shared memory-system resources. As a result, the allocation inferred from LLC-set activity is a useful starting point rather than a guarantee of the lowest execution time, particularly when an interfering workload also shares the system bus and memory controller.