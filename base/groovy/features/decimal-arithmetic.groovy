// Decimal literals in Groovy default to exact java.math.BigDecimal values.
def sum = 0.1 + 0.2
def total = 19.99 * 3

assert sum instanceof BigDecimal
assert sum == 0.3
assert total == 59.97
println([sum, total])
