#!/usr/bin/env python3

import argparse
import struct
import re
from pathlib import Path

import numpy as np
from skimage.filters import threshold_otsu
import matplotlib.pyplot as plt

OCM_FRAME_MAGIC = 0xF00DBABE
HEADER_FORMAT = "<IHHIIIIQ"
HEADER_SIZE_BYTES = struct.calcsize(HEADER_FORMAT)

COUNTERS_PER_WINDOW = 1024
WINDOWS_PER_FRAME = 16
BYTES_PER_COUNTER = 4
EXPECTED_PAYLOAD_SIZE = COUNTERS_PER_WINDOW * WINDOWS_PER_FRAME * BYTES_PER_COUNTER
COLOR_NUM = 8

FRAME_NAME_RE = re.compile(r"frame_(\d+)\.txt$")

def plot_threshold_heatmap_sample(
    windows: np.ndarray,
    T_count: int,
    window_id: int = 0,
    output_path: Path | None = None,
) -> None:
    if window_id < 0 or window_id >= windows.shape[0]:
        raise ValueError(
            f"window_id must be between 0 and {windows.shape[0] - 1}"
        )

    raw_window = windows[window_id]
    thresholded_window = (raw_window >= T_count).astype(int)

    raw_heatmap = raw_window.reshape(1, -1)
    thresholded_heatmap = thresholded_window.reshape(1, -1)

    active_sets = np.count_nonzero(thresholded_window)
    total_sets = raw_window.size

    vmax = np.max(raw_window)

    fig = plt.figure(figsize=(16, 4), constrained_layout=True)
    gs = fig.add_gridspec(1, 3, width_ratios=[1, 1, 0.05])

    ax0 = fig.add_subplot(gs[0, 0])
    ax1 = fig.add_subplot(gs[0, 1])
    cax = fig.add_subplot(gs[0, 2])

    im0 = ax0.imshow(
        raw_heatmap,
        aspect="auto",
        interpolation="nearest",
        cmap="jet",
        vmin=0,
        vmax=vmax,
        extent=[0, raw_window.size, 0, 1],
    )
    ax0.set_title(f"Before threshold - window {window_id}")
    ax0.set_xlabel("Set index")
    ax0.set_xlim(0, raw_window.size)
    ax0.set_yticks([])
    ax0.set_xticks(np.linspace(0, raw_window.size, 9, dtype=int))

    im1 = ax1.imshow(
        thresholded_heatmap,
        aspect="auto",
        interpolation="nearest",
        cmap="binary",
        vmin=0,
        vmax=1,
        extent=[0, raw_window.size, 0, 1],
    )
    ax1.set_title(
        f"After threshold - T_count={T_count} "
        f"({active_sets}/{total_sets} active)"
    )
    ax1.set_xlabel("Set index")
    ax1.set_xlim(0, raw_window.size)
    ax1.set_yticks([])
    ax1.set_xticks(np.linspace(0, raw_window.size, 9, dtype=int))

    fig.colorbar(im0, cax=cax, label="Counter value")

    fig.suptitle("Counter threshold effect on sampled window")

    if output_path is not None:
        plt.savefig(output_path, dpi=150, bbox_inches="tight")
        print(f"Saved heatmap sample to: {output_path}")
    else:
        plt.show()

    plt.close(fig)

def find_frame_pairs(input_dir: Path) -> list[tuple[int, Path, Path]]:
    frames = []

    for txt_path in input_dir.iterdir():
        if not txt_path.is_file():
            continue

        match = FRAME_NAME_RE.match(txt_path.name)
        if not match:
            continue

        frame_number = int(match.group(1))
        bin_path = txt_path.with_suffix(".bin")

        if not bin_path.exists():
            print(f"WARNING: missing payload for {txt_path.name}, skipping")
            continue

        frames.append((frame_number, txt_path, bin_path))

    frames.sort(key=lambda x: x[0])
    return frames

def parse_int(value: str) -> int:
    value = value.strip()

    if value.lower().startswith("0x"):
        return int(value, 16)

    return int(value, 10)


