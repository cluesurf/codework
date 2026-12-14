enum class TrafficLight {
    Red,
    Yellow,
    Green,
}

fun nextLight(light: TrafficLight): TrafficLight = when (light) {
    TrafficLight.Red -> TrafficLight.Green
    TrafficLight.Green -> TrafficLight.Yellow
    TrafficLight.Yellow -> TrafficLight.Red
}

fun main() {
    println(nextLight(TrafficLight.Red))
    println(nextLight(TrafficLight.Green))
    println(nextLight(TrafficLight.Yellow))
}
