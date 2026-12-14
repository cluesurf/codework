module [square_sum]

# Thin arrow `->` enforces purity statically; effectful calls require `=>`
# and are rejected at compile time inside pure functions.
square_sum : I64, I64 -> I64
square_sum = |a, b|
    a * a + b * b

expect square_sum(3, 4) == 25
