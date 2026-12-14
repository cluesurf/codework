def sum_three(first, second, third):
    return first + second + third

NUMBERS = [4, 5, 6]
print(sum_three(*NUMBERS))         # 15
print(sum_three(*[10, -3, 2]))     # 9
