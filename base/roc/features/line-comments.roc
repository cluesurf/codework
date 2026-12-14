module [double_value]

# Multiply the input integer by two.
double_value : I64 -> I64
double_value = |n|
    2 * n # scale n by 2

expect double_value(6) == 12
expect double_value(-3) == -6
