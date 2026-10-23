#!/usr/bin/env python3

import argparse
import re
from pathlib import Path

import numpy as np


OCM_FRAME_MAGIC = 0xF00DBABE

COUNTERS_PER_WINDOW = 1024
WINDOWS_PER_FRAME = 16
BYTES_PER_COUNTER = 4
EXPECTED_PAYLOAD_SIZE = COUNTERS_PER_WINDOW * WINDOWS_PER_FRAME * BYTES_PER_COUNTER

FRAME_NAME_RE = re.compile(r"frame_(\d+)\.txt$")


def parse_int(value: str) -> int:
    value = value.strip()

    if value.lower().startswith("0x"):
        return int(value, 16)

    return int(value, 10)


def parse_header_txt(header_path: Path) -> dict:
    header = {}

    with header_path.open("r", encoding="utf-8") as f:
        for line in f:
            line = line.strip()

            if not line or ":" not in line:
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


def read_payload(payload_path: Path, expected_size: int) -> bytes:
    payload = payload_path.read_bytes()

    if len(payload) != expected_size:
        raise ValueError(
            f"{payload_path}: payload size mismatch: "
            f"header says {expected_size} bytes, "
            f"file has {len(payload)} bytes"
        )

    return payload


def payload_to_windows(payload: bytes) -> np.ndarray:
    if len(payload) < EXPECTED_PAYLOAD_SIZE:
        raise ValueError(
            f"Payload has {len(payload)} bytes, expected at least "
            f"{EXPECTED_PAYLOAD_SIZE}"
        )

    values = np.frombuffer(payload[:EXPECTED_PAYLOAD_SIZE], dtype="<u4").copy()

    return values.reshape((WINDOWS_PER_FRAME, COUNTERS_PER_WINDOW))


def collect_all_windows(input_dir: Path) -> np.ndarray:
    frame_pairs = find_frame_pairs(input_dir)

    if not frame_pairs:
        raise RuntimeError(f"No frame_XXXXXXXX.txt/.bin pairs found in {input_dir}")

    all_windows = []

    for frame_number, header_path, payload_path in frame_pairs:
        header = parse_header_txt(header_path)

        if header["magic"] != OCM_FRAME_MAGIC:
            raise ValueError(
                f"{header_path}: invalid magic: "
                f"got 0x{header['magic']:08X}, expected 0x{OCM_FRAME_MAGIC:08X}"
            )

        payload = read_payload(payload_path, header["payload_size"])
        windows = payload_to_windows(payload)

        all_windows.append(windows)

    return np.vstack(all_windows)


def select_windows(
    windows: np.ndarray,
    ignore_first: int,
    ignore_last: int,
) -> np.ndarray:
    total_windows = windows.shape[0]

    if ignore_first < 0:
        raise ValueError("--ignore-first must be >= 0")

    if ignore_last < 0:
        raise ValueError("--ignore-last must be >= 0")

    if ignore_first + ignore_last >= total_windows:
        raise ValueError(
            f"Cannot ignore {ignore_first} first windows and {ignore_last} last "
            f"windows because only {total_windows} windows exist"
        )

    if ignore_last == 0:
        return windows[ignore_first:]

    return windows[ignore_first:-ignore_last]


def normalize_to_unit(x: np.ndarray) -> np.ndarray:
    x = x.astype(np.float64)

    max_x = np.max(x)

    if max_x == 0:
        return np.zeros_like(x, dtype=np.float64)

    return x / max_x


def compute_miss_contention_score(
    solo_windows: np.ndarray,
    interf_windows: np.ndarray,
) -> tuple[np.ndarray, dict]:
    if solo_windows.shape[1] != interf_windows.shape[1]:
        raise ValueError(
            "solo_windows and interf_windows must have the same number of sets"
        )

    solo_mean = np.mean(solo_windows, axis=0)
    interf_mean = np.mean(interf_windows, axis=0)

    # Measure the increase in misses caused by interference.
    delta_mean = interf_mean - solo_mean

    # Negative changes are not considered contention.
    contention_score = np.maximum(delta_mean, 0.0)

    components = {
        "solo_mean": solo_mean,
        "interf_mean": interf_mean,
        "delta_mean": delta_mean,
    }

    return contention_score, components


