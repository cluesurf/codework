BlockScopeDemo() : tuple(int, int) =
    Total : int = 10
    InnerTotal : int = block:
        Total : int = 25
        Total
    (InnerTotal, Total)
