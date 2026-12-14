primitive CheckedMath
  fun checked_add(a: U8, b: U8): String =>
    try
      let sum: U8 = a +? b
      "Ok(" + sum.string() + ")"
    else
      "Overflow"
    end

actor Main
  new create(env: Env) =>
    env.out.print(CheckedMath.checked_add(200, 50)) // Ok(250)
    env.out.print(CheckedMath.checked_add(250, 10)) // Overflow
    (let wrapped, let overflowed) = U8(250).addc(10)
    env.out.print(wrapped.string() + ", overflow=" + overflowed.string())
