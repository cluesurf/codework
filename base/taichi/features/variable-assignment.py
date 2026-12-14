import taichi as ti

ti.init(arch=ti.cpu)

@ti.kernel
def run_score() -> ti.i32:
    score = 10
    score = score + 15
    score = 40
    return score

print(run_score())
