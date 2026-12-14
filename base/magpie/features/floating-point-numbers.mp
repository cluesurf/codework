module numbers.ieee754
exports { @circle_area, @special_values }
imports { }
digest "0000000000000000"

fn @circle_area(radius: f64) -> f64 {
bb0:
  %r2: f64 = f.mul { lhs=%radius, rhs=%radius }
  %area: f64 = f.mul { lhs=const.f64 3.141592653589793, rhs=%r2 }
  ret %area
}

fn @special_values() -> bool {
bb0:
  %a: f64 = call @circle_area { radius=const.f64 2.5 }
  %inf: f64 = f.div { lhs=const.f64 1.0, rhs=const.f64 0.0 }
  %nan: f64 = f.div { lhs=const.f64 0.0, rhs=const.f64 0.0 }
  %nan_ne_self: bool = fcmp.ne { lhs=%nan, rhs=%nan }
  ret %nan_ne_self
}
