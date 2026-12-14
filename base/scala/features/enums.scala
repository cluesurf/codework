enum TrafficLight:
  case Red, Yellow, Green

def nextLight(light: TrafficLight): TrafficLight = light match
  case TrafficLight.Red => TrafficLight.Green
  case TrafficLight.Green => TrafficLight.Yellow
  case TrafficLight.Yellow => TrafficLight.Red

@main def run(): Unit =
  for light <- TrafficLight.values do
    println(s"$light -> ${nextLight(light)}")
