from stats import min, max
import taichi as ti

ti.init(arch=ti.cpu)

low = min(3, 7)
high = max(3, 7)
print(low, high)
