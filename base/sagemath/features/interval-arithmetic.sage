# RIF (RealIntervalField) uses MPFI directed outward rounding on every operation.
a = RIF(1.0, 2.0)
b = RIF(3.0, 4.0)

sum_bounds = a + b
product_bounds = a * b
combined = product_bounds - a

assert sum_bounds.lower() == 4.0 and sum_bounds.upper() == 6.0
assert product_bounds.lower() == 3.0 and product_bounds.upper() == 8.0
assert 5.0 in sum_bounds
assert 3.75 in combined
print(sum_bounds.endpoints(), product_bounds.endpoints(), combined.endpoints())
