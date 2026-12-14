def even_squares(start: int, stop: int) -> list[int]:
    return [number * number for number in range(start, stop + 1) if number % 2 == 0]


result = even_squares(1, 10)
assert result == [4, 16, 36, 64, 100]
print(result)
