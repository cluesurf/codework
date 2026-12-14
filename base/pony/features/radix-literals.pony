actor Main
  new create(env: Env) =>
    let binary: I64 = 0b101010
    let hex: I64 = 0x2A
    // Pony provides 0b and 0x integer literals and parses base-8 octal via i64(8).
    let octal: I64 = try "52".i64(8)? else 0 end
    let all_equal: Bool = (binary == 42) and (octal == 42) and (hex == 42)
    env.out.print(binary.string())    // 42
    env.out.print(octal.string())     // 42
    env.out.print(hex.string())       // 42
    env.out.print(all_equal.string()) // true
