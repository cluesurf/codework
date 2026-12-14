init python:
    # Double the input value by multiplying by two.
    def double_value(n):
        return n * 2  # multiply input by 2

label start:
    $ doubled = double_value(21)
    "Result: [doubled]"
    return
