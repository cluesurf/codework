SumEvenRange(Start : int, Stop : int, Step : int) : int =
    var Total : int = 0
    for (Value := Start..Stop, Mod[Value - Start, Step] = 0):
        set Total += Value
    Total

RunRanges() : int =
    SumEvenRange(2, 10, 2)
