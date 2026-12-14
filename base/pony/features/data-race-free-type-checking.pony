actor SliceSummer
  let _out: OutStream
  new create(out: OutStream) => _out = out

  be compute(values: Array[I64] val) =>
    var total: I64 = 0
    for v in values.values() do
      total = total + v
    end
    _out.print(total.string()) // 12

actor Main
  new create(env: Env) =>
    let shared: Array[I64] val = recover val [as I64: 2; 4; 6] end
    SliceSummer(env.out).compute(shared)
    SliceSummer(env.out).compute(shared)
    // Passing an unsynchronized mutable `Array[I64] ref` to an actor is a compile error.
