from collections.abc import Iterator


def inner() -> Iterator[int]:
    yield 1
    yield 2


def all_items() -> Iterator[int]:
    yield 0
    yield from inner()
    yield 3


print(list(all_items()))
