SumPair(A : int, B : int) : int =
    Left := A + 1
    Right := B + 1
    Left + Right

RunSumPair() : tuple(int, int) =
    # Semicolons are optional at line boundaries and allowed inline.
    First := SumPair(3, 4); Second := SumPair(0, 0)
    (First, Second)
