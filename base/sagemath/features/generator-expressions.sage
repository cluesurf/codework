def sum_large_squares(numbers):
    return sum(number^2 for number in numbers if number > 2)


total = sum_large_squares([1, 2, 3, 4, 5])
assert total == 50
print(total)
