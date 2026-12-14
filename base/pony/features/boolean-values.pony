actor Main
  new create(env: Env) =>
    let is_ready: Bool = true
    let has_error: Bool = false
    let can_proceed: Bool = is_ready and (not has_error)
    let failed: Bool = (not is_ready) or has_error
    let compare: Bool = false or (I64(3) > 5)
    // `if 1 then ... end` is rejected at compile time: conditions must be Bool.
    env.out.print(can_proceed.string()) // true
    env.out.print(failed.string())      // false
    env.out.print(compare.string())     // false
