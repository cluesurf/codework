# Verse tests entry guards before loop body execution via loop + break.
Halvings(N : int) : int =
    var Current : int = N
    var Steps : int = 0
    loop:
        if (Current <= 1):
            break
        if (Next := Quotient[Current, 2]):
            set Current = Next
        set Steps += 1
    Steps

RunPretestLoops() : tuple(int, int) =
    (Halvings(16), Halvings(1))
