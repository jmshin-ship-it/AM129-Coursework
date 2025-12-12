import numpy as np
import matplotlib.pyplot as plt
import os

data_dir = "data"
fig_dir = "../report/figures"
os.makedirs(fig_dir, exist_ok=True)

# Nonlinear alpha = N/10 runs from part (c)
runs = [
    {"N": 8,  "run_name": "fput_n-8_alpha-pos_C0.5"},
    {"N": 16, "run_name": "fput_n-16_alpha-pos_C0.5"},
    {"N": 32, "run_name": "fput_n-32_alpha-pos_C0.5"},
]

M = 4  # number of modes to track

fig, axes = plt.subplots(3, 1, figsize=(10, 8), sharex=True)

for row_idx, run in enumerate(runs):
    N = run["N"]
    run_name = run["run_name"]

    state_file = os.path.join(data_dir, run_name + "_state.dat")

    # Load: columns = [t, x1, x2, ..., xN]
    data = np.loadtxt(state_file)
    t = data[:, 0]
    X = data[:, 1:]          # shape (nTimes, N)
    X = X.T                  # shape (N, nTimes)

    # Build T matrix: shape (M, N)
    i_indices = np.arange(1, M+1).reshape(M, 1)   # (M,1)
    j_indices = np.arange(1, N+1).reshape(1, N)   # (1,N)
    T = (2.0 / (N + 2)) * np.sin(i_indices * np.pi * j_indices / (N + 1))

    # Mode amplitudes: A(t) = T @ X, shape (M, nTimes)
    A = T @ X

    ax = axes[row_idx]
    for m in range(M):
        label = f"mode {m+1}" if row_idx == 0 else None
        ax.plot(t, A[m, :], label=label)

    ax.set_ylabel(f"N = {N}")
    ax.grid(True)

axes[-1].set_xlabel("t")
axes[0].legend(loc="upper right", ncol=2)
fig.suptitle("First 4 Fourier–sine mode amplitudes vs time (alpha = N/10)", y=0.97)

plt.tight_layout()
plt.subplots_adjust(top=0.92)

# Save instead of show
out_path = os.path.join(fig_dir, "modes_c.png")
plt.savefig(out_path, dpi=300)
plt.close()
print("Saved:", out_path)
