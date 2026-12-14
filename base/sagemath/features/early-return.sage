def first_even(numbers):
    for number in numbers:
        if number % 2 == 0:
            return number
    return -1


assert first_even([1, 3, 8, 10]) == 8
assert first_even([1, 3, 5]) == -1
print(first_even([1, 3, 8, 10]), first_even([1, 3, 5]))
