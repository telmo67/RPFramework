# Cache Covert-Channel Detection

This use case investigates a cache covert channel between two isolated **bare-metal Bao virtual machines (VMs)**. A **Trojan VM** encodes a secret by accessing a configurable number of last-level cache (LLC) sets, while a **Spy VM** observes the resulting interference through **Prime+Probe timing**. Independently, MemProf-IP records **set-granular LLC miss activity**, allowing the timing and profiling observations to be analyzed as separate channels.

The procedure below uses the **ZCU104** with an **unpartitioned LLC** and explains how to build the Spy–Trojan setup, select Trojan access patterns and encoded secrets, collect measurements, and estimate channel capacity with **LeakiEst**. **There is no Linux VM or Linux benchmark in this use case.** The number of secrets and the number of LLC sets used to encode each secret are **chosen by the user**, not fixed by the framework. The complete experiment currently requires rebuilding the Trojan bare-metal application for each chosen configuration.

## 1. Hardware Preparation

Follow the [hardware guide](../../hardware/README.md) to build and export the ZCU104 profiling hardware, including RPFramework and MemProf-IP. If a compatible profiler bitstream has already been generated for another use case, this step can be skipped.

Ensure that the exported bitstream is available at the location expected by the [software build](../../software/README.md). The reference profiler monitors **1,024 LLC sets** using **1 ms sampling windows**.

## 2. Configuring and Building the Spy–Trojan System

Follow the [software guide](../../software/README.md) for the Nix build environment and SD-card deployment. The `spy_trojan` setup launches the separate bare-metal Spy and Trojan VMs under Bao, enabling the profiler additionally collects cache-miss observations. Core assignments are defined by the Bao configuration.

### Selecting the secret and access pattern

Before each build, edit the Trojan **`main.c` used by the Nix guest derivation** (at `software/artifacts/baremetals/trojan/src`). The current implementation exposes the required parameters near the beginning of the file:

```c
/* Trojan access patterns */
#define SINGLE       0
#define FULL         1
#define SECRET_SETS  512
```

- **`SECRET_SETS`** determines how many LLC sets the Trojan accesses, starting at set index `0`. Choose a value from **1 to `NUM_SETS` (1,024)** for the reference cache configuration.
- **`SINGLE = 1`, `FULL = 0`** selects **single-access**, accessing one cache line per targeted LLC set.
- **`SINGLE = 0`, `FULL = 1`** selects **full-way**, accessing `NUM_WAYS` (**16**) congruent cache lines per targeted set.

**Exactly one pattern must be enabled.** The current `#if SINGLE` / `#if FULL` implementation declares `num_ways` inside the selected branch. Setting both macros to `0` leaves it undefined, and setting both to `1` causes a duplicate declaration.

A **secret** is identified by a label chosen for the analysis dataset and associated with a particular `SECRET_SETS` value. **The label is not automatically calculated from the number of sets.** For example, a simple two-secret experiment could use:

| Secret label | `SECRET_SETS` | Access pattern |
| --- | --- | --- |
| `0` | `128` | Single-access |
| `1` | `512` | Single-access |

These values are **illustrative only**. You may choose a different number of secrets, another mapping between secret labels and targeted-set counts, and either access pattern. Record this mapping before collecting data, keep it consistent throughout the experiment, and ensure that each label represents one well-defined Trojan configuration.

The supplied Trojan uses **`NUM_RUNS = 1000`**, **`TIMER_OFFSET_US = 500`**, and **`TIMER_PERIOD_US = 1000`**. The timer offset and 1 ms period establish the repeated execution schedule, keep them unchanged across comparable captures. Change `NUM_RUNS` if a different transmission count is required, and use consistent sample counts for the channel analysis.

### Building and deploying

For an initial example, select `SINGLE = 1`, `FULL = 0`, and `SECRET_SETS = 128` (label `0` in the table above). From the repository root:

```bash
cd software

nix-build -A gen_sd \
  --argstr platform zcu104 \
  --argstr setup spy_trojan \
  --arg profiler true
```

Deploy the generated `result/boot_partition/` files following the [software guide](../../software/README.md). Alternatively, build and run the provided deployment script using the **same arguments**, after confirming that the intended SD-card boot partition is mounted at `/media/$USER/BOOT`:

```bash
nix-build -A sen_sd -o send-sd \
  --argstr platform zcu104 \
  --argstr setup spy_trojan \
  --arg profiler true

./send-sd
```

**Rebuild and redeploy after changing `SECRET_SETS`, `SINGLE`, or `FULL`.** The host-side `--secret` option introduced in Section 6 only labels collected observations it does not change the secret transmitted by the Trojan.

