def add_one(x):
    return x + 1

def square(x):
    return x * x

def apply_all(operations, value):
    current = value
    for operation in operations:
        current = operation(current)
    return current

print(apply_all([add_one, square], 3))  # 16
