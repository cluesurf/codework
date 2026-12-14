# Checked statically with mypy or pyright under strict optional mode.
def find_city(code: str) -> str | None:
    return "Berkeley" if code == "BKY" else None


def city_or_unknown(code: str) -> str:
    city = find_city(code)
    if city is None:
        return "unknown"
    return city


print(city_or_unknown("BKY"))
print(city_or_unknown("ZZZ"))
