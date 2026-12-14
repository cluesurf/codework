# SageMath provides the exact imaginary unit `I` alongside floating-point `CC`.
first = 3 + 4*I
second = 1 - 2*I

total = first + second
product = first * second
magnitude = abs(CC(first))

assert total == 4 + 2*I
assert product == 11 - 2*I
assert magnitude == 5.0
print(total, product, magnitude)
