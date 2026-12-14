primitive Pipeline
  fun apply_all(ops: Array[{(I64): I64} val] box, initial: I64): I64 =>
    var current: I64 = initial
    for op in ops.values() do
      current = op(current)
    end
    current

actor Main
  new create(env: Env) =>
    let add_one: {(I64): I64} val = {(x: I64): I64 => x + 1 }
    let square: {(I64): I64} val = {(x: I64): I64 => x * x }
    let steps = [as {(I64): I64} val: add_one; square]
    env.out.print(Pipeline.apply_all(steps, 3).string()) // 16
