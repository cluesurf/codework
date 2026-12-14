open System

type Shape =
    | Circle of radius: float
    | Rectangle of width: float * height: float

let area shape =
    match shape with
    | Circle radius -> Math.PI * radius * radius
    | Rectangle (width, height) -> width * height

printfn "%.5f" (area (Circle 2.0))
printfn "%.1f" (area (Rectangle (3.0, 4.0)))
