def first_even(nums: list[int]) -> int:
    for value in nums:
        if value % 2 == 0:
            return value
    return -1
