primitive PairMath
  fun sum_pair(a: I64, b: I64): I64 =>
    let left = a + 1
    let right = b + 1
    left + right

actor Main
  new create(env: Env) =>
    // Semicolons are optional at line breaks and only needed inline.
    let first = PairMath.sum_pair(3, 4); let second = PairMath.sum_pair(0, 0)
    env.out.print(first.string())  // 9
    env.out.print(second.string()) // 2
