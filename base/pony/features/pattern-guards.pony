primitive PairOrder
  fun compare_pair(x: I64, y: I64): String =>
    match (x, y)
    | (let a: I64, let b: I64) if a == b => "equal"
    | (let a: I64, let b: I64) if a > b => "greater"
    else
      "less"
    end

actor Main
  new create(env: Env) =>
    env.out.print(PairOrder.compare_pair(3, 3)) // equal
    env.out.print(PairOrder.compare_pair(5, 2)) // greater
    env.out.print(PairOrder.compare_pair(1, 4)) // less
