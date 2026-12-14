module billing.line
exports { @line_total, @main }
imports { }
digest "0000000000000000"

fn @line_total(unit_price: i64, quantity: i64) -> i64 {
bb0:
  %total: i64 = i.mul { lhs=%unit_price, rhs=%quantity }
  ret %total
}

fn @main() -> i64 {
bb0:
  %res: i64 = call @line_total { unit_price=const.i64 15, quantity=const.i64 3 }
  ret %res
}
