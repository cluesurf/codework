from collections.abc import Callable


def add_one(n: int) -> int:
    return n + 1


def square(n: int) -> int:
    return n * n


def apply_all(steps: list[Callable[[int], int]], value: int) -> int:
    current = value
    for step in steps:
        current = step(current)
    return current


print(apply_all([add_one, square], 3))
