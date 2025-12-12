import numpy as np
import matplotlib.pyplot as plt
import os

data_dir = "data"

# Nonlinear runs: alpha = -N/10
runs = [
    {"N": 8,  "run_name": "fput_n-8_alpha-neg_C0.5"},
    {"N": 16, "run_name": "fput_n-16_alpha-neg_C0.5"},
    {"N": 32, "run_name": "fput_n-32_alpha-neg_C0.5"},
]

snapshot_suffixes = [
    ("_snap_Tf4.dat",  r"$t=T_f/4$"),
    ("_snap_Tf2.dat",  r"$t=T_f/2$"),
    ("_snap_3Tf4.dat", r"$t=3T_f/4$"),
    ("_snap_Tf.dat",   r"$t=T_f$"),
]

line_styles = ["-", "--", "-.", ":"]

fig, axes = plt.subplots(3, 2, figsize=(10, 10), sharex="col")

for row_idx, run in enumerate(runs):
    N = run["N"]
    run_name = run["run_name"]

    # --- Right column: time history of middle mass ---
    time_file = os.path.join(data_dir, run_name + ".dat")
    t, x_mid = np.loadtxt(time_file, unpack=True)

    axR = axes[row_idx, 1]
    axR.plot(t, x_mid)
    axR.set_title(f"Middle mass history, N={N}, alpha=-N/10")
    axR.set_xlabel("t")
    axR.set_ylabel("x_mid(t)")
    axR.grid(True)

    # --- Left column: snapshots at four times ---
    axL = axes[row_idx, 0]

    for (suffix, label), ls in zip(snapshot_suffixes, line_styles):
        snap_file = os.path.join(data_dir, run_name + suffix)

        data = np.loadtxt(snap_file, comments="#")
        i_vals = data[:, 0]
        x_vals = data[:, 1]

        axL.plot(i_vals, x_vals, ls, label=label)

    axL.set_title(f"Snapshots, N={N}, alpha=-N/10")
    axL.set_xlabel("mass index i")
    axL.set_ylabel("x_i")
    axL.grid(True)

# Put legend only in the top-left subplot
axes[0, 0].legend(loc="best")

plt.tight_layout()
plt.savefig("../report/figures/nonlinear_e.png", dpi=300)
plt.close()
print("Saved nonlinear_e.png")