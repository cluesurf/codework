type shape = #circle f64 | #rect f64 f64

def area (s: shape) : f64 =
  match s
  case #circle radius -> f64.pi * radius * radius
  case #rect width height -> width * height

entry main : (f64, f64) =
  (area (#circle 2.0), area (#rect 3.0 4.0))
