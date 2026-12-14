def bump_slot(counts, get_index):
    counts[get_index()] += 5


call_counter = 0


def get_target_index():
    global call_counter
    call_counter += 1
    return 1


counts = [10, 20]
bump_slot(counts, get_target_index)
assert counts == [10, 25]
assert call_counter == 1
print(counts, call_counter)
