module math.pair
exports { @sum_pair }
imports { }
digest "0000000000000000"

fn @sum_pair(a: i64, b: i64) -> i64 {
bb0:
  %left: i64 = i.add { lhs=%a, rhs=const.i64 1 }
  %right: i64 = i.add { lhs=%b, rhs=const.i64 1 }
  %total: i64 = i.add { lhs=%left, rhs=%right }
  ret %total
}
