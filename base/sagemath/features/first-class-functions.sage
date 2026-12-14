def add_one(value):
    return value + 1


def square(value):
    return value * value


def apply_all(operations, initial):
    current = initial
    for operation in operations:
        current = operation(current)
    return current


result = apply_all([add_one, square], 3)
assert result == 16
print(result)
