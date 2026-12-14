module numbers.booleans
exports { @check_flags }
imports { }
digest "0000000000000000"

struct TBoolPair { can_run: bool, blocked: bool }

fn @check_flags() -> TBoolPair {
bb0:
  %is_ready: bool = const.bool true
  %has_error: bool = const.bool false
  %no_err: bool = b.not { val=%has_error }
  %can_run: bool = b.and { lhs=%is_ready, rhs=%no_err }
  %not_ready: bool = b.not { val=%is_ready }
  %blocked: bool = b.or { lhs=%not_ready, rhs=%has_error }
  // Integers such as const.i64 1 are rejected where bool is required
  ret new TBoolPair { can_run=%can_run, blocked=%blocked }
}
