// IEEE-754 f64 circle area alongside +inf and NaN inequality
module {
  func.func @circle_area(%radius: f64) -> (f64, f64, i1) {
    %pi = arith.constant 3.141592653589793 : f64
    %r2 = arith.mulf %radius, %radius : f64
    %area = arith.mulf %pi, %r2 : f64
    %one = arith.constant 1.0 : f64
    %zero = arith.constant 0.0 : f64
    %inf = arith.divf %one, %zero : f64
    %nan = arith.divf %zero, %zero : f64
    %nan_neq = arith.cmpf une, %nan, %nan : f64
    return %area, %inf, %nan_neq : f64, f64, i1
  }
}
