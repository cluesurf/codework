// Emits a direct `Math.hypot(3.0, 4.0)` call with zero marshaling or wrapper allocation.
@val @scope("Math") external hostHypot: (float, float) => float = "hypot"

let first = hostHypot(3.0, 4.0)
let second = hostHypot(5.0, 12.0)

assert(first == 5.0)
assert(second == 13.0)
Console.log((first, second))
