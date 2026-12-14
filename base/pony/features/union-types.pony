primitive Identifier
  fun format_id(id: (I64 | String)): String =>
    match id
    | let number: I64 => "#" + number.string()
    | let handle: String => "@" + handle
    end

actor Main
  new create(env: Env) =>
    env.out.print(Identifier.format_id(42))    // #42
    env.out.print(Identifier.format_id("ada")) // @ada
