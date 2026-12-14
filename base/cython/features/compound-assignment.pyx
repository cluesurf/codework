# cython: language_level=3

call_counter = 0


def pick_slot():
    global call_counter
    call_counter += 1
    return 1


def bump_slot(list counts, object get_index):
    counts[get_index()] += 5


counts = [10, 20]
bump_slot(counts, pick_slot)
print(counts, call_counter)
