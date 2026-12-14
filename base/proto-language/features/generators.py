from collections.abc import Iterator
from itertools import islice


def fibonacci() -> Iterator[int]:
    current, next_value = 0, 1
    while True:
        yield current
        current, next_value = next_value, current + next_value


first_six = list(islice(fibonacci(), 6))
assert first_six == [0, 1, 1, 2, 3, 5]
print(first_six)
