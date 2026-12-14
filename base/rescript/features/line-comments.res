// Scales an integer input by a factor of two.
let doubleValue = (n: int): int => {
  2 * n // multiply the argument by 2 and return the product
}

assert(doubleValue(6) == 12)
assert(doubleValue(-3) == -6)
Console.log((doubleValue(6), doubleValue(-3)))
