# Cache Covert-Channel Suppression

This use case evaluates **LLC cache coloring as a countermeasure** against a cache covert channel between two isolated **bare-metal Bao virtual machines (VMs)**. A **Trojan VM** encodes a secret by accessing a configurable number of LLC sets, while a **Spy VM** uses **Prime+Probe timing** to observe the effects of the Trojan's activity. **MemProf-IP** independently records set-granular LLC miss activity, allowing both observation mechanisms to be assessed after cache partitioning.

The procedure uses the **ZCU104** and follows the same collection and analysis workflow as [Cache Covert-Channel Detection](../covert_channel/README.md). The primary difference is the **`spy_trojan_col` software setup**, which enables LLC cache coloring. The Spy and Trojan must be assigned **mutually exclusive cache colors in Bao's configuration**. The number of secrets, their corresponding Trojan access patterns, and their associated numbers of targeted sets are **user-defined**. No Linux VM or benchmark script is required.

To evaluate suppression, compare the results obtained here with an **unpartitioned `spy_trojan` baseline** using the same secret mapping, Trojan access pattern, execution schedule, and observation method.

## 1. Hardware Preparation

Follow the [hardware guide](../../hardware/README.md) to build and export the profiler hardware, including RPFramework and MemProf-IP, for the **ZCU104**. If a compatible profiler bitstream is already available from another use case, this step may be skipped.

Ensure that the exported bitstream is available at the location expected by the [software build](../../software/README.md). The reference profiler monitors **1,024 LLC sets** with **1 ms sampling windows**. Cache coloring is configured through the **Bao software configuration**, changing the VM color assignments does not, by itself, require a different profiler hardware design.

## 2. Configuring and Building the Colored Spy–Trojan System

Follow the [software guide](../../software/README.md) for the Nix environment and SD-card deployment. Select **`spy_trojan_col`** rather than the unpartitioned **`spy_trojan`** setup. Both setups use the same bare-metal Spy and Trojan applications, the colored setup additionally configures the LLC partitions assigned to the VMs.

### Configuring Bao cache colors

**Before building**, locate the Bao configuration source selected by the `spy_trojan_col` setup and inspect the color assignment for each VM. Configure **disjoint sets of LLC colors** for the Spy and Trojan, so neither VM can allocate cache lines into the other's assigned LLC colors.

The reference configuration has **eight available LLC colors**, divided evenly between the VMs:

| VM | Reference allocation | Purpose |
| --- | --- | --- |
| Spy | 4 LLC colors | Holds the Spy's primed cache footprint |
| Trojan | 4 different LLC colors | Restricts Trojan accesses to a separate LLC partition |

The **particular color identifiers** must be selected in the Bao configuration, not inferred from the numbers in the table. Verify that the assignments **do not overlap**, are valid for the target's coloring implementation, and are consistent with the intended memory allocations. Users may change the allocation to study other partitions, but should keep at least one color available to each VM and document the resulting configuration. With eight total colors and both VMs present, the color counts need not be equal, the four/four split is only the reference example.

**Changing `--argstr setup spy_trojan_col` does not select a color count through a command-line argument.** Edit the corresponding Bao configuration source and rebuild the image after any color-assignment change. Do not assume that editing the Trojan's cache-set count changes Bao's color allocation.

### Selecting the Trojan secret and access pattern

The Trojan's `main.c` uses the same definitions as in the [detection use case](../covert_channel/README.md):

```c
/* Trojan access patterns */
#define SINGLE       1
#define FULL         0
#define SECRET_SETS  128
```

- **`SECRET_SETS`** selects the number of LLC set indices traversed by the Trojan's `hit_sets()` function. The reference source uses `NUM_SETS = 1024`, choose a value from **1 to 1,024**.
- **`SINGLE = 1`, `FULL = 0`** accesses **one cache line per targeted set**.
- **`SINGLE = 0`, `FULL = 1`** accesses **`NUM_WAYS` (16) congruent cache lines per targeted set**.

