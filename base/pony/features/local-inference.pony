primitive Summary
  fun summarize(): I64 =>
    let count = I64(42)
    let scores = [as F64: 1.5; 2.5]
    count + scores.size().i64()

actor Main
  new create(env: Env) =>
    env.out.print(Summary.summarize().string()) // 44
