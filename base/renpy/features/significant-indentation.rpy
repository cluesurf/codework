init python:
    def classify_sign(n):
        if n > 0:
            return "positive"
        elif n == 0:
            return "zero"
        else:
            return "negative"

label start:
    $ result = classify_sign(-5)
    "Sign is [result]."
    return
