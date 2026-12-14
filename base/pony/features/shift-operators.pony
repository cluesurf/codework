actor Main
  new create(env: Env) =>
    let left_shift: I32 = I32(3) << 2
    let arithmetic_right: I32 = I32(-16) >> 2
    let logical_right: U32 = I32(-16).u32() >> 2
    env.out.print(left_shift.string())       // 12
    env.out.print(arithmetic_right.string()) // -4
    env.out.print(logical_right.string())    // 1073741820
