// Declare a direct external binding to the host runtime's `Math.abs` function.
@val @scope("Math") external hostAbs: int => int = "abs"

let fromNegative = hostAbs(-42)
let fromPositive = hostAbs(17)

assert(fromNegative == 42)
assert(fromPositive == 17)
Console.log((fromNegative, fromPositive))
