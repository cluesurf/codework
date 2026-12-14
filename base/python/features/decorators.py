from collections.abc import Callable
from functools import wraps

history: list[int] = []


def trace_calls(fn: Callable[[int], int]) -> Callable[[int], int]:
    @wraps(fn)
    def wrapper(value: int) -> int:
        history.append(value)
        return fn(value)

    return wrapper


@trace_calls
def triple(x: int) -> int:
    return x * 3


print(triple(4), triple(7), history)
