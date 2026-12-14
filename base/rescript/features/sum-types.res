type shape =
  | Circle(float)
  | Rectangle(float, float)

let area = (shape: shape): float =>
  switch shape {
  | Circle(radius) => 3.141592653589793 *. radius *. radius
  | Rectangle(width, height) => width *. height
  }

let circleArea = area(Circle(2.0))
let rectArea = area(Rectangle(3.0, 4.0))

assert(Math.abs(circleArea -. 12.566370614359172) < 1e-9)
assert(rectArea == 12.0)
Console.log((circleArea, rectArea))
