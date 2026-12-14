fn main() -> i32 {
  let primes: [i32; 5] = [2, 3, 5, 7, 11];
  let count: i32 = len(primes);
  let first: i32 = primes[0];
  let last: i32 = primes[count - 1];
  print(format("({}, {}, {})", count, first, last));
  return 0;
}
