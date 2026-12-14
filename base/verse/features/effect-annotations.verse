# <decides><transacts> declares a failable effect; <computes> is pure.
DivideSafe(A : int, B : int)<decides><transacts> : int =
    Quotient[A, B]

AddExact(A : int, B : int)<computes> : int =
    A + B

RunEffectAnnotations() : tuple(int, int) =
    Quot := DivideSafe[10, 2] or 0
    Sum := AddExact(3, 4)
    (Quot, Sum)
