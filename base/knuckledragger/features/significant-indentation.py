def classify_sign(n: int) -> str:
    if n > 0:
        return "positive"
    elif n == 0:
        return "zero"
    else:
        return "negative"


assert classify_sign(5) == "positive"
assert classify_sign(0) == "zero"
assert classify_sign(-2) == "negative"
