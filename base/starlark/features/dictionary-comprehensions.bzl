def odd_squares(nums):
    return {n: n * n for n in nums if n % 2 == 1}

print(odd_squares([1, 2, 3, 4, 5]))  # {1: 1, 3: 9, 5: 25}
