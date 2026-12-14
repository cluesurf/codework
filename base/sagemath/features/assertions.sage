def positive_ratio(numerator, denominator):
    assert denominator > 0, "denominator must be positive"
    return numerator / denominator


assert positive_ratio(10, 2) == 5
try:
    positive_ratio(10, 0)
    raised = False
except AssertionError:
    raised = True

assert raised is True
print(positive_ratio(10, 2), raised)
