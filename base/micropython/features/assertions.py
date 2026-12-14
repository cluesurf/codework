def positive_ratio(numerator, denominator):
    assert denominator > 0, "denominator must be positive"
    return numerator / denominator


print(positive_ratio(10, 2))
try:
    positive_ratio(10, 0)
except AssertionError as error:
    print("assertion failure:", error)