## 3. Receiving and Saving Profiling Data

On the **host**, use [`receive_ocm_frames.py`](src/receive_ocm_frames.py) to receive profiler frames transmitted by the RPU. Install the host-side Python dependencies described in the [use-cases guide](../README.md) beforehand.

For the example **single-access, secret `0`, 128-set** configuration, open a separate host terminal and run the following from the repository root:

```bash
cd use_cases/covert_channel/src

python3 receive_ocm_frames.py \
  --host 192.168.1.10 \
  --port 7 \
  --out-dir ../results/single_access/secret_00/frames \
  --dump-words 0
```

The host address `192.168.1.10` and port `7` are the receiver defaults, adjust them to match the RPU transmitter if needed. Each received frame is saved as `frame_XXXXXXXX.bin` (counter payload) and `frame_XXXXXXXX.txt` (header).

Start the receiver **before booting Bao**, if possible. Because the receiver attempts a TCP connection only once, rerun it when the RPU service becomes available if the first attempt fails. Stop reception with `Ctrl+C` after the transmissions have finished.

Use a **fresh directory for every secret label and access pattern** so that repeated frame IDs do not overwrite data. Also save the Spy's **serial-console output** for each run: its Prime+Probe timing observations form the second channel, independent of the profiler measurements.

## 4. Booting the Board

Connect the **SD card**, **USB-UART serial console**, and **Ethernet** interface, and configure the ZCU104 for SD-card boot.

1. Insert the SD card containing the selected `spy_trojan` build and power on the board.
2. Open the serial console and stop at the **U-Boot prompt**.
3. Start the host receiver described in Section 3, or restart it once the RPU TCP service is ready.
4. Execute the following commands in U-Boot:

```text
fatload mmc 0 0x200000 bao.img
bootm start 0x200000
bootm loados
bootm go
```

Bao starts the **bare-metal Spy and Trojan VMs**, no Linux terminal is required. The applications coordinate their Prime–Trojan–Probe phases using a timer-based execution schedule. Preserve the Spy's recorded probe timings and the host's profiling frames for the selected configuration.

## 5. Collecting a Channel Dataset

To analyze a channel, collect observations for **at least two distinct secret labels**. Each label must correspond to a known Trojan configuration (in particular, a chosen `SECRET_SETS` value). The number and spacing of the selected set counts are up to the user, they need not follow any fixed formula.

For each access pattern you want to evaluate:

1. Define the secret labels and their corresponding `SECRET_SETS` values, and choose the `SINGLE` or `FULL` pattern in the Trojan `main.c`.
2. Build and deploy the selected `spy_trojan` image with `--arg profiler true`.
3. Capture the MemProf-IP frames and Spy timings, keeping both associated with the same secret label and access pattern.
4. Repeat the build-and-capture process for each remaining secret label. Use consistent execution settings and a comparable number of valid observations per secret.
5. If comparing access patterns, repeat the chosen secret-to-set mapping with the other pattern enabled.

For example, organize the measurements as follows:

```text
use_cases/covert_channel/
├── README.md
├── src/
│   ├── receive_ocm_frames.py
│   └── hitted_sets_per_window.py
└── results/
    ├── single_access/
    │   ├── secret_00/
    │   │   ├── frames/
    │   │   ├── spy_timing.txt
    │   │   └── counts.txt
    │   └── secret_01/
    │       ├── frames/
    │       ├── spy_timing.txt
    │       └── counts.txt
    └── full_way/
        └── ...
```

The receiver records profiling frames **continuously**, rather than detecting individual transmissions. A captured **profiling window is not automatically a valid transmission observation**. Select and align the intended interval with the Spy–Trojan execution schedule, and exclude startup or trailing activity as appropriate. `NUM_RUNS` determines the Trojan's loop count, not how many profiling windows the receiver saves.

## 6. Normalizing MemProf-IP Counter Observations

The included [`hitted_sets_per_window.py`](src/hitted_sets_per_window.py) parses the saved profiling frames, reconstructs their **16 windows × 1,024 LLC-set counters**, and prints one tuple for each retained window:

```text
(secret_label, active_set_count)
```

A cache set is counted as active if its miss counter is **greater than `--hit-threshold`**. At the default threshold of `0`, every nonzero counter is counted as active. The **`--secret` argument specifies the known secret label** for that capture, it is not inferred from the counters and does not need to equal `SECRET_SETS`.

From `use_cases/covert_channel/src/`, normalize the example capture for **secret label `0`**:

```bash
python3 hitted_sets_per_window.py \
  --input-dir ../results/single_access/secret_00/frames \
  --secret 0 \
  --ignore-first 0 \
  --ignore-last 0 \
  --hit-threshold 0 \
  > ../results/single_access/secret_00/counts.txt
```

