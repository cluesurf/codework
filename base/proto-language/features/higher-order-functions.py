from collections.abc import Callable


def apply_twice(fn: Callable[[int], int], value: int) -> int:
    return fn(fn(value))


first_result = apply_twice(lambda x: x + 3, 4)
second_result = apply_twice(lambda x: x * 2, 3)
assert first_result == 10
assert second_result == 12
print(first_result, second_result)
