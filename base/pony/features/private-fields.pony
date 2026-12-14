class SecretCounter
  // Leading underscore restricts `_count` to methods of SecretCounter.
  var _count: U64 = 0

  fun ref next(): U64 =>
    _count = _count + 1
    _count

actor Main
  new create(env: Env) =>
    let counter = SecretCounter
    env.out.print(counter.next().string()) // 1
    env.out.print(counter.next().string()) // 2
    // env.out.print(counter._count.string()) // compile error: private field
