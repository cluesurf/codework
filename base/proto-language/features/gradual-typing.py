from typing import Any


def load_raw(flag: bool) -> Any:
    return 21 if flag else "bad"


def double_count(n: int) -> int:
    if isinstance(n, bool) or not isinstance(n, int):
        raise TypeError(f"expected int, got {type(n).__name__}")
    return n * 2


assert double_count(load_raw(True)) == 42
print(double_count(load_raw(True)))
try:
    double_count(load_raw(False))
except TypeError as error:
    print(error)
