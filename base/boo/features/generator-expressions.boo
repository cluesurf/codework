def sumLargeSquares(numbers as (int)) as int:
    squares = (n * n for n in numbers if n > 2)
    total = 0
    for value in squares:
        total += value
    return total

print(sumLargeSquares((1, 2, 3, 4, 5)))  # 50