Enable **exactly one** pattern. The current source declares `num_ways` inside conditional `#if SINGLE` and `#if FULL` branches, enabling both or neither produces invalid C code.

The main loop invokes `hit_sets(SECRET_SETS)` once per transmission. The supplied reference settings are **`NUM_RUNS = 1000`**, **`TIMER_OFFSET_US = 500`**, and **`TIMER_PERIOD_US = 1000`**. Keep these settings consistent when comparing colored and unpartitioned runs, unless changing them is part of the experiment.

The **integer secret label** used during data analysis is independent of `SECRET_SETS`. Define a mapping before collecting data. For example:

| Secret label | `SECRET_SETS` | Pattern |
| --- | --- | --- |
| `0` | `128` | Single-access |
| `1` | `512` | Single-access |

These are **illustrative values**, not a fixed encoding. Use as many distinct secret labels as required for the experiment, with a documented set count for each. If comparing with [Cache Covert-Channel Detection](../covert_channel/README.md), reuse **exactly the same mapping** under both Bao configurations.

**Under coloring**, `SECRET_SETS` still controls the Trojan's address traversal, but the cache addresses available to the Trojan are constrained by Bao's assigned colors. Do not assume that the chosen value corresponds to an equal number of physically distinct LLC sets available within a smaller partition.

### Building and deploying

After configuring both Bao's color assignments and the Trojan, build the profiling-enabled colored image. From the repository root:

```bash
cd software

nix-build -A gen_sd \
  --argstr platform zcu104 \
  --argstr setup spy_trojan_col \
  --arg profiler true
```

Deploy `result/boot_partition/` following the [software guide](../../software/README.md). To use the provided deployment script, verify that the intended SD-card boot partition is mounted at `/media/$USER/BOOT`, then run:

```bash
nix-build -A sen_sd -o send-sd \
  --argstr platform zcu104 \
  --argstr setup spy_trojan_col \
  --arg profiler true

./send-sd
```

**Rebuild and redeploy** whenever you change the Trojan's `SECRET_SETS`, `SINGLE`, or `FULL` definitions **or** the Bao LLC color assignments. Record the allocation, secret label, set count, and pattern for each image.

## 3. Receiving and Saving Profiling Data

On the **host**, use [`receive_ocm_frames.py`](src/receive_ocm_frames.py) to collect MemProf-IP profiling frames transmitted by the RPU. Install the Python dependencies from the [use-cases guide](../README.md) first.

For the example colored, **single-access, secret-label `0`** capture, open a host terminal and run from the repository root:

```bash
cd use_cases/covert_channel_suppression/src

python3 receive_ocm_frames.py \
  --host 192.168.1.10 \
  --port 7 \
  --out-dir ../results/colors_4_4/single_access/secret_00/frames \
  --dump-words 0
```

The receiver's defaults are `192.168.1.10` and TCP port `7`, change them to match the RPU transmitter if necessary. It saves paired files, `frame_XXXXXXXX.bin` (payload) and `frame_XXXXXXXX.txt` (header), for every received frame.

Preferably start the receiver before starting Bao. If the RPU TCP service is not yet available, the receiver's single connection attempt may fail, rerun it when the service is listening. Stop reception with `Ctrl+C` after the transmissions complete.

Use a **fresh output directory for each secret, access pattern, and Bao color assignment**. Preserve the Spy's **serial-console output** separately for the same run, the Spy timings and profiler counts are different observation channels.

## 4. Booting the Board

Connect the **SD card**, **USB-UART serial console**, and **Ethernet** interface to the ZCU104 and configure SD-card boot.

1. Insert the SD card containing the selected **`spy_trojan_col`** build and power on the board.
2. Open the serial console and stop at the **U-Boot prompt**.
3. Start the profiling receiver described in Section 3, or restart it once the RPU's service is ready.
4. Execute the following U-Boot commands:

```text
fatload mmc 0 0x200000 bao.img
bootm start 0x200000
bootm loados
bootm go
```

