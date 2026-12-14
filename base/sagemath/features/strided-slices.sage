def every_second(numbers):
    return numbers[1:7:2]


sliced = every_second([0, 1, 2, 3, 4, 5, 6, 7])
assert sliced == [1, 3, 5]
print(sliced)
