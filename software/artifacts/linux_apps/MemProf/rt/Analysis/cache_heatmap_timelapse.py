#!/usr/bin/env python3

import argparse
import re
from pathlib import Path

import numpy as np
import matplotlib.pyplot as plt
from matplotlib.animation import FuncAnimation, PillowWriter, FFMpegWriter


FRAME_BIN_RE = re.compile(r"frame_(\d+)\.bin")

COUNTERS_PER_WINDOW = 1024
BYTES_PER_COUNTER = 4
WINDOW_SIZE_BYTES = COUNTERS_PER_WINDOW * BYTES_PER_COUNTER
WINDOWS_PER_BANK = 16


def parse_header_file(path: Path):
    """
    Parse optional text header files like:

        magic: 0xF00DBABE
        version: 1
        header_size: 32
        frame_id: 1
        bank_id: 0
        bank_base: 0xFFFC0000
        payload_size: 65536
        timestamp_ticks: 24

    Header information is currently only used to validate payload_size.
    It is not displayed in the video.
    """

    header = {}

    if not path.exists():
        return header

    for line in path.read_text().splitlines():
        line = line.strip()

        if not line or ":" not in line:
            continue

        key, value = line.split(":", 1)
        key = key.strip()
        value = value.strip()

        if value.lower().startswith("0x"):
            header[key] = int(value, 16)
        else:
            try:
                header[key] = int(value)
            except ValueError:
                header[key] = value

    return header


def find_frame_files(input_dir: Path):
    files = []

    for bin_path in input_dir.glob("frame_*.bin"):
        match = FRAME_BIN_RE.match(bin_path.name)
        if not match:
            continue

        frame_id = int(match.group(1))

        txt_path = bin_path.with_suffix(".txt")
        header = parse_header_file(txt_path)

        bank_id = header.get("bank_id", 0)

        files.append(
            {
                "frame_id": frame_id,
                "bank_id": bank_id,
                "bin_path": bin_path,
                "txt_path": txt_path if txt_path.exists() else None,
                "header": header,
            }
        )

    files.sort(key=lambda x: x["frame_id"])
    return files


def load_sampling_windows(path: Path, expected_payload_size=None):
    raw = path.read_bytes()

    expected_size = WINDOWS_PER_BANK * WINDOW_SIZE_BYTES

    if expected_payload_size is not None and expected_payload_size != expected_size:
        raise ValueError(
            f"{path} header says payload_size={expected_payload_size}, "
            f"but script expects {expected_size}"
        )

    if len(raw) < expected_size:
        raise ValueError(
            f"{path} has {len(raw)} bytes, expected at least {expected_size}"
        )

    values = np.frombuffer(raw[:expected_size], dtype="<u4")

    return values.reshape((WINDOWS_PER_BANK, COUNTERS_PER_WINDOW))


