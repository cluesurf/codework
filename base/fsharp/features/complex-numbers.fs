open System.Numerics

let first = Complex(3.0, 4.0)
let second = Complex(1.0, -2.0)

let sum = first + second
let product = first * second
let magnitude = Complex.Abs(first)

printfn "sum=(%.0f, %.0f)" sum.Real sum.Imaginary
printfn "product=(%.0f, %.0f)" product.Real product.Imaginary
printfn "magnitude=%.1f" magnitude
