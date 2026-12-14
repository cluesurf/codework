def inner():
    yield 1
    yield 2


def all_items():
    yield 0
    yield from inner()
    yield 3


print(list(all_items()))
