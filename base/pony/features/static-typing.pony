primitive Invoice
  fun line_total(unit_price: I64, quantity: I64): I64 =>
    unit_price * quantity

actor Main
  new create(env: Env) =>
    let total: I64 = Invoice.line_total(15, 3)
    // Invoice.line_total("15", 3) // compile error: String is not a subtype of I64
    env.out.print(total.string()) // 45
