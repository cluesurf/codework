def sum_even_range(start, stop, step):
    total = 0
    for value in range(start, stop + 1, step):
        total += value
    return total

print(sum_even_range(2, 10, 2))  # 30
