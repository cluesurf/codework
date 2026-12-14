library "exhaustiveness_checking";

choice TrafficLight {
  Red,
  Yellow,
  Green,
}

fn NextLight(light: TrafficLight) -> TrafficLight {
  // Omitting any variant without a default arm is a compile error.
  match (light) {
    case .Red => {
      return TrafficLight.Green;
    }
    case .Green => {
      return TrafficLight.Yellow;
    }
    case .Yellow => {
      return TrafficLight.Red;
    }
  }
}
