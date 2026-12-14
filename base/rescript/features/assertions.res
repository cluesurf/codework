let positiveRatio = (numerator: int, denominator: int): int => {
  assert(denominator > 0)
  numerator / denominator
}

let quotient = positiveRatio(10, 2)
let trapped = try {
  let _ = positiveRatio(10, 0)
  false
} catch {
| Assert_failure(_) => true
}

assert(quotient == 5)
assert(trapped == true)
Console.log((quotient, trapped))
