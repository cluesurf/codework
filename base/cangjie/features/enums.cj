enum TrafficLight {
    | Red
    | Yellow
    | Green
}

func nextLight(light: TrafficLight): TrafficLight {
    match (light) {
        case Red => Green
        case Green => Yellow
        case Yellow => Red
    }
}

func lightName(light: TrafficLight): String {
    match (light) {
        case Red => "Red"
        case Yellow => "Yellow"
        case Green => "Green"
    }
}

main() {
    println(lightName(nextLight(Red)))
    println(lightName(nextLight(Green)))
    println(lightName(nextLight(Yellow)))
}
