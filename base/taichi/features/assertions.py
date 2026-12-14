import taichi as ti

ti.init(arch=ti.cpu, debug=True)

@ti.kernel
def positive_ratio(numerator: ti.f32, denominator: ti.f32) -> ti.f32:
    assert denominator > 0.0
    return numerator / denominator

print(positive_ratio(9.0, 2.0))
