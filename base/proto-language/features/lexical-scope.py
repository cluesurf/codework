base = 10


def add_base(x: int) -> int:
    return x + base


def invoke_with_shadow() -> int:
    base = 100
    return add_base(5)


result = invoke_with_shadow()
assert result == 15
print(result)
