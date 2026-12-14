actor Collector
  let _out: OutStream
  var _sum: I64 = 0
  var _received: USize = 0

  new create(out: OutStream) =>
    _out = out

  be report(value: I64) =>
    _sum = _sum + value
    _received = _received + 1
    if _received == 2 then
      _out.print(_sum.string()) // 57
    end

actor Multiplier
  be multiply(a: I64, b: I64, collector: Collector) =>
    collector.report(a * b)

actor Main
  new create(env: Env) =>
    let collector = Collector(env.out)
    Multiplier.create().multiply(6, 7, collector)
    Multiplier.create().multiply(3, 5, collector)
