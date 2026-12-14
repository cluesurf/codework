# pragma version ^0.4.0

from stats import min_value, max_value

@external
@pure
def bounds(a: uint256, b: uint256) -> (uint256, uint256):
    low: uint256 = min_value(a, b)
    high: uint256 = max_value(a, b)
    return low, high
