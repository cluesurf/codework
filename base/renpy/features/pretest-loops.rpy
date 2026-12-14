init python:
    def halvings(n):
        steps = 0
        while n > 1:
            n //= 2
            steps += 1
        return steps

label start:
    $ zero_steps = halvings(1)
    $ four_steps = halvings(16)
    "Steps: [zero_steps], [four_steps]"
    return
