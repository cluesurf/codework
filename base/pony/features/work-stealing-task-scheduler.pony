use "collections"

actor Aggregator
  let _out: OutStream
  let _expected: U64
  var _total: U64 = 0
  var _done: U64 = 0

  new create(out: OutStream, expected: U64) =>
    _out = out
    _expected = expected

  be add(square: U64) =>
    _total = _total + square
    _done = _done + 1
    if _done == _expected then
      _out.print(_total.string()) // 1496
    end

actor SquareWorker
  be compute(i: U64, aggregator: Aggregator) =>
    aggregator.add(i * i)

actor Main
  new create(env: Env) =>
    let aggregator = Aggregator(env.out, 16)
    for i in Range[U64](1, 17) do
      SquareWorker.create().compute(i, aggregator)
    end
