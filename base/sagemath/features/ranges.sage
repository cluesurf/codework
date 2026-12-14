# SageMath provides srange (with include_endpoint) and ellipsis ranges [2, 4..10].
def sum_even_range(start, stop, step):
    return sum(srange(start, stop, step, include_endpoint=True))


progression = [2, 4..10]
total = sum_even_range(2, 10, 2)

assert progression == [2, 4, 6, 8, 10]
assert total == 30
print(progression, total)
