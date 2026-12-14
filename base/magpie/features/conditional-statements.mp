module flow.sign
exports { @record_sign }
imports { }
digest "0000000000000000"

fn @record_sign(n: i64, log: mutborrow Vec<str>) -> unit {
bb0:
  %is_pos: bool = icmp.gt { lhs=%n, rhs=const.i64 0 }
  cbr %is_pos bb_pos bb_check_zero
bb_pos:
  vec.push { vec=%log, val=const.str "pos" }
  ret unit
bb_check_zero:
  %is_zero: bool = icmp.eq { lhs=%n, rhs=const.i64 0 }
  cbr %is_zero bb_zero bb_neg
bb_zero:
  vec.push { vec=%log, val=const.str "zero" }
  ret unit
bb_neg:
  vec.push { vec=%log, val=const.str "neg" }
  ret unit
}
