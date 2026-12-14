primitive Halving
  fun halvings(n: U64): U64 =>
    var current: U64 = n
    var steps: U64 = 0
    while current > 1 do
      current = current / 2
      steps = steps + 1
    end
    steps

actor Main
  new create(env: Env) =>
    env.out.print(Halving.halvings(16).string()) // 4
    env.out.print(Halving.halvings(1).string())  // 0
