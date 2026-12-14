module SumTypes

open FStar.Real

noeq type shape =
  | Circle : radius:real -> shape
  | Rectangle : width:real -> height:real -> shape

let area (s : shape) : real =
  match s with
  | Circle r -> 3.14159265R *. r *. r
  | Rectangle w h -> w *. h

let circle_area : real = area (Circle 2.0R)
let rect_area : real = area (Rectangle 3.0R 4.0R)
