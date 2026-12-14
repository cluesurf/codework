def even_squares(start, stop):
    return [n * n for n in range(start, stop + 1) if n % 2 == 0]


print(even_squares(1, 10))
