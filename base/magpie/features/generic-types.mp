module collections.first
exports { @first_or_default_i64, @first_or_default_str }
imports { }
digest "0000000000000000"

// Explicit monomorphic specializations for i64 and str lists
fn @first_or_default_i64(items: borrow Vec<i64>, fallback: i64) -> i64 {
bb0:
  %empty: bool = icmp.eq { lhs=vec.len { vec=%items }, rhs=const.i64 0 }
  cbr %empty bb_fb bb_head
bb_fb:
  ret %fallback
bb_head:
  ret vec.get { vec=%items, index=const.i64 0 }
}

fn @first_or_default_str(items: borrow Vec<str>, fallback: str) -> str {
bb0:
  %empty: bool = icmp.eq { lhs=vec.len { vec=%items }, rhs=const.i64 0 }
  cbr %empty bb_fb bb_head
bb_fb:
  ret %fallback
bb_head:
  ret vec.get { vec=%items, index=const.i64 0 }
}
