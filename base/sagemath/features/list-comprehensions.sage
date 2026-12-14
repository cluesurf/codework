def even_squares(numbers):
    return [number^2 for number in numbers if number % 2 == 0]


result = even_squares([1..10])
assert result == [4, 16, 36, 64, 100]
print(result)
