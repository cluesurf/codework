def find_divisor(nums: list[int], divisor: int) -> str:
    result = ""
    for number in nums:
        if number % divisor == 0:
            result = f"found:{number}"
            break
    else:
        return "none"
    return result


print(find_divisor([3, 6, 7], 2))
print(find_divisor([3, 5, 7], 2))
print(find_divisor([], 2))
