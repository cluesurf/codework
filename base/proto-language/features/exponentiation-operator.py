right_associative = 2 ** 3 ** 2
power_value = 3 ** 4
unary_precedence = -2 ** 2

assert right_associative == 512
assert power_value == 81
assert unary_precedence == -4
print(right_associative, power_value, unary_precedence)
