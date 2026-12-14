enum TrafficLight {
  Red,
  Yellow,
  Green
}

function nextLight(light : TrafficLight) : TrafficLight {
  switch (light) {
    case Red:
      return TrafficLight.Green
    case Green:
      return TrafficLight.Yellow
    case Yellow:
      return TrafficLight.Red
  }
}

print(nextLight(TrafficLight.Red))
print(nextLight(TrafficLight.Green))
print(nextLight(TrafficLight.Yellow))
