def odd_squares(numbers):
    return {number: number^2 for number in numbers if number % 2 == 1}


squares = odd_squares([1, 2, 3, 4, 5])
assert squares == {1: 1, 3: 9, 5: 25}
print(squares)
