module ssa.single_assign
exports { @verify_answer }
imports { }
digest "0000000000000000"

fn @verify_answer() -> bool {
bb0:
  %answer: i64 = const.i64 42
  %matches: bool = icmp.eq { lhs=%answer, rhs=const.i64 42 }
  // Rebinding %answer to 99 is a compile-time SSA single-assignment error:
  // %answer: i64 = const.i64 99
  ret %matches
}
