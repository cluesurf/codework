enum TrafficLight with ToString {
    case Red
    case Yellow
    case Green
}

// Exhaustive match with no wildcard: omitting any case is a compile-time error.
def nextLight(light: TrafficLight): TrafficLight =
    match light {
        case TrafficLight.Red    => TrafficLight.Green
        case TrafficLight.Green  => TrafficLight.Yellow
        case TrafficLight.Yellow => TrafficLight.Red
    }

def main(): Unit \ IO =
    println(nextLight(TrafficLight.Red));
    println(nextLight(TrafficLight.Green));
    println(nextLight(TrafficLight.Yellow))
