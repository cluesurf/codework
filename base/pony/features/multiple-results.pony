primitive Division
  fun divmod(dividend: I64, divisor: I64): (I64, I64) =>
    (dividend / divisor, dividend % divisor)

actor Main
  new create(env: Env) =>
    (let quotient, let remainder) = Division.divmod(17, 5)
    env.out.print(quotient.string() + ", " + remainder.string()) // 3, 2
