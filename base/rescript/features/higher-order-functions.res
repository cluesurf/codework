let applyTwice = (fn: int => int, value: int): int => fn(fn(value))

let added = applyTwice(x => x + 3, 4)
let doubled = applyTwice(x => x * 2, 3)

assert(added == 10)
assert(doubled == 12)
Console.log((added, doubled))
