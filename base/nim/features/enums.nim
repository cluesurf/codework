type
  TrafficLight = enum
    Red, Yellow, Green

proc nextLight(light: TrafficLight): TrafficLight =
  case light
  of Red: Green
  of Green: Yellow
  of Yellow: Red

echo nextLight(Red)
echo nextLight(Green)
echo nextLight(Yellow)
