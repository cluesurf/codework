open System

type Shape =
    | Circle of radius: float
    | Rect of width: float * height: float

let area shape =
    match shape with
    | Circle radius -> Math.PI * radius * radius
    | Rect (width, height) -> width * height

printfn "%.5f" (area (Circle 2.0))
printfn "%.1f" (area (Rect (3.0, 4.0)))
