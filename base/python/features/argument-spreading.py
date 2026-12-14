def sum_three(first: int, second: int, third: int) -> int:
    return first + second + third


numbers = [4, 5, 6]
print(sum_three(*numbers))
print(sum_three(*[10, -3, 2]))
