# false is Verse's uninhabited bottom type and a subtype of every type.
Fail(Message : string)<decides><transacts> : false =
    false?

RequirePositive(N : int)<decides><transacts> : int =
    if (N > 0):
        N
    else:
        Fail["expected positive integer"]

RunBottomType() : tuple(int, logic) =
    Positive := RequirePositive[8] or -1
    Rejected := if (RequirePositive[-1]) then false else true
    (Positive, Rejected)
