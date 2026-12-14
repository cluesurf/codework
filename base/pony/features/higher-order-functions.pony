primitive HigherOrder
  fun apply_twice(fn: {(I64): I64} val, value: I64): I64 =>
    fn(fn(value))

actor Main
  new create(env: Env) =>
    let plus_three = HigherOrder.apply_twice({(x: I64): I64 => x + 3 }, 4)
    let doubled = HigherOrder.apply_twice({(x: I64): I64 => x * 2 }, 3)
    env.out.print(plus_three.string()) // 10
    env.out.print(doubled.string())    // 12
