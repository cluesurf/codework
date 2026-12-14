def parse_positive(text):
    value = int(text)
    if value <= 0:
        raise ValueError("value must be positive")
    return value


def safe_positive(text):
    try:
        return parse_positive(text)
    except ValueError:
        return 0


print(safe_positive("12"))
print(safe_positive("-4"))
