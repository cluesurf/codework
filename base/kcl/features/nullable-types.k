findNick = lambda identifier: int -> str | None {
    "ada" if identifier == 1 else None
}

nickLength = lambda identifier: int -> int {
    _nick = findNick(identifier)
    len(_nick) if _nick != None else 0
}

assert nickLength(1) == 3
assert nickLength(9) == 0
