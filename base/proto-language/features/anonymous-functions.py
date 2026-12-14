from collections.abc import Callable


def make_adder(step: int) -> Callable[[int], int]:
    return lambda value: value + step


add_five = make_adder(5)
assert add_five(7) == 12
assert make_adder(10)(3) == 13
print(add_five(7), make_adder(10)(3))
