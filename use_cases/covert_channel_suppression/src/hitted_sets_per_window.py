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


def print_hitted_sets_per_window(
    windows: np.ndarray,
    hit_threshold: int,
) -> None:
    """
    Prints the number of hitted sets per window.

    A set is considered hitted when:

        counter > hit_threshold

    With the default threshold of 0, this means every non-zero counter
    counts as a hit.
    """

    for _, window in enumerate(windows):
        hitted_sets = int(np.count_nonzero(window > hit_threshold))
        print(f"({0}, {hitted_sets})")


def main() -> None:
    parser = argparse.ArgumentParser(
        description=(
            "Parse OCM profiler frame files and print the number of hitted "
            "cache sets per window."
        )
    )

    parser.add_argument(
        "--input-dir",
        default="interf",
        type=Path,
        help="Directory containing frame_XXXXXXXX.txt/.bin files.",
    )

    parser.add_argument(
        "--ignore-first",
        default=0,
        type=int,
        help="Number of windows at the start of the trace to ignore.",
    )

    parser.add_argument(
        "--ignore-last",
        default=0,
        type=int,
        help="Number of windows at the end of the trace to ignore.",
    )

    parser.add_argument(
        "--hit-threshold",
        default=0,
        type=int,
        help=(
            "Minimum counter value required to count a set as hitted. "
            "Default is 0, meaning counter > 0."
        ),
    )

    args = parser.parse_args()

    if not args.input_dir.exists():
        raise FileNotFoundError(f"Input directory does not exist: {args.input_dir}")

    if not args.input_dir.is_dir():
        raise NotADirectoryError(f"Input path is not a directory: {args.input_dir}")

    windows_all = collect_all_windows(args.input_dir)

    windows = select_windows(
        windows_all,
        ignore_first=args.ignore_first,
        ignore_last=args.ignore_last,
    )

    print_hitted_sets_per_window(
        windows=windows,
        hit_threshold=args.hit_threshold,
    )


if __name__ == "__main__":
    main()