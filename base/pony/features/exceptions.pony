primitive PositiveParser
  fun parse_positive(text: String): I64 ? =>
    let value = text.i64()?
    if value <= 0 then
      error
    end
    value

  fun safe_positive(text: String): I64 =>
    try
      parse_positive(text)?
    else
      0
    end

actor Main
  new create(env: Env) =>
    env.out.print(PositiveParser.safe_positive("12").string()) // 12
    env.out.print(PositiveParser.safe_positive("-4").string()) // 0
