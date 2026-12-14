fn inspect_primes() -> (Int, Int, Int) {
  let primes = [2, 3, 5, 7, 11]
  (primes.length(), primes[0], primes[primes.length() - 1])
}

fn main {
  println(inspect_primes())
}
