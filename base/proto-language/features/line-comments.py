# Multiply an integer by two to demonstrate full-line and trailing comments.
def double_value(n: int) -> int:
    return 2 * n  # double the input value


assert double_value(6) == 12
assert double_value(-3) == -6
print(double_value(6), double_value(-3))