def parse_header_txt(header_path: Path) -> dict:
    header = {}

    with header_path.open("r") as f:
        for line in f:
            line = line.strip()

            if not line:
                continue

            if ":" not in line:
                continue

            key, value = line.split(":", 1)
            header[key.strip()] = parse_int(value.strip())

    required_fields = [
        "magic",
        "version",
        "header_size",
        "frame_id",
        "bank_id",
        "bank_base",
        "payload_size",
        "timestamp_ticks",
    ]

    for field in required_fields:
        if field not in header:
            raise ValueError(f"{header_path}: missing field '{field}'")

    return header

def read_payload(payload_path: Path, expected_size: int) -> bytes:
    payload = payload_path.read_bytes()

    if len(payload) != expected_size:
        raise ValueError(
            f"{payload_path}: payload size mismatch: "
            f"header says {expected_size} bytes, "
            f"file has {len(payload)} bytes"
        )

    return payload

def unpack_counters(payload: bytes) -> np.ndarray:
    if len(payload) % BYTES_PER_COUNTER != 0:
        raise ValueError(
            f"Payload size {len(payload)} is not aligned to "
            f"{BYTES_PER_COUNTER}-byte counters"
        )

    return np.frombuffer(payload, dtype="<u4").copy()

def collect_all_windows(frame_pairs: list[tuple[int, Path, Path]]) -> np.ndarray:
    all_windows = []

    for frame_number, header_path, payload_path in frame_pairs:
        header = parse_header_txt(header_path)

        if header["magic"] != OCM_FRAME_MAGIC:
            raise ValueError(
                f"{header_path}: invalid magic: "
                f"got 0x{header['magic']:08X}, expected 0x{OCM_FRAME_MAGIC:08X}"
            )

        payload = read_payload(payload_path, header["payload_size"])
        counters = unpack_counters(payload)

        if len(counters) % COUNTERS_PER_WINDOW != 0:
            raise ValueError(
                f"{payload_path}: counter count {len(counters)} is not divisible by "
                f"COUNTERS_PER_WINDOW={COUNTERS_PER_WINDOW}"
            )

        windows = counters.reshape(-1, COUNTERS_PER_WINDOW)
        all_windows.append(windows)

    return np.vstack(all_windows)

def otsu_threshold(values: np.ndarray, bins: int = 256) -> float:
    if values.size == 0:
        raise ValueError("Cannot compute Otsu threshold from an empty array")

    if np.min(values) == np.max(values):
        return float(values[0])

    hist, bin_edges = np.histogram(values, bins=bins)

    hist = hist.astype(np.float64)
    probability = hist / np.sum(hist)

    bin_centers = (bin_edges[:-1] + bin_edges[1:]) / 2.0

    omega = np.cumsum(probability)
    mu = np.cumsum(probability * bin_centers)

    mu_total = mu[-1]

    denominator = omega * (1.0 - omega)
    valid = denominator > 0.0

    sigma_b_squared = np.zeros_like(denominator)
    sigma_b_squared[valid] = (
        (mu_total * omega[valid] - mu[valid]) ** 2
        / denominator[valid]
    )

    best_idx = np.argmax(sigma_b_squared)

    return float(bin_centers[best_idx])

def compute_counter_threshold(windows: np.ndarray) -> int:
    counters = windows.reshape(-1)
    nonzero = counters[counters > 0]

    if len(nonzero) == 0:
        raise RuntimeError("All selected counters are zero; cannot derive threshold")

    log_nonzero = np.log1p(nonzero.astype(np.float64))

    log_threshold = threshold_otsu(log_nonzero)
    
    threshold = int(np.ceil(np.expm1(log_threshold)))
    threshold = max(threshold, 1)

    return threshold

def compute_set_presence(windows: np.ndarray, T_count:int) -> np.ndarray:
    active = windows >= T_count
    presence = np.count_nonzero(active, axis=0) / active.shape[0]
    return presence
    
def compute_presence_threshold(presence: np.ndarray) -> float:
    nonzero_presence = presence[presence > 0]

    if len(nonzero_presence) == 0:
        raise RuntimeError("No set was ever active; cannot derive presence threshold")

    # 1. Percentile
    #T_presence = np.percentile(nonzero_presence, 50)

    #print("========== PRESENCE THRESHOLD ==========")
    #print(f"T_presence P50: {T_presence:.4f}")
    #print("========================================")
    #print()
    
    # 2. Hardcoded value
    #return 0.5
    
    # 3. Otsu Method 
    if np.min(nonzero_presence) == np.max(nonzero_presence):
        T_presence = float(nonzero_presence[0])
    else:
        T_presence = float(threshold_otsu(nonzero_presence))

    print("========== PRESENCE THRESHOLD ==========")
    print(f"T_presence Otsu: {T_presence:.4f}")
    print("========================================")
    print()

    return T_presence

