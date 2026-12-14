pub union TrafficLight {
  Red
  Yellow
  Green
}

pub struct Signal {
  pub fn next_light(light :: TrafficLight) -> TrafficLight {
    case light {
      TrafficLight.Red -> TrafficLight.Green
      TrafficLight.Green -> TrafficLight.Yellow
      TrafficLight.Yellow -> TrafficLight.Red
    }
  }
}
