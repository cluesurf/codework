primitive PairOps
  fun second_value[A, B](pair: (A, B)): B^ =>
    (_, let second) = consume pair
    consume second

actor Main
  new create(env: Env) =>
    let number: I64 = PairOps.second_value[I64, I64]((10, 42))
    let word: String = PairOps.second_value[String, String](("skip", "keep"))
    env.out.print(number.string()) // 42
    env.out.print(word)            // keep
