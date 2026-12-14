pub type TrafficLight {
  Red
  Yellow
  Green
}

pub fn next_light(light: TrafficLight) -> TrafficLight {
  case light {
    Red -> Green
    Green -> Yellow
    Yellow -> Red
  }
}

pub fn demo() -> #(TrafficLight, TrafficLight, TrafficLight) {
  #(next_light(Red), next_light(Green), next_light(Yellow))
}
