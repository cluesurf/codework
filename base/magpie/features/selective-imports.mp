module app.stats_user
exports { @lowest }
imports { stats::{@min, @max} }
digest "0000000000000000"

fn @lowest() -> i64 {
bb0:
  %lo: i64 = call @min { a=const.i64 3, b=const.i64 7 }
  %hi: i64 = call @max { a=%lo, b=const.i64 5 }
  // Calling @abs is a compile-time unbound-name error because only @min and @max were imported
  ret %lo
}
