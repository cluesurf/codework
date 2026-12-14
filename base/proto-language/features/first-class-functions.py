from collections.abc import Callable


def add_one(value: int) -> int:
    return value + 1


def square(value: int) -> int:
    return value * value


def apply_all(operations: list[Callable[[int], int]], value: int) -> int:
    current = value
    for operation in operations:
        current = operation(current)
    return current


result = apply_all([add_one, square], 3)
assert result == 16
print(result)
