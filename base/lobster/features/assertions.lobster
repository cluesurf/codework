// Built-in assert guards preconditions before division
def positive_ratio(numerator: float, denominator: float) -> float:
    assert denominator > 0.0
    return numerator / denominator

print(positive_ratio(9.0, 2.0))
