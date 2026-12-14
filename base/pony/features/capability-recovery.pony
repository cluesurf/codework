primitive Recovery
  fun build_immutable(): Array[I64] val =>
    recover val
      let list = Array[I64]
      list.push(1)
      list.push(2)
      list.push(3)
      list
    end

actor Main
  new create(env: Env) =>
    // Capturing an outer mutable `ref` inside `recover val` fails at compile time.
    let frozen: Array[I64] val = Recovery.build_immutable()
    env.out.print(frozen.size().string()) // 3
