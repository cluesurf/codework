let sumSquares startValue endValue =
    let mutable total = 0
    for i = startValue to endValue do
        total <- total + i * i
    total

printfn "%d" (sumSquares 1 5)
printfn "%d" (sumSquares 1 3)
