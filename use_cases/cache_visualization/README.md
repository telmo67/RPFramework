# Cache Activity Visualization

This use case visualizes **set-granular LLC miss activity** collected by MemProf-IP as a heatmap animation. A Linux benchmark runs in a Bao VM while the profiling infrastructure records cache misses across 1,024 LLC sets. The recorded frames are transferred to a host computer and processed into an **MP4 video or animated GIF**, making changes in cache activity visible over successive profiling windows.

The procedure below uses **`susanc-small` on the ZCU104** as an example.

## 1. Hardware Preparation

Follow the [hardware guide](../../hardware/README.md) to build the profiling hardware, including RPFramework and MemProf-IP, and export the bitstream for the **ZCU104**. If a compatible profiler bitstream has already been built for another use case, this step can be skipped.

Ensure that the exported bitstream is available at the location expected by the [software build](../../software/README.md). The reference configuration records **1,024 LLC-set counters per sampling window**, using a **1 ms sampling interval**.

## 2. Software Build for Profiling

Follow the [software guide](../../software/README.md) to prepare the Nix environment and deploy the boot artifacts. For a benchmark running without an interfering VM, select `linux_solo` with profiling enabled:

```bash
# From the repository root
cd software

nix-build -A gen_sd \
  --argstr platform zcu104 \
  --argstr setup linux_solo \
  --arg profiler true
```

Deploy `result/boot_partition/` to the SD card following the software guide. Alternatively, build and execute the provided deployment script with the **same parameters**:

```bash
nix-build -A sen_sd -o send-sd \
  --argstr platform zcu104 \
  --argstr setup linux_solo \
  --arg profiler true

./send-sd
```

Before deployment, confirm that the intended SD-card boot partition is mounted at `/media/$USER/BOOT`.

## 3. Receiving and Saving Profiling Data

On the **host computer**, use [`receive_ocm_frames.py`](src/receive_ocm_frames.py) to receive the profiling frames transmitted by the RPU. Install the host-side Python dependencies described in the [use-cases guide](../README.md) beforehand.

From the repository root, open a host terminal and run:

```bash
cd use_cases/cache_visualization/src

python3 receive_ocm_frames.py \
  --host 192.168.1.10 \
  --port 7 \
  --out-dir ../results/susanc-small/solo \
  --dump-words 0
```

The address `192.168.1.10` and TCP port `7` are the receiver defaults; adjust them to match the RPU transmitter if necessary. The receiver writes a binary payload (`frame_XXXXXXXX.bin`) and a corresponding text header (`frame_XXXXXXXX.txt`) for each frame. Keep different benchmarks and captures in **separate output directories** to avoid overwriting files with repeated frame IDs.

Preferably start the receiver **before booting Bao**, so that profiling data can be captured as soon as the transmitter becomes available. The receiver attempts to connect only once: if the RPU TCP service is not yet listening, rerun the command after the service starts. Stop reception with `Ctrl+C` when the benchmark has finished.

The receiver records continuously while connected; it does not isolate the benchmark interval automatically. For a focused visualization, collect a separate trace for the chosen benchmark and minimize unrelated activity during capture.

## 4. Booting the Board

Connect the **SD card**, **USB-UART serial console**, and **Ethernet** interface, and configure the board to boot from SD.

1. Insert the SD card containing the profiling-enabled `linux_solo` build and power on the board.
2. Open the serial console and stop at the **U-Boot prompt**.
3. Start the host receiver described in Section 3, or restart it when the RPU service is ready.
4. Execute the following commands in U-Boot:

```text
fatload mmc 0 0x200000 bao.img
bootm start 0x200000
bootm loados
bootm go
```

Bao starts the Linux VM. Wait for Linux to become ready before launching the benchmark.

## 5. Running a Profiling Benchmark in Linux

In the **Linux VM terminal**, navigate to `linux_prof/` and run the example benchmark:

```bash
cd linux_prof
./3_run_prof_susanc-small.sh
```

To run all available benchmarks instead:

```bash
./3_run_prof_all.sh
```

The scripts run the benchmarks using `perf stat`, while MemProf-IP collects LLC miss activity. Keep the receiver running during execution and stop it once the desired trace has been recorded. For the example below, use the data saved in `results/susanc-small/solo/`.

## 6. Generating the Cache-Activity Video

On the **host**, return to `use_cases/cache_visualization/src/` and execute [`cache_heatmap_timelapse.py`](src/cache_heatmap_timelapse.py):

```bash
python3 cache_heatmap_timelapse.py \
  --input-dir ../results/susanc-small/solo \
  --output ../results/susanc-small/cache_heatmap.mp4 \
  --aggregate 16 \
  --aggregate-op sum \
  --fps 8 \
  --dump-info
```

The script reads the received `frame_XXXXXXXX.bin` files in frame-ID order and interprets each payload as **16 profiling windows × 1,024 LLC-set counters**. By default, every profiling window is rendered separately. In the example above, `--aggregate 16` combines 16 consecutive windows into each displayed frame, using the **sum** of their miss counts. The `--fps 8` option sets the playback frame rate; it does **not** change the hardware sampling interval.

Two files are generated beside the specified output path:

- `cache_heatmap.mp4` — The resulting animation.
- `cache_heatmap.preview.png` — A still preview of its first displayed frame.

**MP4 output requires FFmpeg** to be installed and available on the host's `PATH`. Alternatively, generate a GIF by changing `--output` to a filename ending in `.gif`.

## 7. Visualization Options

The video can be adapted without collecting new profiling data:

| Option | Purpose |
| --- | --- |
| `--sets-per-row 1024` | Displays the 1,024 LLC sets in a single horizontal strip (default). Use `32` for a 32 × 32 grid. |
| `--aggregate N` | Combines every `N` consecutive sampling windows into one displayed frame (default: `1`). |
| `--aggregate-op sum\|mean\|max` | Selects how grouped windows are combined (default: `sum`). |
| `--fps 8` | Sets animation playback speed (default: 8 frames/s). |
| `--cmap viridis` | Selects a Matplotlib colormap. |
| `--percentile-clip 1 99` | Uses the specified data percentiles for the heatmap color scale. |
| `--vmin VALUE --vmax VALUE` | Sets fixed color-scale limits, useful for comparing captures. |
| `--diff` | Displays the difference in miss counts between consecutive sampling windows. |
| `--dump-info` | Prints the frame count, dimensions, aggregation settings, and color range. |

For example, to create a **32 × 32 heatmap GIF** with one displayed frame per sampling window:

```bash
python3 cache_heatmap_timelapse.py \
  --input-dir ../results/susanc-small/solo \
  --output ../results/susanc-small/cache_heatmap.gif \
  --sets-per-row 32 \
  --fps 8
```

`--sets-per-row` changes only the visual arrangement of the counters; it does not change which LLC sets are profiled. The video displays miss activity, not cache occupancy or individual cache-line accesses.

## 8. Additional Configurations

To visualize another workload, run its corresponding `3_run_prof_<benchmark>.sh` script inside the Linux VM, collect its profiling frames in a **new benchmark-specific directory**, and pass that directory to `--input-dir` when generating the animation.

The same process can also visualize activity under generic interference: build `linux_gen_interf` with `--arg profiler true`, capture the benchmark separately, and generate another video. When comparing visualizations, use the same aggregation, frame rate, and preferably **fixed `--vmin`/`--vmax` values** so differences in color represent differences in miss activity rather than automatically rescaled color ranges.

The animation is an exploratory view of the recorded LLC-set activity. Its playback speed and aggregation are presentation settings, so the apparent duration of the video should not be interpreted as the benchmark's wall-clock execution time.