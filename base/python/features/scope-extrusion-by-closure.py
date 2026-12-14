from collections.abc import Callable


def make_adder(offset: int) -> Callable[[int], int]:
    def add(value: int) -> int:
        return value + offset

    return add


add_seven = make_adder(7)
add_ten = make_adder(10)

print(add_seven(5))
print(add_ten(5))
