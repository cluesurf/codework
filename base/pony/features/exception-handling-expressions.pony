primitive Parser
  fun parse_or_default(text: String, fallback: I64): I64 =>
    try
      text.i64()?
    else
      fallback
    end

actor Main
  new create(env: Env) =>
    env.out.print(Parser.parse_or_default("42", 0).string())  // 42
    env.out.print(Parser.parse_or_default("bad", 0).string()) // 0
