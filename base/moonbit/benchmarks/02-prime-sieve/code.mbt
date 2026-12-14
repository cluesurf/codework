pub fn sieve_primes(limit : Int) -> (Int64, Int64, Int64) {
  if limit < 2 {
    return (0L, 0L, 0L)
  }

  let is_prime = FixedArray::make(limit + 1, b'\x01')
  is_prime[0] = b'\x00'
  is_prime[1] = b'\x00'

  let mut p = 2
  while p * p <= limit {
    if is_prime[p] != b'\x00' {
      let mut m = p * p
      while m <= limit {
        is_prime[m] = b'\x00'
        m = m + p
      }
    }
    p = p + 1
  }

  let mut count : Int64 = 0L
  let mut last_prime : Int64 = 0L
  let mut sum : Int64 = 0L
  for n = 2; n <= limit; n = n + 1 {
    if is_prime[n] != b'\x00' {
      let val = n.to_int64()
      count = count + 1L
      last_prime = val
      sum = sum + val
    }
  }

  (count, last_prime, sum)
}
