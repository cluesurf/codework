type TrafficLight =
    | Red = 0
    | Yellow = 1
    | Green = 2

let nextLight light =
    match light with
    | TrafficLight.Red -> TrafficLight.Green
    | TrafficLight.Green -> TrafficLight.Yellow
    | TrafficLight.Yellow -> TrafficLight.Red
    | other -> invalidArg (nameof light) $"Invalid traffic light: {other}"

printfn "%A" (nextLight TrafficLight.Red)
printfn "%A" (nextLight TrafficLight.Green)
printfn "%A" (nextLight TrafficLight.Yellow)
