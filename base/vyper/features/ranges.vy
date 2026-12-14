# pragma version ^0.4.0

@external
@pure
def sum_even_range() -> uint256:
    total: uint256 = 0
    for k: uint256 in range(1, 6):
        total += k * 2
    return total
