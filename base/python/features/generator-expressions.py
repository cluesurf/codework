def sum_large_squares(numbers: list[int]) -> int:
    return sum(n * n for n in numbers if n > 2)


print(sum_large_squares([1, 2, 3, 4, 5]))
