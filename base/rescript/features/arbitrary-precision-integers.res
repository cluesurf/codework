let rec bigPow = (base: bigint, exponent: int): bigint =>
  if exponent <= 0 {
    1n
  } else {
    BigInt.mul(base, bigPow(base, exponent - 1))
  }

let rec factorial = (n: int): bigint =>
  if n <= 1 {
    1n
  } else {
    BigInt.mul(BigInt.fromInt(n), factorial(n - 1))
  }

let twoTo100 = bigPow(2n, 100)
let fact30 = factorial(30)

assert(BigInt.toString(twoTo100) == "1267650600228229401496703205376")
assert(BigInt.toString(fact30) == "265252859812191058636308480000000")
Console.log((BigInt.toString(twoTo100), BigInt.toString(fact30)))
