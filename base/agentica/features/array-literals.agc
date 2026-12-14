def prime_summary() -> List[Int]
  primes = [2, 3, 5, 7, 11]
  [primes.size, primes[0], primes[primes.size - 1]]
end

def main() -> Void
  puts(prime_summary())
end
