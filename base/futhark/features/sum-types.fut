type shape = #circle f64 | #rectangle f64 f64

def area (s: shape) : f64 =
  match s
  case #circle radius -> f64.pi * radius * radius
  case #rectangle width height -> width * height

entry main : (f64, f64) =
  (area (#circle 2.0), area (#rectangle 3.0 4.0))
