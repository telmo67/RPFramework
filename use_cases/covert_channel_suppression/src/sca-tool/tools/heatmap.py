import argparse
import numpy as np
import seaborn as sns
import matplotlib.pyplot as plt


def format_interval(value):
    """Avoid unnecessary decimals for integer interval values."""
    if float(value).is_integer():
        return str(int(value))

    return f"{value:g}"


def ch_matrix(
    input_file,
    output_file,
    max_y_ticks=15,
):
    tick_font_size = 9
    tick_font_family = "sans-serif"

    with open(input_file, "r", encoding="utf-8") as file:
        header_parts = file.readline().strip().split("|")

    interval_headers = np.array(
        [
            float(value)
            for value in header_parts[1:]
            if value.strip()
        ],
        dtype=float,
    )

    raw_data = np.loadtxt(
        input_file,
        delimiter="|",
        skiprows=1,
    )

    # First column contains the X-axis indexes
    x_indexes = raw_data[:, 0].astype(int)

    # Remaining columns contain the heatmap data
    heatmap_data = raw_data[:, 1:].T

    if heatmap_data.shape[0] != len(interval_headers):
        raise ValueError(
            "The number of interval headers does not match the "
            "number of heatmap rows: "
            f"{len(interval_headers)} headers versus "
            f"{heatmap_data.shape[0]} rows."
        )

    finite_values = heatmap_data[np.isfinite(heatmap_data)]

    if finite_values.size == 0:
        raise ValueError("The heatmap contains no finite values.")

    data_min = finite_values.min()
    data_max = finite_values.max()

    if np.isclose(data_min, data_max):
        margin = 0.05 * max(abs(data_min), 1.0)
    else:
        margin = 0.05 * (data_max - data_min)

    color_min = data_min - margin
    color_max = data_max + margin

    figure_width = max(12, len(x_indexes) * 0.12)

    fig, ax = plt.subplots(
        figsize=(figure_width, 8),
        constrained_layout=True,
    )

    sns.heatmap(
        heatmap_data,
        ax=ax,
        cmap="rocket",
        cbar=True,
        vmin=color_min,
        vmax=color_max,
        xticklabels=False,
        yticklabels=False,
    )

    # ---------------------------------------------------------
    # X axis: display every index
    # ---------------------------------------------------------
    x_tick_positions = np.arange(len(x_indexes)) + 0.5

    ax.set_xticks(x_tick_positions)
    ax.set_xticklabels(
        x_indexes,
        rotation=0,
        ha="center",
        va="top",
        fontsize=tick_font_size,
        fontfamily=tick_font_family,
    )

    # ---------------------------------------------------------
    # Y axis: display at most max_y_ticks evenly spaced labels
    # ---------------------------------------------------------
    number_of_intervals = len(interval_headers)
    number_of_y_ticks = min(max_y_ticks, number_of_intervals)

    y_tick_indexes = np.linspace(
        0,
        number_of_intervals - 1,
        num=number_of_y_ticks,
        dtype=int,
    )

    # Avoid duplicate indexes caused by integer conversion
    y_tick_indexes = np.unique(y_tick_indexes)

    y_tick_positions = y_tick_indexes + 0.5

    formatted_y_labels = [
        format_interval(interval_headers[index])
        for index in y_tick_indexes
    ]

    ax.set_yticks(y_tick_positions)
    ax.set_yticklabels(
        formatted_y_labels,
        rotation=0,
        ha="right",
        va="center",
        fontsize=tick_font_size,
        fontfamily=tick_font_family,
    )

    ax.set_xlabel("Index", fontsize=14)
    ax.set_ylabel("Active LLC sets", fontsize=14)

    # Preserve the original interval orientation
    ax.invert_yaxis()

    fig.savefig(
        output_file,
        dpi=500,
        bbox_inches="tight",
    )

    plt.close(fig)


def main():
    parser = argparse.ArgumentParser(
        description="Generate a heatmap from a matrix file."
    )

    parser.add_argument(
        "operation",
        choices=["ch_matrix"],
        help="Operation to execute.",
    )

    parser.add_argument(
        "-i",
        "--input",
        required=True,
        help="Input matrix file.",
    )

    parser.add_argument(
        "-o",
        "--output",
        required=True,
        help="Output image file.",
    )

    parser.add_argument(
        "--y-ticks",
        type=int,
        default=15,
        help="Maximum number of labels displayed on the Y axis.",
    )

    args = parser.parse_args()

    if args.y_ticks < 2:
        parser.error("--y-ticks must be at least 2.")

    ch_matrix(
        input_file=args.input,
        output_file=args.output,
        max_y_ticks=args.y_ticks,
    )


if __name__ == "__main__":
    main()