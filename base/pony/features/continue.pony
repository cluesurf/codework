primitive PositiveSum
  fun sum_positive(items: Array[I64] box): I64 =>
    var total: I64 = 0
    for item in items.values() do
      if item < 0 then
        continue
      end
      total = total + item
    end
    total

actor Main
  new create(env: Env) =>
    let sample = [as I64: 3; -1; 4; -2; 5]
    env.out.print(PositiveSum.sum_positive(sample).string()) // 12
    let negatives = [as I64: -5; -1]
    env.out.print(PositiveSum.sum_positive(negatives).string()) // 0
