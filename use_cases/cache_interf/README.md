# Profile-Guided Cache Interference

This use case evaluates whether **set-granular LLC miss profiles** collected by MemProf-IP can identify cache sets that are particularly sensitive to interference. A Linux benchmark runs in a Bao VM on one Cortex-A53 core, while an optional bare-metal interferer runs on the remaining three cores. Profiles collected with and without generic interference are used to select LLC sets for a targeted interferer. Execution times are then compared **with profiling disabled**.

The procedure below reproduces **one experiment** using `susanc-small` and the **32 highest-ranked LLC sets** on the ZCU104. Other benchmarks, target-set counts, and cache-coloring configurations can be evaluated afterwards.

## 1. Hardware Preparation

Follow the [hardware guide](../../hardware/README.md) to build the profiling hardware for the **ZCU104**, including RPF and MemProf-IP, and export the generated bitstream. If the hardware has already been built for another use case and its configuration has not changed, this step can be skipped.

Ensure the generated profiler bitstream is available at the location expected by the software build's `artifacts` derivation. This work's reference profiler uses **1,024 LLC-set counters** and a **1 ms profiling window**.

## 2. Software Builds for Profiling

Follow the [software guide](../../software/README.md) for the Nix build environment, SD-card deployment, and cleanup. From the repository root, enter the software directory:

```bash
cd software
```

Two **separate boot images** are required to obtain the reference profiles:

| Profile | `setup` | `profiler` | Purpose |
| --- | --- | --- | --- |
| Solo | `linux_solo` | `true` | Benchmark execution without an interference VM |
| Generic interference | `linux_gen_interf` | `true` | Same benchmark with the generic bare-metal interferer |

Build the solo configuration first:

```bash
nix-build -A gen_sd \
  --argstr platform zcu104 \
  --argstr setup linux_solo \
  --arg profiler true
```

Deploy its `result/boot_partition/` contents to the SD card using the [software guide](../../software/README.md). Confirm the card is mounted at `/media/$USER/BOOT` before running the provided deployment script. If using `sen_sd`, build it with **the same arguments**:

```bash
nix-build -A sen_sd -o send-sd \
  --argstr platform zcu104 \
  --argstr setup linux_solo \
  --arg profiler true

./send-sd
```

After completing the solo capture (Sections 3–5), repeat the build and deployment with `--argstr setup linux_gen_interf` and `--arg profiler true` to capture the interfered execution. **Do not combine frames from the two configurations.**

## 3. Receiving and Saving Profiling Data

On the host, use [`receive_ocm_frames.py`](receive_ocm_frames.py) to collect the profiling frames transmitted by the RPU. The commands below assume that the Python dependencies from the [use-cases guide](../README.md) have been installed.

From the repository root:

```bash
cd use_cases/cache_interference
```

For the **solo** image, start the receiver in a separate host terminal from the repository root:

```bash
cd use_cases/cache_usage/src

python3 receive_ocm_frames.py \
  --host 192.168.1.10 \
  --port 7 \
  --out-dir ../results/susanc-small/solo \
  --dump-words 0
```

For the **generic-interference** image, use a different directory:

```bash
python3 receive_ocm_frames.py \
  --host 192.168.1.10 \
  --port 7 \
  --out-dir ../results/susanc-small/interf \
  --dump-words 0
```

`192.168.1.10` and port `7` are the receiver's defaults, adjust them if the RPU transmitter uses different network settings. The receiver saves a binary payload (`frame_XXXXXXXX.bin`) and a text header (`frame_XXXXXXXX.txt`) for each received frame. Stop it after the benchmark finishes (for example, using `Ctrl+C`). Use a **fresh output directory for every independent run** to avoid overwriting frames with repeated IDs.

The receiver records frames continuously while connected and does not automatically isolate the benchmark interval. Keep the capture focused on the selected workload and retain comparable intervals for the solo and interference cases.

## 4. Booting the Board

Connect the board's **SD card**, **USB-UART serial console**, and **Ethernet** interface to the host setup. The profiling-data receiver must be able to reach the RPU's TCP service over Ethernet.

1. Insert the SD card containing the selected configuration and power on the board.
2. Open its serial console and stop at the **U-Boot prompt**.
3. On the host, start the profiling receiver as described in Section 3, preferably **before starting Bao** so the initial benchmark activity is not missed.
4. At the U-Boot prompt, execute:

```text
fatload mmc 0 0x200000 bao.img
bootm start 0x200000
bootm loados
bootm go
```

Bao boots the Linux VM and, for `linux_gen_interf`, the generic-interference VM.

**Note:** The supplied receiver attempts a TCP connection only once. If the RPU's TCP service is not yet listening, the receiver will exit with a connection error, run it again once the service is available.

