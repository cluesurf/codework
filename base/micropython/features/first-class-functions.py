def add_one(value):
    return value + 1


def square(value):
    return value * value


def apply_all(operations, value):
    result = value
    for operation in operations:
        result = operation(result)
    return result


print(apply_all([add_one, square], 3))
