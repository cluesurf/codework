# cython: language_level=3

cpdef double positive_ratio(double numerator, double denominator):
    assert denominator > 0, "denominator must be positive"
    return numerator / denominator


print(positive_ratio(10.0, 2.0))
try:
    positive_ratio(10.0, 0.0)
except AssertionError as error:
    print(f"assertion failed: {error}")
