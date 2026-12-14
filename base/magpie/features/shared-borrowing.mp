module mem.shared_borrow
exports { @read_twice }
imports { }
digest "0000000000000000"

fn @read_twice() -> i64 {
bb0:
  %score: own i64 = const.i64 10
  %ref_a: borrow i64 = borrow.shared %score
  %ref_b: borrow i64 = borrow.shared %score
  // Mutating %score while %ref_a or %ref_b is live fails compilation
  %a: i64 = load { ptr=%ref_a }
  %b: i64 = load { ptr=%ref_b }
  %sum: i64 = i.add { lhs=%a, rhs=%b }
  ret %sum
}
