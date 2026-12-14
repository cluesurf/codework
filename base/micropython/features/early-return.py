def first_even(nums):
    for value in nums:
        if value % 2 == 0:
            return value
    return -1


print(first_even([1, 3, 8, 10]))
print(first_even([1, 3, 5]))
