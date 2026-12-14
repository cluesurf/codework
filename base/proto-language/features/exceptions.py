def parse_positive(text: str) -> int:
    value = int(text)
    if value <= 0:
        raise ValueError(f"expected positive integer, got {value}")
    return value


def safe_positive(text: str) -> int:
    try:
        return parse_positive(text)
    except ValueError:
        return 0


assert safe_positive("12") == 12
assert safe_positive("-4") == 0
print(safe_positive("12"), safe_positive("-4"))
