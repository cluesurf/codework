SumDoubled() : int =
    Numbers := array{1, 2, 3}
    Doubled := for (Value : Numbers):
        Value * 2
    var Total := 0
    for (Item : Doubled):
        set Total += Item
    Total
