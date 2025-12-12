import numpy as np
import matplotlib.pyplot as plt
import os

# Parameters matching your current run
run_name = "fput_n-3_alpha-0.0_C1.0"
data_dir = "data"

time_history_file = os.path.join(data_dir, run_name + ".dat")

# === Load time history: two columns (t, x_mid) ===
t, x_mid = np.loadtxt(time_history_file, unpack=True)

plt.figure()
plt.plot(t, x_mid)
plt.xlabel("t")
plt.ylabel("x_{mid}(t)")
plt.title(f"Time history of middle mass (run: {run_name})")
plt.grid(True)

plt.tight_layout()
plt.show()