For **secret label `1`** (for example, the capture made with `SECRET_SETS = 512`):

```bash
python3 hitted_sets_per_window.py \
  --input-dir ../results/single_access/secret_01/frames \
  --secret 1 \
  --ignore-first 0 \
  --ignore-last 0 \
  --hit-threshold 0 \
  > ../results/single_access/secret_01/counts.txt
```

The output has the form:

```text
(1, 507)
(1, 512)
(1, 510)
```

These values are **illustrative**, not expected measurements. Always pass `--secret` explicitly and verify that it matches the mapping recorded in Section 2. Use `--ignore-first` and `--ignore-last` to remove unrelated profiling **windows**, checking that the retained observations correspond to the intended transmission interval.

Once every secret has been normalized, concatenate the tuple files **within the same access pattern**:

```bash
cat ../results/single_access/secret_*/counts.txt \
  > ../results/single_access/counter_channel.txt
```

If applicable, repeat for `full_way`. Each consolidated dataset must contain the desired secret labels and correctly aligned observations. Check the generated text files for non-tuple messages before passing them to LeakiEst, some versions of the Python script print missing-payload warnings to standard output, which must not be included in the dataset.

**Script compatibility:** The user-provided implementation accepts an integer through `--secret`. The command-line label remains independent of the Trojan's set-count selection.

## 7. Preparing Spy Timing Observations and Running LeakiEst

The Spy's Prime+Probe timing measurements provide an **independent observation channel**. Extract the probe time for each valid transmission from the Spy's saved serial output, and normalize it using the same secret labels:

```text
(secret_label, probe_time_in_clock_cycles)
```

For each access pattern, combine timing tuples from all selected secrets into **one timing dataset**, and combine the MemProf-IP tuples into **one separate counter dataset**. Do not mix timing values and active-set counts. The exact parsing of Spy serial output depends on the Spy program's output format, no dedicated timing-normalization script is assumed here.

The shared LeakiEst wrapper is located at [`use_cases/covert_channel/src/sca-tool/measure-channel.sh`](../src/sca-tool/measure-channel.sh). Place each normalized dataset under the input-directory structure expected by that wrapper. From the repository root:

```bash
cd use_cases/covert_channel/src/sca-tool
```

Estimate capacity for one prepared dataset:

```bash
./measure-channel.sh -i DATASET_NAME -ca
```

Generate its channel matrix visualization:

```bash
./measure-channel.sh -i DATASET_NAME -m
```

Replace `DATASET_NAME` with the appropriate input-directory name. The exact directory layout and output filenames depend on the wrapper implementation, inspect it before organizing the normalized files. Run both commands separately for each **observation type** (Spy timing versus MemProf-IP counter activity) and each **Trojan access pattern** being compared.

For a channel with **K distinct secret labels**, the information-theoretic maximum channel capacity is **log₂(K) bits** (assuming those K labels form the input alphabet). LeakiEst's estimated capacity describes distinguishability of the chosen configurations, evaluate estimator uncertainty and any applicable no-leakage baseline before drawing conclusions about detectable information leakage.

## 8. Additional Configurations and Reproducibility Notes

- **Secret encoding:** Vary `SECRET_SETS` independently for each chosen secret label. In the reference cache configuration, it must not exceed `NUM_SETS = 1024`. Keep a record of the label-to-set-count mapping and use the same mapping for timing and counter analysis.
- **Trojan access pattern:** Select either `SINGLE = 1, FULL = 0` or `SINGLE = 0, FULL = 1`. Changing the access pattern requires rebuilding the Trojan, changing `--secret` in the Python command does not alter the hardware activity.
- **Transmission count:** Adjust `NUM_RUNS` if needed, but use comparable numbers of **valid, aligned observations** across the secret labels being compared.
- **Miss-activity threshold:** Use `--hit-threshold` to define when a cache set counts as active. Keep the same threshold across runs that will be combined into one channel dataset.
- **Trace trimming:** `--ignore-first` and `--ignore-last` discard profiling windows, not transmissions. Confirm alignment between the chosen windows and the Spy–Trojan schedule.
- **Cache partitioning:** The companion [Cache Covert-Channel Suppression](../covert_channel_suppression/) use case evaluates the channel with cache coloring using the `spy_trojan_col` setup.

This procedure supports an **arbitrary user-defined set of secret labels and associated targeted-set counts**, within the configured cache geometry. Full experimental sweeps still require changing the Trojan configuration, rebuilding the boot image, collecting each run independently, and organizing the resulting observations before channel analysis.