import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns

# ============================================================
# CONFIGURATION
# ============================================================

CSV_FILE = "../Run/syntetic_1000_cache_heatmap.csv"

# Number of cache sets
NUM_SETS = 1024

# Number of sets per row in the heatmap
# 1024 = all sets in one row
SETS_PER_ROW = 1024

# Show one x-axis label every N sets
# Use 1 to show every set number (can get very cluttered)
X_TICK_STEP = 32

# Column names in the CSV
SET_ID_COLUMN = "set_id"
COUNT_COLUMN = "count_num"

# ============================================================
# LOAD DATA
# ============================================================

df = pd.read_csv(CSV_FILE)

# Ensure ordering by set_id
df = df.sort_values(SET_ID_COLUMN)

# Create array with all sets initialized to 0
access_counts = np.zeros(NUM_SETS)

# Fill access counts
for _, row in df.iterrows():
    set_id = int(row[SET_ID_COLUMN])
    count = row[COUNT_COLUMN]

    if 0 <= set_id < NUM_SETS:
        access_counts[set_id] = count

# ============================================================
# RESHAPE FOR HEATMAP
# ============================================================

num_rows = int(np.ceil(NUM_SETS / SETS_PER_ROW))
padded_size = num_rows * SETS_PER_ROW

padded = np.pad(
    access_counts,
    (0, padded_size - NUM_SETS),
    mode="constant",
    constant_values=0
)

heatmap_data = padded.reshape(num_rows, SETS_PER_ROW)

# ============================================================
# PLOT
# ============================================================

plt.figure(figsize=(24, 3 if num_rows == 1 else 6))

ax = sns.heatmap(
    heatmap_data,
    cmap="jet",
    cbar=True,
    xticklabels=False,
    yticklabels=False
)

# ------------------------------------------------------------
# X-axis tick labels (set numbers)
# ------------------------------------------------------------
tick_positions = list(np.arange(0, SETS_PER_ROW, X_TICK_STEP) + 0.5)
tick_labels = [str(i) for i in range(0, SETS_PER_ROW, X_TICK_STEP)]

# Add 1024 at the far right end
tick_positions.append(SETS_PER_ROW)
tick_labels.append(str(SETS_PER_ROW))

ax.set_xticks(tick_positions)
ax.set_xticklabels(tick_labels, rotation=90, fontsize=8)

# ------------------------------------------------------------
# Axis labels and title
# ------------------------------------------------------------
ax.set_title("Syntetic 1000")
ax.set_xlabel("Set")
ax.set_ylabel("LLC Cache Misses")

# Remove y-axis ticks completely
ax.set_yticks([])

plt.tight_layout()
plt.savefig("syntetic_1000_cache_heatmap.png", dpi=300, bbox_inches="tight")
plt.show()