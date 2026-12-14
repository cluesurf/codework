primitive Arithmetic
  // Multiply the supplied integer by two and return the result.
  fun double_value(n: I64): I64 =>
    n * 2 // Multiply by 2

actor Main
  new create(env: Env) =>
    env.out.print(Arithmetic.double_value(6).string())  // 12
    env.out.print(Arithmetic.double_value(-3).string()) // -6
