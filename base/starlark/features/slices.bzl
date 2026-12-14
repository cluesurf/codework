def sum_middle(items):
    middle = items[1:4]
    total = 0
    for value in middle:
        total += value
    return total

print(sum_middle([10, 20, 30, 40, 50]))  # 90
