enum TrafficLight {
  Red,
  Yellow,
  Green,
}

contract Intersection {
  fn nextLight(light: TrafficLight) -> TrafficLight {
    match light {
      TrafficLight::Red => return TrafficLight::Green,
      TrafficLight::Green => return TrafficLight::Yellow,
      TrafficLight::Yellow => return TrafficLight::Red,
    }
  }

  entry verify_cycle() {
    guard nextLight(TrafficLight::Red) == TrafficLight::Green;
    guard nextLight(TrafficLight::Green) == TrafficLight::Yellow;
    guard nextLight(TrafficLight::Yellow) == TrafficLight::Red;
  }
}
