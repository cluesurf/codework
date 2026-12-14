type point2d = (f64, f64)

def manhattan ((x, y): point2d) : f64 =
  f64.abs x + f64.abs y

entry main : f64 =
  manhattan (3.0, 4.0)
