class val LinearScale
  let factor: I64
  let offset: I64

  new val create(factor': I64, offset': I64) =>
    factor = factor'
    offset = offset'

  fun apply(input: I64): I64 =>
    (factor * input) + offset

actor Main
  new create(env: Env) =>
    let scale = LinearScale(3, 2)
    env.out.print(scale(5).string()) // 17
    env.out.print(scale(0).string()) // 2
