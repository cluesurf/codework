def sum_large_squares(values):
    return sum(n * n for n in values if n > 2)


print(sum_large_squares([1, 2, 3, 4, 5]))
