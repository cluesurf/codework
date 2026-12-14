actor Main
  new create(env: Env) =>
    var limit: USize = 1_000_000
    try
      limit = env.args(1)?.usize()?
    end

    if limit < 2 then
      env.out.print("0 0 0")
      return
    end

    let is_prime = Array[U8].init(1, limit + 1)
    try
      is_prime(0)? = 0
      is_prime(1)? = 0

      var p: USize = 2
      while (p * p) <= limit do
        if is_prime(p)? == 1 then
          var m: USize = p * p
          while m <= limit do
            is_prime(m)? = 0
            m = m + p
          end
        end
        p = p + 1
      end

      var count: U64 = 0
      var last_prime: U64 = 0
      var sum: U64 = 0
      var i: USize = 2
      while i <= limit do
        if is_prime(i)? == 1 then
          count = count + 1
          last_prime = i.u64()
          sum = sum + i.u64()
        end
        i = i + 1
      end

      env.out.print(count.string() + " " + last_prime.string() + " " + sum.string())
    end
