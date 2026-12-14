def record_sign(n: int, log: list[str]) -> None:
    if n > 0:
        log.append("pos")
    elif n == 0:
        log.append("zero")
    else:
        log.append("neg")


entries: list[str] = []
for sample in (4, 0, -9):
    record_sign(sample, entries)

assert entries == ["pos", "zero", "neg"]
print(entries)
