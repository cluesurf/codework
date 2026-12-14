# pragma version ^0.4.0

@external
@pure
def sum_doubled() -> uint256:
    nums: uint256[3] = [1, 2, 3]
    total: uint256 = 0
    for n: uint256 in nums:
        doubled: uint256 = n * 2
        total += doubled
    return total
