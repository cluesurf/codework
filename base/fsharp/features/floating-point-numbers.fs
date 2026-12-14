open System

let circleArea radius =
    3.141592653589793 * radius * radius

printfn "%.15f" (circleArea 2.5)
printfn "%f" (1.0 / 0.0)
printfn "%b" (Double.IsNaN(0.0 / 0.0))