Bao launches the **bare-metal Spy and Trojan VMs** with the configured cache-color assignments. The Spy–Trojan Prime–Trojan–Probe execution schedule is the same as in the unpartitioned setup. Record the Spy's probe timings and the received MemProf-IP frames for the current configuration. **There is no Linux environment to boot or benchmark command to run.**

## 5. Collecting the Complete Channel Dataset

Collect observations for **at least two secret labels**, each associated with a known Trojan `SECRET_SETS` setting. Use a consistent Bao color allocation for every secret belonging to **one** channel dataset. To compare against the unpartitioned channel, repeat the **same secret labels, set counts, access patterns, transmission count, and timing configuration** under the unpartitioned `spy_trojan` setup, as documented in [Cache Covert-Channel Detection](../covert_channel/README.md).

For each access pattern and color allocation being evaluated:

1. Set the desired **Bao Spy/Trojan color assignment** and choose the Trojan's **`SINGLE` or `FULL`** access pattern.
2. Select the first secret's **`SECRET_SETS`** value in `main.c` and build/deploy `spy_trojan_col` with `--arg profiler true`.
3. Collect the profiler frames and the corresponding Spy timing output into directories associated with that secret and allocation.
4. Change `SECRET_SETS`, rebuild, and repeat for each remaining secret label. Keep the other parameters fixed.
5. To assess a different Trojan pattern or color allocation, run a **separate full set of captures** rather than merging incompatible measurements.

For a single reference color partition, one possible directory organization is:

```text
use_cases/covert_channel_suppression/
├── README.md
├── src/
│   ├── receive_ocm_frames.py
│   └── hitted_sets_per_window.py
└── results/
    └── colors_4_4/
        ├── single_access/
        │   ├── secret_00/
        │   │   ├── frames/
        │   │   ├── spy_timing.txt
        │   │   └── counts.txt
        │   └── secret_01/
        │       └── ...
        └── full_way/
            └── ...
```

The receiver records profiling windows continuously and **does not mark the individual Trojan transmissions**. Verify the capture interval and alignment with the Spy–Trojan execution schedule, trim unrelated startup or trailing windows as needed. A profiling window should not automatically be treated as a transmission sample, and the number of recorded windows need not equal `NUM_RUNS`.

## 6. Normalizing MemProf-IP Counter Observations

The same [`hitted_sets_per_window.py`](src/hitted_sets_per_window.py) used in the detection use case reads the frame pairs and reconstructs **16 profiling windows × 1,024 LLC-set counters** per frame. For every retained window, it prints:

```text
(secret_label, active_set_count)
```

An LLC set counts as active when its miss count is **strictly greater than `--hit-threshold`**. By default the threshold is `0`, so any nonzero miss count contributes to the active-set total. `--secret` specifies the **known label** for the current Trojan configuration, not the number of sets selected by `SECRET_SETS`.

From `use_cases/covert_channel_suppression/src/`, normalize the example capture for secret label `0`:

```bash
python3 hitted_sets_per_window.py \
  --input-dir ../results/colors_4_4/single_access/secret_00/frames \
  --secret 0 \
  --ignore-first 0 \
  --ignore-last 0 \
  --hit-threshold 0 \
  > ../results/colors_4_4/single_access/secret_00/counts.txt
```

For secret label `1`, change both the input/output directories and the `--secret` value:

```bash
python3 hitted_sets_per_window.py \
  --input-dir ../results/colors_4_4/single_access/secret_01/frames \
  --secret 1 \
  --ignore-first 0 \
  --ignore-last 0 \
  --hit-threshold 0 \
  > ../results/colors_4_4/single_access/secret_01/counts.txt
```

Use `--ignore-first` and `--ignore-last` to trim unwanted **profiling windows**. After normalizing all secrets for **one pattern and one color partition**, combine their tuples:

```bash
cat ../results/colors_4_4/single_access/secret_*/counts.txt \
  > ../results/colors_4_4/single_access/counter_channel.txt
```

