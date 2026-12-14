type shape =
  | Circle(float)
  | Rect(float, float)

let area = (shape: shape): float =>
  switch shape {
  | Circle(r) => 3.141592653589793 *. r *. r
  | Rect(w, h) => w *. h
  }

assert(area(Rect(3.0, 4.0)) == 12.0)
assert(Math.abs(area(Circle(2.0)) -. 12.566370614359172) < 1e-9)
Console.log((area(Rect(3.0, 4.0)), area(Circle(2.0))))
