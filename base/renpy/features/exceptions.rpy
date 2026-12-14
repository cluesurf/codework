init python:
    def parse_positive(text):
        value = int(text)
        if value <= 0:
            raise ValueError("expected positive integer")
        return value

    def parse_or_zero(text):
        try:
            return parse_positive(text)
        except ValueError:
            return 0

label start:
    $ a = parse_or_zero("-4")
    $ b = parse_or_zero("12")
    "Results: [a], [b]"
    return
