def find_divisor(nums, divisor):
    for value in nums:
        if value % divisor == 0:
            outcome = f"found:{value}"
            break
    else:
        outcome = "none"
    return outcome


print(find_divisor([3, 6, 7], 2))
print(find_divisor([3, 5, 7], 2))
print(find_divisor([], 2))
