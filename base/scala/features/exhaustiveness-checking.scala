enum TrafficLight:
  case Red, Yellow, Green

def nextLight(light: TrafficLight): TrafficLight = light match
  case TrafficLight.Red => TrafficLight.Green
  case TrafficLight.Green => TrafficLight.Yellow
  case TrafficLight.Yellow => TrafficLight.Red

@main def run(): Unit =
  println(nextLight(TrafficLight.Red))
  println(nextLight(TrafficLight.Green))
  println(nextLight(TrafficLight.Yellow))
