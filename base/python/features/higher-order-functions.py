from collections.abc import Callable


def apply_twice(fn: Callable[[int], int], value: int) -> int:
    return fn(fn(value))


result = apply_twice(lambda x: x + 3, 4)
print(result)
