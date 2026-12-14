from typing import Callable


def make_adder(step: int) -> Callable[[int], int]:
    return lambda x: x + step


add_five = make_adder(5)
assert add_five(7) == 12
