def parse_positive(text: str) -> int:
    value = int(text)
    if value <= 0:
        raise ValueError("value must be positive")
    return value


def parse_or_zero(text: str) -> int:
    try:
        return parse_positive(text)
    except ValueError:
        return 0


assert parse_or_zero("-4") == 0
assert parse_or_zero("12") == 12
