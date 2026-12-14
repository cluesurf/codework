# Compute twice an integer while demonstrating full-line and trailing comments.
def double_value(number):
    return 2 * number  # Multiply the input by 2


assert double_value(6) == 12
assert double_value(-3) == -6
print(double_value(6), double_value(-3))
