import Boo.Lang.Runtime

def positiveRatio(numerator as int, denominator as int) as int:
    assert denominator > 0, "denominator must be positive"
    return numerator / denominator

print(positiveRatio(10, 2))  # 5

try:
    positiveRatio(10, 0)
except failure as AssertionFailedException:
    print("assertion failed: $(failure.Message)")
