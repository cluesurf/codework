let hypotenuse (width: float) (height: float) =
    let square value = value * value
    sqrt (square width + square height)

printfn "%.1f" (hypotenuse 3.0 4.0)
printfn "%.1f" (hypotenuse 5.0 12.0)
