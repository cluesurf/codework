module math.double
exports { @double_value }
imports { }
digest "0000000000000000"

// Computes twice the input integer using explicit SSA multiplication.
fn @double_value(n: i64) -> i64 {
bb0:
  %res: i64 = i.mul { lhs=%n, rhs=const.i64 2 }
  ret %res // returns 2 * n
}
