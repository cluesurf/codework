primitive Inspector
  fun describe_any(value: (I64 | String | Bool)): I64 =>
    match value
    | let n: I64 => n * 2
    | let s: String => s.size().i64()
    else
      0
    end

actor Main
  new create(env: Env) =>
    env.out.print(Inspector.describe_any(21).string())      // 42
    env.out.print(Inspector.describe_any("hello").string()) // 5
    env.out.print(Inspector.describe_any(true).string())    // 0
