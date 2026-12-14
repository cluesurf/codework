re 0.1 compact
unit @arrays

fn @prime_bounds() -> (int, int, int) {
  %primes = [2, 3, 5, 7, 11]
  %len = list.length(%primes)
  return (%len, list.get(%primes, 0), list.get(%primes, %len - 1))
}
