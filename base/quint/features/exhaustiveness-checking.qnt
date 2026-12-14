module exhaustiveness_checking {
  type TrafficLight = Red | Yellow | Green

  pure def nextLight(light: TrafficLight): TrafficLight =
    match light {
      | Red => Green
      | Green => Yellow
      | Yellow => Red
    }

  run exhaustivenessTest = {
    assert(nextLight(Red) == Green and nextLight(Green) == Yellow and nextLight(Yellow) == Red)
  }
}
