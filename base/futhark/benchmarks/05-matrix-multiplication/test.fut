import "code"

entry main [n] (a: [n][n]f64) (b: [n][n]f64) : (i64, f64, f64, f64, f64, f64) =
  multiply_matrices a b
