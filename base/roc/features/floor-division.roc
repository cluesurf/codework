module [floor_div, trunc_div]

# `//` performs floor division toward negative infinity; `Num.div_trunc` truncates toward zero.
floor_div : I64, I64 -> I64
floor_div = |numerator, denominator|
    numerator // denominator

trunc_div : I64, I64 -> I64
trunc_div = |numerator, denominator|
    Num.div_trunc(numerator, denominator)

expect floor_div(7, 2) == 3
expect floor_div(-7, 2) == -4
expect floor_div(-7, -2) == 3
expect trunc_div(-7, 2) == -3
