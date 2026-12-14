actor Main
  new create(env: Env) =>
    let one_million: U64 = 1_000_000
    let plain_million: U64 = 1000000
    let same: Bool = one_million == plain_million
    env.out.print(one_million.string()) // 1000000
    env.out.print(same.string())        // true
