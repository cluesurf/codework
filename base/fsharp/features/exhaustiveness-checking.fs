type TrafficLight =
    | Red
    | Yellow
    | Green

let nextLight light =
    match light with
    | Red -> Green
    | Green -> Yellow
    | Yellow -> Red

printfn "%A" (nextLight Red)
printfn "%A" (nextLight Green)
printfn "%A" (nextLight Yellow)
