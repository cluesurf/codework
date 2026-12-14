module [double]

## Double an integer value.
##
## - `n`: input integer to scale by two.
## - Returns: `2 * n`.
double : I64 -> I64
double = |n|
    n * 2

expect double(6) == 12
