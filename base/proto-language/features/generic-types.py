from collections.abc import Sequence


def first_or_default[T](items: Sequence[T], fallback: T) -> T:
    return items[0] if items else fallback


first_number = first_or_default([10, 20], 0)
first_label = first_or_default([], "none")
assert first_number == 10
assert first_label == "none"
print(first_number, first_label)
