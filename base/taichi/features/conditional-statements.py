import taichi as ti

ti.init(arch=ti.cpu)

def record_sign(n: int, log: list[str]) -> None:
    if n > 0:
        log.append("pos")
    elif n == 0:
        log.append("zero")
    else:
        log.append("neg")

log: list[str] = []
for value in (4, 0, -2):
    record_sign(value, log)
print(log)
