open System

type Shape =
    | Circle of float
    | Rect of float * float

let area shape =
    match shape with
    | Circle radius -> Math.PI * radius * radius
    | Rect (width, height) -> width * height

printfn "%.1f" (area (Rect (3.0, 4.0)))
printfn "%.3f" (area (Circle 2.0))
