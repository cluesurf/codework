import taichi as ti

ti.init(arch=ti.cpu)

@ti.kernel
def inspect_value(value: ti.template()) -> ti.i32:
    result = 0
    if ti.static(isinstance(value, str)):
        result = ti.static(len(value))
    else:
        result = value + 1
    return result

print(inspect_value("hello"), inspect_value(10))
