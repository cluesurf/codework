actor Counter
  var _value: I64 = 0

  be increment(delta: I64) =>
    _value = _value + delta

  be current(out: OutStream) =>
    out.print(_value.string())

actor Main
  new create(env: Env) =>
    let counter = Counter
    counter.increment(3)
    counter.increment(4)
    counter.current(env.out) // 7
    // Direct field read `counter._value` is rejected at compile time: actor refs are `tag`.