def reshape_for_heatmap(values: np.ndarray, sets_per_row: int):
    if values.size % sets_per_row != 0:
        padded_size = ((values.size + sets_per_row - 1) // sets_per_row) * sets_per_row
        padded = np.zeros(padded_size, dtype=values.dtype)
        padded[: values.size] = values
        values = padded

    return values.reshape((-1, sets_per_row))


def aggregate_linear_frames(frames, metadata, aggregate: int, aggregate_op: str):
    if aggregate <= 1:
        return frames, metadata

    aggregated_frames = []
    aggregated_metadata = []

    for start in range(0, len(frames), aggregate):
        end = min(start + aggregate, len(frames))

        chunk = np.stack(frames[start:end], axis=0)

        if aggregate_op == "sum":
            agg_frame = np.sum(chunk, axis=0)
        elif aggregate_op == "mean":
            agg_frame = np.mean(chunk, axis=0)
        elif aggregate_op == "max":
            agg_frame = np.max(chunk, axis=0)
        else:
            raise ValueError(f"Invalid aggregate operation: {aggregate_op}")

        first_meta = metadata[start]
        last_meta = metadata[end - 1]

        aggregated_frames.append(agg_frame)
        aggregated_metadata.append(
            {
                "first": first_meta,
                "last": last_meta,
                "count": end - start,
            }
        )

    return aggregated_frames, aggregated_metadata


def compute_value_range(frames, vmin, vmax, percentile_clip):
    all_values = np.concatenate([frame.ravel() for frame in frames])

    if vmin is None:
        if percentile_clip is not None:
            vmin = float(np.percentile(all_values, percentile_clip[0]))
        else:
            vmin = float(np.min(all_values))

    if vmax is None:
        if percentile_clip is not None:
            vmax = float(np.percentile(all_values, percentile_clip[1]))
        else:
            vmax = float(np.max(all_values))

    if vmin == vmax:
        vmax = vmin + 1.0

    return vmin, vmax


def format_frame_title(meta):
    if "first" not in meta:
        return f"Frame {meta['frame_id']}"

    first = meta["first"]
    last = meta["last"]

    if first["frame_id"] == last["frame_id"]:
        return f"Frame {first['frame_id']}"

    return f"Frames {first['frame_id']}–{last['frame_id']}"


def main():
    parser = argparse.ArgumentParser(
        description="Create a clean cache-set heatmap timelapse from OCM bank payloads."
    )

    parser.add_argument(
        "--input-dir",
        default="ocm_frames",
        help="Directory containing frame_<id>.bin files.",
    )

    parser.add_argument(
        "--output",
        default="cache_usage_timelapse.mp4",
        help="Output animation path. Must end in .mp4 or .gif.",
    )

    parser.add_argument(
        "--sets-per-row",
        type=int,
        default=1024,
        help="Number of cache sets displayed per heatmap row.",
    )

    parser.add_argument(
        "--fps",
        type=int,
        default=8,
        help="Output animation frames per second.",
    )

    parser.add_argument(
        "--aggregate",
        type=int,
        default=1,
        help="Number of sampling windows to aggregate into one displayed frame.",
    )

    parser.add_argument(
        "--aggregate-op",
        choices=["sum", "mean", "max"],
        default="sum",
        help="How to combine aggregated sampling windows.",
    )

    parser.add_argument(
        "--vmin",
        type=float,
        default=None,
        help="Minimum heatmap color value.",
    )

    parser.add_argument(
        "--vmax",
        type=float,
        default=None,
        help="Maximum heatmap color value.",
    )

    parser.add_argument(
        "--percentile-clip",
        nargs=2,
        type=float,
        default=None,
        metavar=("LOW", "HIGH"),
        help="Use percentile color range, for example: --percentile-clip 1 99.",
    )

    parser.add_argument(
        "--diff",
        action="store_true",
        help="Plot difference between consecutive sampling windows.",
    )

    parser.add_argument(
        "--title-prefix",
        default="Frame",
        help="Title prefix used before the frame number.",
    )

    parser.add_argument(
        "--cmap",
        default="viridis",
        help="Matplotlib colormap used for the heatmap.",
    )

    parser.add_argument(
        "--dump-info",
        action="store_true",
        help="Print parsed input/output information.",
    )

    args = parser.parse_args()

    input_dir = Path(args.input_dir)
    output_path = Path(args.output)

    if args.aggregate < 1:
        raise ValueError("--aggregate must be >= 1")

    if args.sets_per_row < 1:
        raise ValueError("--sets-per-row must be >= 1")

    frame_files = find_frame_files(input_dir)

    if not frame_files:
        raise FileNotFoundError(
            f"No frame_<id>.bin files found in {input_dir}"
        )

    frames = []
    metadata = []

    previous_window = None

    for item in frame_files:
        frame_id = item["frame_id"]
        bank_id = item["bank_id"]
        path = item["bin_path"]
        header = item["header"]

        payload_size = header.get("payload_size")

        windows = load_sampling_windows(path, payload_size)

        for window_id in range(WINDOWS_PER_BANK):
            values = windows[window_id].astype(np.int64)

            if args.diff:
                if previous_window is None:
                    plotted_values = np.zeros_like(values)
                else:
                    plotted_values = values - previous_window

                previous_window = values.copy()
            else:
                plotted_values = values

            heatmap = reshape_for_heatmap(plotted_values, args.sets_per_row)

            frames.append(heatmap)
            metadata.append(
                {
                    "frame_id": frame_id,
                    "bank_id": bank_id,
                    "window_id": window_id,
                    "filename": path.name,
                }
            )

    frames, metadata = aggregate_linear_frames(
        frames,
        metadata,
        args.aggregate,
        args.aggregate_op,
    )

    vmin, vmax = compute_value_range(
        frames,
        args.vmin,
        args.vmax,
        args.percentile_clip,
    )

    if args.dump_info:
        headers_found = sum(1 for item in frame_files if item["txt_path"] is not None)

        print(f"Binary frame files     : {len(frame_files)}")
        print(f"Header txt files       : {headers_found}/{len(frame_files)}")
        print(f"Displayed frames       : {len(frames)}")
        print(f"Windows per bank       : {WINDOWS_PER_BANK}")
        print(f"Counters per window    : {COUNTERS_PER_WINDOW}")
        print(f"Window size            : {WINDOW_SIZE_BYTES} bytes")
        print(f"Sets per row           : {args.sets_per_row}")
        print(f"Aggregation            : {args.aggregate}")
        print(f"Aggregation op         : {args.aggregate_op}")
        print(f"Diff mode              : {args.diff}")
        print(f"Color range            : {vmin} to {vmax}")

    plt.rcParams.update(
        {
            "font.size": 11,
            "axes.titlesize": 18,
            "axes.labelsize": 12,
            "xtick.labelsize": 10,
            "ytick.labelsize": 10,
        }
    )

    fig, ax = plt.subplots(figsize=(13, 4.2), constrained_layout=True)

    im = ax.imshow(
        frames[0],
        aspect="auto",
        interpolation="nearest",
        vmin=vmin,
        vmax=vmax,
        cmap=args.cmap,
    )

    colorbar = fig.colorbar(im, ax=ax, pad=0.015)

    if args.diff:
        colorbar_label = "Δ miss count"
    else:
        colorbar_label = "Miss count"

    if args.aggregate > 1:
        colorbar_label += f" ({args.aggregate_op}, {args.aggregate} windows)"

    colorbar.set_label(colorbar_label)

    title = ax.set_title("")

    ax.set_xlabel("Cache set")
    ax.set_ylabel("")
    ax.set_yticks([])
    ax.set_yticklabels([])

    x_tick_step = max(1, args.sets_per_row // 8)
    x_ticks = list(range(0, args.sets_per_row, x_tick_step))

    if args.sets_per_row - 1 not in x_ticks:
        x_ticks.append(args.sets_per_row - 1)

    ax.set_xticks(x_ticks)
    ax.set_xticklabels([str(x) for x in x_ticks])

    ax.grid(False)

    def update(i):
        im.set_data(frames[i])

        title_text = format_frame_title(metadata[i])

        if args.title_prefix != "Frame":
            if "first" not in metadata[i]:
                title_text = f"{args.title_prefix} {metadata[i]['frame_id']}"
            else:
                first = metadata[i]["first"]
                last = metadata[i]["last"]

                if first["frame_id"] == last["frame_id"]:
                    title_text = f"{args.title_prefix} {first['frame_id']}"
                else:
                    title_text = (
                        f"{args.title_prefix} {first['frame_id']}–{last['frame_id']}"
                    )

        title.set_text(title_text)

        return [im, title]

    anim = FuncAnimation(
        fig,
        update,
        frames=len(frames),
        interval=1000 / args.fps,
        blit=False,
    )

    preview_path = output_path.with_suffix(".preview.png")
    update(0)
    fig.savefig(preview_path, dpi=160)
    print(f"Saved preview: {preview_path}")

    suffix = output_path.suffix.lower()

    if suffix == ".gif":
        writer = PillowWriter(fps=args.fps)
        anim.save(output_path, writer=writer)
    elif suffix == ".mp4":
        writer = FFMpegWriter(fps=args.fps, bitrate=5000)
        anim.save(output_path, writer=writer)
    else:
        raise ValueError("Output must end in .mp4 or .gif")

    print(f"Saved animation: {output_path}")


if __name__ == "__main__":
    main()