#!/usr/bin/env python3

import numpy as np
import matplotlib.pyplot as plt


setups = ["solo", "interf", "col_2", "col_3", "col_4", "col_5", "col_6", "col_7"]

means = np.array([
    0.00626695,
    0.0219002,
    0.0211336,
    0.0282802,
    0.0239880,
    0.0269008,
    0.0238701,
    0.0214906
])*1000

stds = np.array([
    0.00000913,
    0.0000530,
    0.0000427,
    0.0000415,
    0.0000307,
    0.0000261,
    0.0000242,
    0.0000212
])*1000

solo_mean = means[0]
solo_std = stds[0]

normalized_means = means / solo_mean
normalized_stds = stds / solo_std


def plot_normalized_bar(
    labels,
    values,
    baseline_ms,
    ylabel,
    title,
    output_file,
):
    x = np.arange(len(labels))

    plt.figure(figsize=(8, 4.5))

    bars = plt.bar(x, values)

    plt.axhline(
        1.0,
        linestyle="--",
        linewidth=1.0,
        label="solo baseline",
    )

    plt.xticks(x, labels)
    plt.ylabel(ylabel)
    plt.title(title)
    plt.ylim(0, max(values) * 1.25)

    for i, (bar, value) in enumerate(zip(bars, values)):
        if i == 0:
            offset = max(values) * 0.03

            plt.text(
                bar.get_x() + bar.get_width() / 2,
                bar.get_height() + offset,
                f"{baseline_ms:.2f} ms",
                ha="center",
                va="bottom",
                fontsize=9,
                rotation=90,
            )

    plt.legend()
    plt.tight_layout()
    plt.savefig(output_file, dpi=300)
    plt.close()

    print(f"Saved {output_file}")


plot_normalized_bar(
    labels=setups,
    values=normalized_means,
    baseline_ms=solo_mean,
    ylabel="Normalized mean execution time",
    title="Mean execution time normalized to solo",
    output_file="normalized_mean_coloring.png",
)

plot_normalized_bar(
    labels=setups,
    values=normalized_stds,
    baseline_ms=solo_std,
    ylabel="Normalized standard deviation",
    title="Execution-time standard deviation normalized to solo",
    output_file="normalized_std_coloring.png",
)