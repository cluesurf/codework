def bump_slot(counts, get_index):
    counts[get_index()] += 5


call_counter = 0


def next_index():
    global call_counter
    call_counter += 1
    return 1


counts = [10, 20]
bump_slot(counts, next_index)
print(counts, call_counter)
