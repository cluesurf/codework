def bump_slot(counts, get_index):
    counts[get_index()] += 5

def run_demo():
    counts = [10, 20]
    calls = [0]

    def get_index():
        calls[0] += 1
        return 1

    bump_slot(counts, get_index)
    return (counts, calls[0])

print(run_demo())  # ([10, 25], 1)
