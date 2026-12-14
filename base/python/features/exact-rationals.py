from fractions import Fraction

total = Fraction(1, 3) + Fraction(1, 6)
product = Fraction(2, 3) * Fraction(9, 4)

assert total == Fraction(1, 2)
assert product == Fraction(3, 2)
print(total, product)
