# pragma version ^0.4.0

@external
@pure
def first_even(nums: DynArray[int256, 16]) -> int256:
    for n: int256 in nums:
        if n % 2 == 0:
            return n
    return -1
