type TrafficLight {
  Red
  Yellow
  Green
}

module Signals {
  fun nextLight (light : TrafficLight) : TrafficLight {
    case light {
      TrafficLight.Red => TrafficLight.Green
      TrafficLight.Green => TrafficLight.Yellow
      TrafficLight.Yellow => TrafficLight.Red
    }
  }
}
