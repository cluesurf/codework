type TrafficLight =
  | Red
  | Yellow
  | Green

nextLight : (TrafficLight) ->{} TrafficLight
nextLight(light) = match light {
  | Red -> Green
  | Green -> Yellow
  | Yellow -> Red
}
