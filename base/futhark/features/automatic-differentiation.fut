def cubic (x: f64) : f64 =
  x * x * x + 2.0 * x

def derivative (x: f64) : f64 =
  jvp cubic x 1.0

entry main : f64 =
  derivative 3.0
