def odd_squares(numbers: list[int]) -> dict[int, int]:
    return {n: n * n for n in numbers if n % 2 == 1}


print(odd_squares([1, 2, 3, 4, 5]))
