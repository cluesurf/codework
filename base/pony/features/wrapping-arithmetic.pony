actor Main
  new create(env: Env) =>
    // Standard integer `+` and `-` in Pony are explicitly wrapping modulo 2^N.
    let wrapped_add: U8 = U8(250) + U8(10)
    let wrapped_sub: U8 = U8(2) - U8(5)
    env.out.print(wrapped_add.string()) // 4
    env.out.print(wrapped_sub.string()) // 253
