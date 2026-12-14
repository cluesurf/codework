# pragma version ^0.4.0

@external
@pure
def sum_of_squares() -> uint256:
    total: uint256 = 0
    for i: uint256 in range(1, 6):
        total += i * i
    return total
