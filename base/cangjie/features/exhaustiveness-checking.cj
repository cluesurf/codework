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

func label(light: TrafficLight): String {
    match (light) {
        case Red => "Red"
        case Yellow => "Yellow"
        case Green => "Green"
    }
}

main() {
    println(label(nextLight(Red)))
    println(label(nextLight(Green)))
    println(label(nextLight(Yellow)))
}
