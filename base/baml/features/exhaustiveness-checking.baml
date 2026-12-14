enum TrafficLight {
  Red
  Yellow
  Green
}

// Omitting any TrafficLight variant causes a compile-time exhaustiveness error.
function nextLight(light: TrafficLight) -> TrafficLight {
  match (light) {
    TrafficLight.Red => TrafficLight.Green,
    TrafficLight.Green => TrafficLight.Yellow,
    TrafficLight.Yellow => TrafficLight.Red,
  }
}

function main() -> void {
  log.info(nextLight(TrafficLight.Red));
}
