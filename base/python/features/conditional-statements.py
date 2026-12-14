def record_sign(n: int, log: list[str]) -> list[str]:
    if n > 0:
        log.append("pos")
    elif n == 0:
        log.append("zero")
    else:
        log.append("neg")
    return log


for sample in (4, 0, -9):
    print(record_sign(sample, []))
