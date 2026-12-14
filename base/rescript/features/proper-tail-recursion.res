// ReScript compiles self-tail-recursive functions into a constant-stack `while` loop.
let rec sumTo = (n: int, acc: bigint): bigint =>
  if n <= 0 {
    acc
  } else {
    sumTo(n - 1, BigInt.add(acc, BigInt.fromInt(n)))
  }

let total = sumTo(100_000, 0n)
assert(total == 5000050000n)
Console.log(BigInt.toString(total))
