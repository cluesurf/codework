use "lib:m"
use @hypot[F64](x: F64, y: F64)

primitive NativeMath
  fun c_hypot(x: F64, y: F64): F64 =>
    @hypot(x, y)

actor Main
  new create(env: Env) =>
    env.out.print(NativeMath.c_hypot(3.0, 4.0).string())  // 5
    env.out.print(NativeMath.c_hypot(5.0, 12.0).string()) // 13
