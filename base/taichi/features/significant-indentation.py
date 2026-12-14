import taichi as ti

ti.init(arch=ti.cpu)

def classify_sign(n: int) -> str:
    if n > 0:
        return "positive"
    elif n < 0:
        return "negative"
    else:
        return "zero"

print(classify_sign(7), classify_sign(0), classify_sign(-3))
