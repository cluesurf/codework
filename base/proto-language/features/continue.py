def sum_positive(items: list[int]) -> int:
    total = 0
    for item in items:
        if item < 0:
            continue
        total += item
    return total


assert sum_positive([3, -1, 4, -2, 5]) == 12
assert sum_positive([-5, -1]) == 0
print(sum_positive([3, -1, 4, -2, 5]), sum_positive([-5, -1]))
