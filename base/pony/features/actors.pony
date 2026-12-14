actor Counter
  var _count: U64 = 0

  be increment() =>
    _count = _count + 1

  be get_count(out: OutStream) =>
    out.print(_count.string())

actor Main
  new create(env: Env) =>
    let counter = Counter
    counter.increment()
    counter.increment()
    counter.get_count(env.out) // 2