def print_score_summary(score: np.ndarray, components: dict) -> None:
    nonzero_score = score[score > 0]

    print("========== CONTENTION SCORE SUMMARY ==========")
    print(f"Total sets:             {len(score)}")
    print(f"Non-zero score sets:    {len(nonzero_score)}")

    if len(nonzero_score) > 0:
        print(f"Score min non-zero:     {np.min(nonzero_score):.6f}")
        print(f"Score max:              {np.max(score):.6f}")
        print(f"Score mean non-zero:    {np.mean(nonzero_score):.6f}")
        print(f"Score P50 non-zero:     {np.percentile(nonzero_score, 50):.6f}")
        print(f"Score P75 non-zero:     {np.percentile(nonzero_score, 75):.6f}")
        print(f"Score P90 non-zero:     {np.percentile(nonzero_score, 90):.6f}")

    print()
    print("Miss statistics:")
    print(f"Solo mean miss/set:     {np.mean(components['solo_mean']):.4f}")
    print(f"Interf mean miss/set:   {np.mean(components['interf_mean']):.4f}")
    print(f"Mean delta miss/set:    {np.mean(components['delta_mean']):.4f}")
    print("==============================================")
    print()

def print_top_contention_sets(
    score: np.ndarray,
    components: dict,
    top_n: int,
) -> None:
    if top_n <= 0:
        raise ValueError("--top-n must be > 0")

    if top_n > len(score):
        raise ValueError(f"--top-n must be <= {len(score)}")

    top_sets = np.argsort(score)[::-1][:top_n]

    print(f"========== TOP {top_n} CONTENTION SETS ==========")
    print("Rank   Set    Score      SoloMean    InterfMean    DeltaMean    SoloGood")
    print("-----------------------------------------------------------------------")

    for rank, set_id in enumerate(top_sets, start=1):
        print(
            f"{rank:4d}  "
            f"{int(set_id):4d}  "
            f"{score[set_id]:8.5f}  "
            f"{components['solo_mean'][set_id]:10.4f}  "
            f"{components['interf_mean'][set_id]:11.4f}  "
            f"{components['delta_mean'][set_id]:10.4f}  "
        )

    print("==============================================")
    print()
    
    print("========== C ARRAY ==========")
    print(f"static const unsigned int interf_sets[{top_n}] = {{")

    for i in range(0, top_n, 8):
        chunk = top_sets[i:i + 8]
        values = ", ".join(f"{int(set_id)}" for set_id in chunk)

        if i + 8 < top_n:
            print(f"    {values},")
        else:
            print(f"    {values}")

    print("};")
    print("=============================")
    print()


def main() -> None:
    parser = argparse.ArgumentParser(
        description=(
            "Compare solo and interference OCM profiler frame directories and "
            "rank cache sets by miss-contention score."
        )
    )

    parser.add_argument(
        "--solo-dir",
        default="solo",
        type=Path,
        help="Directory containing solo frame_XXXXXXXX.txt/.bin files.",
    )

    parser.add_argument(
        "--interf-dir",
        default="interf",
        type=Path,
        help="Directory containing interfered frame_XXXXXXXX.txt/.bin files.",
    )

    parser.add_argument(
        "--ignore-first",
        default=10,
        type=int,
        help="Number of windows at the start of each trace to ignore.",
    )

    parser.add_argument(
        "--ignore-last",
        default=10,
        type=int,
        help="Number of windows at the end of each trace to ignore.",
    )

    parser.add_argument(
        "--top-n",
        default=32,
        type=int,
        help="Number of highest-score individual sets to print.",
    )

    args = parser.parse_args()

    if not args.solo_dir.exists():
        raise FileNotFoundError(f"Solo directory does not exist: {args.solo_dir}")

    if not args.interf_dir.exists():
        raise FileNotFoundError(f"Interf directory does not exist: {args.interf_dir}")

    if not args.solo_dir.is_dir():
        raise NotADirectoryError(f"Solo path is not a directory: {args.solo_dir}")

    if not args.interf_dir.is_dir():
        raise NotADirectoryError(f"Interf path is not a directory: {args.interf_dir}")

    print("Loading solo frames...")
    solo_windows_all = collect_all_windows(args.solo_dir)

    print("Loading interference frames...")
    interf_windows_all = collect_all_windows(args.interf_dir)

    solo_windows = select_windows(
        solo_windows_all,
        ignore_first=args.ignore_first,
        ignore_last=args.ignore_last,
    )

    interf_windows = select_windows(
        interf_windows_all,
        ignore_first=args.ignore_first,
        ignore_last=args.ignore_last,
    )

    print()
    print("========== TRACE INFO ==========")
    print(f"Solo total windows:      {solo_windows_all.shape[0]}")
    print(f"Interf total windows:    {interf_windows_all.shape[0]}")
    print(f"Solo selected windows:   {solo_windows.shape[0]}")
    print(f"Interf selected windows: {interf_windows.shape[0]}")
    print(f"Sets per window:         {solo_windows.shape[1]}")
    print("================================")
    print()

    score, components = compute_miss_contention_score(
        solo_windows=solo_windows,
        interf_windows=interf_windows,
    )

    print_score_summary(score, components)

    print_top_contention_sets(
        score=score,
        components=components,
        top_n=args.top_n,
    )


if __name__ == "__main__":
    main()