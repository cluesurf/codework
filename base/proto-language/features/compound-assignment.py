call_counter = 0


def get_index() -> int:
    global call_counter
    call_counter += 1
    return 1


def bump_slot(counts: list[int], index_provider) -> None:
    counts[index_provider()] += 5


counts = [10, 20]
bump_slot(counts, get_index)
assert counts == [10, 25]
assert call_counter == 1
print(counts, call_counter)
