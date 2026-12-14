sieve_primes =: 3 : 0
  limit =. y
  if. limit < 2 do.
    0 0 0 return.
  end.
  sieve =. (limit + 1) $ 1
  sieve =. 0 (0 1) } sieve
  p =. 2
  while. (p * p) <: limit do.
    if. p { sieve do.
      count_m =. 1 + <. (limit - p * p) % p
      multiples =. (p * p) + p * i. count_m
      sieve =. 0 multiples } sieve
    end.
    p =. p + 1
  end.
  primes =. I. sieve
  (# primes) , ({: primes) , (+/ primes)
)
