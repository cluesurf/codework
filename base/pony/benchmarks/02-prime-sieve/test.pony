actor Main
  new create(env: Env) =>
    var limit: USize = 1_000_000
    try
      limit = env.args(1)?.usize()?
    end

    (let count, let last_prime, let sum) = PrimeSieve.sieve(limit)
    env.out.print(count.string() + " " + last_prime.string() + " " + sum.string())
