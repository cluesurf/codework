def sieve_primes(limit : Int64) : Tuple(Int64, Int64, Int64)
  if limit < 2_i64
    return {0_i64, 0_i64, 0_i64}
  end

  is_prime = Slice(Bool).new((limit + 1).to_i32, true)
  is_prime[0] = false
  is_prime[1] = false

  p = 2_i64
  while p * p <= limit
    if is_prime[p]
      m = p * p
      while m <= limit
        is_prime[m] = false
        m += p
      end
    end
    p += 1
  end

  count = 0_i64
  last_prime = 0_i64
  total = 0_i64
  i = 2_i64
  while i <= limit
    if is_prime[i]
      count += 1
      last_prime = i
      total += i
    end
    i += 1
  end

  {count, last_prime, total}
end
