type Point2D = float * float

let manhattan ((x, y): Point2D) =
    abs x + abs y

printfn "%.1f" (manhattan (3.0, 4.0))
