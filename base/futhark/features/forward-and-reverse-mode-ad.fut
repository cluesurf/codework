def objective ((x, y): (f64, f64)) : f64 =
  x * y + x * x

entry main : ((f64, f64), (f64, (f64, f64))) =
  let forward = jvp2 objective (3.0, 2.0) (1.0, 0.0)
  let reverse = vjp2 objective (3.0, 2.0) 1.0
  in (forward, reverse)
