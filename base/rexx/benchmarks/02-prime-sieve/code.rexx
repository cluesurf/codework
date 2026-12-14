/* Sieve of Eratosthenes in ooREXX with 18-digit exact decimal arithmetic */
::routine sieve_primes public
  signal on novalue
  numeric digits 18
  use strict arg limit

  if limit < 2 then return "0 0 0"

  is_prime. = 1
  is_prime.0 = 0
  is_prime.1 = 0

  p = 2
  do while p * p <= limit
    if is_prime.p then do
      m = p * p
      do while m <= limit
        is_prime.m = 0
        m = m + p
      end
    end
    p = p + 1
  end

  count = 0
  last_prime = 0
  total = 0
  do n = 2 to limit
    if is_prime.n then do
      count = count + 1
      last_prime = n
      total = total + n
    end
  end

  return count last_prime total
