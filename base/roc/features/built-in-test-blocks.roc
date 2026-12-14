# Discover and run inline `expect` tests with zero external packages: roc test
module [add]

add : I64, I64 -> I64
add = |a, b|
    a + b

expect add(2, 3) == 5
expect add(-4, 4) == 0
