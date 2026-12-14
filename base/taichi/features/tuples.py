import taichi as ti

ti.init(arch=ti.cpu)

entry = ("Ada", 1843)
name = entry[0]
year = entry[1]
print(name, year)
