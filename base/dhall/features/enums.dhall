-- Empty-payload union alternatives define closed enumerations.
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

let _ = assert : nextLight TrafficLight.Red === TrafficLight.Green

let _ = assert : nextLight TrafficLight.Green === TrafficLight.Yellow

let _ = assert : nextLight TrafficLight.Yellow === TrafficLight.Red

in  { TrafficLight, nextLight }
