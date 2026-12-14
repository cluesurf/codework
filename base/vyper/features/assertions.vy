# pragma version ^0.4.0

@external
@pure
def positive_ratio(numerator: int256, denominator: int256) -> int256:
    assert denominator > 0, "denominator must be positive"
    return numerator // denominator
