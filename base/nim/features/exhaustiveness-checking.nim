type
  TrafficLight = enum
    Red, Yellow, Green

proc nextLight(light: TrafficLight): TrafficLight =
  # Omitting any enum variant fails compilation; no else branch is needed.
  case light
  of Red: Green
  of Green: Yellow
  of Yellow: Red

echo nextLight(Red), " ", nextLight(Green), " ", nextLight(Yellow)
