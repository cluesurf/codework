def first_even(nums: list[int]) -> int:
    for number in nums:
        if number % 2 == 0:
            return number
    return -1


print(first_even([1, 3, 8, 10]))
print(first_even([1, 3, 5]))
