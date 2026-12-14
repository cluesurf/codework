import taichi as ti

ti.init(arch=ti.cpu)

words = ["ant", "bear", "cat"]
total_len = 0
for word in words:
    total_len += len(word)
print(total_len)
