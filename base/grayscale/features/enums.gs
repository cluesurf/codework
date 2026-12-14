enum TrafficLight {
  Red,
  Yellow,
  Green,
}

fn nextLight(light: TrafficLight) -> TrafficLight {
  match light {
    TrafficLight::Red => return TrafficLight::Green,
    TrafficLight::Green => return TrafficLight::Yellow,
    TrafficLight::Yellow => return TrafficLight::Red,
  }
}

fn main() -> i32 {
  let next: TrafficLight = nextLight(TrafficLight::Red);
  return 0;
}