Repeat for `full_way` and for any other color allocation, **without mixing different partitions**. Verify labels, sample counts, and capture alignment. If the script prints missing-frame warnings to standard output, remove such lines before using the data with LeakiEst.

## 7. Preparing Spy Timing Observations and Running LeakiEst

The Spy's **Prime+Probe times** provide a second, independent observation channel. Extract the probe time corresponding to each valid transmission from the serial output and format it as:

```text
(secret_label, probe_time_in_clock_cycles)
```

Normalize all selected secret labels with the same labeling scheme as the counter dataset. Prepare **separate timing and counter datasets for each Trojan access pattern and each Bao color allocation**, never mix timing measurements with active-set counts. The format of the Spy's serial log depends on its bare-metal implementation, so no unprovided timing extraction command is assumed here.

The shared LeakiEst wrapper is located at [`use_cases/covert_channel_suppression/src/sca-tool/measure-channel.sh`](../src/sca-tool/measure-channel.sh). Arrange the normalized data in the directory structure required by that wrapper, then run the following from the repository root:

```bash
cd use_cases/covert_channel/src/sca-tool
```

Estimate channel capacity for the selected dataset:

```bash
./measure-channel.sh -i DATASET_NAME -ca
```

Generate its channel matrix visualization:

```bash
./measure-channel.sh -i DATASET_NAME -m
```

Replace `DATASET_NAME` with the input-directory name expected by the wrapper. Consult the wrapper to identify its exact input layout and output paths. Perform this analysis independently for **colored Spy timing**, **colored MemProf-IP counters**, and the matching **unpartitioned baseline** from the detection use case.

To evaluate suppression, compare the estimated capacities and channel matrices across matching colored and unpartitioned datasets. The secret alphabet and its associated `SECRET_SETS` mapping must be identical on both sides of each comparison. For **K** distinct secret labels, the maximum channel capacity is **log₂(K) bits**. Interpret each estimate alongside its uncertainty and an appropriate no-leakage reference rather than treating a small nonzero value as conclusive evidence of communication.

**Expected distinction:** Assigning disjoint LLC colors should prevent the Trojan from directly evicting the Spy's primed cache lines, reducing the secret dependence of **Spy timing**. However, **MemProf-IP can still observe Trojan-generated misses within the Trojan's own cache partition**. Therefore, reduced timing-channel capacity does **not** necessarily imply that the independent profiling observations become uninformative.

## 8. Additional Configurations and Reproducibility Notes

- **Bao color assignments:** Modify the `spy_trojan_col` Bao configuration to test a different division of the available LLC colors. Verify the Spy/Trojan assignments are disjoint, rebuild the complete boot image, and save results separately for each allocation.
- **Secret encoding:** Choose any set of distinct secret labels and associate each with a documented `SECRET_SETS` value within the reference range of 1–1,024. Reuse the exact same mapping for colored and unpartitioned comparisons.
- **Trojan patterns:** Repeat the selected secret mapping with `SINGLE = 1, FULL = 0` and `SINGLE = 0, FULL = 1` to compare different levels of cache pressure.
- **Transmission and observation counts:** Adjust `NUM_RUNS` if required, but retain comparable numbers of correctly aligned samples for every secret and for both partitioning conditions.
- **Counter normalization:** The `--secret` option labels observations, it does not reconfigure the Trojan. Keep `--hit-threshold` consistent across compared datasets, and use `--ignore-first` / `--ignore-last` to discard unrelated windows only after verifying alignment.
- **Unpartitioned reference:** Use the companion [Cache Covert-Channel Detection](../covert_channel/README.md) guide and its `spy_trojan` setup to establish a baseline before interpreting the colored results.

This use case uses **the same Spy/Trojan source code and host-side Python scripts** as the detection experiment. Its distinguishing configuration is the **Bao LLC-color allocation selected by `spy_trojan_col`**. Manual edits, builds, captures, and dataset preparation are still required for each secret, access pattern, and color configuration being evaluated.
