use "itertools"

primitive OddSquares
  fun odd_square_sum(nums: Array[I64] box): I64 =>
    Iter[I64](nums.values())
      .filter({(n: I64): Bool => (n % 2) != 0 })
      .map[I64]({(n: I64): I64 => n * n })
      .fold[I64](0, {(acc: I64, n: I64): I64 => acc + n })

actor Main
  new create(env: Env) =>
    let sample = [as I64: 1; 2; 3; 4; 5]
    env.out.print(OddSquares.odd_square_sum(sample).string()) // 35
