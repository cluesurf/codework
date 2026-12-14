using { /UnrealEngine.com/Temporary/Diagnostics }

RunMatrixMultiplication() : void =
    Summary := MultiplyMatrices(2, array{1.0, 2.0, 3.0, 4.0}, array{5.0, 6.0, 7.0, 8.0})
    Print("size {Summary.Size}")
    Print("trace {Summary.Trace}")
    Print("sum {Summary.Total}")
    Print("corners {Summary.FirstCorner} {Summary.MiddleCorner} {Summary.LastCorner}")
