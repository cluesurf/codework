primitive PrimeSieve
  fun sieve(limit: USize): (U64, U64, U64) =>
    if limit < 2 then
      return (0, 0, 0)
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

      (count, last_prime, sum)
    else
      (0, 0, 0)
    end
