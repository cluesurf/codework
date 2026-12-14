[<Measure>] type Meter
[<Measure>] type Second

let distance = 100.0<Meter>
let duration = 10.0<Second>
let speed: float<Meter/Second> = distance / duration

printfn "%.1f m/s" (float speed)
// let invalid = 5.0<Meter> + 2.0<Second> // compile error: unit mismatch Meter vs Second
