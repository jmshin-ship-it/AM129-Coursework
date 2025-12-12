import numpy as np
import matplotlib.pyplot as plt
import os

# === Paths ===
data_dir = "data"
fig_dir = "../report/figures"
os.makedirs(fig_dir, exist_ok=True)

# === Run name for N = 1 ===
run_name = "fput_n-1_alpha-0.0_C0.5"

# === Load numerical solution ===
time_file = os.path.join(data_dir, run_name + ".dat")
t, x_num = np.loadtxt(time_file, unpack=True)

# === Exact solution for N = 1 ===
N = 1
K = 4 * (N + 1)**2          # = 16
omega = np.sqrt(2 * K)      # = sqrt(32)
v0 = 1.0                    # from sin(pi/(N+1))
x_exact = (v0 / omega) * np.sin(omega * t)

# === Plot ===
plt.figure(figsize=(8, 4))
plt.plot(t, x_num, label="Numerical (Leapfrog)")
plt.plot(t, x_exact, "--", label="Exact Solution")
plt.xlabel("t")
plt.ylabel("x(t)")
plt.title("N = 1: Exact vs Numerical Solution")
plt.legend()
plt.grid(True)
plt.tight_layout()

# === Save figure ===
save_path = os.path.join(fig_dir, "N1_compare.png")
plt.savefig(save_path, dpi=300)
plt.close()

print("Saved:", save_path)