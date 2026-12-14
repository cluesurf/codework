let inspectPrimes = (): (int, int, int) => {
  let primes = [2, 3, 5, 7, 11]
  let length = Array.length(primes)
  let first = primes->Array.get(0)->Option.getOr(0)
  let last = primes->Array.get(length - 1)->Option.getOr(0)
  (length, first, last)
}

let summary = inspectPrimes()
assert(summary == (5, 2, 11))
Console.log(summary)
