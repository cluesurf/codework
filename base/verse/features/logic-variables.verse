# Workaround: deduce an unknown suffix via failure-context relational search.
SolveAppendTarget(Prefix : []int, Whole : []int)<decides><transacts> : []int =
    Prefix.Length <= Whole.Length
    for (Index := 0..Prefix.Length - 1):
        Prefix[Index] = Whole[Index]
    for (Index := Prefix.Length..Whole.Length - 1, Elem := Whole[Index]):
        Elem

RunLogicVariableWorkaround() : []int =
    SolveAppendTarget[array{1, 2}, array{1, 2, 3, 4}] or array{}
