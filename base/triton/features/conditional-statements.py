def record_sign(n: int, log: list[str]) -> None:
    if n > 0:
        log.append("pos")
    elif n == 0:
        log.append("zero")
    else:
        log.append("neg")
