init python:
    def apply_twice(fn, value):
        return fn(fn(value))

    result = apply_twice(lambda x: x + 3, 4)

label start:
    "Result: [result]"
    return
