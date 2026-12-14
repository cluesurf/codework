FirstEven(Nums : []int) : int =
    for (Value : Nums):
        if (Mod[Value, 2] = 0):
            return Value
    -1

RunFirstEven() : tuple(int, int) =
    (FirstEven(array{1, 3, 8, 10}), FirstEven(array{1, 3, 5}))
