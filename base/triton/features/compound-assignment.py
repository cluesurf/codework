call_counter = 0

def get_index() -> int:
    global call_counter
    call_counter += 1
    return 1

def bump_slot(counts, index_fn):
    counts[index_fn()] += 5
    return counts, call_counter
