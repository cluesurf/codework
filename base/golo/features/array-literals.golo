module demo.ArrayLiterals

function main = |args| {
  let primes = array[2, 3, 5, 7, 11]
  let summary = [primes: length(), primes: get(0), primes: get(primes: length() - 1)]
  println(summary)
}
