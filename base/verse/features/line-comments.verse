# Doubles the input integer using a single multiplication.
DoubleValue(N : int) : int =
    2 * N # multiply input by 2

RunDoubleValue() : tuple(int, int) =
    (DoubleValue(6), DoubleValue(-3))
