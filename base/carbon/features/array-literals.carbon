library "array_literals";

fn InspectPrimes() -> (i32, i32, i32) {
  let primes: array(i32, 5) = (2, 3, 5, 7, 11);
  return (5, primes[0], primes[4]);
}
