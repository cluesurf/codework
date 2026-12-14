matrix_summary := struct:
    Size : int = 0
    Trace : float = 0.0
    Total : float = 0.0
    FirstCorner : float = 0.0
    MiddleCorner : float = 0.0
    LastCorner : float = 0.0

MultiplyMatrices(Size : int, Left : []float, Right : []float) : matrix_summary =
    Cells := Size * Size
    var Product : []float = for (Index := 0..Cells - 1): 0.0

    for (Row := 0..Size - 1):
        RowOffset := Row * Size
        for (Inner := 0..Size - 1):
            if (LeftValue := Left[RowOffset + Inner]):
                InnerOffset := Inner * Size
                for (Column := 0..Size - 1):
                    Index := RowOffset + Column
                    if (Current := Product[Index], RightValue := Right[InnerOffset + Column]):
                        if (set Product[Index] = Current + LeftValue * RightValue) {}

    var Trace : float = 0.0
    var Total : float = 0.0
    for (Index := 0..Size - 1):
        if (Diagonal := Product[Index * Size + Index]):
            set Trace += Diagonal
    for (Value : Product):
        set Total += Value

    Middle := if (Half := Floor(Size * 1.0 / 2.0)) then Half else 0
    FirstCorner := Product[0] or 0.0
    MiddleCorner := Product[Middle * Size + Middle] or 0.0
    LastCorner := Product[Cells - 1] or 0.0
    matrix_summary{
        Size := Size
        Trace := Trace
        Total := Total
        FirstCorner := FirstCorner
        MiddleCorner := MiddleCorner
        LastCorner := LastCorner
    }