## 5. Running a Profiling Benchmark in Linux

The Linux VM contains a `linux_prof/` directory with scripts that execute the MiBench workloads under `perf stat` while profiling is enabled.

From the **Linux VM's terminal** (not the host), change to the existing `linux_prof/` directory and run one benchmark:

```bash
cd linux_prof
./3_run_prof_susanc-small.sh
```

Alternatively, run all available benchmarks:

```bash
./3_run_prof_all.sh
```

For a controlled initial experiment, use **the same single benchmark** (`susanc-small`) in both the `linux_solo` and `linux_gen_interf` configurations. Preserve the received profiling frames, and only then proceed to another configuration.

## 6. Selecting the Targeted LLC Sets

With both sets of frames saved, run [`interf_sets.py`](interf_sets.py) **on the host**:

```bash
python3 interf_sets.py \
  --solo-dir ../results/susanc-small/solo \
  --interf-dir ../results/susanc-small/interf \
  --top-n 32 \
  | tee ../results/susanc-small/interf_sets_32.txt
```

For each LLC set, the script calculates the mean miss count in each capture, computes the increase under generic interference, and ranks sets by the **positive increase in miss activity**. It prints the ranking and a ready-to-copy C declaration:

```c
static const unsigned int interf_sets[32] = {
    /* Ranked cache-set indices generated by interf_sets.py */
};
```

Copy the **actual generated array**, not the illustrative declaration above, into the `target_interf` bare-metal source used by the Nix guest derivation. Replace the existing target-set list and ensure that any corresponding set-count definition agrees with the selected `--top-n` value.

By default, `interf_sets.py` discards the **first and last 10 profiling windows** from each capture (`--ignore-first 10 --ignore-last 10`). These values can be adjusted to exclude the beginning and end of the execution, but each trace must contain more windows than the total being discarded.

## 7. Measuring Execution-Time Interference

For the timing comparison, **disable MemProf-IP** in the software build. Build and boot each of the following configurations independently:

| Measurement | `setup` | `profiler` |
| --- | --- | --- |
| Baseline (solo) | `linux_solo` | `false` |
| Generic interference | `linux_gen_interf` | `false` |
| Profile-guided interference | `linux_target_interf` | `false` |

For example, after updating the `target_interf` source with the selected sets:

```bash
# From use_cases/cache_interf/
cd ../../software

nix-build -A gen_sd \
  --argstr platform zcu104 \
  --argstr setup linux_target_interf \
  --arg profiler false
```

Deploy the resulting boot files as described in the [software guide](../../software/README.md), restart the board, and boot Bao using the **same U-Boot commands from Section 4**. Repeat the procedure for `linux_solo` and `linux_gen_interf`, both with `--arg profiler false`, to obtain comparable baseline and generic-interference measurements.

In the **Linux VM**, use the scripts in `linux_solo/` for every profiling-disabled configuration:

```bash
cd linux_solo
./3_run_susanc-small.sh
```

Or execute the complete benchmark suite:

```bash
./3_run_all.sh
```

These scripts use `perf stat` to report benchmark execution measurements. Record the results for each configuration separately. The work's timing methodology uses **10 warm-up runs followed by 100 measured repetitions** per configuration.

Compare the **mean execution times** using the solo run as the baseline:

```text
Slowdown = mean execution time (interference scenario)
           / mean execution time (solo scenario)
```

A slowdown above 1 indicates increased execution time. The objective is to determine how much interference the 32 selected sets produce relative to generic interference.

## 8. Additional Configurations

Once the 32-set `susanc-small` experiment works, the same procedure can be repeated with other parameters:

- **Number of targeted sets:** rerun `interf_sets.py` with `--top-n 64`, `128`, `256`, or `512`, copy the newly generated C array into `target_interf`, rebuild `linux_target_interf` without profiling, and repeat the timing measurements.
- **Benchmark:** run the matching `3_run_prof_<benchmark>.sh` and `3_run_<benchmark>.sh` scripts, collect new solo/interference profiles in benchmark-specific directories, and recompute the target sets for that workload.
- **Active interference cores:** adjust the bare-metal interferer's core participation and measure again (by adjusting the correspoding Bao configuration or disabling running cores in run time with xsdb). This work compares one, two, and three interference cores.
- **Cache coloring:** to reproduce the partitioned comparison, retain the selected target-set list and rebuild with `linux_solo_col`, `linux_gen_interf_col`, and `linux_target_interf_col`, all with `--arg profiler false`. Configure/verify Bao's allocation of **four LLC colors per VM** and use the colored solo run as the comparison baseline. Reprofiling under colored setups and recalculating the ranking is possible, but constitutes a separate experimental variant.

Keep the benchmark, input size, target-set list, core allocation, and profiling state unchanged whenever comparing two timing configurations.