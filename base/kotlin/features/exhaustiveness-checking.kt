enum class TrafficLight {
    Red,
    Yellow,
    Green,
}

// No `else` fallback needed: omitting any variant is a compile-time error.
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
