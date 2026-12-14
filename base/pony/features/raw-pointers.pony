use @memcpy[Pointer[I64]](dst: Pointer[I64], src: Pointer[I64], len: USize)

actor Main
  new create(env: Env) =>
    var count: I64 = 10
    var replacement: I64 = 25
    let ptr: Pointer[I64] = addressof count
    @memcpy(ptr, addressof replacement, USize(8))
    env.out.print(count.string()) // 25
