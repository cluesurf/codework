let subtract = (left: int, right: int): int => left - right

// `_` places the piped value into the second argument slot instead of the first.
let remainingFrom = (amount: int): int => amount->subtract(100, _)

assert(remainingFrom(10) == 90)
assert(remainingFrom(35) == 65)
Console.log((remainingFrom(10), remainingFrom(35)))
