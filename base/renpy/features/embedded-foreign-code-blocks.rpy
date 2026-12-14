init python:
    def add_fast(a, b):
        return a + b

label start:
    python:
        total = add_fast(19, 23)
    "Sum is [total]."
    return
