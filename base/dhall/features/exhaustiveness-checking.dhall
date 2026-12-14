-- merge requires a handler for every union alternative with no wildcard gap.
let TrafficLight = < Red | Yellow | Green >

let nextLight
    : TrafficLight -> TrafficLight
    = \(light : TrafficLight) ->
        merge
          { Red = TrafficLight.Green
          , Green = TrafficLight.Yellow
          , Yellow = TrafficLight.Red
          }
          light

-- Omitting any alternative (such as Yellow) is a static type error.
let _ = assert : nextLight TrafficLight.Red === TrafficLight.Green

let _ = assert : nextLight TrafficLight.Green === TrafficLight.Yellow

let _ = assert : nextLight TrafficLight.Yellow === TrafficLight.Red

in  nextLight
