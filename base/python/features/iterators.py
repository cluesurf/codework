def odd_square_sum(numbers: list[int]) -> int:
    odds = filter(lambda n: n % 2 == 1, numbers)
    squares = map(lambda n: n * n, odds)
    return sum(squares)


print(odd_square_sum([1, 2, 3, 4, 5]))
