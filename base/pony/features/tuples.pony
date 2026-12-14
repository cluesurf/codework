actor Main
  new create(env: Env) =>
    let person: (String, U32) = ("Ada", 1843)
    let first: String = person._1
    let second: U32 = person._2
    env.out.print(first + " (" + second.string() + ")") // Ada (1843)
