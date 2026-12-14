@val @scope("process") external argv: array<string> = "argv"

let limit = switch argv->Array.get(2)->Option.flatMap(Int.fromString) {
| Some(value) => value
| None => 1000000
}

let (count, lastPrime, total) = Code.sievePrimes(limit)
Console.log(`${Int.toString(count)} ${Int.toString(lastPrime)} ${BigInt.toString(total)}`)
