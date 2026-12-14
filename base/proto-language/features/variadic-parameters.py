def sum_all(*values: int) -> int:
    total = 0
    for value in values:
        total += value
    return total


assert sum_all(1, 2, 3, 4) == 10
assert sum_all() == 0
print(sum_all(1, 2, 3, 4), sum_all())