def classify_needed_sets(presence: np.ndarray, T_presence: float) -> np.ndarray:
    return presence >= T_presence

def print_needed_set_summary(presence: np.ndarray, needed_sets: np.ndarray) -> None:
    needed_indices = np.where(needed_sets)[0]

    print("========== NEEDED SET SUMMARY ==========")
    print(f"Needed sets:       {len(needed_indices)}/{len(presence)}")
    print(f"Needed ratio:      {len(needed_indices) / len(presence):.4f}")

    if len(needed_indices) > 0:
        needed_presence = presence[needed_sets]
        print(f"Needed min pres.:  {np.min(needed_presence):.4f}")
        print(f"Needed max pres.:  {np.max(needed_presence):.4f}")
        print(f"Needed mean pres.: {np.mean(needed_presence):.4f}")

        print(f"Ideal Color Number: {int(np.ceil((len(needed_indices) * COLOR_NUM) / COUNTERS_PER_WINDOW))}")
        
    print("========================================")
    print()

def main() -> None:
    parser = argparse.ArgumentParser(
        description="Analyse profiler frame header .txt and payload .bin"
    )
    
    parser.add_argument(
        "--input-dir",
        default="ocm_frames",
        help="Directory where received frame payload/header files were saved."
    )
    
    parser.add_argument(
        "--ignore-first",
        default=10,
        type=int,
        help="Number of windows at the start of profiling to be ignored."
    )
    
    parser.add_argument(
        "--ignore-last",
        default=10,
        type=int,
        help="Number of windows at the end of profiling to be ignored."
    )
    
    #parser.add_argument(
    #    "--sample-window",
    #    default=20,
    #    type=int,
    #    help="Window to be ploted as a treshold sample."
    #)
    
    #parser.add_argument(
    #    "--plot-output",
    #    default="threshold_window.png",
    #    type=Path,
    #    help="Output path of the sample window plot."
    #)
    
    args = parser.parse_args()
    #if args.sample_window < 0:
    #    raise ValueError("--sample-window must be > 0")
    
    if args.ignore_first < 0:
        raise ValueError("--ignore-first must be > 0")
    
    if args.ignore_last < 0:
        raise ValueError("--ignore-last must be > 0")
    
    input_dir = Path(args.input_dir)
    if not input_dir.exists():
        raise FileNotFoundError(f"Input directory does not exist: {input_dir}")
    if not input_dir.is_dir():
        raise NotADirectoryError(f"Input path is not a directory: {input_dir}")    
    
    frame_pairs = find_frame_pairs(input_dir)
    if not frame_pairs:
        raise RuntimeError(f"No frame_XXXXXXXX.txt/.bin pairs found in {input_dir}")
    
    print(f"Found {len(frame_pairs)} frame(s)")
    print()
    
    all_windows = collect_all_windows(frame_pairs)
    
    total_windows = all_windows.shape[0]

    if args.ignore_first + args.ignore_last >= total_windows:
        raise ValueError(
            f"the sum of --ignore-first and --ignore-last must be lower than {total_windows}"
        )
        
    if args.ignore_last == 0:
        windows = all_windows[args.ignore_first:]
    else:
        windows = all_windows[args.ignore_first : -args.ignore_last]
    
    T_count = compute_counter_threshold(windows)    
        
    print(f"Using counter threshold: {T_count:.4f}")
    print()
    
    #plot_threshold_heatmap_sample(
    #    windows=windows,
    #    T_count=T_count,
    #    window_id=args.sample_window,
    #    output_path=args.plot_output
    #)
    
    presence = compute_set_presence(windows, T_count)
    
    T_presence = compute_presence_threshold(presence)
    
    needed_sets = classify_needed_sets(presence, T_presence)

    print_needed_set_summary(presence, needed_sets)
    
if __name__ == "__main__":
    main()