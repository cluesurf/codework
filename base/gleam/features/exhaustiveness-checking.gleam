pub type TrafficLight {
  Red
  Yellow
  Green
}

// The compiler proves all three variants are covered and rejects missing cases.
pub fn next_light(light: TrafficLight) -> TrafficLight {
  case light {
    Red -> Green
    Green -> Yellow
    Yellow -> Red
  }
}
