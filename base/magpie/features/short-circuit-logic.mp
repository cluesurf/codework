module logic.short_circuit
exports { @safe_divides, @main }
imports { }
digest "0000000000000000"

fn @safe_divides(divisor: i64, dividend: i64) -> bool {
bb0:
  %nz: bool = icmp.ne { lhs=%divisor, rhs=const.i64 0 }
  cbr %nz bb_rem bb_false
bb_rem:
  %rem: i64 = i.srem { lhs=%dividend, rhs=%divisor }
  ret icmp.eq { lhs=%rem, rhs=const.i64 0 }
bb_false:
  ret const.bool false
}

fn @main() -> bool {
bb0:
  %d: bool = call @safe_divides { divisor=const.i64 0, dividend=const.i64 10 }
  cbr const.bool true bb_done bb_probe
bb_probe:
  ret const.bool false
bb_done:
  ret %d
}
