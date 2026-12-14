type trafficLight =
  | Red
  | Yellow
  | Green

let nextLight = (light: trafficLight): trafficLight =>
  switch light {
  | Red => Green
  | Green => Yellow
  | Yellow => Red
  }

assert(nextLight(Red) == Green)
assert(nextLight(Green) == Yellow)
assert(nextLight(Yellow) == Red)
Console.log((nextLight(Red), nextLight(Green), nextLight(Yellow)))
