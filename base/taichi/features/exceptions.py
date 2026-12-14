import taichi as ti

ti.init(arch=ti.cpu)

def parse_positive(text: str) -> int:
    value = int(text)
    if value <= 0:
        raise ValueError(f"expected positive integer, got {value}")
    return value

def safe_parse(text: str) -> int:
    try:
        return parse_positive(text)
    except ValueError:
        return 0

print(safe_parse("-4"), safe_parse("12"))
