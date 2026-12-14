enum class TrafficLight {
  red,
  yellow,
  green
}

class Enums {
  static TrafficLight nextLight(TrafficLight light) {
    switch (light) {
      case TrafficLight.red: return TrafficLight.green
      case TrafficLight.green: return TrafficLight.yellow
      case TrafficLight.yellow: return TrafficLight.red
      default: throw ArgErr("unexpected light: $light")
    }
  }

  static Void main() {
    echo(nextLight(TrafficLight.red))
    echo(nextLight(TrafficLight.green))
    echo(nextLight(TrafficLight.yellow))
  }
}
