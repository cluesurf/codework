def first_even(nums):
    for num in nums:
        if num % 2 == 0:
            return num
    return -1

print(first_even([1, 3, 8, 10]))  # 8
print(first_even([1, 3, 5]))      # -1
