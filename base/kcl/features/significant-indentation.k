classifySign = lambda n: int -> str {
    _label = "zero"
    if n > 0:
        _label = "positive"
    elif n < 0:
        _label = "negative"
    _label
}

assert classifySign(5) == "positive"
assert classifySign(0) == "zero"
assert classifySign(-2) == "negative"
