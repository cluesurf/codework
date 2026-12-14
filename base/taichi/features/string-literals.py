import taichi as ti

ti.init(arch=ti.cpu)

greeting = "Hello, \"world\"\n"
assert '"world"' in greeting
assert greeting.endswith("\n")
print(repr(greeting))
