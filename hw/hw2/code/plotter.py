import numpy as np
import matplotlib.pyplot as plt

# Load simulation data
data = np.loadtxt('sol.dat')

# Columns: x1, y1, x2, y2, px1, py1, px2, py2
x1, y1 = data[:,0], data[:,1]
x2, y2 = data[:,2], data[:,3]

# Plot trajectories
plt.figure(figsize=(6,6))
plt.plot(x1, y1, label='Particle 1', lw=2)
plt.plot(x2, y2, label='Particle 2', lw=2)
plt.scatter(x1[0], y1[0], color='blue', marker='o', label='Start P1')
plt.scatter(x2[0], y2[0], color='orange', marker='o', label='Start P2')
plt.xlabel('x')
plt.ylabel('y')
plt.title('Two-Body Trajectories')
plt.legend()
plt.axis('equal')   # Keep aspect ratio 1:1
plt.grid(True)
plt.show()
