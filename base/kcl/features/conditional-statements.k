recordSign = lambda n: int, entries: [str] -> [str] {
    _updated = entries
    if n > 0:
        _updated = entries + ["pos"]
    elif n == 0:
        _updated = entries + ["zero"]
    else:
        _updated = entries + ["neg"]
    _updated
}

assert recordSign(4, []) == ["pos"]
assert recordSign(0, []) == ["zero"]
assert recordSign(-9, []) == ["neg"]
