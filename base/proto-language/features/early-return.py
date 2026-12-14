def first_even(nums: list[int]) -> int:
    for value in nums:
        if value % 2 == 0:
            return value
    return -1


assert first_even([1, 3, 8, 10]) == 8
assert first_even([1, 3, 5]) == -1
print(first_even([1, 3, 8, 10]), first_even([1, 3, 5]))
