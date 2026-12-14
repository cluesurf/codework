positiveRatio = lambda numerator: int, denominator: int -> int {
    assert denominator > 0, "denominator must be positive"
    numerator // denominator
}

assert positiveRatio(10, 2) == 5
# positiveRatio(10, 0)  # fails assertion: denominator must be positive
