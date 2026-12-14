def evenSquares(limit as int) as List:
    return [n * n for n in range(1, limit + 1) if n % 2 == 0]

values = evenSquares(10)
print(join(values, ", "))  # 4, 16, 36, 64, 100
