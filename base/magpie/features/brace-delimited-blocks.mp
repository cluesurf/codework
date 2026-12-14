module math.clamp
exports { @clamp }
imports { }
digest "0000000000000000"

fn @clamp(value: i64, low: i64, high: i64) -> i64 {
bb0:
  %too_low: bool = icmp.lt { lhs=%value, rhs=%low }
  cbr %too_low bb_low bb_check_high
bb_low:
  ret %low
bb_check_high:
  %too_high: bool = icmp.gt { lhs=%value, rhs=%high }
  cbr %too_high bb_high bb_ok
bb_high:
  ret %high
bb_ok:
  ret %value
}
