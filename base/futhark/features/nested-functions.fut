def hypotenuse (width: f64) (height: f64) : f64 =
  let square (value: f64) : f64 = value * value
  in f64.sqrt (square width + square height)

entry main : (f64, f64) =
  (hypotenuse 3.0 4.0, hypotenuse 5.0 12.0)
