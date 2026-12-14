def sum_positive(items: list[int]) -> int:
    total = 0
    for item in items:
        if item < 0:
            continue
        total += item
    return total


print(sum_positive([3, -1, 4, -2, 5]))
print(sum_positive([-5, -1]))
