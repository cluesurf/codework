def sum_three(first: int, second: int, third: int) -> int:
    return first + second + third


numbers = [4, 5, 6]
assert sum_three(*numbers) == 15
assert sum_three(*[10, -3, 2]) == 9
print(sum_three(*numbers), sum_three(*[10, -3, 2]))
