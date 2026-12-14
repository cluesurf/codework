primitive Measurer
  fun measure(value: (String | I64)): I64 =>
    match value
    | let text: String => text.size().i64()
    | let number: I64 => number
    end

actor Main
  new create(env: Env) =>
    env.out.print(Measurer.measure("ada").string()) // 3
    env.out.print(Measurer.measure(42).string())    // 42
