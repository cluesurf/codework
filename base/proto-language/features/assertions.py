def positive_ratio(numerator: float, denominator: float) -> float:
    assert denominator > 0, "denominator must be positive"
    return numerator / denominator


assert positive_ratio(10, 2) == 5.0
print(positive_ratio(10, 2))
try:
    positive_ratio(10, 0)
except AssertionError as error:
    print(f"assertion failed: {error}")
