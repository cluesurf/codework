type TrafficLight : enum (Red, Yellow, Green)

function nextLight (light : TrafficLight) : TrafficLight
    case light of
        label TrafficLight.Red :
            result TrafficLight.Green
        label TrafficLight.Green :
            result TrafficLight.Yellow
        label TrafficLight.Yellow :
            result TrafficLight.Red
    end case
end nextLight

var current : TrafficLight := nextLight (TrafficLight.Red)
put current = TrafficLight.Green
