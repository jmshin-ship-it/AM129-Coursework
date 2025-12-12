import numpy as np
import matplotlib.pyplot as plt
import os

data_dir = "data"

# Runs for part (b): linear case, N = 8, 16, 32, alpha = 0
runs = [
    {"N": 8,  "run_name": "fput_n-8_alpha-0.0_C0.5"},
    {"N": 16, "run_name": "fput_n-16_alpha-0.0_C0.5"},
    {"N": 32, "run_name": "fput_n-32_alpha-0.0_C0.5"},
]

# Line styles for the four times (consistent across all rows)
snapshot_suffixes = [
    ("_snap_Tf4.dat",  r"$t = T_f/4$"),
    ("_snap_Tf2.dat",  r"$t = T_f/2$"),
    ("_snap_3Tf4.dat", r"$t = 3T_f/4$"),
    ("_snap_Tf.dat",   r"$t = T_f$"),
]

line_styles = ["-", "--", "-.", ":"]

fig, axes = plt.subplots(3, 2, figsize=(10, 10), sharex="col")

for row_idx, run in enumerate(runs):
    N = run["N"]
    run_name = run["run_name"]

    # ---------- Time history (right column) ----------
    time_hist_file = os.path.join(data_dir, run_name + ".dat")
    t, x_mid = np.loadtxt(time_hist_file, unpack=True)

    ax_time = axes[row_idx, 1]
    ax_time.plot(t, x_mid)
    ax_time.set_title(f"Middle mass history, N = {N}")
    ax_time.set_xlabel("t")
    ax_time.set_ylabel(r"$x_{mid}(t)$")
    ax_time.grid(True)

    # ---------- Snapshots (left column) ----------
    ax_snap = axes[row_idx, 0]

    for (suffix, label), ls in zip(snapshot_suffixes, line_styles):
        snap_file = os.path.join(data_dir, run_name + suffix)

        # Snapshot file format:
        # line 1: "# t = <value>"
        # remaining lines: i, x_i
        data = np.loadtxt(snap_file, comments="#")
        i_vals = data[:, 0]
        x_vals = data[:, 1]

        ax_snap.plot(i_vals, x_vals, linestyle=ls, label=label)

    ax_snap.set_title(f"Snapshots, N = {N}")
    ax_snap.set_xlabel("mass index i")
    ax_snap.set_ylabel(r"$x_i$")
    ax_snap.grid(True)

# Only put legend once (top-left subplot)
axes[0, 0].legend(loc="best")

plt.tight_layout()
plt.savefig("../report/figures/linear_b.png", dpi=300)
plt.close()
print("Saved linear_b.png")