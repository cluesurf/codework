// Exit immediately upon matching the first even element
def first_even(nums: [int]) -> int:
    for(nums) n:
        if n % 2 == 0:
            return n
    return -1

assert first_even([3, 5, 8, 10]) == 8
assert first_even([1, 3, 5]) == -1
print(first_even([3, 5, 8, 10]))
