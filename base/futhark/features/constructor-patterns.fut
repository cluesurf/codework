type shape = #circle f64 | #rect f64 f64

def area (s: shape) : f64 =
  match s
  case #circle r -> f64.pi * r * r
  case #rect w h -> w * h

entry main : (f64, f64) =
  (area (#rect 3.0 4.0), area (#circle 2.0))
