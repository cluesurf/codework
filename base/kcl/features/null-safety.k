findCity = lambda code: str -> str | None {
    "Berkeley" if code == "BKY" else None
}

cityOrUnknown = lambda code: str -> str {
    _city = findCity(code)
    _city if _city != None else "unknown"
}

assert cityOrUnknown("BKY") == "Berkeley"
assert cityOrUnknown("ZZZ") == "unknown"
