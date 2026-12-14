module syntax.sigils
exports { @combine_totals }
imports { }
digest "0000000000000000"

// @ prefixes global functions/symbols; % prefixes every local SSA value
fn @combine_totals() -> i64 {
bb0:
  %count: i64 = const.i64 2
  %scores: own Vec<i64> = vec.new<i64> [const.i64 10, const.i64 20]
  %meta: own Map<str, i64> = map.new<str, i64> { active=const.i64 1 }
  %view: borrow Vec<i64> = borrow.shared %scores
  %len: i64 = vec.len { vec=%view }
  %total: i64 = i.add { lhs=%count, rhs=%len }
  ret %total
}
