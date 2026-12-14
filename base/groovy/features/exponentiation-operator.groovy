// In Groovy 3+, ** is right-associative (2 ** (3 ** 2) == 512)
// and binds tighter than unary minus (-2 ** 2 == -(2 ** 2) == -4).
def chained = 2 ** 3 ** 2
def negated = -2 ** 2
def power = 3 ** 4

assert power == 81
assert negated == -4
assert 2 ** (3 ** 2) == 512
println([chained, negated, power])
