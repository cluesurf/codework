let circleArea (radius: float) =
    let π = 3.14159
    let δ = radius * radius
    π * δ

printfn "%.5f" (circleArea 2.0)
printfn "%.5f" (circleArea 1.0)
