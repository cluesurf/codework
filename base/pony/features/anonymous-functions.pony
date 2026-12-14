primitive AdderFactory
  fun make_adder(step: I64): {(I64): I64} val =>
    {(x: I64)(step): I64 => x + step } val

actor Main
  new create(env: Env) =>
    let add_five = AdderFactory.make_adder(5)
    let add_ten = AdderFactory.make_adder(10)
    env.out.print(add_five(7).string()) // 12
    env.out.print(add_ten(3).string())  // 13
