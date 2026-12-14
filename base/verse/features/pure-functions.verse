# <computes> statically forbids I/O and mutable global side effects.
SquareSum(A : int, B : int)<computes> : int =
    A * A + B * B

RunPureFunction() : int =
    SquareSum(3, 4)
