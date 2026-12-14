def record_sign(n: int, log: list[str]) -> None:
    if n > 0:
        log.append("pos")
    elif n == 0:
        log.append("zero")
    else:
        log.append("neg")


entries: list[str] = []
record_sign(5, entries)
record_sign(0, entries)
record_sign(-3, entries)
assert entries == ["pos", "zero", "neg"]
