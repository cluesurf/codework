# Exponentiation ^ binds tighter than unary minus; nested powers require explicit grouping.
nested_power := 2^(3^2):
fourth_power := 3^4:
negated_power := -2^2:

print(nested_power);  # 512
print(fourth_power);  # 81
print(negated_power); # -4 (unary minus applies after 2^2)
