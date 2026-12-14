def positive_ratio(numerator: float, denominator: float) -> float:
    assert denominator > 0, "denominator must be positive"
    return numerator / denominator


assert positive_ratio(10.0, 2.0) == 5.0
