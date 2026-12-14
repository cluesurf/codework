actor Main
  new create(env: Env) =>
    let small: I8 = 127
    let port: U16 = 65535
    let counter: I64 = 1_000_000_000_000
    env.out.print("I8 bytes=" + (small.bitwidth() / 8).string() + " max=" + I8.max_value().string())
    env.out.print("U16 bytes=" + (port.bitwidth() / 8).string() + " max=" + U16.max_value().string())
    env.out.print("I64 bytes=" + (counter.bitwidth() / 8).string())
