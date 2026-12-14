module mem.borrow_sum
exports { @sum_slice, @main }
imports { }
digest "0000000000000000"

fn @sum_slice(xs: borrow Vec<i64>) -> i64 {
bb0:
  %a: i64 = vec.get { vec=%xs, index=const.i64 0 }
  %b: i64 = vec.get { vec=%xs, index=const.i64 1 }
  %sum: i64 = i.add { lhs=%a, rhs=%b }
  ret %sum
}

fn @main() -> i64 {
bb0:
  %nums: own Vec<i64> = vec.new<i64> [const.i64 10, const.i64 20]
  %view: borrow Vec<i64> = borrow.shared %nums
  %total: i64 = call @sum_slice { xs=%view }
  %mut_ref: mutborrow Vec<i64> = borrow.mut %nums
  vec.push { vec=%mut_ref, val=%total }
  ret %total
}
