let add = (a: int, b: int): int => a + b
let subtract = (a: int, b: int): int => a - b

// ReScript supports a single `_` placeholder per call; multi-slot calls use a lambda.
let incremented = [1, 2, 3]->Array.map(add(_, 1))
let difference = (a, b) => subtract(a, b)
let delta = difference(10, 4)

assert(incremented == [2, 3, 4])
assert(delta == 6)
Console.log((incremented, delta))
