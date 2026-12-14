def sum_non_zero(items: list[int]) -> int:
    total = 0
    for item in items:
        if item == 0:
            pass
        else:
            total += item
    return total


print(sum_non_zero([0, 4, 0, 6]))
print(sum_non_zero([0, 0]))
