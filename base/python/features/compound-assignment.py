from collections.abc import Callable


def bump_slot(counts: list[int], get_index: Callable[[], int]) -> None:
    counts[get_index()] += 5


call_counter = 0


def pick_slot() -> int:
    global call_counter
    call_counter += 1
    return 1


counts = [10, 20]
bump_slot(counts, pick_slot)
print(counts, call_counter)
