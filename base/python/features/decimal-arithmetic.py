from decimal import Decimal

sum_matches = Decimal("0.1") + Decimal("0.2") == Decimal("0.3")
subtotal = Decimal("19.99") * Decimal("3")

assert sum_matches is True
assert subtotal == Decimal("59.97")
print(sum_matches, subtotal)
