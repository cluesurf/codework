enum TrafficLight {
  Red
  Yellow
  Green
}

function nextLight(light: TrafficLight) -> TrafficLight {
  match (light) {
    TrafficLight.Red => TrafficLight.Green,
    TrafficLight.Green => TrafficLight.Yellow,
    TrafficLight.Yellow => TrafficLight.Red,
  }
}

function main() -> void {
  log.info(nextLight(TrafficLight.Red));
  log.info(nextLight(TrafficLight.Green));
  log.info(nextLight(TrafficLight.Yellow));
}
