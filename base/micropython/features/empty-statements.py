def sum_non_zero(items):
    total = 0
    for item in items:
        if item == 0:
            # Explicit no-op statement for zero entries
            pass
        else:
            total += item
    return total


print(sum_non_zero([0, 4, 0, 6]))
print(sum_non_zero([0, 0]))
