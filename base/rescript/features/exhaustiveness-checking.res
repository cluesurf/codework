type trafficLight =
  | Red
  | Yellow
  | Green

// Omitting any variant triggers a compile-time non-exhaustive match diagnostic.
let nextLight = (light: trafficLight): trafficLight =>
  switch light {
  | Red => Green
  | Green => Yellow
  | Yellow => Red
  }

assert(nextLight(Red) == Green)
assert(nextLight(Green) == Yellow)
assert(nextLight(Yellow) == Red)
Console.log(nextLight(Red))
