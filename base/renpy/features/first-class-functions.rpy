init python:
    def add_one(x):
        return x + 1

    def square(x):
        return x * x

    ops = [add_one, square]
    value = 3
    for op in ops:
        value = op(value)

label start:
    "Result: [value]"
    return
