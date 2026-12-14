def even_squares(limit):
    return [n * n for n in range(1, limit + 1) if n % 2 == 0]

print(even_squares(10))  # [4, 16, 36, 64, 100]
