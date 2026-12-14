class Probe
  var count: U64 = 0

  fun ref side_effect(): Bool =>
    count = count + 1
    true

primitive ShortCircuit
  fun safe_divides(divisor: I64, dividend: I64): Bool =>
    (divisor != 0) and ((dividend % divisor) == 0)

actor Main
  new create(env: Env) =>
    let probe = Probe
    let divides = ShortCircuit.safe_divides(0, 10)
    let skipped = true or probe.side_effect()
    env.out.print(divides.string())     // false
    env.out.print(skipped.string())     // true
    env.out.print(probe.count.string()) // 0
