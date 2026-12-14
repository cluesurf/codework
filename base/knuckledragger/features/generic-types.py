from typing import TypeVar

T = TypeVar("T")


def first_or_default(items: list[T], fallback: T) -> T:
    if not items:
        return fallback
    return items[0]


assert first_or_default([10, 20], 0) == 10
assert first_or_default([], "none") == "none"
