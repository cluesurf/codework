primitive Pricing
  fun add_ten_locally(amount: I64): I64 =>
    // Parameters are immutable in Pony; mutating a local copy leaves caller state unchanged.
    var local_amount: I64 = amount
    local_amount = local_amount + 10
    local_amount

actor Main
  new create(env: Env) =>
    let price: I64 = 50
    let adjusted: I64 = Pricing.add_ten_locally(price)
    env.out.print(adjusted.string()) // 60
    env.out.print(price.string())    // 50
