def add_one(x: int) -> int:
    return x + 1


def square(x: int) -> int:
    return x * x


operations = [add_one, square]
value = 3
for fn in operations:
    value = fn(value)

assert value == 16
