open System.Numerics

let left = Vector4(1.0f, 2.0f, 3.0f, 4.0f)
let right = Vector4(5.0f, 6.0f, 7.0f, 8.0f)
let sum = left + right

printfn "[%.0f, %.0f, %.0f, %.0f]" sum.X sum.Y sum.Z sum.W
