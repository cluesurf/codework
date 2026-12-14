primitive Primes
  fun inspect_primes(): (USize, I64, I64) =>
    let primes: Array[I64] = [as I64: 2; 3; 5; 7; 11]
    let first: I64 = try primes(0)? else 0 end
    let last: I64 = try primes(primes.size() - 1)? else 0 end
    (primes.size(), first, last)

actor Main
  new create(env: Env) =>
    (let count, let first, let last) = Primes.inspect_primes()
    env.out.print(count.string() + ", " + first.string() + ", " + last.string()) // 5, 2, 11
