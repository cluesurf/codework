LineTotal(UnitPrice : int, Quantity : int) : int =
    UnitPrice * Quantity

RunStaticTyping() : int =
    # Passing a string here would be rejected at compile time.
    LineTotal(15, 3)
