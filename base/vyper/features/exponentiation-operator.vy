# pragma version ^0.4.0

@external
@pure
def power_precedence() -> (uint256, int256):
    right_assoc: uint256 = 2 ** 3 ** 2
    negated_pow: int256 = -(2 ** 2)
    return right_assoc, negated_pow
