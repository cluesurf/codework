init python:
    def make_adder(step):
        return lambda x: x + step

    add_five = make_adder(5)
    answer = add_five(7)

label start:
    "Answer: [answer]"
    return
