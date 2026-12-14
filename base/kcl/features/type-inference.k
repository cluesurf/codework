numbers = [1, 2, 3]
doubled = [value * 2 for value in numbers]
total = sum(doubled)

assert doubled == [2, 4, 6]
assert total == 12
