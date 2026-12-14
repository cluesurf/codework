function positiveRatio(int numerator, int denominator) -> (int r)
requires denominator > 0:
    assert denominator > 0
    return numerator / denominator

public export method test():
    assume positiveRatio(20, 4) == 5
