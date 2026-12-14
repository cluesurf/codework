primitive Triples
  fun middle[A, B: Any val, C](triple: (A, B, C)): B =>
    match triple
    | (_, let y: B, _) => y
    end

actor Main
  new create(env: Env) =>
    let mid_num = Triples.middle[I64, I64, I64]((1, 42, 9))
    let mid_str = Triples.middle[String, String, String](("a", "b", "c"))
    env.out.print(mid_num.string()) // 42
    env.out.print(mid_str)          // b
