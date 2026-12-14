module scope.block
exports { @scoped_totals }
imports { }
digest "0000000000000000"

struct TPair { inner_total: i64, outer_total: i64 }

fn @scoped_totals() -> TPair {
bb0:
  %total: i64 = const.i64 10
  %inner_total: i64 = block {
    %total: i64 = const.i64 25
    yield %total
  }
  %pair: TPair = new TPair { inner_total=%inner_total, outer_total=%total }
  ret %pair
}
