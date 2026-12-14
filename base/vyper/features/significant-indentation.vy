# pragma version ^0.4.0

@external
@pure
def classify_sign(n: int256) -> String[8]:
    if n > 0:
        return "positive"
    elif n == 0:
        return "zero"
    else:
        return "negative"
