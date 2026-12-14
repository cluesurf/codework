# pragma version ^0.4.0

@external
@pure
def read_at(index: uint256) -> uint256:
    nums: uint256[3] = [10, 20, 30]
    return nums[index]
