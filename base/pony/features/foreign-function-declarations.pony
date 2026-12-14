use @abs[I32](value: I32)

primitive NativeAbs
  fun c_abs(value: I32): I32 =>
    @abs(value)

actor Main
  new create(env: Env) =>
    env.out.print(NativeAbs.c_abs(-42).string()) // 42
    env.out.print(NativeAbs.c_abs(17).string())  // 17
