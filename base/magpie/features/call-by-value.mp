module fn.by_value
exports { @add_ten_locally, @main }
imports { }
digest "0000000000000000"

struct TPriceCheck { returned: i64, original: i64 }

fn @add_ten_locally(amount: i64) -> i64 {
bb0:
  %updated: i64 = i.add { lhs=%amount, rhs=const.i64 10 }
  ret %updated
}

fn @main() -> TPriceCheck {
bb0:
  %price: i64 = const.i64 50
  %after: i64 = call @add_ten_locally { amount=%price }
  ret new TPriceCheck { returned=%after, original=%price }
}
